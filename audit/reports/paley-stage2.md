# Paley threshold claims: Stage 2 proof audit (2026-12-16)

Examiner: cold examiner, Stage 2 (Claude Opus 5.5). Argument under audit: `paley-threshold-scope-2026-12-16.md` (sha256 `57867fd7c5b24681ce832ae7370a618b2b63eec2c810dbe9e90c27dd05a5d816`, confirmed). Base paper: `gaussian-threshold-random-hadamard-rows_release/paper/main.tex` at `3f7dc19` (working tree confirmed at that commit). The paper is treated as given. Section 6 (Type II) was out of scope.

**Summary.** No gap found. The local operator estimate (§§3–4) is a complete argument under hypothesis H, and it uses only k = o(N). The §5 changes cover every place where the paper uses D, and each change is correct. Necessity and Claim 0 hold. The proof uses no property of Paley beyond H. The condition k ≤ N^{1−δ} is sufficient. It is not exactly what the proof uses (see Claim 4).

---

## Claim 1: local operator estimate (§§3–4)

STAGE: PROOF-AUDIT
VERDICT: VERIFIED

CLAIM: Let h_1,…,h_N be orthogonal ±1 rows with any column count n. Assume H: |⟨g_ij,g_lr⟩| ≤ C/√N for disjoint unordered pairs, where g_ij = h_ih_j. Fix τ>0. Then there is m_0(τ) such that, for a uniform k-subset S with k → ∞ and k = o(N), with probability 1−o(1) (uniformly over H-systems with constant C), ‖A_T‖ ≤ τ|T| for every T ⊆ S with |T| ≥ m_0. One may take m_0 = ⌈2/τ⌉.

EVIDENCE: I checked each step independently.

1. **Facts used.** Pairs that share one index have orthogonal products, since ⟨g_ij,g_il⟩ = ⟨h_j,h_l⟩ = 0. For fixed i, the family (g_ij)_{j≠i} is orthonormal because h_i² = 1. So Bessel gives Σ_{j≠i}⟨v,g_ij⟩² ≤ 1, hence ‖A_T‖ ≤ m/2. The Gram matrix of any L distinct pair products has row sums at most 1+(L−1)C/√N. It follows that ‖A_T‖ ≤ 1+C·C(m,2)/√N.
2. **Reduction.** Suppose λ ≥ τm and m ≥ 2/τ. Then τm/2 ≤ λ−1 ≤ Cm²/(2√N), so m ≥ τ√N/C. Sets with m_0 ≤ m < τ√N/C are therefore excluded deterministically. Only τ√N/C ≤ m ≤ k remains.
3. **Second-moment identity.** For E‖A_Bv‖² = π₂λ + π₄(λ²−λ), recompute ‖A_Tv‖² = λ² by splitting ordered pairs of edges into three classes: equal edges (contributing λ), edges sharing one endpoint (contributing 0), and disjoint edges. The disjoint class therefore totals λ²−λ. Since (r−a)/(m−a) decreases in a, π₄ ≤ π₂². Then E‖A_Bv−π₂λv‖² ≤ π₂λ. The note's added condition "λ ≥ 1" is not needed.
4. **Spectral subspace.** Let P project onto the eigenspaces of A_B with eigenvalues at least π₂τm/2 ≤ π₂λ/2. A_B commutes with P, and I−A_B/(π₂λ) ≥ ½ on ran(I−P). Hence ‖(I−P)v‖ ≤ 2(π₂λ)^{-1/2}. Here π₂λ ≳ τr²/m = τm^{1/2} ≥ τ(τ√N/C)^{1/2}, so this bound is uniform in T. P depends only on (B,m).
5. **Dimension.** dim ran P ≤ 4 tr A_B²/(π₂τm)². Also tr A_B² = Σ_{e,f⊆B}⟨g_e,g_f⟩² ≤ C(r,2) + C(r,2)²C²/N. With r = ⌈m^{3/4}⌉ this gives O_{τ,C}(m^{1/2} + m·(k/N)) = o(m), uniformly in m ≤ k.
6. **Continuum of unit vectors.** Take a τ/8-net of the unit sphere of ran P, with points on the sphere, of size (1+16/τ)^{dim}. Some net point w satisfies ‖v−w‖ ≤ τ/8+o(1) ≤ τ/4. Then ⟨w,A_Tw⟩ ≥ λ − 2‖A_T‖‖v−w‖ ≥ τm − τm/4. The supremum over v is thus replaced by a description of log-size r log(eN/r) + O_τ(dim) + log k. This is o(m) uniformly for m ≥ τ√N/C, since m^{-1/4}log N → 0. T itself is never encoded. This compression is the step that Stage 1 (item 5) identified as the one to audit. It is correct.
7. **Second description.** Put a_ij = ⟨w,g_ij⟩². Each row sum is at most 1. Applying the Gram bound to the set of heavy population edges (a > b = N^{-1/4}) gives L(b−C/√N) ≤ 1, so the deleted weight is at most 1+2CN^{-1/4} = O(1) globally. The ordered weight on T remains ≥ τm/2. Since column sums are at most 1, at least τm/4 labels j ∈ T have T-score ≥ τ/4.

   Now retain U ⊆ T with probability θ = N^{-1/8}. Each score has mean ≥ θτ/4 and variance ≤ θb. By Chebyshev, the failure probability is ≤ 64b/(θτ²) = O_τ(N^{-1/8}). Markov's inequality applied to the failures, together with |U| ≤ 2θm with high probability (θm ≥ N^{3/8}/C' → ∞), shows that some U predicts at least τm/8 labels of T.

   The list L = {j ∈ [N] : Σ_{i∈U}a′_ij ≥ θτ/8} depends only on (w,U). It satisfies |L| ≤ 8|U|/(θτ) ≤ 16m/τ.
8. **Union bound.** For fixed L, P(|L∩S| ≥ τm/8) ≤ 2^{|L|}(k)_t/(N)_t ≤ 2^{16m/τ}(k/N)^{τm/8}, where t = ⌈τm/8⌉. This is exact for sampling without replacement. The bound is unconditional, so it is legitimate even though B, U ⊆ S. The log-count of descriptions (m, B, net point, U) is at most ε_N·m with ε_N → 0 uniformly in m ∈ [τ√N/C, k]. The sum Σ_{m≥τ√N/C} exp{m(ε_N + 16 log2/τ − τℓ/8)} tends to 0 because ℓ = log(N/k) → ∞.

   This step uses only k = o(N), not k ≤ N^{1−δ}. The sum runs over all m and over all T at once. T is quantified inside the event and covered by the descriptions.

COVERAGE: All steps of §§3–4, including the sizes of the constants and their uniformity in m and in the system. Numerical sanity check (weak evidence only, finite N): an alternating search for T ⊆ S maximizing ‖A_T‖/|T| at k = N^{0.8}. For Paley q = 2003 the best ratios were 0.092, 0.067 and 0.060 at |T| = 16, 32, 64. For the Walsh control at N = 2048 they were 0.375, 0.219 and 0.375. Stage 1 reports similar figures. Unchecked: nothing in the argument. No numerical test can reach the asymptotic regime.

DEPENDENCIES: Bessel's inequality, the Gram row-sum bound, the sphere-net count, and Chebyshev and Markov inequalities (all discharged). H (discharged for Paley I in Claim 3 below).

ERRATA:
- (E1) §4, "Since π₄ ≤ π₂² and λ ≥ 1": the condition λ ≥ 1 is superfluous.
- (E2) "Fix 0<τ<1/4": this restriction is never used. The claim for every τ>0 follows directly, or by monotonicity in τ.
- (E3) The Gram estimate is more precisely 1 + C·C(m,2)/√N. This is harmless.

Observation (mine), not an erratum: A_T acts on an n-dimensional space and has trace C(m,2). So ‖A_T‖ ≥ m(m−1)/(2n). When n ≍ N, as for Paley with n = N, the hypothesis k = o(N) is necessary for the estimate at T = S. This trace floor is the m²/N term in step 5. Numerically, ‖A_S‖ ≈ μ/2 for both Paley and Walsh at k ≥ N^{0.8}, for N ≤ 4096.

---

## Claim 2: Gaussian conclusion (§5)

STAGE: PROOF-AUDIT
VERDICT: VERIFIED. The argument is a list of changes to main.tex at 3f7dc19, with the paper taken as given.

CLAIM: Fix 0<δ<1 and assume H. Let k → ∞ with k ≤ N^{1−δ}, and let 1 ≤ s ≤ k with s → ∞. Then sup_{a∈𝒜_s(S)} W₂(Law X_a, 𝒩) → 0 in probability, and so does the supremum of the Kolmogorov distance. The failure probabilities are uniform over H-systems with constant C.

EVIDENCE: I searched main.tex lines 183–481 for every occurrence of D and μ. The complete set of uses, and how the note replaces each one:

| main.tex | Use of D or s≫D | Replacement in note | Check |
|---|---|---|---|
| 353 | Lemma "block" hypothesis D = o(m) | m → ∞, m ≤ k | ok: the only consumers are the rows below |
| 307–310, 387 | (opbound) ⇒ (prodcond) | Σ‖Π_T(vh_ih_j)‖² ≤ \|T\|‖M_T‖ = o(m²) | ok. On good samples, for each rational τ, ‖M_T‖ ≤ 2τC₀m + m₀(τ) for \|T\| ≤ C₀m, so limsup ‖M_T‖/m ≤ 2τC₀ for every τ (Lemma diag). Testing on v h_l also works for complex v. |
| 387–390 | off-diagonal term O(D/m) | C_{p,t,u,C₀}‖M_T‖/m = o(1) | ok. The term vanishes as N → ∞ at fixed p, so τ is absorbed into good samples and the limit order is unchanged. |
| 367 | log(N/m) ≤ 2ℓ from m ≥ D ≥ μ | log(eN/j) ≤ 1+ℓ/δ for j ≤ (2C₀+1)pm | ok. Since j log(eN/j) increases in j, the cost is ≤ (2C₀+1)pm(1+ℓ/δ) + C_p m. The first constant C_{δ,C₀} does not depend on p, ρ or A. |
| 376–378 | list-lemma failure sum from ⌈D⌉ | sum from m = 1 | ok. Lemma lists(i) as stated and proved already sums over m ≥ 1. The sum Σ_{m≥1}e^{−m[(C₃−C₂)pℓ−K]} is o(1) because ℓ ≥ δ log N → ∞. The term C₀√(C₃p)(1+\|t\|) → 0 as p ↓ 0, last. |
| 441–443 | d = ⌈D⌉, w₀² = o(1) | d = s, w₀² ≤ s·(1/s) = 1, Σw_j² ≤ 1+2 = 3 | ok. This is exactly the hypothesis of Lemma boundary. |
| 441 ("k/d ≤ N/k") | O(1+ℓ) blocks | log₂(k/s) ≤ log N ≤ ℓ/δ | ok |
| 448 | approximant count, "m_i ≥ μ" | support of fewer than 2m_i labels costs ≤ 2m_i(1+ℓ/δ), net of accuracy e^{−2ℓ} costs O(m_iℓ), so B = O(1/δ) | ok. ε = O_t(e^{−2ℓ}) satisfies ε(1+ℓ)² = o(1). The pairs (m,M) number O(ℓ²) ≤ e^{B₀ℓ}. |
| 446, 460, 472 | runs need starting index → ∞, and the initial blocks are discarded because their b² = o(1) | every run has m = min(m_j,k) ≥ s → ∞, so (run) holds along every sequence of runs | ok. The run is Y = B′/b with coefficients ≤ 1/√m_j ≤ 1/√m. The prefix has fewer than m_j labels and the total size is < 2^W m_j, so C₀ = 2^W+1. The subsequence argument at line 472 now gives sup over all runs of \|err\|/b² → 0. Σb² ≤ 3 makes the total error o(1). |
| 449–453 | constant part | unchanged (Bessel and k/N → 0) | ok |

No other use of D or μ appears in §§2–5. Lemma lists, Lemma expansion and Lemma boundary are free of D. The proof of Theorem 1 does not use Proposition "bounded". Every place where the paper used s ≫ D is listed above and replaced.

Necessity is covered in Claim 3. The W₂ ⇔ Kolmogorov equivalence is the paper's remark after Theorem 1.

COVERAGE: Lemma "block" (lines 352–407) line by line, the proof of the sufficient part of Theorem 1 (lines 438–480), and Lemmas lists, expansion and boundary (lines 187–296) as consumers. I checked the order of limits (N → ∞, then ρ↓0, A→∞, p↓0, then W → ∞) against the new constants. Omissions: the argument is a delta. A fully rewritten proof does not exist yet, and any release must write one out.

DEPENDENCIES: Claim 1 (VERIFIED above). main.tex Lemmas diag, lists, expansion, boundary and block, and §5, all given. Lemma operator is no longer used for Theorem 1 under H.

ERRATA: none affecting correctness. Wording: the remark after (2) that the first constant is "independent of p, accuracy ρ and list multiplier A" should say it depends on (δ, C₀) only. The note states this but should carry the δ.

---

## Claim 3: Necessity and Claim 0

STAGE: PROOF-AUDIT
VERDICT: VERIFIED (both)

CLAIM: (a) If s is bounded along a subsequence, the supremum of the Kolmogorov distance is at least 1/(2(s+1)). This holds deterministically, for every sign system and every S. (b) Paley Type I (q ≡ 3 mod 4 a prime power, N = q+1) satisfies H with C ≤ 4.8.

EVIDENCE:
- (a) Take s coefficients equal to 1/√s on sampled rows. X_a then has at most s+1 atoms x₀ < … < x_s. Write Δ₀ = Φ(x₀), Δ_{s+1} = 1−Φ(x_s), and let Δ_i be the interior Φ-increments. The distance is at least max(Δ₀, Δ_{s+1}, max Δ_i/2), and these increments sum to 1. The minimum of this maximum is 1/(2(s+1)), so the note's constant is exactly right. Paley is not used.
- (b) Four finite rows: a squarefree quartic, so Weil gives ≤ 3√q. There are at most 4 diagonal corrections and the ∞ column, for a total ≤ 3√q+5. With the border row (all ones): a cubic, total ≤ 2√q+4. Pairs sharing one index give 0. My exact computation over all disjoint pair pairs, for q ∈ {7,…,131} (16 primes ≡ 3 mod 4), gave √N·max \|⟨g_e,g_f⟩\| ≤ 2.83. Shared-index inner products were exactly 0. These agree with Stage 1, which also covered prime powers.

COVERAGE: Complete. DEPENDENCIES: Weil's bound for multiplicative characters (standard). ERRATA: none.

---

## Claim 4: Scope

STAGE: PROOF-AUDIT
VERDICT: VERIFIED as scoped below

CLAIM and EVIDENCE:
- **Paley is not needed.** §§4–5 use only H for orthogonal ±1 rows, with arbitrary column count n ≥ N. The result holds for every such system, uniformly in the constant C. Paley I is one instance (Claim 3b). Walsh and Paley II violate H.
- **Claim 1 needs only k = o(N).** The trace floor above shows this is sharp when n ≍ N.
- **What restriction the proof actually uses.** The condition "k ≤ N^{1−δ}" is used only through log(N/m) = O(ℓ) for the sizes m ≥ s that actually occur. These are the predictor support count, the boundary approximant count and the block count. Sizes m < s are never needed. So the condition used is exactly log(N/s) = O(log(N/k)), together with s → ∞. The condition k ≤ N^{1−δ} is a uniform sufficient condition that makes this hold for every s ≥ 1.

OPTIONAL GENERALIZATION (my own, checked only at the level of this delta audit, not part of the note):

Under H, the conclusion holds whenever s → ∞ and log(N/s) ≤ L·log(N/k) for a fixed L. Since s/D → ∞ implies log(N/s) ≤ 2ℓ, this contains the paper's Theorem 1 for H-systems. At k = N/log N it allows s ≥ N/(log N)^L for any fixed L, whereas D ≍ N/(log N)². This is a small improvement in the nearly linear range. It is consistent with the note's §5 "Where this argument stops" analysis.

Relaxing C/√N in H to a weaker decay rate looks possible, but I did not check it.

---

## Exposure

- Read: the note, in full. main.tex lines 1–600. The Stage 1 report, which I read **after** completing my own checks of §§3–5 and the computations. It agreed with my findings and changed none of my verdicts.
- Not read: any other file in the review directory. No web sources.
- Wrote: only this file. Scripts are in `[local scratch path redacted]`: `check.py` (Claim 0 exact correlations; ‖A_S‖ for Paley and Walsh) and `greedy.py` (heuristic search over T).

## Resources

About 200 CPU-seconds in total, on one core, with `nice`, BLAS threads at 1, and `~/.venvs/claude/bin/python`. The largest matrix had order 8646 (the Gram of pair products at q = 131). Wall time was about 4 minutes of compute.

---

## Overall verdict

This argument proves "Paley Type I: s → ∞ suffices for k ≤ N^{1−δ}", relative to main.tex at 3f7dc19 taken as given. It also proves the corresponding statement for any orthogonal ±1 system satisfying H. The proof of the converse is trivial and universal.

The load-bearing new step is the first description in §4. It compresses the top eigenvector of A_T into a random r = m^{3/4} subset B, the spectral subspace of A_B, and a fixed net of dimension o(m). This replaces the e^{Θ(N)} net that Stage 1 identified as fatal to a naive proof. I checked it completely, and it holds using only k = o(N). No step remains unresolved.

The residual risk is editorial, not mathematical. §5 is a list of changes to the paper, and a written-out proof of Lemma "block" and Theorem 1 under H should get its own read before release. The priority of the abstract local estimate is still unexamined.
