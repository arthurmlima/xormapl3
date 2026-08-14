# Complete XORmap NIST SP 800-22 evaluation

## Result in one sentence

The production campaign **completed successfully**: 77 hardware
configurations, 7,700 independently seeded 1,000,000-bit sequences, all 15
NIST STS tests, and all 14,476 second-level report rows were executed and
parsed. Full `chi` is the only method with a clear recurring statistical
problem; `nlmap` has the cleanest observed NIST result, while `chi3` remains
the better FPGA area/speed compromise.

## What was actually run

This is distinct from the earlier integration run. The production experiment
used:

- all nine accepted constructions: `baseline`, `ranked_linear`, `shear`,
  `chi3`, `chi`, `nl_antidiag`, `nlmap`, `filter`, and `nlctr`;
- K = 64, 96, 128, 160, 192, 224, and 256;
- all supported `nlctr` counter widths 16, 32, and 64 where applicable;
- 100 reproducible SHAKE256-derived nonzero seeds per configuration;
- 1,000,000 output bits per seed, full output bus serialized MSB first;
- no burn-in and the first post-`en` hardware word as the first output;
- the corrected official NIST STS 2.1.2 implementation, all 15 tests, alpha
  0.01, and its defaults M=128, m(non-overlap)=9, m(overlap)=9,
  m(approximate entropy)=10, m(serial)=16, M(linear complexity)=500.

The result covers the complete synthesized method/width matrix and counter
parameter variants under one controlled extraction convention. LSB-first,
per-lane, slice, and burn-in campaigns are defined separately because mixing
those streams into this population would confound generator construction with
output extraction. Exhausting every seed is not physically possible at these
widths.

NIST describes SP 800-22 testing as a first statistical step, not a substitute
for cryptanalysis. NIST also decided in 2022 to revise the publication. The
software and correction provenance are documented locally under
`software/nist_sts/SOURCE.md`; the official publication and project pages are:

- https://csrc.nist.gov/pubs/sp/800/22/r1/upd1/final
- https://csrc.nist.gov/Projects/Random-Bit-Generation/Documentation-and-Software
- https://csrc.nist.gov/news/2022/decision-to-revise-nist-sp-800-22-rev-1a

## Did it break?

No. Every expected artifact exists:

- 77/77 configuration summaries;
- 77/77 copied official final reports plus their isolated runtime originals;
- 188 evaluable rows per configuration;
- zero unevaluated rows and zero aborted configurations;
- exact input size and campaign-manifest validation before each run.

The earlier 10-sequence integration had 26 unevaluated excursion rows because
only eight sequences qualified for those data-dependent tests. That was not a
crash. With 100 sequences in this production run, every excursion row had 53
to 74 eligible sequences and produced second-level statistics.

## Multicore execution and cost

The host is an Intel Core i9-10920X with 12 physical cores, two threads per
core, and 24 logical CPUs.

| Phase | Work | Wall time | CPU time | Effective average cores |
|---|---:|---:|---:|---:|
| bitstream generation | 7,700 streams / 7.7 Gbit | 227.1 s | 5,203.8 s | 22.9 |
| all NIST tests | 77 configurations | 2,433.4 s | 48,522.3 s | 19.9 |
| combined | generation + NIST | 44.3 min | 14.92 CPU-hours | 20.2 |

Generation used 24 worker processes. The NIST reference program is
single-threaded, so the runner executed up to 24 independent configurations in
parallel. The final five-job tail necessarily used only five cores. Input
bundles occupy 925 MiB on disk and complete NIST runtime/report artifacts 239
MiB.

## How a row is judged

Each test sequence first receives a test p-value at alpha 0.01. Each report
row then needs both:

1. p-value histogram uniformity >= 0.0001; and
2. an unstarred proportion of passing sequences, using the reference suite's
   three-standard-deviation interval.

For a normal 100-sequence row, 96/100 or higher passes the proportion check;
95/100 or lower is starred. Excursion rows use their smaller eligible sample.
“Failed row” below is the union of those criteria. Uniformity and proportion
counts overlap, so they should not be added.

Across the full experiment:

| Metric | Result |
|---|---:|
| configurations | 77 |
| clean configurations (188/188 rows) | 30 |
| report rows | 14,476 |
| passing rows | 14,374 (99.295%) |
| failed rows | 102 (0.705%) |
| uniformity failures | 14 |
| proportion failures | 98 |
| failures of both criteria | 10 |
| eligible per-sequence test results | 1,371,653 |
| passing per-sequence test results | 1,356,985 (98.931%) |
| unevaluated rows | 0 |

Under ideal independent p-values, the reference thresholds imply about 48.5
row rejections for this exact eligible-sample distribution. The observed 102
is higher. This is context, not a global hypothesis test: the 148 template
rows, seeded streams, and several test families are dependent. The recurrence
of specific failures across widths is therefore more informative than the
global count alone.

## Results by method

`nlctr-16/32/64` are reported separately. The normal nine-method comparison
uses `nlctr-64`. “Expected” is the approximate ideal-null count described
above.

| Method | Clean configs | Failed rows / 1,316 | Uniformity failures | Proportion failures | Expected | Per-sequence pass |
|---|---:|---:|---:|---:|---:|---:|
| `nlmap` | 5/7 | **2** | 1 | 1 | 4.39 | 98.992% |
| `nlctr-32` | 5/7 | **2** | 0 | 2 | 4.45 | 98.964% |
| `ranked_linear` | 3/7 | 5 | 0 | 5 | 4.29 | 98.917% |
| `shear` | 3/7 | 6 | 0 | 6 | 4.37 | 98.935% |
| `baseline` | 4/7 | 7 | 0 | 7 | 4.54 | 98.919% |
| `nl_antidiag` | 2/7 | 7 | 0 | 7 | 4.43 | 98.950% |
| `chi3` | 2/7 | 8 | 1 | 7 | 4.36 | 98.966% |
| `nlctr-64` | 3/7 | 8 | 0 | 8 | 4.46 | 98.909% |
| `filter` | 1/7 | 9 | 0 | 9 | 4.43 | **99.003%** |
| `nlctr-16` | 2/7 | 14 | 0 | 14 | 4.39 | 98.999% |
| **`chi`** | **0/7** | **34** | **12** | **32** | **4.40** | **98.683%** |

The aggregate per-sequence pass fraction is included for completeness but is
not an official single NIST score. For example, `filter` has the highest such
fraction but more failed second-level rows than `nlmap`; distribution across
rows matters.

### Failed rows by width

| K | baseline | ranked | shear | chi3 | chi | nl-antidiag | nlmap | filter | ctr16 | ctr32 | ctr64 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 64 | 0 | 1 | 0 | 1 | **4** | 1 | 0 | 1 | 0 | 0 | 3 |
| 96 | 0 | 1 | 0 | 0 | **4** | 0 | 0 | 1 | 2 | 1 | 0 |
| 128 | 0 | 1 | 0 | 2 | **9** | 2 | 0 | 2 | 4 | 0 | 0 |
| 160 | 2 | 0 | 1 | 2 | **6** | 1 | 0 | 0 | 1 | 0 | 1 |
| 192 | 2 | 0 | 1 | 1 | **3** | 2 | 1 | 2 | 6 | 0 | 1 |
| 224 | 3 | 0 | 2 | 2 | **3** | 1 | 0 | 1 | 0 | 0 | 3 |
| 256 | 0 | 2 | 2 | 0 | **5** | 0 | 1 | 2 | 1 | 1 | 0 |

## Results by NIST test family

| Test | Failed / report rows | Uniformity failures | Proportion failures | Nominal expected |
|---|---:|---:|---:|---:|
| Non-overlapping template | 80 / 11,396 | 8 | 78 | 40.25 |
| Runs | 5 / 77 | 0 | 5 | 0.27 |
| Universal | 5 / 77 | 4 | 5 | 0.27 |
| Cumulative sums | 2 / 154 | 0 | 2 | 0.54 |
| Random excursions | 2 / 616 | 1 | 1 | 1.36 |
| Random excursions variant | 1 / 1,386 | 1 | 0 | 3.07 |
| Frequency | 1 / 77 | 0 | 1 | 0.27 |
| Block frequency | 1 / 77 | 0 | 1 | 0.27 |
| Longest run | 1 / 77 | 0 | 1 | 0.27 |
| Overlapping template | 1 / 77 | 0 | 1 | 0.27 |
| Approximate entropy | 1 / 77 | 0 | 1 | 0.27 |
| Rank | 1 / 77 | 0 | 1 | 0.27 |
| Serial | 1 / 154 | 0 | 1 | 0.54 |
| FFT | **0 / 77** | 0 | 0 | 0.27 |
| Linear complexity | **0 / 77** | 0 | 0 | 0.27 |

The template family contributes 148 rows per configuration, so it naturally
dominates raw failures. Universal is more concerning: four of its five
failures are recurring full-`chi` failures, despite only one Universal row per
configuration.

## Method-specific findings

### Full `chi`: reject in the tested full-word configuration

Full `chi` is a clear outlier, not merely the victim of one 95/100 proportion
event:

- 34 failed rows against about 4.4 nominally expected;
- 12 uniformity failures, whereas only about 0.13 would be expected across its
  1,316 rows under ideal uniform independent p-values;
- no clean width;
- Universal fails at K=64, 96, 128, and 160 with only 80, 83, 90, and 89 of
  100 sequences passing and a reported uniformity p-value of 0.0;
- non-overlapping templates `000000001` and `100000000` have recurring
  uniformity failures at K=64 through 160; and
- Runs proportion failures occur at K=160, 192, and 256.

Universal recovers at K>=192, so the problem is width-dependent rather than a
universal impossibility result. Nevertheless, recurrence across independent
width-specific seed sets is enough to remove full `chi` from the recommended
set until its block arrangement/serialization interaction is redesigned and
retested.

### `nlmap`: best observed statistical result

`nlmap` has two failed rows total and five completely clean widths. The two are
not recurrent:

- K=192 Random Excursions Variant subtest 3 has uniformity p=0.000097, narrowly
  below 0.0001, while 58/59 eligible sequences pass;
- K=256 non-overlapping-template row 92 has 95/100 passing with acceptable
  uniformity.

This is the cleanest result in this campaign. It does not make `nlmap`
cryptographically secure, and one master-seed campaign cannot establish that
it is intrinsically better than every method. It is, however, the appropriate
choice when these NIST results are the primary selection criterion.

### `chi3`: still the FPGA Pareto choice

`chi3` has eight failed rows: six non-overlapping-template proportions, one
overlapping-template proportion, and one K=160 excursion uniformity p=0.000082
with all 57 eligible sequences passing. It has no Universal, Runs, FFT,
linear-complexity, frequency, or entropy failure and no repeated uniformity
pattern across widths.

Thus the NIST data do not show the structural problem seen in full `chi`.
Given the routed K64 result of 125 LUTs, 64 FFs, and estimated 168 MHz, `chi3`
remains the best area/speed/nonlinearity compromise, although `nlmap` is the
statistical winner.

### Linear, shear, anti-diagonal, and filter constructions

`baseline`, `ranked_linear`, `shear`, and `nl_antidiag` have 5--7 failures and
zero uniformity failures. Their failures are mostly isolated template
proportion events. `filter` has nine proportion failures and zero uniformity
failures; eight are templates and one is Universal at K=192 (94/100 passing,
uniformity 0.025193). Nothing here contradicts the filter's exact nonzero-state
period proof, but period and statistical quality remain separate properties.

### Counter width

`nlctr-32` is cleanest in this one campaign (two isolated template proportion
failures); `nlctr-64` has eight, all template proportions; `nlctr-16` has 14,
also all proportion failures. The K=192/ctr16 configuration contributes six
failures across Frequency, both Cumulative Sums directions, Rank, and two
templates. Because no counter variant has a uniformity failure and the failed
families do not recur consistently across widths, this is a signal for an
independent-seed replication rather than proof that ctr32 is superior.

Counter width is also a guarantee choice: ctr16, ctr32, and ctr64 provide
period divisibility floors of `2^16-1`, `2^32-1`, and `2^64-1`. The small raw
NIST advantage does not justify sacrificing the ctr64 period floor for the
recommended guarantee-oriented design.

## Updated selection

| Objective | Recommended method | NIST interpretation |
|---|---|---|
| best observed SP 800-22 result | `nlmap` | 2/1,316 failed rows, five clean widths |
| best FPGA implementation trade-off | `chi3` | 8/1,316, no recurring broad weakness; much smaller/faster than nlmap |
| exact `2^K-1` nonzero state period | `filter` | 9 isolated proportion failures, zero uniformity failures |
| nonlinear feedback plus formal period floor | `nlctr-64` | 8 template-proportion failures, zero uniformity failures |
| published control | `baseline` | 7 isolated failures, but rank deficiency remains |
| avoid pending redesign | full `chi` | recurring Universal/template failures at multiple widths |

No NIST result changes algebraic guarantees. Conversely, a NIST pass cannot
create a guarantee of unpredictability, cryptographic security, or period.

## Disjoint-seed replication of the failing baseline widths

The baseline K=160, 192, and 224 configurations were subsequently rerun with
eight new, disjoint 100-seed cohorts per width while holding every other
setting fixed. Of the 24 new batches, 14 passed all 188 report rows: 5/8 at
K=160, 6/8 at K=192, and 3/8 at K=224. All 13 failures in the remaining ten
batches were proportion failures and none was a p-value-uniformity failure.

At the individual level, 472/2,400 new seed streams had no applicable
component p-value below 0.01, while 1,928 had one or more. The overall
first-level rejection rate was 4,404/427,072 (1.031%), close to the nominal
1%. This confirms that a clean *batch* never meant that all 100 seeds passed
every component test and demonstrates cohort-dependent outcomes at all three
formerly failing widths.

The full design, per-cohort table, per-seed mapping, examples, raw failure
list, verification, and reproduction command are in
[`BASELINE_SEED_DEPENDENCE.md`](BASELINE_SEED_DEPENDENCE.md). This replication
does not alter the baseline's rank deficiency or establish cryptographic
security.

## Files and reproducibility

Compact campaign findings:

```text
results/nist_sts/hardware-matrix/
  detailed_summary.json       all aggregate data
  configuration_summary.csv  one row per hardware configuration
  method_summary.csv          one row per method/counter variant
  test_summary.csv            one row per NIST family
  failed_rows.csv             every failed row and exact criterion
  nist_campaign_summary.csv   original per-configuration runner summary
```

Every configuration directory contains `summary.json`, `summary.csv`,
`finalAnalysisReport.txt`, `console.log`, and the complete isolated official
runtime. Bitstreams and seed/hash manifests are under
`results/bitstreams/hardware-matrix/`.

Recompute the compact aggregate without rerunning NIST:

```bash
PYTHONPATH=software/nist_sts python3 -m xormap_nist aggregate \
  --campaign-root results/nist_sts/hardware-matrix
```

Reproduce the complete bitstream/NIST campaign with all available logical
CPUs:

```bash
software/run_nist_campaign.sh \
  software/xormap_streams/campaigns/hardware_matrix.json results-replication 24
```

Existing campaign/output directories are protected against accidental
overwrite; use the explicit `--force` options only when intentionally replacing
an experiment.
