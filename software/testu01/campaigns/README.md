# Predeclared TestU01 campaigns

These JSON files are fixed inputs to `software/run_testu01_campaign.sh`. Run
`plan` on a file before execution; changing a file, its referenced generator
sweep, or the native adapter changes the reproducibility identity of the run.

The root files are organized by purpose:

- `smoke.json`: end-to-end integration at a short bit-battery scale.
- `hardware_matrix_smallcrush_*.json`: one-seed, ten-seed, and explicit
  corner-state SmallCrush screens of all 77 hardware configurations.
- `setup_sweep_alphabit.json`: MSB/LSB, selected lanes, and burn-in choices.
- `lane_sweep_k64_alphabit.json`: all 64 serialized lanes of all nine K=64
  methods.
- `hardware_matrix_bit_batteries.json`: staged Rabbit, Alphabit, and
  BlockAlphabit screening at `nb=2^25`.
- `baseline_rabbit_alphabit_20_seeds.json`: baseline-only Rabbit and Alphabit
  evaluation at all seven widths, using reproducible seed indices 0–19 and
  `nb=2^25` (280 jobs).
- `baseline_rabbit_alphabit_100_seeds.json`: expanded baseline-only Rabbit and
  Alphabit evaluation at all seven widths, using reproducible seed indices
  0–99 and `nb=2^25` (1,400 jobs).
- `nlctr_low_width_blockalphabit_followup.json`: predeclared seed indices 2–9
  for the six K=64/K=96 NLCTR configurations, used to check whether the
  low-width BlockAlphabit diagnostics seen in the first two seeds recur.
- `hardware_matrix_crush.json` and `hardware_matrix_bigcrush.json`: expensive
  later-stage general batteries.
- `bit_windows/`: six separate Alphabit views of the assembled callback word.

The referenced generator JSON under `software/xormap_streams/campaigns/`
defines modes, widths, serialization, and burn-in. Its bit-count and seed
fields are intentionally ignored by this online TestU01 runner; the TestU01
campaign supplies its own battery scale and seeds.

Campaign seed values are deterministic and predeclared, but distinct seed
values must not be described as statistically independent. The corner-state
campaign is an adversarial state probe, not a random sample. The `bits` field
is TestU01's per-test `nb` ceiling, not the total callback bits consumed by a
battery. See [the integration guide](../README.md) for exact job counts,
staging, result interpretation, resume rules, and archive policy.
