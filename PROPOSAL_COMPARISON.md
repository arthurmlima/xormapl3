# Complete XORmap proposal FPGA comparison

## Conclusion

**Use `chi3` as the default FPGA implementation.** It is the best practical
area/quality trade-off: it repairs the paper map into a permutation, adds a
real quadratic nonlinear state transition, costs essentially the same as the
linear core after FPGA optimization, and had the best sampled K=16 orbit of
the feedback-only proposals. It does not, however, prove a production-width
period.

The completed 77-configuration, 7.7-Gbit NIST SP 800-22 campaign refines this
choice: `nlmap` has the cleanest observed statistics (2/1,316 failed rows),
while `chi3` has 8/1,316 but remains far smaller and faster. Full `chi` is now
deprioritized because it has 34 failures, including recurring Universal and
template-uniformity failures. See `NIST_EVALUATION.md` for every result and
its interpretation.

Choose `filter` when an exact nonzero-state period of `2^K-1` and
equidistribution matter more than nonlinear feedback. Choose `nlctr` only when
both nonlinear feedback and a formal period floor/no-bad-seed guarantee are
requirements; it is the strongest construction, but not the best default,
because it is much larger and slower.

## Scope

This study consolidates every concrete synthesizable method in
`pkg/matlab` and every method previously implemented in this repository. Every
variant keeps the same checked paper window and immutable cross-complement
anti-diagonal prefix. Modifications occur only after that boundary.

| Mode | Source | State construction | Principal guarantee | Status |
|---|---|---|---|---|
| `baseline` | published control | paper parity map | exact paper logic | synthesized |
| `ranked_linear` | prior discussion | minimum sparse rank repair | linear permutation | synthesized |
| `shear` | prior discussion | rank repair + one quadratic shear | nonlinear permutation | synthesized |
| `chi3` | prior discussion | rank repair + central 3-bit chi | quadratic permutation | synthesized; recommended default |
| `chi` | prior discussion | rank repair + chi over odd blocks | word-wide quadratic permutation | synthesized |
| `nl_antidiag` | `gen_nl_antidiag.m` | two triangular t=1 layers | balanced nonlinear permutation | synthesized |
| `nlmap` | `Ben_nlmap_gen.m` | two triangular t=2 layers | stronger word-wide nonlinear permutation | synthesized |
| `filter` | `Ben_filtergen.m` | primitive linear state + registered t=2 output filter | exact `2^K-1` nonzero period | synthesized |
| `nlctr` | `Ben_nlctr_gen.m` | two degree-4 layers + 64-bit primitive counter | every cycle is a multiple of `2^64-1`; no fixed points | synthesized |

The proposed in-column XOR-to-AND promotion is intentionally not emitted as a
generator. Its exhaustive K=8/12/16 tests found collisions in every tested
configuration and a longest K=16 cycle of only 153/65,536 states. Synthesizing
it would give a resource number for a design already known not to satisfy the
generator requirements.

The package's C-slow retiming, window modulation, and window-placement ideas
are also not counted as implementations: they are future architecture ideas,
not complete proposal generators. C-slow changes the interface to interleaved
streams; window modulation needs a second XOR network and mux; window
placement still needs an optimization objective.

## Generator organization

The common entry points are under `Matlab/proposal_generators/`. Individual
wrappers generate one proposal; `generate_all_proposals.m` produces all nine
modes at K = 64, 96, 128, 160, 192, 224, and 256. The resulting 63 VHDL files
are separated under `Matlab/generated/proposals/<mode>/`.

All wrappers call `Matlab/Genvhd_xormap.m`. This avoids the indexing and paper
window differences between the standalone package sketches and makes the
hardware comparison genuinely like-for-like. The generator asserts the exact
selected anti-diagonals and the minimum `K-rank(A)` repair count.

The nonlinear functions are mapped explicitly to 7-series primitives:

| Construction | Primitive | INIT | Active nonlinear expression |
|---|---|---|---|
| triangular t=1 | LUT3 | `6A` | `self xor (a and b)` |
| triangular t=2 | LUT5 | `956A6A6A` | `self xor (a and b) xor (c and d)` |
| nonlinear counter | LUT6 | `A695665596A9A95A` | `self xor f5(a,b,c,d,e)` |

Explicit LUTs matter. The original 14-term ANF for `f5` synthesized into far
more than one LUT per bit; direct LUT6 truth-table mapping reduced the earlier
K=64 nonlinear-counter result from 502 routed LUTs to about 280 without a
behavioral change.

### Primitive filter completions

The package's early “1–2 extra taps” estimate holds at some widths but is not a
general production-width result. Exact sparse completions found and proved
primitive require between one and five additional taps. Tap pairs below are
zero-based `(output <- raw state)` indices, after the minimum rank repair.

| K | rank taps | extra primitive taps | count |
|---:|---:|---|---:|
| 64 | 1 | `(2<-47), (22<-57), (35<-28)` | 3 |
| 96 | 2 | `(34<-47), (81<-2)` | 2 |
| 128 | 1 | `(59<-75)` | 1 |
| 160 | 1 | `(40<-56), (58<-120)` | 2 |
| 192 | 2 | `(127<-184), (88<-119), (20<-41)` | 3 |
| 224 | 1 | `(47<-105), (2<-60), (55<-41), (158<-183), (111<-139)` | 5 |
| 256 | 1 | `(197<-103), (187<-235), (155<-244), (240<-158)` | 4 |

`primitive_completion_data.m` is the table consumed by MATLAB.
`verify_primitive_completions.py` reconstructs every matrix, obtains its
degree-K characteristic polynomial, proves irreducibility, and checks maximum
order using every prime factor of `2^K-1` from
`pkg/python-verification/facs.json`.

The filter has K state FFs plus K output FFs. Its visible output is one clock
behind the newly updated state: the first `en` after `load` produces the filter
of the loaded word. The filter is a bijection and does not change the primitive
linear orbit.

## Verification

- MATLAB R2026a generated all 63 VHDL files.
- XSIM 2025.2 checked 128 bit-exact K=64 vectors for every mode. The filter
  test additionally checks the next primitive state through its second
  registered filter output.
- The paper matrix and minimum rank repair were independently checked for every
  integer K from 4 through 256; maximum rank deficiency is two.
- Every stored primitive completion at K=16, 32, 64, 96, 128, 160, 192, 224,
  and 256 passed an exact primitivity recheck.
- Every proposal/width combination completed common out-of-context synthesis.

Exhaustive K=16 orbit results are useful for detecting broken maps, but they
are not proofs of production-width periods:

| Mode | distinct images | cycles | longest cycle | state fraction | fixed points |
|---|---:|---:|---:|---:|---:|
| baseline | 32,768 | 2 | 8,191 | 12.50% | 1 |
| ranked linear | 65,536 | 8 | 32,385 | 49.42% | 2 |
| shear | 65,536 | 26 | 25,798 | 39.36% | 2 |
| chi3 | 65,536 | 8 | 55,936 | 85.35% | 2 |
| full chi | 65,536 | 12 | 24,593 | 37.53% | 1 |
| nl_antidiag | 65,536 | 10 | 36,305 | 55.40% | 1 |
| nlmap | 65,536 | 14 | 19,739 | 30.12% | 1 |
| filter state | 65,536 | 2 | 65,535 | 100.00% excluding zero | 1 |

`nlctr` has a separate counter state, so a K-bit-only table row would not
describe its actual state space. Its period statement is algebraic: returning
to a combined state requires the primitive counter to return, hence every
cycle length is a multiple of `2^64-1`.

## FPGA methodology

All hardware results use Vivado 2025.2, part `xc7z007sclg225-1`, VHDL-2008,
out-of-context mode, and a common 10 ns clock constraint. The complete table
uses post-synthesis resource counts. K=64 was additionally optimized, placed,
and routed for comparable physical timing. Fmax is `1000 / routed data-path
delay`; it is an estimate from that implementation, not timing closure at a
separately swept maximum constraint. BRAM and DSP use are zero throughout.

## K=64 routed comparison

| Mode | LUT | FF | path (ns) | est. Fmax (MHz) | throughput (Gb/s) | 100 MHz met |
|---|---:|---:|---:|---:|---:|:---:|
| baseline | 128 | 64 | 5.290 | 189.036 | 12.098 | yes |
| ranked linear | 132 | 64 | 5.522 | 181.094 | 11.590 | yes |
| shear | 123 | 64 | 6.366 | 157.085 | 10.053 | yes |
| **chi3** | **125** | **64** | **5.938** | **168.407** | **10.778** | **yes** |
| full chi | 178 | 64 | 6.287 | 159.058 | 10.180 | yes |
| nl_antidiag | 189 | 64 | 8.388 | 119.218 | 7.630 | yes |
| nlmap | 246 | 64 | 8.121 | 123.138 | 7.881 | yes |
| filter | 179 | 128 | 6.031 | 165.810 | 10.612 | yes |
| nlctr | 280 | 128 | 8.373 | 119.432 | 7.644 | yes |

At K=64, `chi3` is 3 LUTs smaller than the baseline after physical
optimization and has the same FF count, while still being a nonlinear
permutation. This small negative “overhead” is synthesis factoring, not a claim
that nonlinear gates have negative cost. Relative to `chi3`, the filter uses
43% more LUTs and twice the FFs but retains nearly the same routed rate. The
counter construction uses 124% more LUTs, twice the FFs, and is 29% slower;
that is the cost of its stronger in-loop nonlinearity and formal period floor.

## Complete synthesis scaling

Each cell is `LUT / FF`. Unrouted timing estimates remain in the machine CSV;
the routed K=64 table above is the timing comparison to use.

| Mode | 64 | 96 | 128 | 160 | 192 | 224 | 256 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `baseline` | 129 / 64 | 185 / 96 | 236 / 128 | 310 / 160 | 368 / 192 | 435 / 224 | 499 / 256 |
| `ranked_linear` | 132 / 64 | 186 / 96 | 237 / 128 | 303 / 160 | 361 / 192 | 436 / 224 | 502 / 256 |
| `shear` | 123 / 64 | 196 / 96 | 255 / 128 | 305 / 160 | 379 / 192 | 422 / 224 | 473 / 256 |
| `chi3` | 125 / 64 | 189 / 96 | 243 / 128 | 307 / 160 | 365 / 192 | 432 / 224 | 489 / 256 |
| `chi` | 178 / 64 | 241 / 96 | 321 / 128 | 403 / 160 | 488 / 192 | 571 / 224 | 661 / 256 |
| `nl_antidiag` | 250 / 64 | 384 / 96 | 509 / 128 | 653 / 160 | 923 / 192 | 932 / 224 | 1028 / 256 |
| `nlmap` | 246 / 64 | 380 / 96 | 505 / 128 | 649 / 160 | 919 / 192 | 896 / 224 | 1024 / 256 |
| `filter` | 179 / 128 | 276 / 192 | 356 / 256 | 473 / 320 | 562 / 384 | 671 / 448 | 743 / 512 |
| `nlctr` | 281 / 128 | 417 / 160 | 530 / 192 | 673 / 224 | 958 / 256 | 909 / 288 | 1035 / 320 |

The non-monotonic LUT points are legal synthesis outcomes: logic factoring and
the two-tap rank-repair widths change the optimized network. They should not be
smoothed or replaced with an arithmetic LUT model.

Detailed reports are under `results/vivado/proposals/vivado_synth/` and
`results/vivado/proposals/vivado_route/`. Machine-readable summaries are
`results/vivado/proposals/synthesis_resources.csv` and
`results/vivado/proposals/k64_routed_resources.csv`.

## Selection guide

| Requirement | Choice | Reason |
|---|---|---|
| best default FPGA trade-off | `chi3` | near-linear-core area, nonlinear permutation, strongest sampled feedback-only K=16 orbit |
| smallest nonlinear circuit | `shear` | one nonlinear bit, but weak diffusion and no period result |
| exact paper control | `baseline` | fidelity only; it is rank deficient at the checked widths |
| full nonzero period and equidistribution | `filter` | primitive state gives exactly `2^K-1`; registered output is nonlinear |
| nonlinear feedback plus formal period floor | `nlctr` | strongest guarantees and any visible seed, at the largest cost |
| broad nonlinear feedback without private state | `nl_antidiag`/`nlmap` | structurally bijective and balanced, but worse FPGA Pareto point than chi3 and no period proof |

None of these generators is claimed cryptographically secure. In particular,
the filter exposes K nonlinear functions of a K-bit linear state every clock,
and the small-state/exhaustive statistics are not substitutes for statistical
test suites, cryptanalysis, or production-width orbit proofs.

## Reproduction

Generate all VHDL:

```matlab
addpath('/home/arthur/xormapverilog/Matlab/proposal_generators');
generate_all_proposals;
```

Recheck primitive completions and run K=64 reference simulation:

```bash
Matlab/proposal_generators/verify_primitive_completions.py
vivado/run_proposal_behavioral.sh 64 128
```

Run and collect the full synthesis matrix, then route and collect K=64:

```bash
vivado/run_proposal_synthesis_parallel.sh 10 \
  results/vivado/proposals/vivado_synth xc7z007sclg225-1
vivado/collect_proposal_synthesis.sh results/vivado/proposals/vivado_synth \
  results/vivado/proposals/synthesis_resources.csv

vivado/run_proposal_k64_route_parallel.sh 10 \
  results/vivado/proposals/vivado_route xc7z007sclg225-1
vivado/collect_proposal_route.sh results/vivado/proposals/vivado_route \
  results/vivado/proposals/k64_routed_resources.csv
```
