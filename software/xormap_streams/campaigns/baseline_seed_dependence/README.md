# Baseline seed-dependence cohorts

These eight campaign files repeat the formerly failing baseline widths K=160,
192, and 224 with disjoint deterministic seed-index ranges. Each file contains
100 seeds per width and produces three 12.5 MB NIST input bundles.

| Campaign | Derived seed indices |
|---|---:|
| `cohort_01.json` | 0--99 |
| `cohort_02.json` | 100--199 |
| `cohort_03.json` | 200--299 |
| `cohort_04.json` | 300--399 |
| `cohort_05.json` | 400--499 |
| `cohort_06.json` | 500--599 |
| `cohort_07.json` | 600--699 |
| `cohort_08.json` | 700--799 |

All use master label `xormap-baseline-seed-dependence-v1`. Seed derivation
also incorporates K, so each width receives an appropriately sized nonzero
state. Run the complete generation, 24-job NIST evaluation, and per-seed
analysis with:

```bash
python3 software/run_baseline_seed_retest.py --workers 24
```

See `BASELINE_SEED_DEPENDENCE.md` at the repository root for the completed
results and interpretation.
