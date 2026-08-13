# NIST STS 2.1.2 runner

This directory vendors the corrected official NIST reference source and wraps
its interactive process in an isolated, parallel, machine-readable runner.
Provenance and the downloaded archive hash are in `SOURCE.md`; the complete
XORmap workflow is in `../../SOFTWARE_BITSTREAM_NIST.md`.

Build and inspect the CLI:

```bash
software/nist_sts/build.sh 24
PYTHONPATH=software/nist_sts python3 -m xormap_nist --help
```

Run one ordered binary bundle:

```bash
PYTHONPATH=software/nist_sts python3 -m xormap_nist run \
  --input streams.bin --sequence-bits 1000000 --sequences 100 \
  --output results/nist_sts/example
```

Run every configuration named by a generated campaign manifest:

```bash
PYTHONPATH=software/nist_sts python3 -m xormap_nist campaign \
  --manifest results/bitstreams/nist-default/campaign_manifest.json \
  --output-root results/nist_sts --workers 24
```

`--tests all` is the default. A subset is a comma-separated list using these
exact names: `Frequency`, `BlockFrequency`, `CumulativeSums`, `Runs`,
`LongestRun`, `Rank`, `FFT`, `NonOverlappingTemplate`,
`OverlappingTemplate`, `Universal`, `ApproximateEntropy`,
`RandomExcursions`, `RandomExcursionsVariant`, `Serial`, and
`LinearComplexity`.

Each configuration retains the original reference runtime files, console log,
`finalAnalysisReport.txt`, parsed `summary.json`, and flat `summary.csv`.
Campaign-level JSON/CSV tables compare row counts, passes, failures,
unevaluated rows, and elapsed time. `--force` is required to replace an
existing NIST output directory.

