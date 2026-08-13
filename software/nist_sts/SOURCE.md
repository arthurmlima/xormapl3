# NIST STS reference source

This directory contains the source, headers, and template files from the
official **NIST Statistical Test Suite 2.1.2** archive. Large example-data and
pre-created experiment directories were omitted; the runner creates isolated
experiment directories for every invocation.

- Source: `https://csrc.nist.gov/CSRC/media/Projects/Random-Bit-Generation/documents/sts-2_1_2.zip`
- Retrieved: 2026-08-13
- Archive SHA-256: `0238d2f1d26e120e3cc748ed2d4c674cdc636de37fc4027c76cc2a394fff9157`
- Upstream update: 2014-07-09 corrections to non-overlapping-template skipping
  and overlapping-template probabilities

## Auditable local compatibility changes

The upstream archive stores templates 17--21 as Unix-compressed `.Z` files,
but the program opens unsuffixed names. Exact decompressions are retained next
to the originals so all documented m=2..21 values are runnable.

The upstream postprocessor also hard-codes 148 result partitions even when
m=2..8 emits only 2, 4, 6, 12, 20, 40, or 74 template streams. The small,
commented change in `src/assess.c` derives the partition/report count from the
same upstream table and retains the 148-template cap. Statistical test
calculations are unchanged. `software/tests/test_nist_runner.py` and an m=2
integration run cover this path.

NIST states that this United States Government work is public domain and calls
the suite an experimental system supplied without guarantees. The original
source notices are retained.
