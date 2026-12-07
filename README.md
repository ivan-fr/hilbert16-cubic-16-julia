# Independent Julia (`Arblib.jl` / FLINT-Arb) Verification of $H(3) \ge 16$

[![CI](https://github.com/ivan-fr/hilbert16-cubic-16-julia/actions/workflows/ci.yml/badge.svg)](https://github.com/ivan-fr/hilbert16-cubic-16-julia/actions/workflows/ci.yml)

**Author:** Ivan Besevic (Independent Researcher — ORCID `0009-0004-4124-1465`)
**Primary Repository (Lean 4.36.0 + Python `mpmath.iv`):** [ivan-fr/hilbert16-cubic-16](https://github.com/ivan-fr/hilbert16-cubic-16)
**Zenodo Archive:** [10.5281/zenodo.24905279](https://zenodo.org/records/24905279) (DOI `10.5281/zenodo.24905279`)
**HexagonMath Preprint:** [hexagonmath.org/2612.00592](https://hexagonmath.org/2612.00592)
**AI Research Collaboration:** Crediting **Google Gemini Neon** for algebraic discovery, continuation, and independent cross-verification engineering.

---

## Overview

This standalone repository provides a **100% independent cross-language, cross-arithmetic-engine computer-assisted verification** in **Julia** using **`Arblib.jl` / FLINT-Arb** rigorous arbitrary-precision ball arithmetic of the explicit constructive lower bound

$$H(3) \ge 16 \qquad \bigl(\text{configuration } 3 \supset (7 \cup 6)\bigr)$$

for Hilbert's 16th problem in degree 3.

It verifies the **exact byte-for-byte witness** (`data/witness.json`, SHA-256 `4cc48a3c26370b6d581fad2cd3bbca04a223947492b3a2a3bfb85e720173adbd`) from [ivan-fr/hilbert16-cubic-16](https://github.com/ivan-fr/hilbert16-cubic-16), sharing **zero code, zero runtime, and zero arithmetic libraries** with the primary Python `mpmath.iv` verifier.

---

## Certified 16-Cycle Summary (Julia 1.11 + `Arblib.jl` / FLINT-Arb CI)

All **18 / 18 GitHub Actions CI jobs** (1 exact cubic witness audit + 16 independent cycle certifications + 1 global `120 / 120` pairwise 2D tube disjointness audit) pass with:

- **Witness SHA-256**: `4cc48a3c26370b6d581fad2cd3bbca04a223947492b3a2a3bfb85e720173adbd` (byte-exact match with `hilbert16-cubic-16/verifier/witness.json`)
- **Certified limit cycles**: `16 / 16` (100% strictly hyperbolic, 100% minimal period on $y = 0$)
- **Strictly 2D-disjoint tube pairs**: `120 / 120` (full box-vs-box 2D tube separation, zero tolerance hacks; global minimum certified 2D gap `6.5033e-05` between `L1` and `L2`)
- **Global maximum Krawczyk contraction**: $q_{\max} = 1.1285 \times 10^{-3} < 1$
- **Global maximum Krawczyk box radius**: $r_{\max} = 5.8294 \times 10^{-17}$

| # | Cycle | Precision | $x_0$ ($y_0 = 0$) | Period $T$ | Krawczyk $q$ | Radius $r$ | $\rho - 1$ Enclosure | Stability | 2D Tubes | CI Time |
|---:|---|---:|---:|---:|---:|---:|---|:---:|---:|---:|
| 1 | `R1` | 448-bit | `+1.0002498846` | `6.2831884` | `1.30e-07` | `9.13e-44` | `[+3.657e-33, +3.657e-33]` | Unstable | 188 | 4.66 s |
| 2 | `R2` | 448-bit | `+1.0004895511` | `6.2831971` | `1.29e-07` | `2.59e-43` | `[-1.039e-32, -1.039e-32]` | Stable | 196 | 4.77 s |
| 3 | `R3` | 448-bit | `+1.0009582449` | `6.2832306` | `1.29e-07` | `3.55e-42` | `[+1.427e-31, +1.427e-31]` | Unstable | 196 | 4.81 s |
| 4 | `R4` | 448-bit | `+1.0018729561` | `6.2833588` | `1.31e-07` | `1.96e-40` | `[-7.933e-30, -7.933e-30]` | Stable | 188 | 5.90 s |
| 5 | `R5` | 384-bit | `+1.0036513365` | `6.2838493` | `1.29e-07` | `4.23e-38` | `[+1.726e-27, +1.726e-27]` | Unstable | 204 | 4.49 s |
| 6 | `R6` | 384-bit | `+1.0069739216` | `6.2856404` | `1.29e-07` | `3.27e-35` | `[-1.361e-24, -1.361e-24]` | Stable | 266 | 5.17 s |
| 7 | `R7` | 320-bit | `+1.0154550263` | `6.2957154` | `1.38e-07` | `5.09e-31` | `[+3.333e-20, +3.333e-20]` | Unstable | 235 | 3.68 s |
| 8 | `L1` | 448-bit | `-0.9994501775` | `1.6761463` | `1.19e-06` | `2.49e-43` | `[-6.214e-32, -6.214e-32]` | Stable | 90 | 3.56 s |
| 9 | `L2` | 448-bit | `-0.9988000607` | `1.6761507` | `1.09e-06` | `9.31e-43` | `[+2.325e-31, +2.325e-31]` | Unstable | 94 | 2.53 s |
| 10 | `L3` | 448-bit | `-0.9973986682` | `1.6761715` | `1.16e-06` | `1.94e-41` | `[-4.865e-30, -4.865e-30]` | Stable | 94 | 4.08 s |
| 11 | `L4` | 384-bit | `-0.9943906036` | `1.6762673` | `1.15e-06` | `1.90e-39` | `[+4.819e-28, +4.819e-28]` | Unstable | 93 | 2.91 s |
| 12 | `L5` | 384-bit | `-0.9879673057` | `1.6767047` | `1.22e-06` | `8.56e-37` | `[-2.217e-25, -2.217e-25]` | Stable | 86 | 2.86 s |
| 13 | `L6` | 320-bit | `-0.9738708329` | `1.6787584` | `9.48e-07` | `2.33e-33` | `[+6.277e-22, +6.277e-22]` | Unstable | 125 | 3.62 s |
| 14 | `Outer1` | 256-bit | `+1.1019806580` | `11.1965089` | `1.13e-03` | `5.83e-17` | `[-4.634e-04, -4.634e-04]` | Stable | 1096 | 2.94 s |
| 15 | `Outer2` | 256-bit | `+1.1205987085` | `7.9686799` | `3.68e-06` | `5.75e-17` | `[+1.120e-03, +1.120e-03]` | Unstable | 1098 | 3.17 s |
| 16 | `Outer3` | 256-bit | `+1.1656668302` | `6.2474745` | `1.75e-08` | `1.85e-18` | `[-2.424e-02, -2.424e-02]` | Stable | 1181 | 3.90 s |

---

## Rigorous Verification Pipeline (FLINT-Arb Ball Arithmetic)

For every one of the 16 limit cycles (`R1..R7`, `L1..L6`, `Outer1..3`):

1. **Witness Integrity & Exact Cubic Audit (`scripts/audit_witness.jl`)**:
   - SHA-256 verification of `data/witness.json` (`4cc48a3c26370b6d581fad2cd3bbca04a223947492b3a2a3bfb85e720173adbd`).
   - Exact `Rational{BigInt}` verification that $\deg P = \deg Q = 3$ (10 monomials each), every denominator is an exact power of $2$, every coefficient converts to an **exact zero-radius `Arb` ball** (`Arblib.isexact`), $(\pm 1, 0)$ are exact equilibria, $(+1, 0)$ is a strictly attracting focus ($\operatorname{tr} \approx -8.646 \times 10^{-34} < 0$, $\det = 1 > 0$), and $(-1, 0)$ is a strictly repelling focus ($\operatorname{tr} \approx +4.974 \times 10^{-32} > 0$, $\det \approx 14.052 > 0$).
2. **High-Order Coupled Taylor Jet & Picard–Lindelöf Enclosure (`src/Hilbert16Cubic16Arb.jl`)**:
   - Dedicated cubic order-16 to order-48 Taylor-jet recurrence for state $(x, y)$ and $2 \times 2$ variational matrix $V$ in FLINT-Arb ball arithmetic (`256`–`448` bits).
   - Rigorous Mean-Value centered-form vector field evaluation $f(B) \subseteq f(m) + Df(B)(B - m)$ to eliminate monomial cancellation wrapping near $(\pm 1, 0)$.
   - Strict Picard–Lindelöf step enclosure $X_0 + [0, h]\,f(B) \subset \operatorname{int}(B)$ certified via `Arblib.contains_interior` for both state and variational equations, plus rigorous order-$(p+1)$ Taylor–Lagrange remainder enclosures.
3. **2D Lohner QR Centered-Form Propagation**:
   - Multi-shooting across $M \in \{4, 8\}$ segments over exact dyadic time ticks $k / 2^{40}$ with orthogonal floating-point preconditioner frames $Q_k$ and rigorous `Arb` inverses $Q_k^{-1}$.
4. **Sound Krawczyk–Banach Existence & Uniqueness Certification**:
   - Strict upper-bound norm extraction via `Arblib.abs_ubound(Arf, ...)` / `Arblib.ubound(Arf, ...)` (never relying on overlapping-interval negation), certifying both $q_{\mathrm{hi}} < 1$ and $y_{\mathrm{hi}} + q_{\mathrm{hi}}\,r < r$ strictly in exact `Arf` arithmetic.
5. **Strict Hyperbolicity (Liouville Floquet Multiplier)**:
   - Certified $\rho = \prod_{k=1}^M \det V_k(B)$ with $0 \notin [\rho - 1]$ (`Arblib.ispositive(rho - 1)` for unstable, `Arblib.isnegative(rho - 1) && Arblib.ispositive(rho)` for stable).
6. **Minimal-Period Certification**:
   - Certified transversality $n^\top f(B_0) \ne 0$ on $y = 0$, strictly monotonic departure/arrival tube prefixes/suffixes, and strict 2D disjointness (`iszero(Arblib.overlaps(...))`) between $B_0$ and every interior tube box.
7. **Global Pairwise 2D Tube Disjointness (`scripts/check_disjoint.jl`, `120 / 120` Pairs)**:
   - Every pair of certified 2D Picard–Lindelöf orbit tubes across all $\binom{16}{2} = 120$ unordered pairs is proven strictly disjoint in $\mathbb{R}^2$ (`x_hi_a < x_lo_b || x_hi_b < x_lo_a || y_hi_a < y_lo_b || y_hi_b < y_lo_a`) using exact outward-rounded `Arf` endpoints with zero tolerance hacks.

---

## Run Locally

```bash
# 1. Verify witness SHA-256
(cd data && sha256sum -c SHA256SUMS)

# 2. Instantiate dependencies (Arblib.jl + JSON.jl)
julia --project=. -e 'using Pkg; Pkg.instantiate()'

# 3. Audit exact cubic system & equilibria
julia --project=. scripts/audit_witness.jl data/witness.json

# 4. Certify a single cycle (e.g., Outer3)
julia --project=. scripts/verify_cycle.jl --witness data/witness.json --cycle Outer3

# 5. Certify all 16 cycles + 120/120 pairwise 2D disjointness (~63s total)
julia --project=. scripts/verify_cycle.jl --witness data/witness.json --all
```

---

## License

MIT License — see [LICENSE](LICENSE).
