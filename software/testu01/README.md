# TestU01 evaluation for XORmap generators

This directory connects the bit-exact XORmap clock-level models to the
official TestU01 1.2.3 batteries. Each `(configuration, seed, battery)` is an
isolated native process, so a campaign can use the desktop's 24 logical cores
while retaining the raw TestU01 report, exact generator configuration, and
machine-readable metadata for every job.

This is a statistical screening workflow. TestU01 cannot prove randomness,
security, unpredictability, entropy, or suitability as a cryptographic random
bit generator. A clean battery is not a certification, and this project does
not define a single global “TestU01 pass.”

The completed local screening campaign and its findings are documented in
[`../../TESTU01_EVALUATION.md`](../../TESTU01_EVALUATION.md).

## What is implemented

The build uses the Université de Montréal simulation group's official 32-bit
TestU01 1.2.3 source, pinned to commit
`57e98bf33880daedc930739c81e39b89a8d24dba`. See [SOURCE.md](SOURCE.md) for
primary sources, licence, exact provenance, and the update procedure.

- `native/xormap_testu01` implements the same nine clock-level generators as
  the Python reference model and exposes a live `unif01_Gen` callback.
- `xormap_testu01/` validates and expands campaigns, launches native jobs,
  verifies resumable output, parses result markers, and writes aggregates.
- `campaigns/` contains fixed, reviewable experiment specifications.
- `../xormap_streams/` contains the generator specifications and the Python
  reference model used for expansion and native/Python equivalence tests.

The native callback emits the next 32 consecutive selected stream bits, with
the first selected bit in bit 31 of the callback word. It loads the seed,
discards the requested burn-in transitions, clocks once, and then begins
emission. Bus/slice order and lane selection come from the generator sweep.

The standard campaigns generate data online. They do not use an intermediate
`.bin` file, an HDL simulator, or a physical FPGA capture. This avoids storing
the enormous streams needed by Crush and BigCrush, but it also limits the
claim: these results evaluate the software/native realization of the RTL
algorithm and declared serialization, not placement, routing, I/O capture,
clock-domain behaviour, or physical-device effects. The present command-line
adapter does not ingest capture files. A future FPGA-capture experiment must
use a separate file-source harness (the upstream `bbattery_*File` APIs are the
relevant TestU01 interface) and must be reported as a distinct campaign.

## Build and verification

Build the pinned library and adapter with all 24 logical CPUs:

```bash
TESTU01_BUILD_WORKERS=24 software/testu01/build.sh
software/run_tests.sh
```

`software/run_tests.sh` automatically runs the native/Python dump-equivalence
tests when the normal built adapter exists. To test another compatible binary,
pin it explicitly:

```bash
XORMAP_TESTU01_BINARY="$PWD/software/testu01/native/xormap_testu01" \
  software/run_tests.sh
```

The equivalence suite covers every configuration in the 77-configuration
hardware matrix for 257 callback words, plus multiple-cycle MSB/LSB, lane,
slice, and burn-in cases. This is a model-to-model check; an HDL or FPGA claim
still requires comparison against HDL simulation and representative device
captures.

Plan before starting a campaign:

```bash
software/run_testu01_campaign.sh plan \
  software/testu01/campaigns/smoke.json

software/run_testu01_campaign.sh run \
  software/testu01/campaigns/smoke.json \
  --output-root results/testu01 --workers 24
```

`plan` validates the campaign and referenced generator sweep and prints the
exact expansion without running TestU01. `--workers 0` selects all logical
CPUs; `--workers 24` records the intended concurrency. Each TestU01 process is
single-threaded, so process-level parallelism is useful. Reduce concurrency
for concurrent BigCrush jobs if memory pressure or interactive responsiveness
becomes unacceptable.

### Resume and `--force`

Campaign output is resumable, but only when the archived plan fingerprint,
campaign/generator hashes, and native-driver hash still match. For a completed
leaf, the runner also verifies the saved configuration/stdout/stderr hashes,
reparses stdout, and binds its BEGIN/END metadata to the planned job. Matching
completed jobs are skipped; they are not silently recomputed.

A partial, stale, altered, or incompatible leaf is refused instead of being
mixed with a new run. Use `--force` to start cleanly. It atomically moves the
prior plan, manifests, tables, job leaves, and raw logs into:

```text
results/testu01/<campaign>/archive/<UTC-id>/
```

and then starts a fresh run; it does not delete the earlier material. One
exclusive campaign lock prevents two writers from corrupting the same output.
An active lock is always refused; a stale same-host lock requires `--force`.

Results for the active run are organized as:

```text
results/testu01/<campaign>/<configuration>/<seed-id>/<battery>/
```

Every leaf contains `generator.conf`, `stdout.log`, `stderr.log`, and
`summary.json`. The campaign root contains the expanded plan, run manifest,
job table, p-value/statistic table, and aggregate summary. Run the top-level
command and each subcommand with `--help` before a long campaign; those option
descriptions are authoritative.

## Predeclared campaign catalogue

These campaigns cover the hardware matrix, deterministic derived seeds,
deliberate corner states, bus/lane order, burn-in, and TestU01 bit windows.
They are organized coverage, not every conceivable seed, slice, decimation,
or hardware interface.

| Campaign | Configurations | Seeds | Batteries | Jobs | Intended use |
| --- | ---: | ---: | --- | ---: | --- |
| `smoke.json` | 9 | 1 | SmallCrush + three bit batteries | 36 | End-to-end integration; bit batteries use `nb=2^20` |
| `hardware_matrix_smallcrush_cohort_01.json` | 77 | 1 | SmallCrush | 77 | Derived seed index 0 |
| `hardware_matrix_smallcrush_cohort_02.json` | 77 | 1 | SmallCrush | 77 | Distinct derived seed index 1 |
| `hardware_matrix_smallcrush_10_seed_screen.json` | 77 | 10 | SmallCrush | 770 | Predeclared indices 0–9 for seed sensitivity |
| `hardware_matrix_smallcrush_corner_seeds.json` | 77 | 8 | SmallCrush | 616 | Zero, one, all-ones, alternating, and one-hot state probes |
| `setup_sweep_alphabit.json` | 70 | 1 | Alphabit | 70 | K=64 MSB/LSB, lanes 0/31/63, burn-in 0/1000; `nb=2^20` |
| `lane_sweep_k64_alphabit.json` | 576 | 1 | Alphabit | 576 | Every K=64 output lane for all nine modes; `nb=2^20` |
| `bit_windows/*.json` | 77 each | 1 | Alphabit | 77 each | Six 32-bit callback windows; `nb=2^20` |
| `hardware_matrix_bit_batteries.json` | 77 | 2 | Rabbit + Alphabit + BlockAlphabit | 462 | Deeper bit-source screen; `nb=2^25` |
| `nlctr_low_width_blockalphabit_followup.json` | 6 | 8 | BlockAlphabit | 48 | Predeclared indices 2–9 for the K=64/K=96 follow-up; combine with matrix indices 0–1 |
| `hardware_matrix_crush.json` | 77 | 2 | Crush | 154 | Stronger general-purpose stage |
| `hardware_matrix_bigcrush.json` | 77 | 2 | BigCrush | 154 | Final, substantially more expensive stage |

The six bit-window files select `(r,s)` values `(0,1)`, `(31,1)`, `(0,8)`,
`(8,8)`, `(16,8)`, and `(24,8)`. For Alphabit, TestU01 discards the first `r`
most-significant bits of each assembled 32-bit callback word and tests the next
`s` bits. This tests callback-word positions; it is not automatically the same
as selecting a physical FPGA lane.

The lane sweep intentionally uses a modest Alphabit scale rather than
SmallCrush: a one-bit serialized lane needs 32 hardware clocks to construct
one TestU01 callback word. Its 576 jobs are still a meaningful compute load.

### A defensible staged sequence

1. Build, run unit/equivalence tests, and run `smoke.json`.
2. Run setup, lane, and bit-window screens to expose interface dependence.
3. Run either the two one-seed SmallCrush cohorts for a quick check, or the
   ten-seed SmallCrush screen for the fuller predeclared study. The ten-seed
   file includes indices 0 and 1, so running both choices duplicates work.
4. Run the explicit corner-seed campaign and describe it separately. In
   particular, an all-zero state is a deliberate state-edge probe and is not
   a random seed sample.
5. Run the `nb=2^25` bit-battery matrix. Only then schedule Crush and
   BigCrush for the candidates and held-out seed policy fixed in advance.

The two cohort seeds and the ten derived seeds are reproducible and distinct
at each width. They are **not** asserted to be statistically independent:
deterministic finite-state generators can put different seeds on overlapping
or otherwise related trajectories. Do not call cohort 2 an “independent
repeat.” Report the exact seed values and treat seed dependence as an observed
property of the tested state/stream setup.

Later-stage selection may save time, but document the selection rule before
looking at the later-stage results. Do not report only favourable seeds or
compare methods using different retained-seed rules.

Example staged commands:

```bash
software/run_testu01_campaign.sh run \
  software/testu01/campaigns/setup_sweep_alphabit.json \
  --output-root results/testu01 --workers 24

software/run_testu01_campaign.sh run \
  software/testu01/campaigns/hardware_matrix_smallcrush_10_seed_screen.json \
  --output-root results/testu01 --workers 24

for spec in software/testu01/campaigns/bit_windows/*.json; do
  software/run_testu01_campaign.sh run "$spec" \
    --output-root results/testu01 --workers 24
done
```

Crush and especially BigCrush are deliberately separate. Do not use them as
installation checks; plan them, confirm storage and job counts, and complete
the preliminary screens first.

## Bit-battery size semantics

The campaign field `bits` is passed as TestU01's `nb` argument. For Rabbit,
Alphabit, and each Alphabit invocation inside BlockAlphabit, `nb` is the
per-statistical-test ceiling used by the upstream battery. It is **not** a cap
on the total bits generated by the complete battery job.

All constituent tests consume successive data from the same live generator.
Consequently, `native_end.bits` and the aggregate `generated_bits` column—32
times the actual callback count—will normally be much larger than the campaign
`bits` value. BlockAlphabit applies the same `nb` separately at block sizes
`L=1,2,4,8,16,32` up to `min(32,s)`, so its total is larger again. Never label
a job as a “2^25-bit stream” merely because its campaign has `bits=2^25`.

The predeclared `2^20` and `2^25` values are practical local screening
scales, not official adequacy thresholds. Test power depends on the amount of
data, the test, and the defect being sought. Record both the requested `nb`
and actual generated callback-bit count in every report.

For provenance, the adapter expands the exact public
`bbattery_BlockAlphabit` outer loop locally. It creates the upstream bit-block
wrapper at each `L`, calls upstream `bbattery_Alphabit`, records the result
array before TestU01's globals are overwritten by the next `L`, and then
continues the same generator stream. No statistical test is reimplemented.

## Campaign schema

A TestU01 campaign refers to an existing XORmap generator-sweep specification.
Relative paths resolve from the campaign file, including files inside the
`campaigns/bit_windows/` subdirectory.

```json
{
  "schema": "xormap-testu01-campaign-v1",
  "name": "example",
  "generator_spec": "../../xormap_streams/campaigns/hardware_matrix.json",
  "batteries": [
    "smallcrush",
    {"name": "alphabit", "bits": 33554432, "r": 0, "s": 32}
  ],
  "seed_master": "experiment-v1",
  "seed_indices": [0, 1],
  "explicit_seeds": []
}
```

- `schema` must be `xormap-testu01-campaign-v1`.
- `generator_spec` supplies modes, widths, counter widths, serialization, and
  burn-in. Its own seeds and `sequence_bits` do not drive the online TestU01
  campaign.
- `seed_indices` must be non-negative. Together with `seed_master`, they use
  the repository's SHAKE256 `xormap-seed-v1` derivation to create reproducible
  nonzero K-bit values.
- `explicit_seeds` accepts `zero`, `one`, `all-ones`, `alternating-a`,
  `alternating-5`, `onehot:N`, and supported integer syntax.
- A battery is either `smallcrush`, `crush`, or `bigcrush`, or an object named
  `rabbit`, `alphabit`, or `blockalphabit`.
- Bit-battery objects require a positive integer `bits`. Alphabit variants
  accept `r` and `s`, defaulting to 0 and 32, with `0 <= r <= 31`,
  `1 <= s <= 32`, and `r+s <= 32`.

The full hardware matrix is 77 configurations: eight non-counter modes at
seven widths, plus three NLCTR counter widths at each of those seven widths.
The plan command, rather than a hand calculation, is the final authority on
an expanded campaign's job count.

## Reading the results correctly

TestU01's ordinary battery descriptions distinguish test invocations from
reported p-value/statistic entries. For orientation, the upstream 1.2.3 guide
describes SmallCrush as 10 tests reporting 15 statistics, Crush as 96 tests
reporting 144 statistics, and BigCrush as 106 tests reporting 160 statistics.
Some statistics and p-values are dependent.

The adapter's compatibility markers and JSON may retain field names such as
`tests`, `test_count`, and `test_index`; in this integration those enumerate
emitted p-value/statistic result records, not necessarily distinct TestU01
test invocations. Prefer the explicit `statistic_count`,
`statistic_result_count`, and `statistic_index` aliases where present.

The familiar interval around `[0.001, 0.999]` is a diagnostic display rule,
not a campaign-wide accept/reject threshold. Preserve the exact text for
`eps`, `1 - eps`, and other extreme representations, and inspect the raw log.

For every report:

- show every suspect/extreme statistic with its name and exact p-value text;
- look for recurrence across predeclared seeds, widths, serializations, and
  stronger batteries;
- distinguish isolated borderline values from repeatable extreme values;
- report configurations, seed values, battery arguments, requested `nb`,
  actual generated bits, revisions, and all selection rules;
- retain raw output even if a parser does not recognize a future format.

Do not turn “zero suspect p-values” into a global pass certificate. Multiple
testing and dependence make simple failure counts misleading, while
repeatable extreme p-values are evidence against the tested generator and
interface under the null hypothesis. TestU01 also does not measure period,
linear predictability, state recovery, entropy, or implementation security.

## Results, Git, and Git LFS

`results/testu01/` is ignored working output. Do not blindly add an active or
partial campaign to Git, and do not expose a directory to two runners. After a
campaign is complete, verify its manifest, missing/failed counts, raw logs,
source/driver hashes, and aggregate tables before archiving it.

For a durable repository snapshot, preserve the entire verified campaign
directory—including JSON, CSV, generator configurations, stdout, and stderr—
in a uniquely named `.tar.zst` archive under `results/archives/`, and record a
SHA-256 digest alongside it. The repository's `.gitattributes` routes
`results/archives/*.tar.zst` through Git LFS. Commit the small digest and
provenance documentation normally and confirm `git lfs ls-files` before
pushing. Never overwrite an archive made with another TestU01 revision,
campaign specification, or native-driver hash.
