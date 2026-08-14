# TestU01 evaluation of the XORmap proposals

## Conclusion

On the statistical evidence collected here, **`nlctr` is the strongest
proposal family**. It produced only 7 suspect and no extreme p-values in
3,150 SmallCrush statistics across 21 configurations and 10 derived seeds.
It also produced no extreme p-values in the full-bus Rabbit, Alphabit, and
BlockAlphabit screens.

The most defensible concrete FPGA candidate is **`nlctr`, K=128, with the
64-bit counter**:

- all 10 derived-seed SmallCrush jobs were free of flagged statistics;
- all 8 deliberate corner-state SmallCrush jobs, including visible state
  zero, were free of flagged statistics;
- its six full-bus bit-battery jobs across two seeds produced two suspect
  values and no extreme values among 316 statistics;
- the existing routed design has 531 LUTs, 192 FFs, no BRAM/DSP, a 9.529 ns
  data path, and an estimated 104.943 MHz / 13.433 Gb/s rate.

This recommendation is a screening result, not a randomness or cryptographic
certification. Crush and BigCrush are implemented and predeclared but were not
run in this campaign. The tested source was the bit-exact native software
model of the hardware algorithm, not an HDL-simulator trace or a physical FPGA
capture.

## Exact scope

The integration uses official 32-bit TestU01 1.2.3, pinned to upstream commit
`57e98bf33880daedc930739c81e39b89a8d24dba`. Every
`(configuration, seed, battery)` ran as an isolated process. The scheduler
was configured with 24 worker processes on the local Intel Core i9-10920X
system (12 physical cores, 24 SMT threads, 62 GiB RAM).

The native state transitions are bit-parallel. On identical K=256 SmallCrush
inputs, the optimized adapter reduced `chi` runtime from 65.287 to 9.927
seconds (6.58x) and `nlctr` from 111.169 to 8.426 seconds (13.19x), while
preserving every p-value, callback/clock count, and stream checksum. TestU01
batteries remain single-process; concurrency is across complete jobs.

The retained campaign set contains:

- 3,004 completed jobs and zero failed or missing jobs;
- 68,854 reported p-value/statistic records;
- 345,648,825,304 32-bit callbacks, or 11,060,762,409,728 generated source
  bits (about 1.26 TiB if they had been stored);
- all 77 full-bus configurations: eight non-counter modes at seven widths,
  plus `nlctr` with 16-, 32-, and 64-bit counters at seven widths;
- 10 reproducible derived seeds and 8 explicit corner states;
- a separate K=64 setup sweep for full-bus MSB/LSB order and burn-in, every
  K=64 lane, and six TestU01 callback-bit windows over the full matrix;
- SmallCrush, Rabbit, Alphabit, and BlockAlphabit screens.

The 12 retained campaigns report about 1,315.8 seconds (21 minutes 56 seconds)
of cumulative campaign wall-clock time with 24 worker processes. This excludes
the build, equivalence tests, and superseded preliminary cohorts.

## How the labels are used

The tables use three diagnostic bands:

- **ordinary:** `0.001 <= p <= 0.999`;
- **suspect:** outside that interval, excluding the extreme band;
- **extreme:** `p <= 1e-10` or `p >= 1 - 1e-10`.

These are report labels, not a global pass/fail rule. Test statistics are not
all independent, isolated tail values occur under the null hypothesis, and
selection by the smallest flag count is exploratory. Recurrent named
statistics across predeclared seeds and interfaces carry more weight than one
borderline value.

## Completed campaign totals

| Campaign | Jobs | Statistics | Ordinary | Suspect | Extreme | Wall time (s) |
|---|---:|---:|---:|---:|---:|---:|
| 10-seed full-matrix SmallCrush | 770 | 11,550 | 10,104 | 424 | 1,022 | 558.32 |
| 8 corner states, SmallCrush | 616 | 9,240 | 7,276 | 319 | 1,645 | 430.10 |
| K=64 setup/burn Alphabit | 70 | 1,190 | 1,186 | 4 | 0 | 2.15 |
| K=64 all-lane Alphabit | 576 | 9,792 | 9,779 | 13 | 0 | 25.58 |
| full-matrix Rabbit/Alphabit/BlockAlphabit | 462 | 24,332 | 23,432 | 442 | 458 | 235.88 |
| bit window `r=0,s=1` | 77 | 1,309 | 1,219 | 17 | 73 | 19.01 |
| bit window `r=31,s=1` | 77 | 1,309 | 1,266 | 8 | 35 | 19.71 |
| bit window `r=0,s=8` | 77 | 1,309 | 1,307 | 2 | 0 | 0.59 |
| bit window `r=8,s=8` | 77 | 1,309 | 1,306 | 3 | 0 | 0.61 |
| bit window `r=16,s=8` | 77 | 1,309 | 1,306 | 2 | 1 | 0.63 |
| bit window `r=24,s=8` | 77 | 1,309 | 1,308 | 1 | 0 | 0.60 |
| NLCTR low-width BlockAlphabit follow-up | 48 | 4,896 | 4,867 | 29 | 0 | 22.60 |
| **Total** | **3,004** | **68,854** | **64,356** | **1,264** | **3,234** | **1,315.80** |

The large total of extreme values is concentrated in known weak proposals,
single-bit views, and deliberate zero-state probes. It must not be interpreted
as 3,234 independent failures.

For completeness, the following is the descriptive aggregate over every
retained campaign. Job counts and interfaces are not identical between rows,
so this is not a controlled head-to-head hypothesis test.

| Method | Jobs | Statistics | Ordinary | Suspect | Extreme |
|---|---:|---:|---:|---:|---:|
| baseline | 274 | 5,904 | 5,320 | 134 | 450 |
| ranked_linear | 274 | 5,904 | 5,478 | 112 | 314 |
| shear | 274 | 5,904 | 5,411 | 112 | 381 |
| chi3 | 284 | 6,074 | 5,560 | 127 | 387 |
| chi | 274 | 5,904 | 4,874 | 183 | 847 |
| nl_antidiag | 284 | 6,074 | 5,227 | 345 | 502 |
| nlmap | 284 | 6,074 | 5,790 | 80 | 204 |
| filter | 284 | 6,074 | 5,841 | 84 | 149 |
| **nlctr, counter=16** | **236** | **6,618** | **6,575** | **43** | **0** |
| **nlctr, counter=32** | **236** | **6,618** | **6,594** | **24** | **0** |
| **nlctr, counter=64** | **300** | **7,706** | **7,686** | **20** | **0** |

## Ten-seed SmallCrush comparison

“Flag-free job” means that none of that job's 15 reported statistics fell in
the suspect or extreme bands. “Configurations flag-free for all 10” is a
study-defined stability summary, not an official TestU01 decision rule.

| Method | Jobs | Flag-free jobs | Suspect values | Extreme values | Configurations flag-free for all 10 seeds |
|---|---:|---:|---:|---:|---:|
| baseline | 70 | 20 | 56 | 118 | 1 / 7 |
| chi | 70 | 0 | 35 | 338 | 0 / 7 |
| chi3 | 70 | 26 | 45 | 122 | 2 / 7 |
| filter | 70 | 51 | 18 | 13 | 2 / 7 |
| nl_antidiag | 70 | 0 | 144 | 171 | 0 / 7 |
| **nlctr** | **210** | **203** | **7** | **0** | **16 / 21** |
| nlmap | 70 | 27 | 30 | 35 | 1 / 7 |
| ranked_linear | 70 | 26 | 46 | 102 | 2 / 7 |
| shear | 70 | 20 | 43 | 123 | 0 / 7 |

The 16 NLCTR configurations with no flagged SmallCrush statistic in any of
the 10 seeds were:

- K=64 with 32- or 64-bit counter;
- K=128 and K=160 with every tested counter width;
- K=192 with 32- or 64-bit counter;
- K=224 and K=256 with every tested counter width.

For orientation only, a two-tail flag probability of 0.002 would predict 6.3
flagged values among NLCTR's 3,150 statistics; 7 were observed. Treating each
job's 15 statistics as independent would predict about 203.8 flag-free jobs;
203 were observed. Both observations are consistent with this crude reference,
although the independence assumption is not literally true for TestU01
statistics.

## Hardware-oriented bit batteries

The later baseline-only replication over 100 seeds per K is documented in
`BASELINE_RABBIT_ALPHABIT_100_SEEDS.md`; it supersedes both the two-seed and
20-seed baseline counts for Rabbit and Alphabit while reproducing seed indices
0–19 exactly.

The full-matrix bit campaign used two derived seeds per configuration and
`nb=2^25` per TestU01 test invocation. The complete battery consumes more than
`nb` because successive constituent tests continue from one unbroken live
stream.

| Battery | Jobs | Flag-free jobs | Suspect values | Extreme values |
|---|---:|---:|---:|---:|
| Alphabit | 154 | 129 | 34 | 6 |
| BlockAlphabit | 154 | 52 | 348 | 361 |
| Rabbit | 154 | 83 | 60 | 91 |

| Method | Jobs | Flag-free jobs | Suspect values | Extreme values |
|---|---:|---:|---:|---:|
| baseline | 42 | 21 | 43 | 53 |
| chi | 42 | 14 | 102 | 165 |
| chi3 | 42 | 19 | 37 | 53 |
| filter | 42 | 22 | 50 | 13 |
| nl_antidiag | 42 | 15 | 100 | 68 |
| **nlctr** | **126** | **101** | **33** | **0** |
| nlmap | 42 | 26 | 21 | 18 |
| ranked_linear | 42 | 22 | 26 | 38 |
| shear | 42 | 24 | 30 | 50 |

NLCTR remained the only method family with no extreme bit-battery p-value.
Its 33 suspect values among 6,636 statistics were above the simple two-tail
reference expectation of 13.27, which motivated a predeclared follow-up rather
than dismissing the flags as chance.

Across every retained campaign, increasing counter width reduced NLCTR's
descriptive flag count from 43/6,618 statistics at 16 bits, to 24/6,618 at 32
bits, and 20/7,706 at 64 bits, with no extreme value in any group. The unequal
job totals arise because the setup and lane campaigns use the repository's
64-bit-counter hardware setup.

### NLCTR low-width follow-up

The follow-up added derived seed indices 2–9 to the original indices 0–1 for
K=64 and K=96 with each counter width. Across the resulting 6 configurations,
10 seeds, and 6,120 BlockAlphabit statistics, there were 44 suspect values and
no extreme values.

The recurring signal was `MultinomialBitsOver, L=8` when BlockAlphabit
regrouped the stream into 2- or 4-bit blocks:

| Configuration / statistic view | Seeds flagged out of 10 |
|---|---:|
| K=64, counter=16, 2-bit blocks | 7 |
| K=64, counter=16, 4-bit blocks | 6 |
| K=96, counter=16, 2-bit blocks | 7 |
| K=64, counter=32, 4-bit blocks | 4 |
| K=96, counter=32, 2-bit blocks | 3 |

Some p-values reached approximately `4.9e-9`: well inside the suspect band,
but outside this study's `1e-10` extreme band. The 64-bit counter mostly showed
isolated flags. Therefore K=64/K=96 with a 16-bit counter should not be
selected, and the corresponding 32-bit-counter variants need more work.

## Interface and seed findings

- The K=64 setup sweep produced four suspect values in 1,190 statistics, all
  at burn-in zero; every burn-in-1000 job was flag-free. With one seed this is
  a prompt for replication, not proof that burn-in fixes a defect.
- The complete K=64 lane sweep produced 13 suspect and no extreme values in
  9,792 statistics. At this modest `nb=2^20` scale there was no broad
  lane-specific failure signal.
- The one-bit callback windows exposed 108 extreme values, concentrated in
  `chi`, `chi3`, `filter`, `nl_antidiag`, `nlmap`, and `shear`. The four
  eight-bit windows produced only eight suspect and one extreme value across
  5,236 statistics. Full-bus results therefore cannot be assumed to describe
  every bit slice.
- For every non-NLCTR mode, the explicit all-zero state produced 15/15 extreme
  SmallCrush statistics at every width: 840 extreme values in total. The 21
  NLCTR zero-visible-state jobs were flag-free because its nonzero private
  counter drives the combined state away from zero. Non-NLCTR hardware or APIs
  should reject/remap an all-zero state, or document it as an invalid state.

## What was and was not tested

The native adapter clocks the same mathematical state transition as the
software bitstream generator and passes continuous 32-bit words directly to a
TestU01 `unif01_Gen`. The first selected stream bit is callback bit 31, matching
the repository's packed-MSB-first convention. A battery is never split across
workers; only independent configuration/seed/battery processes run in
parallel.

The adapter and Python model agree bit-for-bit for all 77 configurations over
257 callback words, plus MSB/LSB, lane, slice, and burn-in cases. Sanitizer
checks found no C memory or undefined-behaviour fault. This gives high
confidence in the model integration, but it does **not** prove that placed RTL,
FPGA I/O, clock-domain logic, or a board capture has the same stream. A future
hardware claim must compare captured RTL/FPGA data against the model and feed
the capture to TestU01's file-source batteries as a separately labelled study.

SmallCrush is complete for the stated seed and interface sweeps. Crush and
BigCrush entry points, campaign files, process isolation, logging, resume, and
aggregation are implemented, but no result from either stronger battery is
claimed here. They require roughly `2^35` and `2^38` 32-bit outputs
respectively and should be scheduled first for a predeclared shortlist and
held-out seeds, not launched casually over all 154 planned jobs.

## Reproduction and provenance

Build the pinned TestU01 library and native adapter, then validate it:

```bash
TESTU01_BUILD_WORKERS=24 software/testu01/build.sh
software/run_tests.sh
```

Plan or run a campaign with 24 processes:

```bash
software/run_testu01_campaign.sh plan \
  software/testu01/campaigns/hardware_matrix_smallcrush_10_seed_screen.json

software/run_testu01_campaign.sh run \
  software/testu01/campaigns/hardware_matrix_smallcrush_10_seed_screen.json \
  --output-root results/testu01 --workers 24
```

Relevant material:

- implementation and methodology: `software/testu01/README.md`;
- official-source provenance: `software/testu01/SOURCE.md`;
- reviewable campaign catalogue: `software/testu01/campaigns/`;
- native driver: `software/testu01/native/xormap_testu01.c`;
- Python runner and aggregator: `software/testu01/xormap_testu01/`;
- FPGA resource context: `NONLINEAR_COUNTER_FPGA.md` and
  `PROPOSAL_COMPARISON.md`.

All retained raw logs, configurations, manifests, exact seeds, p-value tables,
and summaries are in:

```text
results/archives/testu01-screening-2026-08-14.tar.zst
SHA-256 26023a39078e0a6c30fa9ac1b659d6934b9134afe68cc26a2b4e883c749e2d20
```

The archive has 19,133 entries, is 7,305,703 bytes compressed, and is covered
by the repository's Git LFS rule for `results/archives/*.tar.zst`.

Native-driver provenance for every retained campaign:

```text
adapter format: xormap-testu01-native-v1
driver SHA-256: 74072416e38408aed8dcadac8ea8ee95a970634471f44179b30cdd3ca98a6c62
TestU01:        1.2.3
upstream pin:   57e98bf33880daedc930739c81e39b89a8d24dba
compiler:       GCC 11.4.0
orchestrator:   xormap-testu01-orchestrator-v2
parser:         2
```

The two older `hardware-matrix-smallcrush-cohort-01/02` working directories
are intentionally excluded: they used a pre-hardening driver and are fully
superseded by seed indices 0 and 1 inside the retained ten-seed campaign.

## Official references

- TestU01 official repository and current-version notice:
  <https://github.com/umontreal-simul/TestU01-2009>
- TestU01 official compact guide:
  <https://www.iro.umontreal.ca/~simul/testu01/guideshorttestu01.pdf>
- Official installation instructions:
  <https://www.iro.umontreal.ca/~simul/testu01/install.html>
- L'Ecuyer and Simard, *TestU01: A C Library for Empirical Testing of Random
  Number Generators*:
  <https://www.iro.umontreal.ca/~lecuyer/myftp/papers/testu01.pdf>
