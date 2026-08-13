# Anti-Diagonal PRNG — Proposed Maps

> **FPGA follow-up:** the package proposals have now been integrated, executed,
> verified, and synthesized across K=64–256. See
> [`../PROPOSAL_COMPARISON.md`](../PROPOSAL_COMPARISON.md) for measured results
> and the updated recommendation. The estimates below are retained as the
> original proposal record.

Companion code for a design exploration around the windowed anti-diagonal
reduction (XORmap / MDCS lineage). Five candidate maps were considered; three
are implemented as MATLAB VHDL generators, one was tested and rejected, and one
is the published baseline.

**Read this first: what is and is not verified.**

| Claim type | Status |
|---|---|
| Boolean/algebraic properties (bijectivity, balance, degree, nonlinearity, cycles, period) | Verified exhaustively in Python at K = 8–16 |
| Primitivity of characteristic polynomials and LFSR taps | Verified computationally |
| MATLAB generator code paths | **Never executed** — no MATLAB in the authoring environment |
| Every LUT, MHz, mW and pJ/bit figure | **Estimated** — arithmetic on published tables, no synthesis run |

One earlier gate-level LUT model was off by 10× against the published Table I
and was discarded. Treat all hardware numbers as hypotheses to be checked in
Vivado, not results.

---

## The five maps

### 0. Baseline — published XORmap (not in this package)

`b_{n+1} = A_k b_n`, where each output bit is the parity of one anti-diagonal
`D_ell` in the window `W_k`. Purely linear over GF(2): **algebraic degree 1**.

Worth stating plainly, because it shapes everything below: the published design
is a linear recurrence. Its chaos content is in the *derivation* (it descends
algebraically from the logistic map) rather than the *dynamics*. The carry-free
parity reduction is exactly what discards the nonlinearity — in the original
carry-propagating MDCS, algebraic degree grows toward the MSBs as carries
accumulate; collapsing each anti-diagonal mod 2 flattens that to degree 1.

### 1. Rejected — nonlinearity inside the anti-diagonal columns

The first idea explored: promote some pairs `(r,c)` in each `D_ell` from
`b_r XOR b_c` to `b_r AND b_c`, restoring balance with a free variable.

The balance theorem is sound and unconditional: for `f = g(b_S) XOR b_m` with
`m` not in `S`, pairing inputs on bit `m` gives complementary outputs, so `f` is
exactly balanced whatever `g` is.

**But it destroys the generator.** Exhaustive test at K = 8/12/16, t = 1/2/3:
balance held every time, bijectivity failed every time, and the longest cycle at
K = 16 collapsed to **153 of 65,536 states (0.23%)** — `O(sqrt(N))`, the
signature of a random function rather than a permutation.

Two structural findings came out of this and are worth keeping:

- **Free-bit parity law.** The central anti-diagonal `D_{k-1}` consists of pairs
  `(r, k+1-r)`. For odd `k` these miss exactly the midpoint `(k+1)/2`; for even
  `k` they cover `{1..k}` completely. So a free balancing variable exists in
  every column *except* the longest one at even `k` — and every target width
  (64, 96, 128, 192, 256) is even.
- `b_0` is the integer position of `0.b1b2...bk`, identically zero, never a
  state variable. It cannot serve as a free variable.

Code: `python-verification/deadend_incolumn_*.py`

### 2. `Ben_nlmap_gen.m` — triangular in-loop (the "chaos-like" branch)

Anti-diagonal core unchanged → GF(2) rank completion → two strictly triangular
chi-style layers inside the feedback path.

    v_i = u_i XOR g_i(u_{>i})

Both guarantees are structural, not checked:
- **Balance**: `u_i` never appears in `g_i`, so pairing on `u_i` gives
  complementary outputs → weight exactly `2^(K-1)`.
- **Bijectivity**: strict triangularity → invert by back-substitution from the
  top bit down. Holds for *any* `g_i`.

Measured (K = 12/14/16, exhaustive): bijective and exactly balanced in every
configuration; worst pairwise bit correlation 0.5000; degree 2–4 at t = 2;
minimum nonlinearity 0.69 of the `2^(K-1)` ceiling.

**Ordering matters.** Rank completion must run while the map is still linear —
once nonlinearity is in, there is no matrix and rank is undefined.

**Cycle length is a lottery.** Across variants (rotation, AND spacing, layer
count, t) the longest cycle ranged 28%–97% with no ordering stable across K.
This is ordinary random-permutation variance (expected ~62%). It is *selected*,
not tuned: sweep `VARIANT`, measure, keep a good draw. The published χ₃ figure
of 85.35% is one draw from the same distribution.

This is the most chaos-like of the candidates: autonomous nonlinear iteration
with an irregular orbit decomposition, which is what a discretised chaotic map
actually looks like.

### 3. `Ben_filtergen.m` + `primitivity_data.m` — filter generator

The opposite trade. Keep the state engine purely **linear**, but complete `A_k`
so its characteristic polynomial is **primitive** rather than merely full rank.
Then apply the nonlinearity as a feed-forward output filter that never touches
the state.

**Proposed generalisation of the paper's Theorem 2**: minimum *rank* completion
buys a bijection; minimum *primitivity* completion buys a single cycle of length
`2^k - 1`. Same tap mechanism, strictly stronger guarantee. Found with 1–2 extra
taps beyond rank completion (K = 16: 2 taps; K = 32: 1 tap), within a few dozen
random trials — primitive polynomials have density `phi(2^k-1)/(k·2^k)`, about
1.5–3%.

Verified end-to-end at K = 16:
- state returns to seed after exactly `2^16 - 1` steps
- **all 65,535 nonzero words appear exactly once per period** (perfect k-bit
  equidistribution — a bijective filter maps a full-period state sequence onto a
  permutation of the nonzero words)
- linear complexity of an output bit: **16 → 136**, exactly
  `C(16,1)+C(16,2)`, the ceiling for a degree-2 filter

Because the filter sits *outside* the feedback loop, `f_max` and throughput
should be unchanged — the register-to-register path is still the anti-diagonal
network alone.

`primitivity_data.m` holds precomputed exponents `(2^k-1)/p` as binary strings
for k ∈ {16, 32, 64, 96, 128, 160, 192, 224, 256}, because MATLAB has no native
big-integer arithmetic. Square-and-multiply walks the strings directly.

**Caveats.** Not cryptographically usable — k filtered bits per clock from a
k-bit linear state is exposed to algebraic attack. A single triangular filter
layer leaves the top 4 bits affine (98.4% coverage at K = 256). And this branch
gives up the chaos framing entirely: one algebraically perfect cycle is the
opposite of chaotic orbit structure.

### 4. `Ben_nlctr_gen.m` — nonlinear feedback + counter (recommended)

The synthesis of branches 2 and 3, and the best cost/benefit found.

    T(b, c) = ( F(b) XOR c , sigma(c) )

with `sigma` a primitive LFSR of period `P`. If `T^n(s) = s` then
`sigma^n(c) = c`, so **P divides n**: every cycle length is a multiple of `P`.
That is a *proved lower bound on the period* with `F` still fully nonlinear —
which resolves the branch-2 lottery without becoming branch 3.

It also **removes every fixed point**, so the all-zero state problem disappears
and any seed is valid.

Also upgrades the nonlinear primitive. `v_i = u_i XOR f(u_{i+1..i+5})` uses
exactly six LUT inputs — one LUT6, the same cost as AND-pairs. `f` was searched
for maximal nonlinearity: **nl = 12, the ceiling for 5 variables**, at
**degree 4**. (The AND-pair version already achieved nl = 12, so the gain is
purely algebraic degree, and it is free.)

Verified exhaustively at K = 12, m = 5 (all `2^12` states, all 126,976 valid
combined states):
- `F` bijective, per-bit balanced, **degree 4–9**, nl 0.625–0.922 of ceiling
- `T` bijective, **all cycle lengths multiples of P**, shortest = P exactly,
  **0 fixed points**
- LFSR tap sets for m = 16, 32, 64 verified primitive

---

## Choosing between them

| | Baseline | 2. In-loop | 3. Filter | 4. Counter |
|---|---|---|---|---|
| Degree | 1 | 2–4 | 1 state / 2 out | 4–9 |
| Bijective | — | yes | yes | yes |
| Period | unstated | sampled | `2^k - 1` proved | `>= 2^m - 1` proved |
| Fixed points | — | all-zero | all-zero | none |
| Equidistribution | — | — | perfect, proved | — |
| Nonlinearity in loop | no | yes | **no** | yes |
| Est. LUTs @256 | 472 | ~980 | ~745 | ~980 |
| Est. f_max | 109 MHz | ~95 | 109 (filter off loop) | ~95 |

- Want the **cheapest** generator: keep the baseline.
- Want a **stated period and high linear complexity**: branch 3.
- Want to keep the **chaos framing** honest: branch 2 or 4.
- Want the **best overall**: branch 4 — nonlinear loop, proved period bound, no
  bad seeds, highest degree.

---

## Not implemented

- **C-slow retiming** to recover the ~109→95 MHz loss on branches 2 and 4
  (insert a register between layers, interleave two independent states;
  restores `f_max` at the cost of K flip-flops, same LUTs). Changes RTL
  semantics to two streams — not written, not tested.
- **Window modulation** (counter-selected window offset). Sketched, then walked
  back: two genuinely different windows means two XOR networks plus a mux, close
  to 2× the core, not the 1 LUT/bit originally claimed.
- **Window placement optimisation** — the paper's own outlook names this. With a
  state register in the loop, the window offset now determines `d_k` and the
  diffusion properties, not just maximal anti-diagonal length.

## Open gap

Everything is verified at K ≤ 16. Production widths are 64–256, where the state
space cannot be enumerated. Branches 3 and 4 close this with algebraic period
guarantees; branch 2 does not, and there you can only run N steps and report
that no repeat occurred. That step from *proved* to *sampled* is the real
methodological cost of putting nonlinearity in the loop without a counter.

---

## Layout

    matlab/
      Ben_nlctr_gen.m        branch 4 — recommended
      Ben_nlmap_gen.m        branch 2
      Ben_filtergen.m        branch 3   (needs primitivity_data.m)
      primitivity_data.m     precomputed (2^k-1)/p exponents
      verify_nl_antidiag.m   exhaustive checker, K <= 20
      gen_nl_antidiag.m      standalone early version, superseded

    python-verification/
      free.py, rule.py       free-bit sets, parity law
      tri.py                 triangular layer: bijectivity, balance, cycles
      char.py, multi.py      ANF degree, nonlinearity, correlation, t-sweep
      prim.py                GF(2) polys, irreducibility, primitivity
      cost.py                LUT packing model (KNOWN 10x OFF — kept as a record)
      deadend_incolumn_*.py  the rejected in-column promotion
      f5.json                ANF of the degree-4 5-input function
      facs.json              factorisations of 2^k - 1

The MATLAB generators expect `demo_chunks`, `extract_3section` and
`pretty_func` from the original toolchain, and read the same `M` cell array
(`M{j,i} = [x y]` → `x_reg(x-1)`, column `Colum_indx` → output bit
`K - Colum_indx`).

**Known guess in the MATLAB**: the original script drives pair signals over
columns `C-K+1:C` but consumes them over `1:K`. These agree only when `C == K`.
All generators here use `1:K` consistently; if `extract_3section` returns extra
columns, that indexing may need revisiting.
