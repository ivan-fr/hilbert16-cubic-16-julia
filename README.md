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

### Rigorous Verification Pipeline (FLINT-Arb Ball Arithmetic)

For every one of the 16 limit cycles (`R1..R7`, `L1..L6`, `Outer1..3`):

1. **Witness Integrity & Exact Cubic Audit**:
   - SHA-256 verification of `data/witness.json` (`4cc48a3c26370b6d581fad2cd3bbca04a223947492b3a2a3bfb85e720173adbd`).
   - Exact `Rational{BigInt}` verification that $\deg P = \deg Q = 3$ (10 monomials each), every denominator is an exact power of $2$, every coefficient converts to an **exact zero-radius `Arb` ball** (`Arblib.isexact`), $(\pm 1, 0)$ are exact equilibria, $(+1, 0)$ is a strictly attracting focus ($\operatorname{tr} < 0, \det > 0$), and $(-1, 0)$ is a strictly repelling focus ($\operatorname{tr} > 0, \det > 0$).
2. **High-Order Coupled Taylor Jet & Picard–Lindelöf Enclosure**:
   - Dedicated cubic order-16 to order-48 Taylor-jet recurrence for state $(x, y)$ and $2 \times 2$ variational matrix $V$ in FLINT-Arb ball arithmetic (`256`–`448` bits).
   - Strict Picard–Lindelöf step enclosure $X_0 + [0, h]\,f(B) \subset \operatorname{int}(B)$ certified via `Arblib.contains_interior` for both state and variational equations, plus rigorous order-$(p+1)$ Taylor–Lagrange remainder enclosures.
3. **2D Lohner QR Centered-Form Propagation**:
   - Multi-shooting across $M \in \{4, 8\}$ segments over exact dyadic time ticks $k / 2^{40}$ with orthogonal floating-point preconditioner frames $Q_k$ and rigorous `Arb` inverses $Q_k^{-1}$.
4. **Sound Krawczyk–Banach Existence & Uniqueness Certification**:
   - Strict upper-bound norm extraction via `Arblib.get_abs_ubound_arf!` / `Arblib.get_ubound_arf!` (never relying on overlapping-interval negation), certifying both $q_{\mathrm{hi}} < 1$ and $y_{\mathrm{hi}} + q_{\mathrm{hi}}\,r < r$ strictly in exact `Arf` arithmetic.
5. **Strict Hyperbolicity (Liouville Floquet Multiplier)**:
   - Certified $\rho = \prod_{k=1}^M \det V_k(B)$ with $0 \notin [\rho - 1]$ (`Arblib.ispositive(rho - 1)` for unstable, `Arblib.isnegative(rho - 1) && Arblib.ispositive(rho)` for stable).
6. **Minimal-Period Certification**:
   - Certified transversality $n^\top f(B_0) \ne 0$ on $y = 0$, strictly monotonic departure/arrival tube prefixes/suffixes, and strict 2D disjointness (`!Arblib.overlaps`) between $B_0$ and every interior tube box.
7. **Global Pairwise 2D Tube Disjointness (`120 / 120` Pairs)**:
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

# 5. Certify all 16 cycles + 120/120 pairwise 2D disjointness
julia --project=. scripts/verify_cycle.jl --witness data/witness.json --all
```

---

## License

MIT License — see [LICENSE](LICENSE).
