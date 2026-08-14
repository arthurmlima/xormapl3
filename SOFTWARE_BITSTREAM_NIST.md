# XORmap software bitstreams and NIST SP 800-22 workflow

## Delivered scope

The repository now has a bit-exact software implementation of every accepted
hardware proposal, a reproducible multicore campaign generator, and an
isolated runner for all 15 tests in the corrected official NIST STS 2.1.2
source. This produces **statistical input bitstreams** (`.bin` sequences), not
FPGA configuration `.bit` files.

The nine software modes correspond one-for-one to the organized RTL
generators:

| Software mode | Hardware generator | MATLAB/package origin |
|---|---|---|
| `baseline` | `generate_baseline.m` | published paper control |
| `ranked_linear` | `generate_ranked_linear.m` | prior rank-repair proposal |
| `shear` | `generate_shear.m` | prior minimal nonlinear proposal |
| `chi3` | `generate_chi3.m` | prior central chi proposal |
| `chi` | `generate_chi.m` | prior full blockwise chi proposal |
| `nl_antidiag` | `generate_nl_antidiag.m` | `pkg/matlab/gen_nl_antidiag.m` |
| `nlmap` | `generate_nlmap.m` | `pkg/matlab/Ben_nlmap_gen.m` |
| `filter` | `generate_filter.m` | `pkg/matlab/Ben_filtergen.m` |
| `nlctr` | `generate_nlctr.m` | `pkg/matlab/Ben_nlctr_gen.m` |

The rejected in-column XOR-to-AND experiment is not presented as a generator:
it is known to collide and have short cycles. Package notes about C-slow
retiming, window modulation, and placement are architecture ideas without a
complete state transition, so there is no honest bit-exact stream model for
them. Their disposition and all FPGA resource results remain in
`PROPOSAL_COMPARISON.md`.

## Directory organization

```text
software/
  xormap_streams/
    xormap_streams/       Python model, serializer, campaign engine, CLI
    campaigns/            reviewed JSON campaign definitions
  nist_sts/
    xormap_nist/          isolated reference runner and report parser
    vendor/               official NIST STS 2.1.2 source and templates
    SOURCE.md             source URL, date, corrections, archive SHA-256
  tests/                  RTL-vector, serialization, campaign, parser tests
  run_tests.sh
  run_nist_campaign.sh    generation plus all-15-test pipeline
```

Generated data belongs under `results/bitstreams/` and `results/nist_sts/`;
both are ignored by Git because full campaigns are large.

## Hardware/software timing contract

Integer bit `i` in the software model is exactly VHDL `x_reg(i)`. Loading a
seed establishes the initial state. By default, the first output word is the
port `s` value after the first rising edge with `en='1'`; this matches the
stored hardware reference-vector convention.

`filter` is the only special pipeline: on the first enabled edge it emits the
nonlinear filter of the loaded state while its primitive linear state advances.
Its load-edge output depends on the pre-load output register, so
`include_loaded_word` is rejected for this mode. For the other eight modes,
`include_loaded_word` emits the loaded state before any enabled edge.

The `nlctr` state seed is configurable through the normal K-bit load port. Its
counter is initialized to one, exactly as in the RTL; counter phase is not an
exposed hardware parameter. Counter widths 16, 32, and 64 are supported when
they do not exceed K. The synthesized comparison uses 64.

## Stream setups and sweep coverage

Every stream records the following in JSON metadata and SHA-256 manifests:

- mode, K, and nonlinear-counter width;
- exact seed label and full-width hexadecimal value;
- output selection: complete word, any `lane:N`, or any `slice:HI:LO`;
- word serialization order: bus MSB first or bus LSB first;
- burn-in enabled cycles and optional loaded-word inclusion;
- requested bit count, hardware cycles consumed, byte padding, and hash.

Packed files are byte-packed MSB first, which is the binary format expected by
the official NIST program. `word_order` controls the ordering of bus bits
before packing. Lane streams concatenate one selected hardware bit per clock.

Campaign macros make large setup spaces expressible:

- `word_order: "both"` expands to MSB and LSB whole-word streams;
- `selection: "lanes:all"` expands to every output lane;
- `selection: "slices:all"` expands to every contiguous bus slice;
- any nonnegative burn-in list and arbitrary explicit serializations may be
  combined.

Always run `plan` first. All contiguous slices at K=256 alone create 32,896
configurations per mode/order/burn-in before seeds are considered.

## Seed policies

Accepted explicit values are decimal/hexadecimal integers, `zero`, `one`,
`all-ones`, `alternating-a`, `alternating-5`, and `onehot:N`. Campaigns add:

- `onehot_all: true` for every one-hot state;
- `exhaustive: true` for every state at small K, guarded by
  `exhaustive_max_width` (20 by default);
- deterministic SHAKE256-derived nonzero states using `master`,
  `random_start_index`, and `random_count`.

Seed derivation includes K and index, is independent of worker scheduling, and
duplicate values are rejected. Zero is deliberately allowed when explicit or
exhaustive, because detecting the all-zero trap is useful; the statistical
campaigns use nonzero derived seeds. Exhausting all seeds at production width
is physically impossible—for K=64, one million bits for every seed would
already require about 2.31 yottabytes—so production campaigns use explicit
edge cases plus a documented reproducible sample.

Multiple seeded sequences from a deterministic generator are not automatically
independent, especially when seeds occupy the same long cycle. NIST results
must be interpreted with that design fact in mind. Change the campaign master
or use non-overlapping `random_start_index` ranges for independent replications.

## Supplied campaigns

All sizes below use `--discard-individual`, retaining one ordered bundle per
configuration. Keeping individual files doubles bitstream storage.

| JSON specification | Purpose | Configurations | Streams | Bundle storage |
|---|---|---:|---:|---:|
| `smoke.json` | quick all-mode software/NIST integration | 9 | 90 | 0.35 MiB |
| `all_tests_smoke.json` | all 15 tests on chi3/K64 | 1 | 10 | 1.19 MiB |
| `nist_default.json` | exact 63-mode/width RTL matrix, 100 seeds | 63 | 6,300 | 751.0 MiB |
| `hardware_matrix.json` | RTL matrix plus nlctr 16/32/64 sweeps | 77 | 7,700 | 917.9 MiB |
| `setup_sweep.json` | nonlinear modes, orders, lanes, burns, counters | 70 | 7,280 | 867.8 MiB |
| `lane_sweep_k64.json` | every K64 output lane, every mode, 100 seeds | 576 | 57,600 | 6.71 GiB |

The directory `campaigns/baseline_seed_dependence/` contains eight additional
100-seed cohorts for the formerly failing baseline widths K=160, 192, and 224.
Together they define 24 configurations, 2,400 streams, and 286.1 MiB of bundle
data. Run and analyze them across all logical CPUs with
`python3 software/run_baseline_seed_retest.py --workers 24`; see
`BASELINE_SEED_DEPENDENCE.md` for the completed results.

The first two are integration checks, not sufficient statistical campaigns.
The standard second-level assessment is `nist_default.json`: 100 sequences of
1,000,000 bits for each of the 63 synthesized mode/width combinations. The
larger hardware and lane sweeps answer separate parameter questions and should
not be silently pooled with the default comparison.

## Commands

Run regression tests and inspect campaign cost:

```bash
software/run_tests.sh
PYTHONPATH=software/xormap_streams \
  python3 -m xormap_streams plan \
  --spec software/xormap_streams/campaigns/nist_default.json \
  --discard-individual
```

Generate a single NIST-compatible stream:

```bash
PYTHONPATH=software/xormap_streams python3 -m xormap_streams generate \
  --mode chi3 --width 64 --seed 0x1234 --bits 1000000 \
  --word-order msb --selection all --output /tmp/chi3-k64.bin
```

Run a complete campaign with all logical CPUs. The supplied one-command script
plans first, produces ordered bundles, builds the reference program, and runs
all 15 tests:

```bash
software/run_nist_campaign.sh \
  software/xormap_streams/campaigns/nist_default.json results 24
```

The machine has 24 logical CPUs (12 physical cores with SMT). Both generation
and NIST campaign commands therefore default to 24 worker processes. One NIST
reference process is single-threaded, so parallelism is across hardware
configurations; peak useful concurrency cannot exceed the configuration count.

## NIST implementation and parameters

The vendored reference is the corrected 2.1.2 archive published by NIST. Two
audited compatibility changes make the archive's full advertised template
range usable: its m=17--21 files are decompressed, and its hard-coded 148-row
postprocessor uses the actual 2--148 sampled-template count for m=2--21. Test
statistics are unchanged. The
runner supports all 15 official tests and all six parameters exposed by its
interactive menu:

| Parameter flag | Default |
|---|---:|
| `--block-frequency-length` | 128 |
| `--non-overlapping-template-length` | 9 |
| `--overlapping-template-length` | 9 |
| `--approximate-entropy-length` | 10 |
| `--serial-length` | 16 |
| `--linear-complexity-length` | 500 |

Sequence length, number of sequences, selected test list, and all six values
are captured in every `summary.json`. Preflight checks reject combinations
that can overrun or invalidate the C reference and retain warnings for weak
sample sizes, short rank/linear-complexity regimes, template limitations, and
data-dependent random-excursion eligibility.

At defaults, an all-test report contains up to 188 second-level rows: 148 are
non-overlapping templates, 8 are random-excursion states, 18 are excursion
variants, and cumulative sums/serial each contribute two. Each row is parsed
to JSON and CSV. A row passes only when its p-value uniformity is at least
0.0001 and its pass proportion is not starred by the reference program.
Unavailable second-level statistics are `null`/unevaluated, never counted as
failures.

NIST SP 800-22 testing is a statistical screen, not a proof of cryptographic
security, period, unpredictability, or independence. A design that passes
still needs structural analysis and cryptanalysis. Conversely, with many
report rows, occasional false rejections are expected at the fixed 0.01
per-sequence significance level; investigate repeatability and correction for
multiple comparisons rather than ranking designs by a single raw failure
count.

## Verification performed

- All 1,152 existing K64 hardware vector cases pass the new software model
  (128 seeds × 9 modes); `filter` also checks its second pipeline edge.
- Ten automated model/serialization/campaign/report tests pass.
- A 24-worker campaign generated 90 streams across all nine modes; eight quick
  NIST test families produced 90 evaluable rows and zero failed rows.
- The all-15-test integration produced all 188 expected rows on ten 1,000,000
  bit chi3/K64 sequences: 162 evaluable rows passed, 26 excursion rows were
  unevaluated because only eight sequences met excursion eligibility, and no
  evaluable row failed. This validates plumbing only; it is not the final
  100-sequence assessment.
- A non-overlapping-template m=2 integration produced exactly the expected two
  valid report rows, covering the local dynamic-template-count fix.

The expanded 77-configuration hardware/counter matrix has now completed: 7,700
one-megabit sequences and all 15 NIST tests. Results, execution timing, every
failed row, and updated method recommendations are in `NIST_EVALUATION.md`.
Generated bitstreams and raw reports remain ignored by Git because they occupy
about 1.16 GiB; compact validation and documentation are tracked.
