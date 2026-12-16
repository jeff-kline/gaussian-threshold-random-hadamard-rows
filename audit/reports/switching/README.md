# Random-row switching theorem: audit and priority search (coordinator record)

Started 2026-12-16, authorized by the owner ("yes"). Sharp-gap audit closed both stages (VERIFIED / NOT-BROKEN) with a Stage 1 suspicion addendum outstanding. mixture-extension.md, beyond-half.md, walsh-threshold.md remain queued.

Target: ../random-row-switching.md sha256 d9e600efe04eeca412af23ef289161531fca619bb42bbd2452f1eb1bb998ea6a, frozen as random-row-switching-d9e600ef-audited.md.

Claim: any N orthogonal ±1 rows, uniform k-subset, k → ∞, k = o(N): w.h.p. all 2^k signed row sums are W2-Gaussian over columns, so the switching value is (√(2/π)+o(1)) n√k; Walsh fails at positive density.

| Lane | Stage | Model / effort | Exposure | Output |
|---|---|---|---|---|
| A | Stage 1 isolated failure search | Opus 5.5, high | packet-stage1.md only (Claims W, Q, P) | stage1-initial.md |
| B | Stage 2 proof audit | Opus 5.5, high | frozen copy; sharp-gap.md and its proof audit as background; not Stage 1 | stage2-proof-audit.md |
| C | Priority: Gale–Berlekamp, structured Dvoretzky / ℓ1–ℓ2 on random Hadamard rows, uniform CLTs for sign sums, matrix Chernoff without replacement, discrepancy | Sonnet 5.5, medium | packet + frozen copy, web, arXiv | priority-search.md |

Coordinator pre-read (INTERNAL-NONINDEPENDENT, one pass): no error; checked V = 1 for sign rows and the reduction to W2; §2 B_j bounds, conditional mean, (e−1) trace inequality via f'' ≤ f', dimension-free recursion to O(log k + k²/N); §3 union bound needs only log(N/k) → ∞ because flat coefficients make the net cost O(k); §4 cross noise o(1) directly from (4); §5 Walsh bent signing. Novelty risk named: Dvoretzky–Milman for ℓ1 (Gaussian subspaces, exact √(2/π)) — new content would be structured rows, flat coefficients, uniformity over inputs.

## Hashes

- stage1-initial.md: c57279f211c1a6ccb553033570cca71a80491215669fa1dbe1a185cbd9f34d16 (Opus 5.5 high; NOT-BROKEN; sealed 2026-12-16; excess ≈ 0.14√(k/N) independent of n; 7 points forwarded to lane B; note: ~19 s of multithreaded BLAS early, then pinned)
- stage2-proof-audit.md: 0785cc9178707f9bf97d29b62853b8c8c93919c0b4142e64b545269645d84757 (Opus 5.5 high; VERIFIED all sections; no correctness defects; 9 expository items; only k→∞, k=o(N) used; written before Stage 1 suspicions)
- priority-search.md: 8173677c5a15a054182baee53521783ca0580f139d4eb3edc9dcf45028f62b99 (Sonnet 5.5; NOT FOUND, shallow: abstracts/snippets; closest Banica glow 1403.2108, GMPT 0801.3556 + 2610.39025; 1801.09194 = Araujo–Pellegrino, unrelated)

## Adjudication

Addendum: stage2-proof-audit.md with Stage 1 appendix: 7b679c6166ceb4565fdbdc8246b93e23cbf2057a400151fa192111f7730009a4 (7 points: 5 resolved, 1 resolved-as-stated with an open side question, 1 open rate question; verdict unchanged).

Adjudication (coordinator, 2026-12-16): Stage 1 NOT-BROKEN; Stage 2 VERIFIED all sections; all Stage 1 points addressed with line references. Correctness: VERIFIED (both stages) for the stated asymptotic claim, any N orthogonal ±1 rows, any n (no n-dependence; holds for every isotropic measure on {±1}^N), k → ∞, k = o(N). Errata (expository, 12 items): trace recursion and Markov step written out, Hermitian D, parameters in O_p(k), recovery-inequality terms and order of limits, notation collisions, "As a consequence", rate/scope sentence (asymptotic only, no rate; numerics ≈ 0.14√(k/N)), "Walsh matrices of order 4^m", min-side attributed to the uniform statement. Citations owed: Ahlswede–Winter, Tropp, Gross–Nesme, Bhatia (Daleckii–Krein), Stein/Tikhomirov, Brown–Spencer 1971, Fishburn–Sloane 1989, bibliographic Alon–Spencer; drop arXiv 1801.09194 (Araujo–Pellegrino, unrelated). Open: true rate (conj. √(k/N)); generic positive-density failure (Paley/random rows show ≈ 0.14√λ numerically). Novelty: NOT FOUND in a shallow search; full texts needed: Banica 1403.2108, Schechtman 1981, Talagrand 1998, GMPT 0801.3556 and 2610.39025, Bourgain Λ(p) 1989. Cross-provider audit not done. Errata not applied to live random-row-switching.md (owner's parallel session edits that folder).
