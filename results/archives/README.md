# Archived experimental data

`nist-hardware-matrix-2026-08-13.tar.zst` contains the complete raw NIST STS
runtime tree for the 77-configuration, 7.7-Gbit hardware-matrix campaign. It
includes every official final report, console log, per-test result stream, and
parsed summary. The adjacent `.sha256` file verifies the archive.

Restore and verify it with:

```bash
cd results/archives
sha256sum -c nist-hardware-matrix-2026-08-13.tar.zst.sha256
cd ../..
tar --zstd -xf results/archives/nist-hardware-matrix-2026-08-13.tar.zst
```

The 77 ordered input bitstream bundles remain separately available through
Git LFS under `results/bitstreams/hardware-matrix/`. Compact aggregate NIST
CSV/JSON tables are tracked directly under `results/nist_sts/hardware-matrix/`.

`nist-baseline-seed-dependence-2026-08-14.tar.zst` contains the complete raw
NIST STS runtime tree for the eight-cohort baseline replication: 24
configurations, 2,400 new sequences, and 2.4 Gbit. Its adjacent checksum file
can be verified and the archive restored from the repository root with:

```bash
cd results/archives
sha256sum -c nist-baseline-seed-dependence-2026-08-14.tar.zst.sha256
cd ../..
tar --zstd -xf results/archives/nist-baseline-seed-dependence-2026-08-14.tar.zst
```

The 24 ordered retest bitstream bundles are separate Git LFS objects under
`results/bitstreams/baseline-seed-dependence-cohort-01/` through `cohort-08/`.
Their manifests retain every seed, bundle offset, stream hash, and bundle
hash. Compact per-width, per-cohort, and per-seed findings are tracked directly
under `results/baseline_seed_dependence/`.

`testu01-screening-2026-08-14.tar.zst` contains the 12 final-provenance
TestU01 campaign trees used by `TESTU01_EVALUATION.md`: 3,004 completed jobs,
68,854 reported statistics, and every raw TestU01 log, exact generator
configuration, campaign manifest, seed, and aggregate table. It excludes two
superseded pre-hardening one-seed campaign directories. Verify and inspect it
with:

```bash
cd results/archives
sha256sum -c testu01-screening-2026-08-14.tar.zst.sha256
tar --zstd -tf testu01-screening-2026-08-14.tar.zst
```

The archive is routed through Git LFS by `.gitattributes`. The uncompressed
working trees under `results/testu01/` are reproducible and intentionally
ignored.

For literal workspace preservation,
`testu01-superseded-smallcrush-cohorts-2026-08-14.tar.zst` contains the two
pre-hardening one-seed SmallCrush campaign directories excluded from the final
screening archive. These historical results use an earlier driver and lack the
final provenance fields, so they must not be mixed into the reported final
findings. Verify the preservation archive from `results/archives/` with:

```bash
sha256sum -c testu01-superseded-smallcrush-cohorts-2026-08-14.tar.zst.sha256
```

`testu01-baseline-rabbit-alphabit-20-seeds-2026-08-14.tar.zst` contains the
baseline-only Rabbit and Alphabit replication: seven widths, 20 distinct
derived seeds per width, 280 completed jobs, and 7,840 reported statistics.
It includes every raw report, generator configuration, exact seed, p-value,
campaign manifest, and aggregate table. Verify it from `results/archives/`
with:

```bash
sha256sum -c testu01-baseline-rabbit-alphabit-20-seeds-2026-08-14.tar.zst.sha256
```

That 20-seed checkpoint is superseded by
`testu01-baseline-rabbit-alphabit-100-seeds-2026-08-14.tar.zst`. The expanded
archive contains seven widths, 100 distinct derived seeds per width, 1,400
completed Rabbit/Alphabit jobs, and 39,200 reported statistics. It includes
all raw reports, exact seeds and generator configurations, p-values, campaign
provenance, and aggregate tables. Verify it from `results/archives/` with:

```bash
sha256sum -c testu01-baseline-rabbit-alphabit-100-seeds-2026-08-14.tar.zst.sha256
```
