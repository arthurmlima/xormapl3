# Complete FPGA and statistical evaluation

`software/run_complete_evaluation.sh` is the single entry point for the full
XORmap evaluation. It regenerates and evaluates the complete 77-configuration
matrix:

- nine architecture families: baseline, ranked linear, shear, chi3, chi,
  nonlinear antidiagonal, nonlinear map, filter, and nonlinear counter;
- `K = 64, 96, 128, 160, 192, 224, 256`;
- nonlinear-counter widths 16, 32, and 64 as separate configurations.

## Meaning of the default five cohorts

The default `--cohorts 5` does **not** mean that NIST sees only five input
sequences. It means five independently generated NIST bitstream bundles per
hardware configuration. Every bundle contains 100 separately seeded,
1,000,000-bit sequences. The default campaign therefore evaluates 500 initial
states per configuration with NIST SP 800-22.

TestU01 uses the same cohort count differently: each cohort is one separately
seeded, unbroken live generator stream. Rabbit and Alphabit are each run once
for every TestU01 seed. TestU01 does not consume or concatenate the finite NIST
bundles.

## Run it

Inspect the exact work size first:

```bash
software/run_complete_evaluation.sh plan
```

Run every stage with the defaults:

```bash
software/run_complete_evaluation.sh run
```

The full run is resumable. Completed jobs with matching provenance are reused.
Use a new `--name` for a distinct experiment. `--force` is intentionally
required before replacing stale or incomplete campaign data.

Every new named campaign receives a fresh, system-random 256-bit seed master.
The actual master is saved in `inputs/evaluation_config.json`, so resuming the
same campaign name reproduces and reuses its seeds. Consequently, two new
campaign names do not silently start from the same initial states. Supply
`--seed-master <text>` only when deliberately reproducing the same seed set
across campaigns.

The default campaign uses all 24 logical CPUs. Hardware work runs three Vivado
processes concurrently with eight threads assigned to each process. NIST and
TestU01 parallelize independent complete jobs across 24 worker processes.

Useful examples:

```bash
# Ten NIST cohorts (1,000 seeded sequences/configuration) and ten TestU01 streams.
software/run_complete_evaluation.sh run --name complete-10-cohorts --cohorts 10

# Chi3 only: software-generated statistical streams and tests, with no hardware stage.
software/run_complete_evaluation.sh run --name chi3-10-cohorts --modes chi3 \
  --cohorts 10 --stages bitstreams,nist,testu01,report

# Run stages separately while keeping one campaign name.
software/run_complete_evaluation.sh run --name experiment-a --stages hardware
software/run_complete_evaluation.sh run --name experiment-a --stages bitstreams,nist
software/run_complete_evaluation.sh run --name experiment-a --stages testu01,report

# Rebuild the documentation from completed campaign data.
software/run_complete_evaluation.sh report --name experiment-a
```

Keep every parameter identical when resuming a named campaign. In particular,
the report command must receive any non-default options used by the run.

## Hardware methodology and outputs

For every architecture and K, MATLAB regenerates the VHDL and Vivado performs
synthesis, implementation, timing analysis, and a post-route timing simulation.
The simulation activity is recorded as SAIF and annotated onto the routed
design for a high-confidence power report. This is an activity-based Vivado
estimate, not a physical board measurement.

The requested hardware table is written to:

```text
results/vivado/campaigns/<name>/hardware_results.csv
```

It contains FPGA, LUTs, FFs, DSPs, maximum routed frequency, bits/cycle,
throughput, dynamic power, and dynamic energy/bit. It also retains total power,
the simulation clock, SAIF coverage, confidence, and status for auditability.

Definitions:

- `MFreq_MHz = 1000 / routed critical data-path delay (ns)`;
- `Bits_per_Cycle = K` for the full-state interface;
- `Throughput_Gbps = K * MFreq_MHz / 1000`;
- `Power_mW` is dynamic on-chip power from SAIF-annotated simulation;
- `Energy_pJ_per_bit = dynamic_power_W * simulated_period_ns * 1000 / K`.

Power and energy are evaluated at the configured `--period-ns` clock. Maximum
frequency and maximum-frequency throughput are timing-derived projections; the
power value is not automatically extrapolated to that maximum frequency.

Raw Vivado checkpoints, netlists, SDF, simulation logs, SAIF, timing,
utilization, and power reports remain under:

```text
results/vivado/campaigns/<name>/raw/<configuration>/
```

## Statistical methodology and outputs

The bit-exact software clock model emits the same K-bit state sequence as the
generated HDL. NIST bundles use packed, MSB-first bytes and preserve sequence
boundaries. The full SP 800-22 Rev. 1a suite is run with the official STS
2.1.2 source. The unified campaign uses block-frequency `M=20000` by default,
which satisfies the publication's `M > 0.01n` and `N < 100` conditions for
one-million-bit sequences.

Rabbit and Alphabit use TestU01 1.2.3's live 32-bit generator callback. Each
battery consumes an unbroken stream from one initial condition. The `nb`
option is a per-TestU01-test ceiling, not the total number of bits consumed by
the complete battery.

Outputs are organized under:

```text
results/statistical/campaigns/<name>/
```

After NIST finishes, compile the per-configuration
`finalAnalysisReport.txt` files into one K-comparison table per cohort:

```bash
python3 software/compile_nist_cohort_tables.py \
  results/statistical/campaigns/chi3-10-cohorts/nist --mode chi3
```

The script writes Markdown, CSV, and LaTeX versions under the NIST result
directory's `cohort_tables/` subdirectory. It requires every K result in every
cohort by default; `--allow-incomplete` writes only currently complete cohorts.
NIST cells are colored red and suffixed with `*` only when the corresponding
test category contains a starred row in `finalAnalysisReport.txt`; a low pass
percentage alone is not marked as a failure. Rabbit and Alphabit tables are
included automatically when the campaign's TestU01 `summary.csv` is present,
with cells reported as ordinary p-values/statistics (for example, `17/17` and
`39/39`).

The complete evaluation's `report` stage invokes this compiler automatically;
the standalone command is available for regenerating tables without rerunning
the statistical batteries.

The principal tables are:

- `statistical_cohort_scores.csv`: every model/K/cohort, NIST component rows,
  Rabbit statistics, Alphabit statistics, seeds, hashes, and best flags;
- `statistical_best_by_model_k.csv`: best NIST cohort, best Rabbit seed, and
  best Alphabit seed for every configuration;
- `COMPREHENSIVE_REPORT.md`: the complete human-readable hardware and
  statistical tables with interpretation limits.

In `passed/tests`, a TestU01 statistic counts as passed when its p-value is in
the ordinary interval `[0.001, 0.999]`. Rabbit reports 39 statistics and
Alphabit reports 17. NIST is reported by component row; a global all-row
"passed NIST" classification is a project convention, not an official NIST
certification rule.

## Storage and archival

The default run produces about 4.8 GB of NIST bundles alone, plus substantial
Vivado and TestU01 logs. Raw working directories are ignored by Git. To retain
a completed campaign in the repository, create a reproducible `.tar.zst`
archive with a SHA-256 checksum under `results/archives/`; that directory is
configured for Git LFS. Keep the compact CSV, JSON, and Markdown summaries in
their campaign directories for normal Git review.

## Interpretation

NIST SP 800-22 and TestU01 are empirical screening tools. They do not certify
cryptographic security, entropy, unpredictability, or that an individual seed
is intrinsically good. With many tests and cohorts, isolated threshold
crossings are expected. Compare recurrence across independently declared
cohorts and inspect the raw p-values before drawing design conclusions.
