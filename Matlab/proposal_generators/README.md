# Proposal generators

This folder is the organized entry point for every synthesizable XORmap
proposal discussed in the repository and in `pkg/matlab`.

| Generator | Mode | Origin |
|---|---|---|
| `generate_baseline` | `baseline` | Published linear control |
| `generate_ranked_linear` | `ranked_linear` | Minimum-rank control |
| `generate_shear` | `shear` | Minimal one-bit nonlinear proposal |
| `generate_chi3` | `chi3` | Three-bit nonlinear paper proposal |
| `generate_chi` | `chi` | Full blockwise chi proposal |
| `generate_nl_antidiag` | `nl_antidiag` | Early `pkg/matlab/gen_nl_antidiag.m`, t=1 |
| `generate_nlmap` | `nlmap` | `pkg/matlab/Ben_nlmap_gen.m`, t=2 |
| `generate_filter` | `filter` | `pkg/matlab/Ben_filtergen.m` |
| `generate_nlctr` | `nlctr` | `pkg/matlab/Ben_nlctr_gen.m` |

All wrappers use the common, paper-window-checked implementation in
`../Genvhd_xormap.m`, ensuring that every comparison has the exact same marked
anti-diagonal prefix. Generated VHDL is separated by mode under
`../generated/proposals/`.

Generate the full seven-width suite:

```matlab
addpath('/home/arthur/xormapverilog/Matlab/proposal_generators');
generate_all_proposals;
```

This creates 63 self-contained VHDL files under:

```text
Matlab/generated/proposals/
  baseline/  ranked_linear/  shear/  chi3/  chi/
  nl_antidiag/  nlmap/  filter/  nlctr/
```

Generate one method or a custom width list with, for example:

```matlab
generate_chi3([64 128 256]);
generate_proposal('filter',[64 96]);
```

`primitive_completion_data.m` is the audited tap/polynomial table used by the
filter generator. `find_primitive_taps.py` searches for sparse completions and
`verify_primitive_completions.py` independently rechecks every stored
characteristic polynomial for irreducibility and maximum order.

Generate common reference vectors with:

```matlab
generate_reference_vectors(64,128);
```

The full FPGA comparison, measured resource tables, guarantees, caveats, and
reproduction commands are in `../../PROPOSAL_COMPARISON.md`.

The in-column XOR-to-AND promotion is deliberately absent: the package marks
it rejected after exhaustive tests found state collisions and a longest K=16
cycle of only 153 states. It is documented in the final comparison rather than
presented as a usable PRNG generator.
