# Baseline seed-dependence replication

## Conclusion

The failing baseline widths were rerun successfully with eight new cohorts of
100 seeds each. The result demonstrates that the **observed SP 800-22 batch
outcome depends on the sampled seed cohort**:

- K=160 changed from a failed original batch to 5 clean batches out of 8;
- K=192 changed from a failed original batch to 6 clean batches out of 8; and
- K=224 changed from a failed original batch to 3 clean batches out of 8.

In total, 14/24 new K/cohort batches passed every one of their 188 NIST report
rows. The other 10 batches had 13 failed rows between them. Every one of those
13 was a sequence-proportion failure; there were **zero p-value-uniformity
failures**.

This is evidence of sampling/seed-cohort variability, not a license to select
only seeds that happen to pass. NIST SP 800-22 is a statistical screen and does
not establish cryptographic security.

## Controlled experiment

The rerun changed only the seeds. It retained the production campaign setup:

- published `baseline` transition, K=160, 192, and 224;
- eight disjoint new cohorts per K, 100 nonzero seeds per cohort;
- SHAKE256 derivation master `xormap-baseline-seed-dependence-v1` and index
  ranges 0--99, 100--199, ..., 700--799;
- 1,000,000 bits per seed, full output word serialized MSB first;
- no burn-in and the first post-enable hardware word included;
- all 15 tests in the corrected NIST STS 2.1.2 reference program;
- alpha=0.01, block frequency M=128, non-overlap m=9, overlap m=9,
  approximate entropy m=10, serial m=16, and linear complexity M=500.

The 2,400 new sequences contain 2.4 Gbit. Including the original 300 sequences
in the comparison gives 2,700 sequences and 2.7 Gbit. All 900 seeds at a given
K are distinct, including the original cohort. Seeds at different K have
different state sizes and are treated as different experiments.

The streams came from the existing bit-exact clock-level software model. That
model was previously checked against 1,152 HDL-simulation reference cases; the
large statistical campaign itself did not use HDL simulation.

## Batch-level results

`PASS` means that all 188 second-level report rows passed both their
sequence-proportion and p-value-uniformity criteria. `FAIL (n)` gives the
number of failed report rows.

| Cohort | K=160 | K=192 | K=224 |
|---|---:|---:|---:|
| original | FAIL (2) | FAIL (2) | FAIL (3) |
| retest-01 | PASS | PASS | FAIL (1) |
| retest-02 | PASS | PASS | PASS |
| retest-03 | FAIL (1) | PASS | FAIL (1) |
| retest-04 | FAIL (1) | PASS | FAIL (2) |
| retest-05 | PASS | FAIL (1) | PASS |
| retest-06 | PASS | FAIL (1) | FAIL (1) |
| retest-07 | PASS | PASS | PASS |
| retest-08 | FAIL (2) | PASS | FAIL (2) |
| **clean new batches** | **5/8** | **6/8** | **3/8** |

The clean outcome therefore changed with the seed cohort at every formerly
failing K. Across the new campaign, 4,499/4,512 report rows passed and 13
failed. None was unevaluated.

The 13 new failed rows were:

| Cohort/K | Test or subtest | Passed sequences |
|---|---|---:|
| retest-01/K224 | Random Excursions state -3 | 59/63 |
| retest-03/K160 | Approximate Entropy | 94/100 |
| retest-03/K224 | template `010000011` | 95/100 |
| retest-04/K160 | Random Excursions state -4 | 59/63 |
| retest-04/K224 | template `010001011` | 95/100 |
| retest-04/K224 | template `111111000` | 95/100 |
| retest-05/K192 | template `101100000` | 95/100 |
| retest-06/K192 | template `000101111` | 95/100 |
| retest-06/K224 | template `001001101` | 94/100 |
| retest-08/K160 | template `001100111` | 95/100 |
| retest-08/K160 | template `010000011` | 95/100 |
| retest-08/K224 | template `111000010` | 95/100 |
| retest-08/K224 | template `111111100` | 94/100 |

All their uniformity p-values were at least 0.0001. The failures were caused
by a cohort containing one or two too many individual p-values below 0.01 for
the reference suite's permitted proportion interval. This explains why a new
sample of seeds can move a row across the batch threshold.

## Per-seed evidence

SP 800-22 does not define one official all-tests verdict for a single seed.
For diagnostic purposes, the retained raw results were mapped back to their
manifest seed in bundle order. A seed is called `no individual rejections`
below only when every *applicable* component p-value is at least 0.01.
Random-excursion components that the reference suite marked inapplicable were
excluded.

| K | New seeds with no individual rejection | New seeds with >=1 rejection | Rejected / eligible component p-values |
|---:|---:|---:|---:|
| 160 | 152/800 | 648/800 | 1,484 / 142,158 |
| 192 | 159/800 | 641/800 | 1,492 / 142,366 |
| 224 | 161/800 | 639/800 | 1,428 / 142,548 |
| **all** | **472/2,400 (19.67%)** | **1,928/2,400** | **4,404 / 427,072 (1.031%)** |

The component rejection rate is very close to the nominal 1% significance
level. Seeing individual p-values below 0.01 is therefore expected even for an
ideal source, particularly because each eligible seed contributes about 178
component values.

Concrete examples from batches that were clean overall:

| K/cohort | Seed with no individual rejection | Seed with individual rejection(s) |
|---|---|---|
| K160/retest-01 | `C50ECEE4C5A9BF81D32D69E85E6A25501357388F` | `592AFEBE66CF89FC26F825591D205A7BA3EAF7DD`: four template p-values below 0.01 |
| K192/retest-01 | `82319DEA69689EA0F178AC1659F79F624DE72E2C5296A539` | `DDF4A2B3FC66E9606EAE9555DDCF2F34365E37C434E0C94E`: three excursion p-values below 0.01 |
| K224/retest-02 | `A727984EED6ECE9A48C71CF2DAD2316FFEDA2909974635A873DE0E74` | `8BA456C3AABD68C41915D132B3963D66BF5B3374B92FF2B86DD60CC1`: template `111100110`, p=0.003847 |

Thus, even inside a batch that passes every NIST second-level criterion,
different seed streams have different first-level test outcomes. That is the
expected relationship between the individual and batch levels of SP 800-22.

## Execution and verification

The eight generation campaigns used 24 workers and completed in 50.1 seconds
combined. The 24 K/cohort NIST jobs ran concurrently on the host's 24 logical
CPUs and completed in 689.4 seconds (11.5 minutes).

Verification after completion found:

- 24/24 bitstream bundle SHA-256 hashes correct;
- exactly 12,500,000 bytes per 100-sequence bundle, 300,000,000 bytes total;
- 900/900 distinct seeds at each K when the original cohort is included;
- 24/24 NIST summaries present;
- exactly 188 evaluated report rows per new batch and zero unevaluated rows;
- all ten existing automated software/RTL-vector tests passing.

## Files and reproduction

The compact, seed-addressable findings are in:

```text
results/baseline_seed_dependence/
  summary.json
  width_summary.csv
  batch_summary.csv
  failed_batch_rows.csv
  seed_summary.csv
  seed_rejections.csv
```

Raw inputs, manifests, hashes, and official-suite outputs are under:

```text
results/bitstreams/baseline-seed-dependence-cohort-01/ ... cohort-08/
results/nist_sts/baseline-seed-dependence-retest/
```

For Git archival, the raw NIST tree is stored through LFS as
`results/archives/nist-baseline-seed-dependence-2026-08-14.tar.zst` (SHA-256
`538eaaeb0151f805f35377ce6c2a8814793eb15b21b7d73869e6c26190e435d2`).
The 24 binary input bundles remain separate LFS objects so that any K/cohort
can be retrieved without unpacking the raw-results archive.

The reviewed campaign generators are in
`software/xormap_streams/campaigns/baseline_seed_dependence/`. The multicore
driver and audited analyzer are `software/run_baseline_seed_retest.py` and
`software/nist_sts/xormap_nist/seed_dependence.py`.

Reproduce or reuse the complete experiment with:

```bash
python3 software/run_baseline_seed_retest.py --workers 24
```

The driver reuses complete existing results by default. Its explicit `--force`
option replaces the cohort and NIST output directories and should be used only
when an intentional clean rerun is required.

## Interpretation limit

The replication supports the narrow claim that these isolated original
failures were seed-cohort dependent under the chosen extraction convention.
It does not prove that every seed is good, that the baseline is unpredictable,
or that its rank-deficient linear transition is cryptographically secure.
Multiple seeds of a deterministic recurrence may also lie on related or
shifted trajectories, so their test values must not be assumed independent.
