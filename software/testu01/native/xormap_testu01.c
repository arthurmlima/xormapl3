#define _POSIX_C_SOURCE 200809L

#include <bbattery.h>
#include <swrite.h>
#include <unif01.h>

#include <ctype.h>
#include <errno.h>
#include <inttypes.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#define MAX_WIDTH 256
#define MAX_LIMBS 4
#define MAX_BYTES 32
#define LINE_SIZE 1024
#define EXACT_DOUBLE_INTEGER_MAX UINT64_C(9007199254740992)
#define ADAPTER_FORMAT "xormap-testu01-native-v1"
#define CONFIG_FORMAT "xormap-testu01-v1"

#ifndef XORMAP_TESTU01_VERSION
#define XORMAP_TESTU01_VERSION "unknown"
#endif

#ifndef XORMAP_TESTU01_SOURCE_COMMIT
#define XORMAP_TESTU01_SOURCE_COMMIT "unknown"
#endif

typedef struct {
    uint64_t limb[MAX_LIMBS];
} Bits256;

typedef enum {
    MODE_BASELINE,
    MODE_RANKED_LINEAR,
    MODE_SHEAR,
    MODE_CHI3,
    MODE_CHI,
    MODE_NL_ANTIDIAG,
    MODE_NLMAP,
    MODE_FILTER,
    MODE_NLCTR
} Mode;

typedef enum {
    SERIAL_ALL_MSB,
    SERIAL_ALL_LSB,
    SERIAL_LANE,
    SERIAL_SLICE_MSB,
    SERIAL_SLICE_LSB
} SerialKind;

typedef struct {
    char mode_text[32];
    char serial_text[64];
    Mode mode;
    SerialKind serial_kind;
    unsigned width;
    unsigned counter_width;
    unsigned lane;
    unsigned slice_high;
    unsigned slice_low;
    uint64_t burn_in_cycles;
    Bits256 seed;
    Bits256 rows[MAX_WIDTH];
    unsigned row_count;
} Config;

typedef struct {
    Config cfg;
    Bits256 state;
    Bits256 visible;
    uint64_t counter;
    uint64_t cycles;
    uint64_t callbacks;
    uint64_t get_bits_calls;
    uint64_t get_u01_calls;
    uint32_t checksum32;
    unsigned stream_position;
    unsigned stream_length;
    int have_visible;
    /* [input byte][value][output limb], flattened. */
    uint64_t *linear_lut;
} Generator;

static void usage(FILE *out, const char *program)
{
    fprintf(out,
        "Usage: %s --config FILE --battery BATTERY [options]\n"
        "Batteries: smallcrush crush bigcrush rabbit alphabit "
        "blockalphabit dump\n"
        "Options:\n"
        "  --version       print native/TestU01/compiler provenance\n"
        "  --nbits N       bit budget for rabbit/alphabit/blockalphabit\n"
        "  --r N           TestU01 leading bits discarded (default 0)\n"
        "  --s N           TestU01 bits retained (default 32)\n"
        "  --dump-words N  32-bit words emitted by dump (default 16)\n",
        program);
}

static void die(const char *message)
{
    fprintf(stderr, "xormap_testu01: %s\n", message);
    exit(EXIT_FAILURE);
}

static void die_errno(const char *message)
{
    fprintf(stderr, "xormap_testu01: %s: %s\n", message, strerror(errno));
    exit(EXIT_FAILURE);
}

static char *trim(char *text)
{
    char *end;
    while (isspace((unsigned char)*text))
        ++text;
    end = text + strlen(text);
    while (end > text && isspace((unsigned char)end[-1]))
        --end;
    *end = '\0';
    return text;
}

static int parse_u64(const char *text, uint64_t *result)
{
    char *end = NULL;
    unsigned long long value;
    if (*text == '\0' || *text == '-')
        return 0;
    errno = 0;
    value = strtoull(text, &end, 0);
    if (errno != 0 || end == text || *end != '\0')
        return 0;
    *result = (uint64_t)value;
    return 1;
}

static int hex_digit(int ch)
{
    if (ch >= '0' && ch <= '9') return ch - '0';
    if (ch >= 'a' && ch <= 'f') return ch - 'a' + 10;
    if (ch >= 'A' && ch <= 'F') return ch - 'A' + 10;
    return -1;
}

static int parse_bits256(const char *text, Bits256 *result)
{
    size_t length;
    size_t digits = 0;
    memset(result, 0, sizeof(*result));
    if (text[0] == '0' && (text[1] == 'x' || text[1] == 'X'))
        text += 2;
    length = strlen(text);
    if (length == 0)
        return 0;
    while (length > 0) {
        int value;
        unsigned limb;
        unsigned shift;
        char ch = text[--length];
        if (ch == '_')
            continue;
        value = hex_digit((unsigned char)ch);
        if (value < 0)
            return 0;
        limb = (unsigned)(digits / 16);
        shift = (unsigned)((digits % 16) * 4);
        if (limb >= MAX_LIMBS) {
            if (value != 0)
                return 0;
        } else {
            result->limb[limb] |= (uint64_t)(unsigned)value << shift;
        }
        ++digits;
    }
    return digits != 0;
}

static int bits_fit(const Bits256 *value, unsigned width)
{
    unsigned full = width / 64;
    unsigned partial = width % 64;
    unsigned index;
    if (partial != 0) {
        uint64_t allowed = (UINT64_C(1) << partial) - 1;
        if ((value->limb[full] & ~allowed) != 0)
            return 0;
        ++full;
    }
    for (index = full; index < MAX_LIMBS; ++index) {
        if (value->limb[index] != 0)
            return 0;
    }
    return 1;
}

static unsigned get_bit(const Bits256 *value, unsigned bit)
{
    return (unsigned)((value->limb[bit / 64] >> (bit % 64)) & UINT64_C(1));
}

static void toggle_bit(Bits256 *value, unsigned bit)
{
    value->limb[bit / 64] ^= UINT64_C(1) << (bit % 64);
}

static void set_bit(Bits256 *value, unsigned bit)
{
    value->limb[bit / 64] |= UINT64_C(1) << (bit % 64);
}

static void mask_width(Bits256 *value, unsigned width)
{
    unsigned limbs = (width + 63) / 64;
    unsigned partial = width % 64;
    unsigned index;
    if (partial != 0)
        value->limb[limbs - 1] &= (UINT64_C(1) << partial) - 1;
    for (index = limbs; index < MAX_LIMBS; ++index)
        value->limb[index] = 0;
}

static inline Bits256 bits_shift_left(const Bits256 *input, unsigned shift)
{
    Bits256 output = {{0, 0, 0, 0}};
    unsigned word_shift;
    unsigned bit_shift;
    int destination;
    if (shift >= MAX_WIDTH)
        return output;
    if (shift == 0)
        return *input;
    word_shift = shift / 64;
    bit_shift = shift % 64;
    for (destination = MAX_LIMBS - 1; destination >= 0; --destination) {
        int source = destination - (int)word_shift;
        if (source < 0)
            continue;
        output.limb[destination] = input->limb[source] << bit_shift;
        if (bit_shift != 0 && source > 0)
            output.limb[destination] |=
                input->limb[source - 1] >> (64 - bit_shift);
    }
    return output;
}

static inline Bits256 bits_shift_right(const Bits256 *input, unsigned shift)
{
    Bits256 output = {{0, 0, 0, 0}};
    unsigned word_shift;
    unsigned bit_shift;
    unsigned destination;
    if (shift >= MAX_WIDTH)
        return output;
    if (shift == 0)
        return *input;
    word_shift = shift / 64;
    bit_shift = shift % 64;
    for (destination = 0; destination < MAX_LIMBS; ++destination) {
        unsigned source = destination + word_shift;
        if (source >= MAX_LIMBS)
            continue;
        output.limb[destination] = input->limb[source] >> bit_shift;
        if (bit_shift != 0 && source + 1 < MAX_LIMBS)
            output.limb[destination] |=
                input->limb[source + 1] << (64 - bit_shift);
    }
    return output;
}

static inline Bits256 bits_rotate_left_width(const Bits256 *input,
                                             unsigned amount,
                                             unsigned width)
{
    Bits256 left;
    Bits256 right;
    unsigned limb;
    amount %= width;
    if (amount == 0) {
        left = *input;
        mask_width(&left, width);
        return left;
    }
    left = bits_shift_left(input, amount);
    right = bits_shift_right(input, width - amount);
    for (limb = 0; limb < MAX_LIMBS; ++limb)
        left.limb[limb] |= right.limb[limb];
    mask_width(&left, width);
    return left;
}

static int parse_mode(Config *cfg)
{
    static const struct { const char *name; Mode mode; } modes[] = {
        {"baseline", MODE_BASELINE},
        {"ranked_linear", MODE_RANKED_LINEAR},
        {"shear", MODE_SHEAR},
        {"chi3", MODE_CHI3},
        {"chi", MODE_CHI},
        {"nl_antidiag", MODE_NL_ANTIDIAG},
        {"nlmap", MODE_NLMAP},
        {"filter", MODE_FILTER},
        {"nlctr", MODE_NLCTR}
    };
    size_t index;
    for (index = 0; index < sizeof(modes) / sizeof(modes[0]); ++index) {
        if (strcmp(cfg->mode_text, modes[index].name) == 0) {
            cfg->mode = modes[index].mode;
            return 1;
        }
    }
    return 0;
}

static int parse_serialization(Config *cfg)
{
    unsigned a, b;
    char tail;
    if (strcmp(cfg->serial_text, "all-msb") == 0) {
        cfg->serial_kind = SERIAL_ALL_MSB;
        return 1;
    }
    if (strcmp(cfg->serial_text, "all-lsb") == 0) {
        cfg->serial_kind = SERIAL_ALL_LSB;
        return 1;
    }
    if (sscanf(cfg->serial_text, "lane:%u%c", &a, &tail) == 1) {
        if (a >= cfg->width)
            return 0;
        cfg->serial_kind = SERIAL_LANE;
        cfg->lane = a;
        return 1;
    }
    if (sscanf(cfg->serial_text, "slice-msb:%u:%u%c", &a, &b, &tail) == 2) {
        if (b > a || a >= cfg->width)
            return 0;
        cfg->serial_kind = SERIAL_SLICE_MSB;
        cfg->slice_high = a;
        cfg->slice_low = b;
        return 1;
    }
    if (sscanf(cfg->serial_text, "slice-lsb:%u:%u%c", &a, &b, &tail) == 2) {
        if (b > a || a >= cfg->width)
            return 0;
        cfg->serial_kind = SERIAL_SLICE_LSB;
        cfg->slice_high = a;
        cfg->slice_low = b;
        return 1;
    }
    return 0;
}

static Config read_config(const char *path)
{
    enum {
        SEEN_FORMAT = 1u << 0,
        SEEN_MODE = 1u << 1,
        SEEN_WIDTH = 1u << 2,
        SEEN_COUNTER = 1u << 3,
        SEEN_SERIAL = 1u << 4,
        SEEN_SEED = 1u << 5,
        SEEN_BURN = 1u << 6
    };
    const unsigned required = (1u << 7) - 1;
    Config cfg;
    FILE *input;
    char line[LINE_SIZE];
    unsigned seen = 0;
    unsigned line_number = 0;
    memset(&cfg, 0, sizeof(cfg));
    input = fopen(path, "r");
    if (input == NULL)
        die_errno("cannot open configuration");
    while (fgets(line, sizeof(line), input) != NULL) {
        char *key;
        char *value;
        char *equals;
        uint64_t number;
        ++line_number;
        if (strchr(line, '\n') == NULL && !feof(input)) {
            fprintf(stderr, "%s:%u: line too long\n", path, line_number);
            exit(EXIT_FAILURE);
        }
        key = trim(line);
        if (*key == '\0' || *key == '#')
            continue;
        equals = strchr(key, '=');
        if (equals == NULL) {
            fprintf(stderr, "%s:%u: expected key=value\n", path, line_number);
            exit(EXIT_FAILURE);
        }
        *equals = '\0';
        value = trim(equals + 1);
        key = trim(key);
        if (strcmp(key, "format") == 0) {
            if ((seen & SEEN_FORMAT) || strcmp(value, CONFIG_FORMAT) != 0)
                die("invalid or duplicate format");
            seen |= SEEN_FORMAT;
        } else if (strcmp(key, "mode") == 0) {
            if ((seen & SEEN_MODE) || strlen(value) >= sizeof(cfg.mode_text))
                die("invalid or duplicate mode");
            strcpy(cfg.mode_text, value);
            seen |= SEEN_MODE;
        } else if (strcmp(key, "width") == 0) {
            if ((seen & SEEN_WIDTH) || !parse_u64(value, &number) || number > UINT32_MAX)
                die("invalid or duplicate width");
            cfg.width = (unsigned)number;
            seen |= SEEN_WIDTH;
        } else if (strcmp(key, "counter_width") == 0) {
            if ((seen & SEEN_COUNTER) || !parse_u64(value, &number) || number > UINT32_MAX)
                die("invalid or duplicate counter_width");
            cfg.counter_width = (unsigned)number;
            seen |= SEEN_COUNTER;
        } else if (strcmp(key, "serialization") == 0) {
            if ((seen & SEEN_SERIAL) || strlen(value) >= sizeof(cfg.serial_text))
                die("invalid or duplicate serialization");
            strcpy(cfg.serial_text, value);
            seen |= SEEN_SERIAL;
        } else if (strcmp(key, "seed") == 0) {
            if ((seen & SEEN_SEED) || !parse_bits256(value, &cfg.seed))
                die("invalid or duplicate seed");
            seen |= SEEN_SEED;
        } else if (strcmp(key, "burn_in_cycles") == 0) {
            if ((seen & SEEN_BURN) || !parse_u64(value, &cfg.burn_in_cycles))
                die("invalid or duplicate burn_in_cycles");
            seen |= SEEN_BURN;
        } else if (strcmp(key, "row") == 0) {
            if (cfg.row_count >= MAX_WIDTH ||
                !parse_bits256(value, &cfg.rows[cfg.row_count]))
                die("invalid or excessive transition row");
            ++cfg.row_count;
        } else {
            fprintf(stderr, "%s:%u: unknown key '%s'\n", path, line_number, key);
            exit(EXIT_FAILURE);
        }
    }
    if (ferror(input))
        die_errno("error reading configuration");
    fclose(input);
    if (seen != required)
        die("configuration is missing a required scalar field");
    if (cfg.width < 4 || cfg.width > MAX_WIDTH)
        die("width must be in [4,256]");
    if (cfg.row_count != cfg.width)
        die("configuration must contain exactly width transition rows");
    if (!parse_mode(&cfg))
        die("unknown mode");
    if (!parse_serialization(&cfg))
        die("invalid serialization");
    if (!bits_fit(&cfg.seed, cfg.width))
        die("seed does not fit width");
    for (line_number = 0; line_number < cfg.row_count; ++line_number) {
        if (!bits_fit(&cfg.rows[line_number], cfg.width))
            die("transition row does not fit width");
    }
    if (cfg.mode == MODE_NLCTR &&
        !((cfg.counter_width == 16 || cfg.counter_width == 32 ||
           cfg.counter_width == 64) && cfg.counter_width <= cfg.width))
        die("nlctr counter_width must be 16, 32, or 64 and no larger than width");
    return cfg;
}

static size_t lut_index(unsigned byte, unsigned value, unsigned limb)
{
    return (((size_t)byte * 256u + value) * MAX_LIMBS) + limb;
}

static void build_linear_lut(Generator *gen)
{
    unsigned byte_count = (gen->cfg.width + 7) / 8;
    unsigned byte;
    gen->linear_lut = calloc((size_t)byte_count * 256u * MAX_LIMBS,
                             sizeof(uint64_t));
    if (gen->linear_lut == NULL)
        die_errno("cannot allocate linear transition lookup table");
    for (byte = 0; byte < byte_count; ++byte) {
        Bits256 columns[8];
        unsigned offset;
        unsigned value;
        memset(columns, 0, sizeof(columns));
        for (offset = 0; offset < 8; ++offset) {
            unsigned input_bit = byte * 8 + offset;
            unsigned output_bit;
            if (input_bit >= gen->cfg.width)
                break;
            for (output_bit = 0; output_bit < gen->cfg.width; ++output_bit) {
                if (get_bit(&gen->cfg.rows[output_bit], input_bit))
                    set_bit(&columns[offset], output_bit);
            }
        }
        for (value = 1; value < 256; ++value) {
            unsigned previous = value & (value - 1);
            unsigned changed = 0;
            unsigned limb;
            while (((value >> changed) & 1u) == 0)
                ++changed;
            for (limb = 0; limb < MAX_LIMBS; ++limb) {
                gen->linear_lut[lut_index(byte, value, limb)] =
                    gen->linear_lut[lut_index(byte, previous, limb)] ^
                    columns[changed].limb[limb];
            }
        }
    }
}

static void apply_linear(const Generator *gen, const Bits256 *input, Bits256 *output)
{
    unsigned byte_count = (gen->cfg.width + 7) / 8;
    unsigned byte;
    memset(output, 0, sizeof(*output));
    for (byte = 0; byte < byte_count; ++byte) {
        unsigned value = (unsigned)((input->limb[byte / 8] >>
                            (8 * (byte % 8))) & UINT64_C(0xff));
        unsigned limb;
        for (limb = 0; limb < MAX_LIMBS; ++limb)
            output->limb[limb] ^=
                gen->linear_lut[lut_index(byte, value, limb)];
    }
}

static Bits256 triangular_layer(const Bits256 *input, unsigned width,
                                unsigned pairs, int ascending)
{
    Bits256 output = *input;
    Bits256 toggles = {{0, 0, 0, 0}};
    unsigned pair;
    unsigned limb;
    for (pair = 0; pair < pairs; ++pair) {
        unsigned a = 2 * pair + 1;
        unsigned b = a + 1;
        Bits256 first = ascending ? bits_shift_right(input, a)
                                  : bits_shift_left(input, a);
        Bits256 second = ascending ? bits_shift_right(input, b)
                                   : bits_shift_left(input, b);
        for (limb = 0; limb < MAX_LIMBS; ++limb)
            toggles.limb[limb] ^= first.limb[limb] & second.limb[limb];
    }
    if (ascending) {
        mask_width(&toggles, width - 2 * pairs);
    } else {
        toggles.limb[0] &= ~((UINT64_C(1) << (2 * pairs)) - 1);
        mask_width(&toggles, width);
    }
    for (limb = 0; limb < MAX_LIMBS; ++limb)
        output.limb[limb] ^= toggles.limb[limb];
    return output;
}

static Bits256 triangular_map(const Bits256 *input, unsigned width, unsigned pairs)
{
    Bits256 first = triangular_layer(input, width, pairs, 1);
    return triangular_layer(&first, width, pairs, 0);
}

static Bits256 f5_layer(const Bits256 *input, unsigned width, int ascending)
{
    Bits256 output = *input;
    Bits256 shifted[5];
    Bits256 toggles;
    unsigned control;
    unsigned limb;
    for (control = 0; control < 5; ++control) {
        unsigned distance = control + 1;
        shifted[control] = ascending ? bits_shift_right(input, distance)
                                     : bits_shift_left(input, distance);
    }
    for (limb = 0; limb < MAX_LIMBS; ++limb) {
        uint64_t x0 = shifted[0].limb[limb];
        uint64_t x1 = shifted[1].limb[limb];
        uint64_t x2 = shifted[2].limb[limb];
        uint64_t x3 = shifted[3].limb[limb];
        uint64_t x4 = shifted[4].limb[limb];
        toggles.limb[limb] =
            x1 ^ x2 ^ (x0 & x2) ^ (x0 & x1 & x2) ^ x3 ^
            (x0 & x3) ^ (x0 & x1 & x3) ^ (x0 & x2 & x3) ^ x4 ^
            (x1 & x4) ^ (x0 & x1 & x2 & x4) ^ (x3 & x4) ^
            (x0 & x3 & x4) ^ (x0 & x2 & x3 & x4);
    }
    if (ascending) {
        mask_width(&toggles, width - 5);
    } else {
        toggles.limb[0] &= ~UINT64_C(0x1f);
        mask_width(&toggles, width);
    }
    for (limb = 0; limb < MAX_LIMBS; ++limb)
        output.limb[limb] ^= toggles.limb[limb];
    return output;
}

static Bits256 nonlinear_counter_map(const Bits256 *input, unsigned width)
{
    Bits256 first = f5_layer(input, width, 1);
    return f5_layer(&first, width, 0);
}

static void central_bits(unsigned width, unsigned bits[3])
{
    unsigned start;
    unsigned position;
    unsigned longest_bit;
    unsigned low;
    if ((width & 1u) == 0)
        start = width / 2 - 1;
    else
        start = (width + 1) / 2;
    position = (width - 1) - start;
    longest_bit = width - position - 1;
    low = longest_bit > 0 ? longest_bit - 1 : 0;
    if (low > width - 3)
        low = width - 3;
    bits[0] = low + 2;
    bits[1] = low + 1;
    bits[2] = low;
}

static void chi_block(const Bits256 *linear, Bits256 *output,
                      unsigned block_top, unsigned block);

static Bits256 chi3_map(const Bits256 *linear, unsigned width)
{
    Bits256 output = *linear;
    unsigned bits[3];
    central_bits(width, bits);
    chi_block(linear, &output, bits[0], 3);
    return output;
}

static void chi_block(const Bits256 *linear, Bits256 *output,
                      unsigned block_top, unsigned block)
{
    unsigned low = block_top - block + 1;
    Bits256 normalized = bits_shift_right(linear, low);
    Bits256 rotated1;
    Bits256 rotated2;
    Bits256 toggles;
    Bits256 positioned;
    unsigned limb;
    mask_width(&normalized, block);
    rotated1 = bits_rotate_left_width(&normalized, 1, block);
    rotated2 = bits_rotate_left_width(&normalized, 2, block);
    for (limb = 0; limb < MAX_LIMBS; ++limb)
        toggles.limb[limb] = ~rotated1.limb[limb] & rotated2.limb[limb];
    mask_width(&toggles, block);
    positioned = bits_shift_left(&toggles, low);
    for (limb = 0; limb < MAX_LIMBS; ++limb)
        output->limb[limb] ^= positioned.limb[limb];
}

static Bits256 chi_map(const Bits256 *linear, unsigned width)
{
    Bits256 output = *linear;
    if (width & 1u) {
        chi_block(linear, &output, width - 1, width);
    } else if ((width / 2) & 1u) {
        unsigned block = width / 2;
        chi_block(linear, &output, width - 1, block);
        chi_block(linear, &output, width - block - 1, block);
    } else {
        unsigned first = width / 2 - 1;
        unsigned second = width / 2 + 1;
        chi_block(linear, &output, width - 1, first);
        chi_block(linear, &output, width - first - 1, second);
    }
    return output;
}

static unsigned counter_feedback(uint64_t counter, unsigned width)
{
    static const unsigned taps16[] = {16, 15, 13, 4};
    static const unsigned taps32[] = {32, 22, 2, 1};
    static const unsigned taps64[] = {64, 63, 61, 60};
    const unsigned *taps;
    unsigned count;
    unsigned feedback = 0;
    unsigned index;
    if (width == 16) {
        taps = taps16; count = 4;
    } else if (width == 32) {
        taps = taps32; count = 4;
    } else {
        taps = taps64; count = 4;
    }
    for (index = 0; index < count; ++index)
        feedback ^= (unsigned)((counter >> (taps[index] - 1)) & UINT64_C(1));
    return feedback;
}

static Bits256 model_clock(Generator *gen)
{
    Bits256 previous = gen->state;
    Bits256 linear;
    Bits256 output;
    apply_linear(gen, &previous, &linear);
    switch (gen->cfg.mode) {
    case MODE_BASELINE:
    case MODE_RANKED_LINEAR:
        gen->state = linear;
        output = gen->state;
        break;
    case MODE_SHEAR: {
        unsigned bits[3];
        gen->state = linear;
        central_bits(gen->cfg.width, bits);
        if (get_bit(&linear, bits[0]) & get_bit(&linear, bits[2]))
            toggle_bit(&gen->state, bits[1]);
        output = gen->state;
        break;
    }
    case MODE_CHI3:
        gen->state = chi3_map(&linear, gen->cfg.width);
        output = gen->state;
        break;
    case MODE_CHI:
        gen->state = chi_map(&linear, gen->cfg.width);
        output = gen->state;
        break;
    case MODE_NL_ANTIDIAG:
        gen->state = triangular_map(&linear, gen->cfg.width, 1);
        output = gen->state;
        break;
    case MODE_NLMAP:
        gen->state = triangular_map(&linear, gen->cfg.width, 2);
        output = gen->state;
        break;
    case MODE_FILTER:
        gen->state = linear;
        output = triangular_layer(&previous, gen->cfg.width, 2, 1);
        break;
    case MODE_NLCTR: {
        uint64_t counter_mask = gen->cfg.counter_width == 64
                              ? UINT64_MAX
                              : (UINT64_C(1) << gen->cfg.counter_width) - 1;
        gen->state = nonlinear_counter_map(&linear, gen->cfg.width);
        gen->state.limb[0] ^= gen->counter;
        output = gen->state;
        gen->counter = ((gen->counter << 1) & counter_mask) |
            counter_feedback(gen->counter, gen->cfg.counter_width);
        break;
    }
    default:
        die("internal mode error");
        memset(&output, 0, sizeof(output));
    }
    mask_width(&gen->state, gen->cfg.width);
    mask_width(&output, gen->cfg.width);
    ++gen->cycles;
    return output;
}

static unsigned selection_length(const Config *cfg)
{
    switch (cfg->serial_kind) {
    case SERIAL_ALL_MSB:
    case SERIAL_ALL_LSB:
        return cfg->width;
    case SERIAL_LANE:
        return 1;
    case SERIAL_SLICE_MSB:
    case SERIAL_SLICE_LSB:
        return cfg->slice_high - cfg->slice_low + 1;
    default:
        return 0;
    }
}

static uint32_t reverse32(uint32_t value)
{
    value = ((value & UINT32_C(0x55555555)) << 1) |
            ((value >> 1) & UINT32_C(0x55555555));
    value = ((value & UINT32_C(0x33333333)) << 2) |
            ((value >> 2) & UINT32_C(0x33333333));
    value = ((value & UINT32_C(0x0f0f0f0f)) << 4) |
            ((value >> 4) & UINT32_C(0x0f0f0f0f));
    value = (value << 24) | ((value & UINT32_C(0x0000ff00)) << 8) |
            ((value >> 8) & UINT32_C(0x0000ff00)) | (value >> 24);
    return value;
}

static uint32_t extract_low(const Bits256 *value, unsigned low, unsigned count)
{
    unsigned limb = low / 64;
    unsigned shift = low % 64;
    uint64_t result = value->limb[limb] >> shift;
    if (shift != 0 && count > 64 - shift && limb + 1 < MAX_LIMBS)
        result |= value->limb[limb + 1] << (64 - shift);
    if (count == 32)
        return (uint32_t)result;
    return (uint32_t)result & ((UINT32_C(1) << count) - 1);
}

static uint32_t take_stream_bits(Generator *gen, unsigned take)
{
    unsigned first;
    uint32_t chunk;
    switch (gen->cfg.serial_kind) {
    case SERIAL_ALL_MSB:
        first = gen->cfg.width - 1 - gen->stream_position;
        chunk = extract_low(&gen->visible, first - take + 1, take);
        break;
    case SERIAL_SLICE_MSB:
        first = gen->cfg.slice_high - gen->stream_position;
        chunk = extract_low(&gen->visible, first - take + 1, take);
        break;
    case SERIAL_ALL_LSB:
        first = gen->stream_position;
        chunk = reverse32(extract_low(&gen->visible, first, take)) >> (32 - take);
        break;
    case SERIAL_SLICE_LSB:
        first = gen->cfg.slice_low + gen->stream_position;
        chunk = reverse32(extract_low(&gen->visible, first, take)) >> (32 - take);
        break;
    case SERIAL_LANE:
        chunk = get_bit(&gen->visible, gen->cfg.lane);
        break;
    default:
        chunk = 0;
    }
    gen->stream_position += take;
    return chunk;
}

static uint32_t generator_next32(Generator *gen)
{
    uint32_t result = 0;
    unsigned produced = 0;
    while (produced < 32) {
        unsigned available;
        unsigned take;
        uint32_t chunk;
        if (!gen->have_visible || gen->stream_position == gen->stream_length) {
            gen->visible = model_clock(gen);
            gen->stream_position = 0;
            gen->have_visible = 1;
        }
        available = gen->stream_length - gen->stream_position;
        take = available < 32 - produced ? available : 32 - produced;
        chunk = take_stream_bits(gen, take);
        result = take == 32 ? chunk : (result << take) | chunk;
        produced += take;
    }
    ++gen->callbacks;
    gen->checksum32 = (gen->checksum32 << 5) |
                      (gen->checksum32 >> 27);
    gen->checksum32 ^= result ^ (uint32_t)gen->callbacks;
    return result;
}

static unsigned long callback_bits(void *param, void *state)
{
    Generator *gen = state;
    (void)param;
    ++gen->get_bits_calls;
    return (unsigned long)generator_next32(gen);
}

static double callback_u01(void *param, void *state)
{
    Generator *gen = state;
    uint32_t value;
    (void)param;
    ++gen->get_u01_calls;
    value = generator_next32(gen);
    return (double)value * (1.0 / 4294967296.0);
}

static void callback_write(void *state)
{
    const Generator *gen = state;
    printf("XORmap state cycles=%" PRIu64 " callbacks=%" PRIu64 "\n",
           gen->cycles, gen->callbacks);
}

static void vector_hex(const Bits256 *value, unsigned width,
                       char *output, size_t output_size)
{
    unsigned digits = (width + 3) / 4;
    unsigned index;
    static const char alphabet[] = "0123456789ABCDEF";
    if (output_size <= digits)
        die("internal hexadecimal buffer too small");
    for (index = 0; index < digits; ++index) {
        unsigned nibble = digits - index - 1;
        unsigned limb = nibble / 16;
        unsigned shift = (nibble % 16) * 4;
        output[index] = alphabet[(value->limb[limb] >> shift) & 0xf];
    }
    output[digits] = '\0';
}

static void print_name_hex(const char *name)
{
    const unsigned char *cursor = (const unsigned char *)(name ? name : "");
    while (*cursor != '\0') {
        printf("%02X", *cursor);
        ++cursor;
    }
}

static void emit_version(void)
{
    printf("XORMAP_TESTU01_VERSION adapter_format=%s config_format=%s "
           "testu01_version=%s testu01_source_commit=%s compiler_hex=",
           ADAPTER_FORMAT, CONFIG_FORMAT, XORMAP_TESTU01_VERSION,
           XORMAP_TESTU01_SOURCE_COMMIT);
    print_name_hex(__VERSION__);
    putchar('\n');
}

static unsigned emit_results(unsigned block, unsigned index_base)
{
    int index;
    for (index = 0; index < bbattery_NTests; ++index) {
        printf("XORMAP_TESTU01_RESULT index=%u local_index=%d block=%u "
               "pvalue=%.17g name_hex=",
               index_base + (unsigned)index, index, block,
               bbattery_pVal[index]);
        print_name_hex(bbattery_TestNames[index]);
        putchar('\n');
    }
    fflush(stdout);
    return (unsigned)bbattery_NTests;
}

static double monotonic_seconds(void)
{
    struct timespec now;
    if (clock_gettime(CLOCK_MONOTONIC, &now) != 0)
        return (double)clock() / CLOCKS_PER_SEC;
    return (double)now.tv_sec + (double)now.tv_nsec * 1.0e-9;
}

int main(int argc, char **argv)
{
    const char *config_path = NULL;
    const char *battery = NULL;
    uint64_t nbits = 0;
    uint64_t dump_words = 16;
    unsigned r = 0;
    unsigned s = 32;
    int have_nbits = 0;
    int arg;
    Config cfg;
    Generator gen;
    unif01_Gen testu01_gen;
    char generator_name[180];
    char seed_hex[65];
    double start;
    unsigned emitted_tests = 0;

    for (arg = 1; arg < argc; ++arg) {
        const char *option = argv[arg];
        const char *value = NULL;
        uint64_t number;
        if (strcmp(option, "--help") == 0) {
            usage(stdout, argv[0]);
            return EXIT_SUCCESS;
        }
        if (strcmp(option, "--version") == 0) {
            emit_version();
            return EXIT_SUCCESS;
        }
        if (arg + 1 >= argc) {
            usage(stderr, argv[0]);
            return EXIT_FAILURE;
        }
        value = argv[++arg];
        if (strcmp(option, "--config") == 0) {
            config_path = value;
        } else if (strcmp(option, "--battery") == 0) {
            battery = value;
        } else if (strcmp(option, "--nbits") == 0) {
            if (!parse_u64(value, &nbits) || nbits == 0)
                die("--nbits must be a positive integer");
            have_nbits = 1;
        } else if (strcmp(option, "--dump-words") == 0) {
            if (!parse_u64(value, &dump_words) || dump_words == 0)
                die("--dump-words must be a positive integer");
        } else if (strcmp(option, "--r") == 0) {
            if (!parse_u64(value, &number) || number > UINT32_MAX)
                die("invalid --r");
            r = (unsigned)number;
        } else if (strcmp(option, "--s") == 0) {
            if (!parse_u64(value, &number) || number > UINT32_MAX)
                die("invalid --s");
            s = (unsigned)number;
        } else {
            fprintf(stderr, "unknown option: %s\n", option);
            usage(stderr, argv[0]);
            return EXIT_FAILURE;
        }
    }
    if (config_path == NULL || battery == NULL) {
        usage(stderr, argv[0]);
        return EXIT_FAILURE;
    }
    if (r > 31 || s == 0 || s > 32 || r + s > 32)
        die("TestU01 bit window must satisfy 0 <= r <= 31, 1 <= s <= 32, r+s <= 32");
    if ((strcmp(battery, "rabbit") == 0 ||
         strcmp(battery, "alphabit") == 0 ||
         strcmp(battery, "blockalphabit") == 0) && !have_nbits)
        die("the selected bit-oriented battery requires --nbits");
    if (have_nbits && nbits > EXACT_DOUBLE_INTEGER_MAX)
        die("--nbits exceeds the exact integer range of TestU01's double API");

    cfg = read_config(config_path);
    memset(&gen, 0, sizeof(gen));
    gen.cfg = cfg;
    gen.state = cfg.seed;
    gen.counter = 1;
    gen.checksum32 = UINT32_C(0x811c9dc5);
    gen.stream_length = selection_length(&cfg);
    build_linear_lut(&gen);
    while (gen.cycles < cfg.burn_in_cycles)
        (void)model_clock(&gen);

    snprintf(generator_name, sizeof(generator_name),
             "xormap-%s-K%u-%s:", cfg.mode_text, cfg.width, cfg.serial_text);
    memset(&testu01_gen, 0, sizeof(testu01_gen));
    testu01_gen.state = &gen;
    testu01_gen.param = NULL;
    testu01_gen.name = generator_name;
    testu01_gen.GetU01 = callback_u01;
    testu01_gen.GetBits = callback_bits;
    testu01_gen.Write = callback_write;

    vector_hex(&cfg.seed, cfg.width, seed_hex, sizeof(seed_hex));
    printf("XORMAP_TESTU01_BEGIN battery=%s mode=%s width=%u counter_width=%u "
           "serialization=%s seed=0x%s burn_in_cycles=%" PRIu64
           " nbits=%" PRIu64 " r=%u s=%u adapter_format=%s "
           "config_format=%s testu01_version=%s testu01_source_commit=%s "
           "compiler_hex=",
           battery, cfg.mode_text, cfg.width, cfg.counter_width,
           cfg.serial_text, seed_hex, cfg.burn_in_cycles, nbits, r, s,
           ADAPTER_FORMAT, CONFIG_FORMAT, XORMAP_TESTU01_VERSION,
           XORMAP_TESTU01_SOURCE_COMMIT);
    print_name_hex(__VERSION__);
    putchar('\n');
    fflush(stdout);
    start = monotonic_seconds();

    if (strcmp(battery, "smallcrush") == 0) {
        bbattery_SmallCrush(&testu01_gen);
        emitted_tests += emit_results(0, emitted_tests);
    } else if (strcmp(battery, "crush") == 0) {
        bbattery_Crush(&testu01_gen);
        emitted_tests += emit_results(0, emitted_tests);
    } else if (strcmp(battery, "bigcrush") == 0) {
        bbattery_BigCrush(&testu01_gen);
        emitted_tests += emit_results(0, emitted_tests);
    } else if (strcmp(battery, "rabbit") == 0) {
        bbattery_Rabbit(&testu01_gen, (double)nbits);
        emitted_tests += emit_results(0, emitted_tests);
    } else if (strcmp(battery, "alphabit") == 0) {
        bbattery_Alphabit(&testu01_gen, (double)nbits, (int)r, (int)s);
        emitted_tests += emit_results(0, emitted_tests);
    } else if (strcmp(battery, "blockalphabit") == 0) {
        unsigned block = 1;
        /* This is the public bbattery_BlockAlphabit algorithm expanded so
           each invocation's globals can be captured before the next L
           overwrites them. The official function uses this same loop. */
        while (block <= 32 && block <= s) {
            unif01_Gen *blocked = unif01_CreateBitBlockGen(
                &testu01_gen, (int)r, (int)s, (int)block);
            if (blocked == NULL)
                die("TestU01 could not create bit-block generator");
            bbattery_Alphabit(blocked, (double)nbits, (int)r, (int)s);
            emitted_tests += emit_results(block, emitted_tests);
            unif01_DeleteBitBlockGen(blocked);
            block *= 2;
        }
    } else if (strcmp(battery, "dump") == 0) {
        uint64_t index;
        for (index = 0; index < dump_words; ++index) {
            uint32_t value = generator_next32(&gen);
            printf("XORMAP_TESTU01_DUMP index=%" PRIu64 " value=%08" PRIX32 "\n",
                   index, value);
        }
    } else {
        die("unknown battery");
    }

    printf("XORMAP_TESTU01_END battery=%s tests=%d callbacks=%" PRIu64
           " bits=%" PRIu64 " clocks=%" PRIu64
           " getbits_calls=%" PRIu64 " getu01_calls=%" PRIu64
           " checksum32=0x%08" PRIX32 " elapsed_seconds=%.6f\n",
           battery, strcmp(battery, "dump") == 0 ? 0 : (int)emitted_tests,
           gen.callbacks, gen.callbacks * UINT64_C(32), gen.cycles,
           gen.get_bits_calls, gen.get_u01_calls, gen.checksum32,
           monotonic_seconds() - start);
    fflush(stdout);
    free(gen.linear_lut);
    return EXIT_SUCCESS;
}
