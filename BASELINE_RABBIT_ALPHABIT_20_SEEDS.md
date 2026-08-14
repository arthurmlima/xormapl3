# Baseline Rabbit and Alphabit evaluation over 20 seeds

This campaign is retained as an exact reproducibility checkpoint. The
100-seed extension in `BASELINE_RABBIT_ALPHABIT_100_SEEDS.md` supersedes its
aggregate findings and reproduces all 280 results in this cohort exactly.

## Outcome

The baseline-only campaign completed 280/280 jobs with no execution failure:
seven K values, 20 distinct derived seeds per K, and the Rabbit and Alphabit
batteries. It used 24 worker processes and finished in 163.373 seconds.

The requested wide table is stored as
`results/testu01_summary/baseline_rabbit_alphabit_20_seeds.tsv`. It contains
one `passed/reported` cell for every `(K, seed, battery)`, followed by the
combined count over all 20 seeds.

| K | Rabbit combined | Rabbit flag-free seeds | Alphabit combined | Alphabit flag-free seeds | Both batteries flag-free |
|---:|---:|---:|---:|---:|---:|
| 64 | 666/780 | 0/20 | 309/340 | 3/20 | 0/20 |
| 96 | 691/780 | 0/20 | 320/340 | 7/20 | 0/20 |
| 128 | 723/780 | 0/20 | 338/340 | 18/20 | 0/20 |
| 160 | 757/780 | 0/20 | 338/340 | 18/20 | 0/20 |
| 192 | 776/780 | 16/20 | 338/340 | 18/20 | 14/20 |
| 224 | 777/780 | 17/20 | 340/340 | 20/20 | 17/20 |
| 256 | 779/780 | 19/20 | 340/340 | 20/20 | 19/20 |
| **All K** | **5169/5460** | **52/140** | **2323/2380** | **104/140** | **50/140** |

Here “passed” means that the reported p-value was in the study's ordinary
display band, `0.001 <= p <= 0.999`. It is not a TestU01 certification.
Rabbit normally exposes up to 40 statistics, but at the selected `nb=2^25`
its conditional `MatrixRank 1024 x 1024` statistic was not eligible. Each
Rabbit job therefore reports 39 evaluated statistics and one not-applicable
statistic. Each Alphabit job reports 17 statistics.

## Seed construction and validation

Seed indices 0–19 were deterministically derived with SHAKE256 from
`xormap-testu01-hardware-matrix-v1`, the K value, and the index. Each value was
masked to K bits; a hypothetical zero result would be remapped to one. All 20
seeds are nonzero and distinct within every K. Seed indices 0 and 1 reproduce
the earlier two-seed results exactly.

The exact values are recorded in
`results/testu01_summary/baseline_rabbit_alphabit_20_seeds.json`, as well as
the raw `summary.csv`, plan, and per-job generator configurations in the
archive.

## Main findings

The low-width Rabbit behaviour is structural rather than an isolated-seed
effect:

- K=64 and K=96: `LinearComp`, `HammingIndep L=64`, and
  `MatrixRank 320 x 320` were extreme for all 20 seeds.
- K=128: `HammingIndep L=64` and `MatrixRank 320 x 320` were extreme for all
  20 seeds.
- K=160: `MatrixRank 320 x 320` was extreme for all 20 seeds.
- K=192 had four isolated Rabbit suspects; K=224 had three; K=256 had one.

Alphabit was less sensitive but still showed width dependence:

- K=64 had 31 flagged statistics, chiefly `RandomWalk1` at L=320, including
  one extreme value.
- K=96 had 20 suspect `RandomWalk1` statistics.
- K=128, K=160, and K=192 each had only two suspect values.
- K=224 and K=256 were completely flag-free: 340/340 each.

Thus K=224 and K=256 are the strongest baseline widths in this 20-seed
Rabbit/Alphabit screen. K=256 had only one suspect Rabbit statistic among 780
and no Alphabit flag; K=224 had three Rabbit suspects and no Alphabit flag.
The repeated low-width Rabbit failures are consistent with the baseline's
known GF(2)-linear and rank-deficient structure.

## Reproduction and archive

Campaign inputs:

- `software/testu01/campaigns/baseline_rabbit_alphabit_20_seeds.json`;
- `software/xormap_streams/campaigns/baseline_testu01_20_seeds.json`.

Run with:

```bash
software/run_testu01_campaign.sh run \
  software/testu01/campaigns/baseline_rabbit_alphabit_20_seeds.json \
  --output-root results/testu01 --workers 24
```

The complete raw result tree is archived at:

```text
results/archives/testu01-baseline-rabbit-alphabit-20-seeds-2026-08-14.tar.zst
SHA-256 6f655d85af8e76b4a0c5cdc08bf9118fbb7485a71da462f84ff56ee46210329a
```

It contains all raw TestU01 output, generator configurations, exact seed
values, p-value tables, plan, provenance, and aggregate summaries.
