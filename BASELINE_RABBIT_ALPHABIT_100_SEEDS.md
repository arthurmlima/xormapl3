# Baseline Rabbit and Alphabit evaluation over 100 seeds

## Outcome

The baseline-only campaign completed all 1,400 jobs without an execution
failure: seven K values, 100 distinct derived seeds per K, and the Rabbit and
Alphabit batteries. It used 24 worker processes and finished in 814.911
seconds. The campaign reported 39,200 statistics, of which 37,462 were in the
ordinary display band.

The requested 100-seed wide table is
`results/testu01_summary/baseline_rabbit_alphabit_100_seeds.tsv`. The more
practical 700-row table, including every exact seed value and a best-result
flag, is
`results/testu01_summary/baseline_rabbit_alphabit_100_seeds_per_seed.tsv`.

| K | Rabbit combined | Rabbit flag-free seeds | Alphabit combined | Alphabit flag-free seeds | Combined | Both flag-free |
|---:|---:|---:|---:|---:|---:|---:|
| 64 | 3325/3900 | 0/100 | 1531/1700 | 11/100 | 4856/5600 | 0/100 |
| 96 | 3478/3900 | 0/100 | 1605/1700 | 37/100 | 5083/5600 | 0/100 |
| 128 | 3634/3900 | 0/100 | 1687/1700 | 87/100 | 5321/5600 | 0/100 |
| 160 | 3781/3900 | 0/100 | 1694/1700 | 94/100 | 5475/5600 | 0/100 |
| 192 | 3882/3900 | 83/100 | 1694/1700 | 94/100 | 5576/5600 | 78/100 |
| 224 | 3879/3900 | 79/100 | 1690/1700 | 90/100 | 5569/5600 | 69/100 |
| **256** | **3887/3900** | **87/100** | **1695/1700** | **95/100** | **5582/5600** | **82/100** |
| **All K** | **25866/27300** | **249/700** | **11596/11900** | **508/700** | **37462/39200** | **229/700** |

Here “passed” means that the reported p-value was in the study's ordinary
display band, `0.001 <= p <= 0.999`. It is a compact display convention, not
a TestU01 certification or proof of randomness. Rabbit nominally has 40
statistics, but at `nb=2^25` its conditional `MatrixRank 1024 x 1024`
statistic is not eligible. Every Rabbit job therefore reports 39 evaluated
statistics; every Alphabit job reports 17.

## Best seeds

The ranking was fixed before examining the results: maximize the combined
Rabbit-plus-Alphabit count out of 56, then Rabbit out of 39, then Alphabit out
of 17. The lowest seed index is selected when the complete score is tied.

| K | Selected seed | Exact seed value | Rabbit | Alphabit | Combined | Number with same best score |
|---:|---:|---|---:|---:|---:|---:|
| 64 | **10** | `E473EC7EAA304C12` | 34/39 | 17/17 | **51/56** | 5 |
| 96 | **14** | `B7B90F15455EA4116193AA37` | 36/39 | 17/17 | **53/56** | 9 |
| 128 | **0** | `6E8BB48018219BA3F1AED592E55AAAD6` | 37/39 | 17/17 | **54/56** | 50 |
| 160 | **0** | `0B0498D65742C5EDD20B88BEBD6D86D1E29D4874` | 38/39 | 17/17 | **55/56** | 80 |
| 192 | **0** | `AD21959253E048A3967DCD0B149B63049CE9642500EA612F` | 39/39 | 17/17 | **56/56** | 78 |
| 224 | **0** | `226F5EE5DF1C038F455B7E17BDE12F83A0D0449326825414952D8B88` | 39/39 | 17/17 | **56/56** | 69 |
| 256 | **0** | `1BAFB56FD13BC7190B60A6AD61226686EE3ED2127D8FE7C9AE18E4958D1A45C5` | 39/39 | 17/17 | **56/56** | 82 |

K=256 is the strongest width by the aggregate 100-seed count. Its selected
representative is seed index 0 above, but it is not a unique winner: 82 of its
100 seeds scored 56/56. K=192 and K=224 also produced perfect individual
scores. All exact ties are listed in
`results/testu01_summary/baseline_rabbit_alphabit_100_seeds_best.tsv`.

## Main findings

The low-width Rabbit diagnostics persisted across the expanded cohort:

- K=64 and K=96: `LinearComp`, `HammingIndep L=64`, and
  `MatrixRank 320 x 320` were extreme for all 100 seeds.
- K=128: `HammingIndep L=64` and `MatrixRank 320 x 320` were extreme for all
  100 seeds.
- K=160: `MatrixRank 320 x 320` was extreme for all 100 seeds.
- K=192, K=224, and K=256 had no extreme Rabbit or Alphabit p-value in this
  cohort. Their remaining flags were isolated suspect-band values.

Alphabit exposed the same width trend. K=64 had 169 flagged statistics and
K=96 had 95, dominated by `RandomWalk1` at L=320. The five higher widths had
13, 6, 6, 10, and 5 flagged Alphabit statistics respectively.

This means seed selection did not remove the baseline's repeated low-width
linear/rank diagnostics. Conversely, a 56/56 display score for one seed does
not establish that it is intrinsically “good,” unpredictable, or secure; it
only records that none of these 56 evaluated statistics crossed the selected
display thresholds in this run.

## Seeds, checks, and reproduction

Seed indices 0–99 were deterministically derived with SHAKE256 from
`xormap-testu01-hardware-matrix-v1`, K, and the index. Values were masked to K
bits and a hypothetical zero was remapped to one. All 100 seeds are nonzero
and distinct within each K. The 280 results for indices 0–19 reproduce the
earlier 20-seed campaign exactly, including classifications and stream
checksums.

Campaign inputs:

- `software/testu01/campaigns/baseline_rabbit_alphabit_100_seeds.json`;
- `software/xormap_streams/campaigns/baseline_testu01_100_seeds.json`.

Run with:

```bash
software/run_testu01_campaign.sh run \
  software/testu01/campaigns/baseline_rabbit_alphabit_100_seeds.json \
  --output-root results/testu01 --workers 24
```

The complete raw result tree is archived at:

```text
results/archives/testu01-baseline-rabbit-alphabit-100-seeds-2026-08-14.tar.zst
SHA-256 1ebe0cca6f86d7fd9ace910c61024a23e684642e6cec57302fd39b635493b1e2
```

It contains every raw TestU01 report, exact generator configuration and seed,
p-value table, campaign plan, provenance record, and aggregate summary.
