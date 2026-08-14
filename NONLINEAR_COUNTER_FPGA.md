# Counter-backed nonlinear XORmap FPGA implementation

## Implemented suggestion

The recommended `Ben_nlctr_gen.m` proposal under `pkg/matlab` has been
integrated into the established, paper-window-aware generator
`Matlab/Genvhd_xormap.m` as mode `nlctr`.

The implementation preserves the generated cross-complement and
anti-diagonal prefix exactly. After that marked boundary it applies:

1. the existing minimum GF(2) rank completion;
2. an ascending triangular nonlinear layer;
3. a descending triangular nonlinear layer;
4. injection of a private 64-bit primitive LFSR state into the low 64 bits.

Each nonlinear bit is

```text
y = self xor f5(control_0, ..., control_4)
```

where `f5` is the degree-4, five-input ANF supplied by the package. The
six-input truth table is instantiated directly as a Xilinx `LUT6` with
`INIT = A695665596A9A95A`. This preserves the proposed Boolean function while
forcing each active nonlinear-layer bit into one LUT6 primitive.

The 64-bit LFSR uses the package taps `[64 63 61 60]`. Its nonzero state has
period `2^64-1`. If the combined generator returns to a previous state after
`n` clocks, the LFSR must also have returned, so `2^64-1` divides `n`. Thus the
reachable combined-state cycles have a proved period floor of `2^64-1`, and
the all-zero visible seed is permitted because the private LFSR removes fixed
points.

## Routed FPGA resources

Vivado 2025.2 implemented every width out of context for
`xc7z007sclg225-1`, with the repository's common 10 ns constraint and flow.
The table reports post-route utilization and data-path delay. Fmax is
`1000 / delay`; it is an estimate from this implementation, not a separately
closed timing constraint.

| K | LUTs | FFs | BRAM | DSPs | path (ns) | est. Fmax (MHz) | throughput (Gb/s) | 100 MHz met |
|---:|---:|---:|---:|---:|---:|---:|---:|:---:|
| 64  | 280  | 128 | 0 | 0 | 8.373  | 119.432 | 7.644  | yes |
| 96  | 416  | 160 | 0 | 0 | 9.010  | 110.988 | 10.655 | yes |
| 128 | 531  | 192 | 0 | 0 | 9.529  | 104.943 | 13.433 | yes |
| 160 | 700  | 224 | 0 | 0 | 9.649  | 103.638 | 16.582 | yes |
| 192 | 970  | 256 | 0 | 0 | 9.829  | 101.740 | 19.534 | yes |
| 224 | 991  | 288 | 0 | 0 | 11.659 | 85.771  | 19.213 | no |
| 256 | 1131 | 321 | 0 | 0 | 11.347 | 88.129  | 22.561 | no |

The extra routed FF at K=256 is introduced by implementation optimization;
the synthesized logical register count is `K+64 = 320`.

Against the existing routed `chi3` results, the nonlinear-counter variant
uses 119–164% more LUTs and exactly 64 more logical FFs. At K=64 the comparison
is 280 versus 125 LUTs and 128 versus 64 FFs. At K=256 it is 1131 versus 493
LUTs and 321 versus 256 routed FFs. This is a substantial price for applying
nonlinearity across nearly the full word twice and adding a provable period
anchor; it is not a minimal-area replacement for `chi3`.

## Important synthesis finding

The package estimated that the degree-4 function would cost one LUT6 per bit,
but its emitted 14-term ANF did not map that way in this flow. The first K=64
experiment consumed 502 routed LUTs even after Vivado optimization (602 cells
at the initial synthesis report). Explicit LUT6 truth-table mapping reduced
the corrected routed result to 280 LUTs without changing behavior. Hardware
cost claims for this function should therefore use the LUT6-mapped generator,
not the original ANF text.

## Verification and reproduction

- MATLAB R2026a executed the generator for all seven paper widths.
- XSIM checked 128 bit-exact one-step vectors at K=64, including reset, load,
  enable, nonlinear LUT behavior, and first counter injection.
- All seven implementations completed synthesis, placement, and routing with
  zero errors, zero DSPs, and zero block RAMs.
- K=64 through K=192 meet the 10 ns constraint. K=224 and K=256 do not; the
  table reports their actual post-route path estimates.

Generate the VHDL:

```matlab
cd('/home/arthur/xormapverilog/Matlab');
generate_nlctr_designs;
```

Run the complete resource sweep and collect its CSV:

```bash
vivado/run_nlctr_resource_sweep.sh 10 results/vivado xc7z007sclg225-1
vivado/collect_nlctr_resources.sh results/vivado \
  results/vivado/summaries/vivado_nlctr_resources.csv
```

The machine-readable summary is `results/vivado/summaries/vivado_nlctr_resources.csv`; detailed
reports are under `results/vivado/k*_nlctr_lut6/`.

These runs measure FPGA resources and vectorless power only. A routed SAIF
activity run was not performed for this new variant, so no measured dynamic
energy claim is made here.
