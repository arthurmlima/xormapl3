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
