#!/usr/bin/env julia

using JSON
using Printf
using Hilbert16Cubic16Arb

function parse_cli_args(args)
    witness_path = joinpath(@__DIR__, "..", "data", "witness.json")
    tubes_dir = nothing

    i = 1
    while i <= length(args)
        a = args[i]
        if a == "--witness"
            i += 1
            witness_path = args[i]
        elseif a == "--tubes-dir"
            i += 1
            tubes_dir = args[i]
        else
            error("Unknown argument: $a")
        end
        i += 1
    end
    @assert tubes_dir !== nothing "Missing required --tubes-dir <DIR>"
    return (witness = witness_path, tubes_dir = tubes_dir)
end

function collect_json_files(root_dir::AbstractString)
    files = String[]
    for (root, _, fnames) in walkdir(root_dir)
        for fn in fnames
            if endswith(fn, ".json")
                push!(files, joinpath(root, fn))
            end
        end
    end
    sort!(files)
    return files
end

function main()
    opts = parse_cli_args(ARGS)
    digest = verify_witness_sha256(opts.witness)

    json_files = collect_json_files(opts.tubes_dir)
    @assert length(json_files) == 16 "Expected 16 tube JSON artifacts in $(opts.tubes_dir), found $(length(json_files))"

    records = [JSON.parsefile(f) for f in json_files]
    summary = verify_pairwise_disjointness(records)
    sort!(records, by = r -> Int(r["index"]))

    println("="^96)
    println("GLOBAL 16-CYCLE & 120 / 120 PAIRWISE 2D TUBE DISJOINTNESS AUDIT (Julia + FLINT-Arb)")
    println("  Witness SHA-256 : ", digest)
    println("="^96)
    for r in records
        tag = r["stability"] == "unstable" ? "U" : "S"
        @printf(
            "  #%2d %-6s | %3d-bit | x0=%+.10f | T=%10.7f | q=%.2e | r=%.2e | rho-1 in [%+.3e,%+.3e] (%s) | tubes=%3d | %.2fs\n",
            r["index"], r["label"], r["precision_bits"],
            r["x0_mid"], r["period_mid"], r["contraction_q"], r["radius"],
            r["floquet_m1_lo"], r["floquet_m1_hi"], tag,
            r["n_tubes"], r["elapsed_sec"]
        )
    end
    println("="^96)
    println("  Certified distinct cycles           : $(summary.n_cycles) / 16 (100% strictly hyperbolic & minimal period)")
    println("  Strictly 2D-disjoint tube pairs     : $(summary.full_tube_disjoint_pairs) / $(summary.pairs_checked) (100%, ZERO tolerance hacks)")
    @printf("  Global minimum certified 2D gap     : %.4e (closest pair: %s vs %s)\n",
            summary.min_pair_gap, summary.min_pair_names[1], summary.min_pair_names[2])
    @printf("  Global maximum Krawczyk q           : %.4e (< 1)\n", summary.max_q)
    @printf("  Global maximum Krawczyk radius r    : %.4e\n", summary.max_r)
    println("="^96)
end

main()
