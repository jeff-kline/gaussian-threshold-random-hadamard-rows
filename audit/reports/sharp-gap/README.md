# Sharp energy gap: audit and priority search (coordinator record)

Started 2026-12-16, authorized by the owner ("on the proposed lanes - go"). Beyond-half and walsh-threshold audits remain queued behind this one.

Target: ../sharp-gap.md sha256 6a41addeac8af1e3871b5a2073ccea28cba7cecf88a9805747ec7819f3387b01, frozen as sharp-gap-6a41adde-audited.md.

Claim: for fixed 0<γ<1 and random S of ⌊n^{1−γ}⌋ nonzero frequencies of Z_n, w.h.p. cγ ≤ min over nonconstant signs of (energy outside S∪{0})/Var ≤ Cγ, absolute c, C (author: 10^{-23}, 32). Ingredients: normal-mixture theorem (§3), torus fourth moment ≤ 12L via Barthe-type position (§4), large-value energy bound without log loss (§5).

| Lane | Stage | Model / effort | Exposure | Output |
|---|---|---|---|---|
| A | Stage 1 isolated failure search | Opus 5.5, high | packet-stage1.md only (Claims G, M, U, T) | stage1-initial.md |
| B | Stage 2 proof audit (§3 first) | Opus 5.5, high | frozen copy; stability/fourier-stability/compression and their audits as background; not Stage 1 | stage2-proof-audit.md |
| C | Priority: mixed-Gaussian CLTs (Erdős–Fortet, Berkes, Aistleitner–Berkes, Fukuyama), Stein/subsampling CLTs, Barthe/Forster position, Λ(p) and sign functions, the gap statement | Sonnet 5.5, medium | packet + frozen copy, web, arXiv | priority-search.md |

Coordinator pre-read (INTERNAL-NONINDEPENDENT, one pass, before launch): no error found; spot-checked §1, (4), (11), §4 log-det and heat-flow bound, §6 cases and constants, §3 algebra (Y product form, Σa_j b_j identity, E|Z_j|^4, Hölder on J). Scope note: the gap is 0 on bounded-exponent groups (a sampled order-3 character gives an exact sign function), so the theorem is cyclic-specific.

## Hashes

- stage1-initial.md: 8df0f1af4eb068945bdfc767fbc38cc168ae7793bc9e078408dd9857194d493e (Opus 5.5 high; NOT-BROKEN; sealed 2026-12-16; 7 suspicions forwarded to lane B)
- stage2-proof-audit.md: 3ba5715676599eba6da29a9accaa94e184b63f438172758d675ac665bdcc48e8 (Opus 5.5 high; VERIFIED; erratum: constant in (10) is 12√12 < 42, not 4√12; written before Stage 1 suspicions arrived; addendum requested)
- priority-search.md: 1d00388565a7ae9d00de2ecaf56da54a101d783d7f87727ac6fdb3b6016fd0bc (Sonnet 5.5; abstracts/snippets only, no full text)

## Adjudication

Addendum: stage2-proof-audit.md with Stage 1 suspicion appendix: 77ffce79e6968a4cc3c0d6a00406d5b4421864e9f8345aebb5f6094b1514e744 (all 7 resolved; verdict unchanged).

Adjudication (coordinator, 2026-12-16): Stage 1 NOT-BROKEN (numerics: square wave optimal on T^1 at 2/π² ≈ 0.20 per label ≈ 0.4γ; T^2–T^5 searches collapse to it; E Y^4 ≤ 0.95L on 21 rank configs). Stage 2 VERIFIED all sections, incl. §3 reconstructed; all 7 Stage 1 suspicions resolved with line references. Erratum: constant in (10) is 12√12 < 42 (factor 3 from Σw_j² ≤ 3 dropped); coordinator rechecked: 10·42·√v0 = 4.2e-3 < 1/32, 1280·42·√b ≈ 5.4e-4 < 1/2, so (1) stands with c = 10^-23, C = 32. Scope: cyclic only (Z_3^k gap is 0). Citations owed: Barthe 1998, Forster 2002, Stein identity, compression.md, stability.md. Exposition obligations: explicit τ_m = 2/(m−1)+2|z|(β_m−β_{m−1}), one device for exceptional vertices, order of limits, symbol clashes, torsion example, flat-sum check. Correctness: VERIFIED (both stages). Novelty: open, pending full text of Bazarova–Berkes–Raseta 2018 and Aistleitner–Berkes 2010. Cross-provider audit not done. Errata not applied to live sharp-gap.md (owner's parallel session edits that folder).

Coordinator note on priority item 5 (2026-12-16): Λ(p) with p = 2/(1−γ) (Bourgain/BIK) gives E[Y²1{|Y|>M}] ≤ C_p M^{−2γ/(1−γ)} with an uncontrolled C_p. That yields a positive gap c(γ) (the fourier-stability route) but not Θ(γ): Claim U needs decay linear in 1/M with constant √L. So Λ(p) does not anticipate U or T; it is the non-sharp baseline. Closest mixture source to read in full: Bazarova–Berkes–Raseta, Studia Sci. Math. Hungar. 55 (2018).
