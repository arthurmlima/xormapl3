# Results organization

The results tree separates FPGA artifacts from statistical evaluations.

```text
results/
├── vivado/
│   ├── campaigns/            # unified hardware campaign outputs
│   ├── arty_s7/              # prior Arty S7 timing/power experiments
│   ├── proposals/            # prior proposal synthesis and simulation
│   ├── legacy_simulations/   # older standalone Vivado simulations
│   ├── reference_vectors/    # HDL comparison vectors
│   ├── summaries/            # prior hardware CSV summaries
│   └── logs/                 # miscellaneous prior Vivado logs
├── statistical/
│   └── campaigns/            # unified NIST and TestU01 campaigns
├── bitstreams/               # earlier NIST stream campaigns
├── nist_sts/                 # earlier NIST reports
├── testu01/                  # earlier TestU01 reports
├── baseline_seed_dependence/ # earlier baseline seed study
└── archives/                 # tar.zst campaign archives tracked by Git LFS
```

All files previously associated with Vivado—including synthesis,
implementation, timing simulation, SAIF/power, vectors, checkpoints, and
summaries—are now grouped under `results/vivado/`. No result data was deleted
during this reorganization.

Use [`software/run_complete_evaluation.sh`](../software/run_complete_evaluation.sh)
for new work. The workflow keeps raw, reproducible high-volume data under the
campaign roots and emits compact CSV/JSON/Markdown summaries beside it. See
[`FULL_EVALUATION.md`](../FULL_EVALUATION.md) for the complete procedure and
the precise meaning of the five NIST cohorts.
