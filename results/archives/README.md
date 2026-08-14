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
