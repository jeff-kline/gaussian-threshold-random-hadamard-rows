# Paley threshold claims: Stage 1 cold examination (2026-12-16)

Examiner: isolated cold examiner (Claude Opus 5.5). This was a failure search on the claim packet only. I did not see the author's proof.

Summary: **no claim refuted.** Claims 0 and 3 were checked analytically and by exact computation. Claim 2's necessity direction holds. Claim 1, the crux, and Claim 2's sufficiency direction, which rests on it, remain **UNRESOLVED**. I found no counterexample, but my attempts also show that hypothesis H alone does not obviously imply Claim 1. Its proof depends entirely on the unseen short-description argument.

---

## Claim 0: Paley Type I satisfies H

STAGE: INITIAL
VERDICT: NOT-BROKEN

EVIDENCE:
- **Conventions.** h_i(j) = χ(i−j) for j ≠ i, with h_i(i) = 1 and h_i(∞) = χ(−1) = −1. Row ∞ is all ones, including H_∞∞ = 1. C is skew, so HHᵀ = CCᵀ + C + Cᵀ + I = (q+1)I.
- **Four finite rows.** The column sum is Σ_x χ((x−a)(x−b)(x−c)(x−d)) plus four diagonal corrections of at most 1 each, plus the ∞ column, which contributes (−1)⁴ = 1. The quartic is squarefree. Weil over F_q (any prime power) gives |Σ| ≤ 3√q, so the total is ≤ 3√q + 5.
- **Row ∞ with three finite rows.** The cubic gives ≤ 2√q, plus 3 corrections and the ∞ column (−1), for a total ≤ 2√q + 4.
- **Absolute constant.** √N·(3√q+5)/N ≤ 3 + 5/√8 < 4.8 for all q ≥ 7, so C = 5 works uniformly.
- **Exact checks.** H ∈ {±1} and HHᵀ = NI held for every q tested. Affine maps x ↦ αx+β with α a square preserve H. Because −1 is a nonsquare, the finite unordered pairs form one orbit and the pairs {∞,a} form another. So max |⟨g_p,g_p'⟩| needs only the representatives {0,1} and {∞,0}. Full brute force over all disjoint pairs agreed exactly for N ≤ 68. Values of √N·max:

| q | type | √N·max |
|---|---|---|
| 7 | prime | 2.83 (correlation 1 at N = 8; the bound is vacuous there but C = 5 still covers it) |
| 11, 19, 23, 31, 43, 47, 59, 67, 499, 1019, 2003 | prime | between 1.15 and 2.7 |
| 27 = 3³ | prime power | 2.27 |
| 243 = 3⁵ | prime power | 1.79 |
| 343 = 7³ | prime power | 2.16 |
| 1331 = 11³ | prime power | 2.08 |
| 2187 = 3⁷ | prime power | 1.97 |

  All values lie within (3√q+5)/(q+1). The two orbit representatives always gave equal maxima.

COVERAGE: Border and diagonal conventions, repeated shifts, rows involving ∞, and prime powers that are not prime. Unchecked: nothing material.

DEPENDENCIES: Weil's bound for a squarefree polynomial of degree d over F_q, |Σχ(f)| ≤ (d−1)√q. This is standard and I did not re-fetch it.

---

## Claim 1: local operator estimate under H

STAGE: INITIAL
VERDICT: UNRESOLVED (no counterexample, abstract or for Paley)

EVIDENCE: these are the facts I established while attacking the claim.

1. **Trivial bound, any orthogonal ±1 system and any column count.** Σ_{b∈T}⟨vh_a,h_b⟩² ≤ ‖vh_a‖² = ‖v‖², so ‖A_T‖ ≤ |T|/2. Claim 1 asks for o(|T|) on top of this.
2. **Small T is automatic under H.** ‖A_T‖ ≤ 1 + C|T|²/(2√N). So the claim is nontrivial only for τ√N/C ≲ |T| ≤ k.
3. **Heavy pairs are rare under H.** For any unit v, #{p : ⟨v,g_p⟩² ≥ η²} ≤ 2/η² whenever η² ≥ 2C/√N (test u = Σ ± g_p against v). Pairs with correlation above about N^{-1/4} therefore contribute O(log N) in total.
4. **Fixed structures cannot survive sampling.** For a fixed set B of rows and a fixed v, the sampled mean is about ρ²‖A_B‖ ≤ ρ|T|/2 with ρ = k/N → 0. A counterexample would have to come from sample fluctuations, with v adapted to S, as in the Walsh maximum-load mechanism.
5. **A naive proof from H fails.** Each vertex a carries a unit weight distribution π_a(b) = ⟨vh_a,h_b⟩². By item 3 it is spread over at least about √N/(2C) labels. The resulting large-deviation exponent is only about τ√N·ℓ/C. A net over v costs e^{Θ(N)}, which is larger. So H plus a union bound does not prove Claim 1. The claim rests on whatever the short-description argument does to compress v. **That argument is the place to audit in Stage 2.**
6. **Constructions that failed.** Each of the following either violates H or satisfies Claim 1:
   - tensor products Paley ⊗ Walsh with label maps (any repeated label violates H);
   - Walsh characters "diluted" by a mass-α block with α ≤ C/√N (gives only ‖A_T‖ ≲ α|T|);
   - row groups that agree on a column set of mass α. Gram/Lindsey limits such a group to at most 1/α ≈ √N/C rows, and random S then meets it in fewer than √N rows;
   - Sidon-set Walsh systems (C = 0, ‖A_T‖ = 1);
   - rank-one patterns ⟨v,g_ab⟩ ≈ εw_aw_b. These force ‖F‖₄⁴ ≳ ε²b², while ‖F‖₄⁴ ≤ ‖F‖∞² ≤ b.
7. **Numerical search, Paley versus Walsh.** k = N^{0.8} unless stated. Peeling and alternating search for T ⊆ S maximizing ‖A_T‖/|T|, with starts from the top eigenvector, column spikes, pair products and Gaussian vectors. With |T| capped near 3√N:

| system | N | k | best ‖A_T‖/\|T\| |
|---|---|---|---|
| Paley | 1020 | N^{0.8} | 0.096 |
| Paley | 2040 | N^{0.8} | 0.069 |
| Paley | 2040 | N^{0.9} = 952 | 0.075 |
| Paley | 4092 | N^{0.8} | 0.052 |
| Paley 11³ | 1332 | N^{0.8} | 0.087 |
| Paley 3⁷ | 2188 | N^{0.8} | 0.075 |
| Walsh (control) | all tested | N^{0.8}, N^{0.9} | 0.500 |

   The Paley excess over the trace floor shrinks with N. The search reliably found the Walsh obstruction (ratio 0.5), so it can detect this kind of structure.

COVERAGE:
- Structured T from arithmetic progressions, multiplicative cosets and affine subfield copies. Analytically, a random S meets each copy at density ρ, so none of these can hold a τ-fraction.
- Spiky and banded v.
- Abstract H-systems listed in item 6.
- Unchecked: an abstract H-system with about exp(√N·ℓ) "flat-invariant blocks" (V_B nearly invariant under multiplication by some v, with spread coefficients). This is the only shape of counterexample my analysis leaves open, and I could not build or exclude one. Numerical evidence is limited to finite N ≤ 4092.

DEPENDENCIES: Bessel and the Gram argument (verified). The author's short-description proof is not seen.

---

## Claim 2: Paley Type I threshold

STAGE: INITIAL
VERDICT: UNRESOLVED (necessity NOT-BROKEN; sufficiency not refuted)

EVIDENCE:
- **Necessity is correct.** If s fails to tend to infinity, pass to a subsequence with s bounded. Put ⌈s⌉ weights of ⌈s⌉^{-1/2} on any sampled rows. Then X_a is lattice-valued with an atom of at least 1/(⌈s⌉+1), so its Kolmogorov distance to Φ is at least 1/(2⌈s⌉+2). By the base paper's remark after Theorem 1, Kolmogorov distance and W₂ are interchangeable here. The quantifiers (sup inside, convergence in probability) match Theorem 1.
- **Sufficiency reduces to Claim 1.** I reread where D enters the base proof:
  - In Lemma "A block and its prefix", the off-diagonal term becomes O(τC₀/p). This is acceptable if τ → 0 before p → 0, which a diagonal argument allows.
  - The cost of encoding a support of size m is log(N/m) ≤ log N ≤ ℓ/δ when k ≤ N^{1−δ}. This explains the δ restriction; Lemma "Lists and weights"(i) still converges because ℓ → ∞.
  - The first block size d must tend to infinity with d = o(s) and d ≥ m₀(τ).

  I found no further hidden use of D. So sufficiency under H stands or falls with Claim 1.
- **Subfield attack (q = p³).** For rows in an affine copy of F_p, χ(y−z) = χ_p(±m_z(y)), where m_z is the characteristic polynomial of z. The complete sum over the copy is therefore bounded by an elliptic-curve trace (at most 2√p) and is Sato–Tate rather than Gaussian. But S ∩ copy is a density-ρ random subset, so the bias-to-variance ratio is about 4ρ → 0. No failure results.
- **Attack on the cubic tensor E[h_ih_jh_l].** I found no coherent structure beyond the random-model size.
- **Numerical search for an atom at 0.** Swap search over T ⊆ S (m = 8, 16, 32) with signs, k = N^{0.8}. The excess over the binomial baseline C(m,m/2)/2^m was:

| N | 504 | 1020 | 2040 | 4092 |
|---|---|---|---|---|
| excess | 0.096–0.10 | 0.06–0.066 | 0.05 | 0.033–0.036 |

  This decays roughly like N^{-1/2}. For q = 11³ the excess was about 0.055, and for 3⁷ about 0.045. Walsh controls stayed at 0.16–0.32. A kurtosis-maximizing search reached E X⁴ ≈ 6.6 at m = 40, N = 2040. That value comes from aligning signs at a few columns (each contributes m²/N). It does not move the Kolmogorov distance, which stayed between 0.08 and 0.16, comparable to the lattice baseline.

COVERAGE: Necessity is complete. For sufficiency I tested the bookkeeping, subfield, coset and cubic-correlation structures, and ran finite-N searches. The asymptotic claim at k = N^{4/5}, s = ⌈log N⌉ cannot be settled numerically.

DEPENDENCIES: Base paper Theorem 1 and Lemmas lists/expansion/block/boundary (given). Claim 1 (unresolved).

---

## Claim 3: Type II obstruction

STAGE: INITIAL
VERDICT: NOT-BROKEN

EVIDENCE:
- **Algebra.** C is symmetric with C² = qI. Then (C+I)² + (C−I)² = 2(q+1)I, and the off-diagonal block is (C²−I) − (C²−I) = 0, so the matrix is Hadamard. On the second half, top_j + bottom_j = (C−I)_j + (−C−I)_j = −2e_j.
- **Exact checks.** For q = 5, 9, 13, 17, 25, 29, 37, 41, 49, 53, 61, 101, 125, 241 I confirmed: the matrix is Hadamard, the identity holds for every j, and the atom at 0 has mass ≥ 1/2 − l/N. Matched pair products correlate at 1 − O(1/N), so Type II violates H, consistent with the claim.
- **Sampling.** The expected number of complete matched pairs is about k²/(2N). Simulation:

| N | k | mean pairs | P(fewer than ⌊k²/4N⌋) |
|---|---|---|---|
| 4096 | 400 | 19.4 | 0.0015 |
| 16384 | 1500 | 68.6 | 0 |

COVERAGE: Complete for the stated assertions.

DEPENDENCIES: The symmetric Paley conference matrix (verified numerically).

---

## Exposure

- Read: the claim packet, and `paper/main.tex` (path redacted in this copy), lines 53–493 (read-only).
- **I did not open `paley-threshold-scope-2026-12-16.md` or any other file in the review directory.** The only file I wrote there is this report.
- No web sources were fetched.
- Scripts: `[local scratch path redacted]` (`ff.py`, `check0.py`, `check3.py`, `claim1.py`, `claim1b.py`, `claim2.py`, `atom.py`, `run*.sh`).

## Resources

About 3–4 CPU-minutes in total, on a single thread. I used the venv Python with `nice` and BLAS threads set to 1. The largest matrix had order 4096.
