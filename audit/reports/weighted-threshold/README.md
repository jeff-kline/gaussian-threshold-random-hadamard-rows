# Weighted switching threshold: audit and priority search (coordinator record)

Started 2026-12-16, authorized by the owner ("yes, go"). Runs alongside priority-only lane ../priority-erasure-2026-12-16/. Queue after: mixture-extension, beyond-half, walsh-threshold.

Target: ../weighted-switching-threshold.md sha256 a7f30ba65e99d22fbf79edbec4977b0d11338f37395e6d05bbdc47e614dc4fae, frozen as weighted-switching-threshold-a7f30ba6-audited.md.

Claim: k = o(N) random rows of any orthogonal ±1 matrix; adversarial real weights with max|a_i| ≤ 1/√s; uniform W2-Gaussianity iff s/D → ∞, D = 1 + k²/N + log N/log(2 + N log N/k²); necessity along Walsh orders.

| Lane | Stage | Model / effort | Exposure | Output |
|---|---|---|---|---|
| A | Stage 1 isolated failure search | Opus 5.5, high | packet-stage1.md only | stage1-initial.md |
| B | Stage 2 proof audit | Opus 5.5, high | frozen copy; switching and sharp-gap notes and their proof audits as background; not Stage 1 | stage2-proof-audit.md |
| C | Priority: uniform CLTs for spread weights, MOO invariance / fourth-moment analogues, random Sidon / additive energy in F_2^m, k²/N and log N/log log N thresholds | Sonnet 5.5, medium | packet + frozen copy, web, arXiv | priority-search.md |

Coordinator pre-read (statement only, before launch): the threshold matches the Walsh pair mechanism — pairs {i, i⊕u} in S number ≈ k²/N per u, max load ≈ log N/log log N at k ≈ √N; keeping one product class gives Σ±h_i(1+h_u), a variance mixture. D bounded when k ≤ N^{1/2−c} (H/log(H/μ) → 1/(2c)). Risks: real-weight net cost, non-Walsh sufficiency.

All lanes instructed to pin BLAS to one thread (switching Stage 1 briefly ran multithreaded).

## Hashes

- stage1-initial.md: 1be47565cc10ca933f07a7d4304acdb9a6e93de430dacf67bb5e7549355322e9 (Opus 5.5 high; NOT-BROKEN; sealed 2026-12-16; max pair load/D in [0.39,0.96] across regimes; full GB max not lowered by the obstruction; 6 points forwarded to lane B)
- stage2-proof-audit.md: 5922a55c8797ca48ecefaa1d0ae66d47573987e539d28fd3fae26d77625e36c7 (Opus 5.5 high; VERIFIED all sections; 16 expository items E1–E16; D from E e^{θ‖M_S‖/4} with θ = log(1+H/μ), uses only orthogonality and h_i² = 1; written before Stage 1 points; addendum pending)
- priority-search.md: de9eecf59be2711721bd57870311bbc680ab000d0c92f6e640a6be18908193ed (Sonnet 5.5; NOT FOUND for sufficiency and necessity; snippet level; top risk Bobkov–Chistyakov–Götze typical weighted sums 1709.06848, 1906.09063; MOO inapplicable — rows are high-degree monomials)

## Adjudication

Addendum: stage2-proof-audit.md with Stage 1 appendix: 5333ed3ea0c386ff050a070f64d1af6531fb3015a04258b215b6e2b899e4b5d9 (6 points resolved; new erratum E17; verdict unchanged).

Adjudication (coordinator, 2026-12-16): Stage 1 NOT-BROKEN; Stage 2 VERIFIED all sections; all 6 Stage 1 points resolved with line references. Correctness: VERIFIED (both stages). Sufficiency holds for every orthogonal ±1 matrix (uses only orthogonality and h_i² = 1); D is the classical balls-into-bins max load (Gonnet 1981, Raab–Steger 1998); necessity along Sylvester–Walsh orders n = N = 2^m, constant depends on C in s ≤ CD (E17). Positioning (binding for summaries): the threshold governs uniform normality (min over signings); the full Gale–Berlekamp max over row and column signs is (√(2/π)+o(1)) n√s on both sides of the threshold — do not pitch this as changing the switching value. Asymptotic only; no rate. Open: rate (finite-size plateau 0.14–0.32 at n ≈ 4096); whether Paley/generic arrays have a weaker true threshold (Paley ‖M_S‖ also ≍ D, proof cannot distinguish). Errata E1–E17 (expository). Citations owed: Ahlswede–Winter, Tropp, Gross–Nesme, Stein/Tikhomirov, Lindeberg, Hoeffding 1963, Gonnet 1981, Raab–Steger 1998, Gale–Berlekamp refs. Novelty: NOT FOUND (snippet level); read Bobkov–Chistyakov–Götze EJP 2018 / AOP 2020 in full. Not applied to live file (owner's parallel session).
