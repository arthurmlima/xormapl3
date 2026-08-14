# Compact baseline seed-dependence results

These files summarize the original and eight new 100-seed cohorts at K=160,
192, and 224:

- `summary.json`: machine-readable overview, width summaries, and batch rows;
- `width_summary.csv`: one original-plus-retest comparison per K;
- `batch_summary.csv`: one row per K/cohort batch;
- `failed_batch_rows.csv`: every failed second-level NIST report row;
- `seed_summary.csv`: seed, stream hash, eligibility, and rejection counts;
- `seed_rejections.csv`: every component p-value below 0.01 mapped to its seed.

The full methodology, result tables, interpretation limits, raw artifact
locations, and reproduction command are in `../../BASELINE_SEED_DEPENDENCE.md`.
