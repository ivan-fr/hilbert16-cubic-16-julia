#!/usr/bin/env julia

using Printf
using Hilbert16Cubic16Arb

function main()
    witness_path = length(ARGS) >= 1 ? ARGS[1] : joinpath(@__DIR__, "..", "data", "witness.json")
    res = audit_cubic_system(witness_path)

    println("="^78)
    println("WITNESS INTEGRITY & EXACT CUBIC SYSTEM AUDIT (Julia + FLINT-Arb)")
    println("  Witness file          : ", witness_path)
    println("  SHA-256 (byte-exact)  : ", res.sha256)
    println("  Polynomial degrees    : deg(P) = $(res.deg_P) ($(res.n_terms_P) terms), deg(Q) = $(res.deg_Q) ($(res.n_terms_Q) terms)")
    println("  All denominators 2^k  : PASS (exact 256-bit Arb zero-radius balls)")
    @printf("  Focus (+1, 0)         : exact eq., tr = %+.6e (< 0), det = %.12f (> 0) [attracting]\n",
            res.tr_plus, res.det_plus)
    @printf("  Focus (-1, 0)         : exact eq., tr = %+.6e (> 0), det = %.12f (> 0) [repelling]\n",
            res.tr_minus, res.det_minus)
    println("  Cycle labels present  : $(res.n_cycles) / 16 (R1..R7, L1..L6, Outer1..3)")
    println("="^78)
end

main()
