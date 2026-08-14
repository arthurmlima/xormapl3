# Rank-completed chi3 XORmap PRNG

## Implemented architecture

`Matlab/Genvhd_xormap.m` now generates the rank-completed `chi3` design by
default.  It retains the paper's cross-complement pairs, anti-diagonal parity
reductions, and Equation (5) output window without modification.  After the
marked anti-diagonal boundary, it:

1. computes the minimum number `d_K = K-rank(A_K)` of raw-state XOR taps;
2. selects those taps automatically by binary row reduction; and
3. applies cyclic chi to the three bits centred on `D_(K-1)`.

For central bits `h`, `m`, and `l`, the local layer is

```text
v_h = u_h xor ((not u_m) and u_l)
v_m = u_m xor ((not u_l) and u_h)
v_l = u_l xor ((not u_h) and u_m)
```

All other bits pass through.  The completed linear map is nonsingular and the
three-bit chi map is a quadratic permutation, so their composition is a
degree-two permutation of the complete `K`-bit state space.  The all-zero state
remains fixed and must be rejected as a seed.

The generator accepts every integer `4 <= K <= 256`.  An exhaustive generation
sweep over this range found a maximum of two completion taps.  The seven paper
widths use one tap except `K=96` and `K=192`, which use two.

## Paper-width hardware results

The following configurations were implemented for `xc7z007sclg225-1` using
Vivado 2025.2.  Every run uses the same 10-ns constraint and implementation
directives.  Power activity comes from post-route SDF timing simulation after
100 warm-up cycles over a common 1,000-cycle window at 100 MHz.  Every SAIF
annotated 100% of implemented nets and obtained High confidence.

| K | taps | Slice LUTs | FF | DSP | path (ns) | est. Fmax (MHz) | throughput (Gbps) | Vccint dynamic (mW) | pJ/bit at 100 MHz |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 64  | 1 | 125 | 64  | 0 | 5.938 | 168.407 | 10.778 | 21.325  | 3.332 |
| 96  | 2 | 188 | 96  | 0 | 7.263 | 137.684 | 13.218 | 41.865  | 4.361 |
| 128 | 1 | 242 | 128 | 0 | 8.077 | 123.808 | 15.847 | 74.112  | 5.790 |
| 160 | 1 | 305 | 160 | 0 | 8.871 | 112.727 | 18.036 | 103.477 | 6.467 |
| 192 | 2 | 367 | 192 | 0 | 9.258 | 108.015 | 20.739 | 135.247 | 7.044 |
| 224 | 1 | 440 | 224 | 0 | 9.098 | 109.914 | 24.621 | 169.231 | 7.555 |
| 256 | 1 | 493 | 256 | 0 | 9.239 | 108.237 | 27.709 | 194.800 | 7.609 |

The machine-readable summary is
[`results/vivado/summaries/vivado_chi3_all_widths.csv`](results/vivado/summaries/vivado_chi3_all_widths.csv), and
the detailed timing, utilization, SAIF, and power reports are under
[`results/vivado/`](results/vivado/).

These are out-of-context core results.  Estimated `Fmax` is derived from the
post-route critical path, while power and energy use the fixed 100-MHz activity
window.  They must not be presented as simultaneous measurements at `Fmax` or
mixed directly with board-level figures produced by a different methodology.

## Validation

- The rank and minimum tap count were checked for every integer width from 4
  through 256.
- MATLAB reference vectors pass VHDL simulation at the lower supported width,
  the two-tap case, and the maximum paper width.
- Exhaustive `K=16` enumeration visits all 65,536 images, yielding eight cycles;
  the largest contains 55,936 states (85.35%).
- All seven paper widths synthesize and route without DSP or block-memory use.

These checks establish nonlinearity, state-space bijectivity, implementability,
and the measured small-width cycle structure.  They do not by themselves prove
cryptographic security or a general full-period result.

## Reproduction

Generate the paper VHDL files:

```matlab
cd('/home/arthur/xormapverilog/Matlab');
generate_paper_designs;
```

Run one implementation and routed-activity power measurement:

```bash
vivado/run_power_flow.sh \
  Matlab/generated/Ben_xormap_64_chi3.vhd Ben_xormap_64_chi3 64 \
  results/vivado/k64_chi3 10
```

Collect the complete width sweep:

```bash
vivado/collect_width_sweep.sh 10 results/vivado \
  results/vivado/summaries/vivado_chi3_all_widths.csv
```

The editable manuscript is
[`paper/26tcasii/Main.tex`](paper/26tcasii/Main.tex), its replacement Figure 2
is [`paper/26tcasii/Figure_rtl_chi3.tex`](paper/26tcasii/Figure_rtl_chi3.tex),
and the compiled manuscript is
[`paper/26tcasii/Main.pdf`](paper/26tcasii/Main.pdf).
