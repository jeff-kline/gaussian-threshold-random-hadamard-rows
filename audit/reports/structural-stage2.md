# Stage 2 proof audit: pair-product criterion note

```
STAGE: PROOF-AUDIT
VERDICT: VERIFIED (conditional on the cited paper's own Sections 2, 4, 5 and 7 proofs; see DEPENDENCIES)
```

**CLAIM.** The audited note is `structural-criterion-2026-12-16.md`, sha256 fdc667998daa451f… (prefix matches). It claims three things. (1) If R_s → 0 in probability and log(N/s) = O(log(N/k)), then G_s → 0 in probability. (2) For every k = o(N), G_s → 0 in probability implies R_s → 0 in probability. (3) When ℓ = log(N/k) = o(log N), there is an array whose distinct pair products are exactly orthonormal and whose moments through order 4 equal those of independent signs, yet G_r fails with r → ∞. It also gives the Walsh, Paley I and Paley II remarks.

**Section map, current main.tex.** The note's "§7" is Section 7 (`sec:nearorth`). Lemma 7.1 (`lem:local`) is the local operator bound. Lemma 7.2 (`lem:blockH`) contains (Mo) and steps (a)–(c). The Theorem 4 sufficiency proof is steps (i)–(iii). "§3" is Lemma 3.1 (`lem:operator`). The "block lemma" is Lemma 4.1 (`lem:block`). The "gluing" is Section 5 (`sec:arbitrary`) together with Lemma 2.4 (`lem:boundary`). `build/main.aux` does not exist, so I mapped the references from the source.

## EVIDENCE, by part

### A. Sufficiency (§2): VERIFIED as a transfer of the paper's proof

- **Positivity padding.** M_T is a sum of PSD rank-one terms over ordered pairs, so T ⊆ T′ implies M_T ⪯ M_{T′}. For s ≤ m and |T| ≤ C₀m this gives ‖M_T‖ ≤ R_s·max(s,|T|) ≤ C₀R_s·m. That is (Mo), and the proof needs it only at scales m ≥ s. In Section 7(iii), Lemma 7.2 is invoked only with m = min(m_j,k) ≥ s. No other step calls it with m < s.
- **Use of (H).** (H) enters Section 7 only through Lemma 7.1, and Lemma 7.1 enters only through (Mo). Step (c) uses ‖M_T‖ alone: the two sums are at most ‖M_T‖ and |T|‖M_T‖, so they are o(m) and o(m²), and the off-diagonal term is O(‖M_T‖/m). The uniformity over C_H in Lemma 7.2 and the Section 7 proof is not claimed by the note, so nothing is lost there.
- **Every direct use of k ≤ N^{1−δ}.** I found exactly three.
  - (a) The predictor label count: j log(eN/j) ≤ J(1+ℓ/δ).
  - (ii) The approximant label count: 2m_i(1+ℓ/δ).
  - (i) The block count: 2 + log₂k ≤ 2 + ℓ/(δ log 2).

  Under log(N/s) ≤ Cℓ:
  - (a) With J = (2C₀+1)pm we have J log(eN/J) ≤ J(1 + Cℓ) + J·log(1/((2C₀+1)p)). The second term is O_p(m) and fits in the C_{p,…}m slot. The leading constant C₂ = (2C₀+1)C does not depend on p, which is the property (b) requires.
  - (b) The list failure sum over m ≥ s ≤ the sum over m ≥ 1, and it is o(1) because ℓ → ∞.
  - (ii) Fewer than 2m_i labels cost at most 2m_i(1+Cℓ). The net costs 2m_i(2ℓ+2). The total is at most Bm_iℓ.
  - (i) With d = s the number of blocks is at most 2 + log₂(k/s) ≤ 2 + Cℓ/log 2 = O(1+ℓ).

  These satisfy the other hypotheses of Lemma 2.4: w₀² ≤ 1, Σw_j² ≤ 3, ε = O(e^{−2ℓ}) so ε(1+ℓ)² → 0, O((1+ℓ)²) pairs (m,M), and the e^{−ℓ/4} terms vanish. The constant part of g and the telescoping are independent of δ.
- **In probability is enough.** "R_s ≤ τ" for each rational τ is one more countable requirement with probability tending to 1. Lemma 2.1 (diagonal selection) absorbs it exactly as it absorbs (local) in the paper. No union bound over spectral tests is needed.

### B/C. Necessity (§3): VERIFIED for every k = o(N)

- **3.1 padding.**
  - Admissibility: ‖b‖ ≤ L and the entries of b/L are at most 1/√m ≤ 1/√s because m ≥ s.
  - Padding coefficients are at most 1/√(k−m). The note asserts k − m ≥ s without saying why. It holds because s ≤ m = o(k).
  - Given y, Σε_i h_i(y) has the Rademacher law, so the padding is independent of the column under the product measure.
  - Each signed vector a is admissible, so the mixture's characteristic function is within |t|G_s of e^{−t²/2}.
  - The padding factor cos(ct)^{k−m} tends to e^{−(1−r)t²/2}, which is never zero, so dividing by it is valid for every r ∈ [0,1].
  - Weak convergence plus matched second moments give W₂ convergence. Uniformity follows by subsequences.
- **3.2 Gaussian coefficients.**
  - Coordinatewise clipping gives E‖b−b′‖² ≤ E[Z²1{|Z|>L}] because K_ii ≤ 1.
  - The inequality d(b) ≤ d(b′) + 2‖b−b′‖ holds: use the same-column coupling for the first comparison (orthonormality) and |‖b‖−‖b′‖| for the second.
  - **No escape of mass.** For PSD K, K_ij² ≤ K_iiK_jj, so tr K² ≤ (tr K)² ≤ m². Hence E‖b‖⁴ = ((tr K)² + 2 tr K²)/m² ≤ 3. The query about tr K² ≈ m² is resolved: it is already covered by this bound.

    Also E G²1{|G|>A} ≤ 3‖b‖⁴/A² and x² ≤ 2A² + 2(|x|−A)₊². Together these give limsup E1_E V_K ≤ 36/A².
  - **Concentration.** E_y e^{−V_K/2} = E_b E_y cos(bᵀh), which is within E_b d(b) of E_b e^{−‖b‖²/2}. That in turn is within √(2‖K‖/m) of e^{−tr K/(2m)}.

    0 ≤ V_K ≤ ‖K‖, and φ″ ≥ e^{−‖K‖/2}/4 on that range. So the Jensen gap gives Var V_K → 0. This uses m ≥ s → ∞, and s → ∞ is forced by G_s → 0 through the atom bound.
- **3.3 operator recovery.** I checked each identity.
  - The diagonal of B_v is zero.
  - Each row of B_v has squared norm at most 1 (Bessel for the orthonormal (h_ih_j)_{j≠i}).
  - E vQ_v = ‖B_v‖_F²/m.
  - sup_{Ev²≤1} ‖B_v‖_F² = sup⟨M_T v,v⟩ = ‖M_T‖, counting ordered pairs.
  - For |w| ≤ 1: −I ⪯ E[whhᵀ] ⪯ I and |Ew| ≤ 1, so ‖B_w‖ ≤ 2. Then K = I + B_w/2 has unit diagonal, spectrum in [0,2], and E Q_w = 0, so E Q_w² = 4 Var V_K → 0.
  - Sign trick: E|Q_v| = tr(B_wB_v)/m. The diagonal of B_v is zero, so the −(Ew)I part of B_w drops out.
  - (B_v²)_ii = (row norm)² ≤ 1, and Q_v² ≤ ‖h‖²‖B_vh‖²/m² = V_{B_v²}.
  - No escape applied on {|Q_v| > η} gives E Q_v² → 0. Then ‖B_v‖_F²/m ≤ (E Q_v²)^{1/2} → 0.
- **3.4 global bound.** Lemma 3.1 states that under (setup) (k → ∞, k = o(N)), ‖M_S‖ ≤ 32K²D with high probability. Its failure bound e^{−5H}(1+N³H) depends only on N and k, so it is uniform in the array; for sign rows K = 1.

  D = o(k) for every k = o(N), as the paper argues after Theorem 2: μ = o(k), the fraction is at most 3 when k ≤ N^{1/3}, and otherwise it is O(log N) = o(k).

  A witness then satisfies s ≤ |T| ≤ 32D/η = o(k). The realizations can be chosen by a diagonal argument with tolerances ε_N → 0.

### D. Counterexample (§4): VERIFIED

- **Parameters.** t even with 3 ∤ t makes r = (t²+2)/3 an integer with r ≡ 2 mod 4. t ≤ r because (t−1)(t−2) ≥ 0. r/t² ≤ 1.
- **Moments.** E J⁴ = rt² = 3r² − 2r = r + 3r(r−1) + (r)₄ρ₄, so ρ₄ = 0. ρ₂ = 0 from E J² = r. Odd moments vanish by global sign symmetry. Across blocks, every set moment of size at most 4 factorizes.
- **Exact checks** (venv Python):
  - The slice recurrence gives zero weighted numerators at j = 2 and 4 for all ten listed t, and a nonzero numerator at j = 6.
  - Brute force for t = 4, r = 6: the only nonzero set moments have degree 6.
- **Consequences of the moments.** Rows are orthogonal. Distinct unordered pair products are orthonormal. M_T = 2·(projection), so ‖M_T‖ = 2.
- **Range.** r → ∞ under r ≤ log N/(3 log(2N/k)) needs ℓ = o(log N). Then k = N^{1−o(1)}, so r = o(k).
- **A complete block occurs.** The inclusion probability is (k)_r/(N)_r ≥ (k/2N)^r ≥ N^{−1/3}. Covariances are nonpositive because (k)_{2r}/(N)_{2r} ≤ ((k)_r/(N)_r)². The expected number of complete blocks is at least ⌊N/r⌋N^{−1/3} → ∞, so by Chebyshev some complete block occurs with high probability.
- **Failure.** The atom at 0 has mass 2/3 − 2/(3t²), so the Kolmogorov distance is at least 1/3 − o(1).
- **Comparison array.** The independent-sign array has identical moments through order 4, and Berry–Esseen gives G_s → 0 for it.
- **Consistency with the paper.** If k ≤ N^{1−δ}, then r ≤ 1/(3δ) is bounded, so there is no conflict with Theorem 4. The example also lies outside the note's own log hypothesis, since s = r ≤ log N.
- **What it answers.** It does answer negatively the paper's open question "For arrays satisfying (H), does s → ∞ suffice whenever k = o(N)?" (Section 9, "Nearly linear samples"), for general arrays. It is silent on Paley I.

### E. Consequences (§5): VERIFIED

- **Walsh.** Since ‖M_T‖ = 2max_u L_u(T) ≤ 2min(L,|T|/2), we get R_s ≤ min(1,2L/s). Equality comes from ⌈s/2⌉ pairs when s ≤ 2L, or from 2L endpoints padded up to s labels. With k ≥ 2 we have L ≥ 1. Exhaustive check on Walsh order 16: 25 random samples, all s, all T ⊆ S; every case matched.
- **Paley I.** Lemma 7.1 gives R_s ≤ 2τ for s ≥ m₀(τ), for any k = o(N).
- **Paley II.** The matched products have inner product 1 − 8/N (checked exactly at q = 5, N = 12). The all-ones test gives the stated lower bound.

## COVERAGE

I read the whole note. I read paper Sections 2, 3, 4, 5, 7 and the Section 9 "Nearly linear samples" paragraph line by line against the note. I did not re-audit the internal correctness of the paper's Lemmas 2.2–2.4, 4.1 and 7.2 or of Section 5. I checked only that the substitutions the note makes leave each of their uses valid.

## DEPENDENCIES

- Part A rests on the paper's proofs of Lemma 2.2 (lists), Lemma 2.3 (projected expansion), Lemma 2.4 (boundary), Lemma 4.1 (block), Lemma 7.2 (a)–(c), and Sections 5 and 7 (i)–(iii).
- Part B/C rests only on Lemma 3.1 and the remark that D = o(k).
- Parts D and E are self-contained, apart from Lemmas 3.1, 6.1 and 7.1 for the remarks in E.

## ERRATA

**Correctness:** none found.

**Optional:**
1. §2 says "same predictor counts … with C in place of 1/δ". The count also has an additive O_p(m) term from log(1/p). It is harmless, but the note should say so.
2. §3.1 should state why k − m ≥ s: because s ≤ m = o(k).
3. §3 implicitly uses that G_s → 0 forces s → ∞. That is needed for m ≥ s → ∞ in the concentration step, so it should be cross-referenced to §1.
4. The note cites an old paper SHA. Its section numbers still match the current paper, but the SHA should be updated.
5. §4 could give the W₂ lower bound from the atom explicitly, rather than only the Kolmogorov bound plus the paper's equivalence remark.

## EXPOSURE

- R_s is a supremum over exponentially many subsets. It characterizes a typical sample; it is not an effective formula from the array. The note says this itself.
- The counterexample is rectangular with enormous n. The paper's array hypotheses do allow that.
- The 4-wise independent mechanism without a CLT is classical (the note cites Bradley–Pruss). What is new is embedding it as a complete block inside a typical sample.
- The necessity argument (Gaussian coefficient covariances recovering ‖M_T‖ through padding, no escape of mass and the sign trick) is the part with the most priority exposure. It has not been searched.

## RESOURCES

One venv Python script, `[local scratch script; path redacted]`, run on one core with nice and BLAS threads set to 1. It took under 1 CPU-minute.
