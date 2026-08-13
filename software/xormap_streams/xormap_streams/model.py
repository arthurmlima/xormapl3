"""Bit-exact integer models of every generated XORmap hardware mode.

Integer bit i is VHDL ``x_reg(i)``.  A call to :meth:`clock` models one rising
edge with ``en='1'`` after the seed has been loaded.  It returns the word seen
at port ``s`` after that edge.  This distinction matters for ``filter``, whose
visible registered output is the nonlinear filter of the *previous* state.
"""

from __future__ import annotations

import functools
from dataclasses import asdict, dataclass
from typing import Iterable


PAPER_WIDTHS = (64, 96, 128, 160, 192, 224, 256)
MODES = (
    "baseline", "ranked_linear", "shear", "chi3", "chi",
    "nl_antidiag", "nlmap", "filter", "nlctr",
)

F5_ANF_MASKS = (2, 4, 5, 7, 8, 9, 11, 13, 16, 18, 23, 24, 25, 29)
COUNTER_TAPS = {
    16: (16, 15, 13, 4),
    32: (32, 22, 2, 1),
    64: (64, 63, 61, 60),
}

# Zero-based (output bit, raw-state bit) toggles beyond minimum rank repair.
PRIMITIVE_TAPS = {
    16: ((5, 11),),
    32: ((21, 21),),
    64: ((2, 47), (22, 57), (35, 28)),
    96: ((34, 47), (81, 2)),
    128: ((59, 75),),
    160: ((40, 56), (58, 120)),
    192: ((127, 184), (88, 119), (20, 41)),
    224: ((47, 105), (2, 60), (55, 41), (158, 183), (111, 139)),
    256: ((197, 103), (187, 235), (155, 244), (240, 158)),
}

PRIMITIVE_POLYNOMIALS = {
    16: "1BAFD",
    32: "1FEE1DCCF",
    64: "14A76CD7697CC5525",
    96: "17DCC4BDD56E394A62F81E725",
    128: "1E31D37019A22E8DF1CA6E077A5C5A58D",
    160: "178CEF9081C9B14D297E073512DC662D039105E21",
    192: "1068462C645D502041BBFFAAFDFAA18F43C641FABD519B581",
    224: "1EC58D38B9AA40A080E05325A74C67279928979AE3287228CA95A19E9",
    256: "171D37E5AF60082A2823BB68B254E47A56905801F4B13A06EE0BF0B1A00C306FD",
}


@dataclass(frozen=True)
class XorMapSetup:
    """A hardware configuration represented by the software model.

    ``counter_width`` is used only by ``nlctr``.  The common RTL generator
    accepts 16, 32, or 64 bits, no larger than K; the generated comparison
    suite uses 64.
    """

    mode: str
    width: int
    counter_width: int = 64

    def __post_init__(self) -> None:
        if self.mode not in MODES:
            raise ValueError(f"unknown mode {self.mode!r}; choose from {MODES}")
        if not 4 <= self.width <= 256:
            raise ValueError("width must be in [4, 256]")
        if self.mode == "filter" and self.width not in PRIMITIVE_TAPS:
            raise ValueError(
                f"filter has audited primitive data only for {tuple(PRIMITIVE_TAPS)}"
            )
        if self.mode == "nlctr":
            if self.counter_width not in COUNTER_TAPS:
                raise ValueError("nlctr counter_width must be 16, 32, or 64")
            if self.counter_width > self.width:
                raise ValueError("nlctr counter_width cannot exceed width")

    def metadata(self) -> dict:
        result = asdict(self)
        result["rtl_entity"] = f"Ben_xormap_{self.width}_{self.mode}"
        result["paper_window"] = list(paper_window(self.width))
        if self.mode == "filter":
            result["primitive_polynomial_hex"] = PRIMITIVE_POLYNOMIALS[self.width]
            result["primitive_extra_taps_zero_based"] = [
                list(tap) for tap in PRIMITIVE_TAPS[self.width]
            ]
        if self.mode == "nlctr":
            result["counter_taps_one_based"] = list(COUNTER_TAPS[self.counter_width])
        return result


def paper_window(width: int) -> range:
    if width % 2 == 0:
        left, right = width // 2 + 1, width // 2 - 2
    else:
        left = right = (width - 1) // 2
    return range(width - left, width + right + 1)


def paper_rows(width: int) -> list[int]:
    """Return row masks for the immutable paper anti-diagonal prefix."""

    rows = [0] * width
    for position, ell in enumerate(paper_window(width)):
        output = width - position - 1
        pair_sum = ell + 2
        for r in range(1, width + 1):
            c = pair_sum - r
            if r < c <= width:
                rows[output] ^= (1 << (r - 1)) | (1 << (c - 1))
    return rows


def _rref(rows: Iterable[int], width: int) -> tuple[list[int], list[int]]:
    work = list(rows)
    pivots: list[int] = []
    row = 0
    for column in range(width):
        pivot = next(
            (index for index in range(row, width) if (work[index] >> column) & 1),
            None,
        )
        if pivot is None:
            continue
        work[row], work[pivot] = work[pivot], work[row]
        for index in range(width):
            if index != row and ((work[index] >> column) & 1):
                work[index] ^= work[row]
        pivots.append(column)
        row += 1
        if row == width:
            break
    return work, pivots


def _transpose(rows: Iterable[int], width: int) -> list[int]:
    rows = list(rows)
    return [
        sum(((rows[row] >> column) & 1) << row for row in range(width))
        for column in range(width)
    ]


def rank_complete(rows: Iterable[int], width: int) -> tuple[list[int], list[tuple[int, int]]]:
    """Apply the same deterministic minimum sparse rank repair as MATLAB."""

    result = list(rows)
    taps: list[tuple[int, int]] = []
    while True:
        _, row_pivots = _rref(result, width)
        if len(row_pivots) == width:
            return result, taps
        _, column_pivots = _rref(_transpose(result, width), width)
        raw = next(i for i in range(width) if i not in row_pivots)
        output = next(i for i in range(width) if i not in column_pivots)
        result[output] ^= 1 << raw
        taps.append((output, raw))


@functools.lru_cache(maxsize=None)
def _matrix_data(width: int) -> tuple[tuple[int, ...], tuple[int, ...], tuple[tuple[int, int], ...]]:
    """Cache the immutable paper/rank matrices inside each campaign worker."""

    paper = tuple(paper_rows(width))
    ranked, taps = rank_complete(paper, width)
    return paper, tuple(ranked), tuple(taps)


def apply_rows(rows: Iterable[int], state: int) -> int:
    output = 0
    for bit, row in enumerate(rows):
        output |= ((row & state).bit_count() & 1) << bit
    return output


def central_bits(width: int) -> tuple[int, int, int]:
    longest_position = list(paper_window(width)).index(width - 1)
    longest_bit = width - longest_position - 1
    low = max(0, min(width - 3, longest_bit - 1))
    return low + 2, low + 1, low


def odd_blocks(width: int) -> tuple[int, ...]:
    if width % 2:
        return (width,)
    if (width // 2) % 2:
        return width // 2, width // 2
    return width // 2 - 1, width // 2 + 1


def _triangular_layer(value: int, width: int, pairs: int, ascending: bool) -> int:
    full_mask = (1 << width) - 1
    toggles = 0
    for pair in range(pairs):
        a = 2 * pair + 1
        b = a + 1
        if ascending:
            toggles ^= (value >> a) & (value >> b)
        else:
            toggles ^= (value << a) & (value << b)
    if ascending:
        active = (1 << (width - 2 * pairs)) - 1
    else:
        active = full_mask ^ ((1 << (2 * pairs)) - 1)
    return (value ^ (toggles & active)) & full_mask


def triangular_map(value: int, width: int, pairs: int) -> int:
    return _triangular_layer(
        _triangular_layer(value, width, pairs, True), width, pairs, False
    )


def filter_map(value: int, width: int) -> int:
    return _triangular_layer(value, width, 2, True)


def _f5_layer(value: int, width: int, ascending: bool) -> int:
    full_mask = (1 << width) - 1
    toggles = 0
    for anf_mask in F5_ANF_MASKS:
        term = full_mask
        for control in range(5):
            if anf_mask & (1 << control):
                distance = control + 1
                term &= value >> distance if ascending else value << distance
        toggles ^= term
    active = ((1 << (width - 5)) - 1) if ascending else (full_mask ^ 0x1F)
    return (value ^ (toggles & active)) & full_mask


def nonlinear_counter_map(value: int, width: int) -> int:
    return _f5_layer(_f5_layer(value, width, True), width, False)


class XorMapModel:
    """Mutable clock-level model of one loaded hardware instance."""

    def __init__(self, setup: XorMapSetup, seed: int):
        self.setup = setup
        self.mask = (1 << setup.width) - 1
        if seed < 0 or seed > self.mask:
            raise ValueError(f"seed does not fit in {setup.width} bits")
        self.state = seed
        self.paper_matrix, self.ranked_matrix, self.repair_taps = _matrix_data(
            setup.width
        )
        self.primitive_matrix = self.ranked_matrix
        if setup.mode == "filter":
            primitive = list(self.ranked_matrix)
            for output, raw in PRIMITIVE_TAPS[setup.width]:
                primitive[output] ^= 1 << raw
            self.primitive_matrix = tuple(primitive)
        self.counter = 1
        self.cycles = 0

    def _state_map(self, state: int) -> int:
        mode = self.setup.mode
        rows = self.paper_matrix if mode == "baseline" else self.ranked_matrix
        linear = apply_rows(rows, state)
        if mode in ("baseline", "ranked_linear"):
            return linear
        if mode == "shear":
            high, middle, low = central_bits(self.setup.width)
            return linear ^ ((((linear >> high) & 1) & ((linear >> low) & 1)) << middle)
        if mode == "chi3":
            bits = central_bits(self.setup.width)
            output = linear
            for position, target in enumerate(bits):
                control1 = bits[(position + 1) % 3]
                control2 = bits[(position + 2) % 3]
                toggle = (1 ^ ((linear >> control1) & 1)) & ((linear >> control2) & 1)
                output ^= toggle << target
            return output
        if mode == "chi":
            output = linear
            block_top = self.setup.width - 1
            for block in odd_blocks(self.setup.width):
                indices = tuple(range(block_top, block_top - block, -1))
                for position, target in enumerate(indices):
                    control1 = indices[(position + 1) % block]
                    control2 = indices[(position + 2) % block]
                    toggle = (1 ^ ((linear >> control1) & 1)) & ((linear >> control2) & 1)
                    output ^= toggle << target
                block_top -= block
            return output
        if mode == "nl_antidiag":
            return triangular_map(linear, self.setup.width, 1)
        if mode == "nlmap":
            return triangular_map(linear, self.setup.width, 2)
        if mode == "nlctr":
            return nonlinear_counter_map(linear, self.setup.width) ^ self.counter
        if mode == "filter":
            return apply_rows(self.primitive_matrix, state)
        raise AssertionError(mode)

    def visible_loaded_word(self) -> int:
        """Port value after load for state-output modes.

        The filter load-cycle value depends on the state before load because
        its output register samples the old combinational filter.  It is
        deliberately undefined here; statistical streams start on ``en``.
        """

        if self.setup.mode == "filter":
            raise ValueError("filter load-cycle output depends on pre-load state")
        return self.state

    def clock(self) -> int:
        previous = self.state
        self.state = self._state_map(previous) & self.mask
        if self.setup.mode == "nlctr":
            feedback = 0
            for tap in COUNTER_TAPS[self.setup.counter_width]:
                feedback ^= (self.counter >> (tap - 1)) & 1
            self.counter = (
                ((self.counter << 1) & ((1 << self.setup.counter_width) - 1))
                | feedback
            )
        self.cycles += 1
        if self.setup.mode == "filter":
            return filter_map(previous, self.setup.width)
        return self.state

    def burn(self, cycles: int) -> None:
        if cycles < 0:
            raise ValueError("burn-in cycles cannot be negative")
        for _ in range(cycles):
            self.clock()
