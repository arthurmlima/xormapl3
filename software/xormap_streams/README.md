# Bit-exact XORmap stream generator

`xormap_streams` is a dependency-free Python implementation of the nine RTL
modes under `Matlab/proposal_generators/`. See
`../../SOFTWARE_BITSTREAM_NIST.md` for the timing contract, sweep design,
campaign sizes, verification evidence, and the full statistical workflow.

## CLI

Use the source tree through `PYTHONPATH`:

```bash
export PYTHONPATH=software/xormap_streams
python3 -m xormap_streams --help
```

The commands are:

- `generate`: one packed or ASCII stream plus adjacent JSON metadata;
- `plan`: expand a JSON campaign and calculate configurations, streams,
  hardware cycles, and exact storage before writing anything;
- `campaign`: generate all streams in parallel and make an ordered bundle,
  per-configuration manifest, and top-level campaign manifest.

`--workers 0` means every logical CPU. `campaign` refuses to overwrite an
existing campaign unless `--force` is explicit. `--discard-individual` removes
the per-seed files after their verified ordered bundle is complete; offsets,
lengths, seeds, and SHA-256 hashes remain in the manifest.

## Campaign schema

```json
{
  "name": "example",
  "sequence_bits": 1000000,
  "modes": ["chi3", "filter", "nlctr"],
  "widths": [64, 128],
  "nlctr_counter_widths": [16, 32, 64],
  "serializations": [
    {"word_order": "both", "selection": "all"},
    {"word_order": "msb", "selection": "lanes:all"},
    {"word_order": "msb", "selection": "slice:31:0"}
  ],
  "burn_in_cycles": [0, 1000],
  "seeds": {
    "master": "experiment-v1",
    "explicit": ["one", "all-ones", "onehot:7", "0x1234"],
    "onehot_all": false,
    "exhaustive": false,
    "exhaustive_max_width": 20,
    "random_start_index": 0,
    "random_count": 100
  }
}
```

For NIST binary input, campaigns require `sequence_bits` divisible by 32.
Single streams can have arbitrary positive length; the unused low bits of the
last byte are zero and their count is recorded.

