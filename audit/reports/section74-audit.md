```
STAGE: PROOF-AUDIT (written text)
VERDICT: VERIFIED
```
Auditor: Claude Opus 5.5, cold, 2026-12-16. Text audited: `paper/main.tex` lines 601, 794–937, 1233–1240, 1245. No mathematical gap was found. Errata E1–E3 are statement-level fixes and E4–E7 are optional; none changes a theorem.

## EVIDENCE

**Definitions (796–800).** The ordered-pair Gram matrix is A*A, where M_T = AA*, so the two have the same nonzero spectrum. Monotonicity in T holds because M_T is a sum of positive rank-one terms. ‖M_{{i,j}}‖ = 2‖g_ij‖² = 2. Hence R_s ≥ 2/max(2,s), and this needs s ≤ k and k ≥ 2, which hold.

**Remarks (812–814).** log(N/s) ≤ Cℓ is equivalent to s ≥ N(k/N)^C. When k ≤ N^{1−δ}, log(N/s) ≤ log N ≤ ℓ/δ. The claim (local) ⇒ R_s ≤ 2τ follows from ‖M_T‖ = 2‖A_T‖. Uniformity over arrays with constant C_H follows by applying (b) to a violating sequence of arrays. The example k = N/log N, s ≥ N/(log N)^C is correct.

**(b) Sufficiency (833–847).**
- s → ∞ follows from R_s ≥ 2/max(2,s).
- (Mo) holds for m ≥ s. When |T| < s, T is enlarged inside S, which is possible because s ≤ k. The bound C_0 R_s m uses C_0 ≥ 1, and C_0 is an integer in Lemma 4.1.
- I checked every place where k ≤ N^{1−δ} enters the proofs of Lemma 7.3 and Theorem 4. There are three: step (a), the block count in (i), and the approximant cost in (ii). Step (b) of Lemma 7.3 depends on δ only through C_2.
- In (a), J log(eN/J) ≤ J(1 + Cℓ + log(1/((2C_0+1)p))). The extra term is O_{p,C_0}(m), and C_2 = (2C_0+1)C does not depend on p, as (omitted) requires. The hypothesis (2C_0+1)p < 1 is harmless but not needed.
- In (i), the number of blocks is at most 2 + log₂(k/s) = O(1+ℓ).
- In (ii), the bound is correct apart from the omitted flags (E1).
- (iii): blockH applies with m = min(m_j, k) ≥ s → ∞.
- Lemma 2.2 needs only ℓ → ∞, with O((1+ℓ)²) ≤ e^{B_0ℓ} pairs. Lemma 2.4 needs ε(1+ℓ)² → 0 with ε = e^{−2ℓ}. The constant part of g needs k/N → 0.

**(a) Necessity (849–903).**
- *Step 1.* ‖b‖_∞ ≤ L_0/√m gives ‖c‖_2 ≤ 1 and ‖c‖_∞ ≤ s^{−1/2}, and β ≤ (k−m)^{−1/2} ≤ s^{−1/2} uses k − m ≥ s. The padded vector has unit norm, so it lies in A_s(S). The padding signs are independent of the column, so at each y the products ε_i h_i(y) are i.i.d. uniform. The bound |t|·W_1 ≤ |t|·W_2 holds.
- *Step 1, division.* (k−m) log cos(βt) = −(1−‖c‖²)t²/2 + O(β²t⁴), so the limit is nonzero at r_* = 0 and at r_* = 1 alike. Degenerate limits are covered by Lévy's continuity theorem. W_2 convergence follows from convergence of second moments and the triangle inequality.
- *Step 2.* The clipping error is Σ_i (σ_i²/m) E[Z²; |Z| > L_0/σ_i] ≤ E[Z²; |Z| > L_0] for σ_i ≤ 1. The coupling bound d(b) ≤ d(b̃) + 2‖b−b̃‖ is correct, and the constant 8 comes from (x+y)² ≤ 2x² + 2y². The bound is uniform in Σ, which the later sequences in w and v need.
- *No escape of mass.* I re-derived 2A²P(E) + 36/A² + 4E d², using E‖b‖⁴ ≤ 3.
- *Concentration.* Var_b‖b‖² ≤ 2κ_0/m, and e^{−x/2} is ½-Lipschitz. V_Σ ≤ ‖Σ‖ uses ‖h‖² = m. The Jensen gap is at least e^{−κ_0/2}·Var/8.
- *Step 3.*
  - Γ_v has zero diagonal. Bessel's inequality gives row norms ≤ 1 for each i, because the products g_ij, j ≠ i, are orthonormal.
  - E[vΨ_v] = ‖Γ_v‖²_HS/m and ‖Γ_v‖²_HS = ⟨M_T v, v⟩.
  - When |w| ≤ 1: E[whh^T] has spectrum in [−1,1] and Γ_w in [−2,2]. Σ = I + Γ_w/2 has unit diagonal and spectrum in [0,2], and E Ψ_w = 0.
  - Sign trick: tr(Γ_v (E w) I) = 0.
  - Ψ_v² ≤ V_{Γ_v²}, and Γ_v² has diagonal ≤ 1.
- *Step 4.* Lemma 3.1 gives ‖M_S‖ ≤ 32K²D with K = 1, under (setup), with high probability; this is exactly what is used. D = o(k) is stated after Theorem 2 (line 122). Lemma 2.1 provides the violating T. The result holds for every k = o(N).

**Proposition 7.4.**
- t ≡ 2 or 4 (mod 6) ⇒ 3 | t²+2, so r is an even integer. t ≤ r follows from (t−1)(t−2) ≥ 0, which makes the conditional laws well defined. EJ⁴ = rt² = 3r² − 2r.
- The coefficients of ρ₂ and ρ₄ in the moment expansion are correct, so ρ₄ = 0 because r ≥ 6.
- The factorization over blocks is correct, and the pair products are orthonormal, so M_T = 2P, ‖M_T‖ = 2 and R_r = 2/r.
- The inclusion bound ((k−r)/N)^r ≥ (k/2N)^r ≥ N^{−1/3} holds, using r ≤ log N/(3 log 2) ≤ k/2. The ratios (k−i)/(N−i) decrease in i, so the counts are negatively correlated and Chebyshev applies.
- The atom has mass 1 − r/t² = 2/3 − 2/(3t²); this equals 5/8 at t = 4 and increases with t.
- The W_2 derivation is correct: P(|Z| < 1/4) ≤ 1/(2√(2π)) = 0.1995, so the probability is ≥ 0.4255 > 2/5. The coupling bound is uniform, so the infimum is ≥ 0.0266 > 1/40, and √(1/40) = 0.158 > 1/7.
- **Exact check (Python):** W_2 is 0.4918 at t = 4 and 0.5186 at t = 1000, so the 1/7 bound has a large margin. For t = 4, r = 6, all 56 products of 1–4 distinct coordinates have mean exactly 0 under the rational block law, and the law sums to 1.
- (iii): Berry–Esseen gives a bound ≤ C s^{−1/2}. log(N/r)/ℓ → ∞ holds.

**Walsh formula (925–929).** Both branches check out, including ⌈s/2⌉ ≤ L when s ≤ 2L. L ≥ 1 whenever k ≥ 2, and L ≤ 16D follows from ‖M_S‖ = 2L ≤ 32D. Both "recovers" claims are correctly scoped.

**Paley II remark (931).** ⟨g_z, g_{z'}⟩ = 1 − 8/N, and the test vector gives 2(1 + (l−1)c).

**Open questions and Formal verification.** "Suffices exactly when it forces R_s → 0" is correct, because (a) holds without the log condition. The Lean scope is consistent: Proposition 7.4 and Theorem 6 are listed as proved on paper only.

**Credit (933–936).**
- BCG2 (arXiv v1 PDF, read): (1.3) quantifies over arbitrary a_ij, and Λ is the top eigenvalue of Cov(X_iX_j − EX_iX_j); for sign rows this is ‖M_T‖. Thm 1.1 assumes an isotropic, symmetric law and gives E_θ ρ ≤ c Λ log n / n. §8, Prop. 8.1, bounds σ_4² by the average error, which is a thin-shell bound and is vacuous here since |X|² = m.
- Bradley–Pruss abstract: for each N ≥ 2, a strictly stationary, N-tuplewise independent sequence of bounded variables for which the CLT fails. This matches the text.
- Takeuchi abstract: d = 2, …, n−1, built from [n,k,d+1] binary codes, "even if d grows linearly in n". This matches the text.
- Pruss 1998: the text matches the title. I did not read the abstract.

## COVERAGE
All the items in the brief were checked. Symbols:
- Σ, Γ, Ψ, L_0, b̃, R_s, G_s and r_* do not appear outside §7.4.
- J clashes inside §7.4 (E4).
- t clashes inside the proof of Proposition 7.4 (E5).
- r is reused across sections (Lemma 7.2, Lemma 6.1, the intro), which is tolerable. L (Walsh, max_u L_u) sits next to L_0, which is tolerable.

## ERRATA
**Correctness (statement-level):**
- **E1, l.845:** "so for $\ell\ge1$ the total is at most $Bm_i\ell$ with $B=2C+10$." This omits the block-membership flags (2m_i log 2). Fix: "$B=2C+12$", or "with $B$ depending only on $C$".
- **E2, l.814:** "no condition on the moments of order at most four can replace $R_s(S)$." R_s(S) is itself determined by fourth moments of the sampled rows, and it also fails in that range (R_r = 2/r → 0). Fix: "no condition on the moments of order at most four, $R_s(S)$ included, is sufficient."
- **E3, l.827:** "the same operators $M_T$." The two arrays live on different column spaces. Fix: "the same Gram matrices $(\E h_ih_jh_ah_b)$, hence the same $\|M_T\|$ and $R_s(S)$."

**Optional:**
- **E4, l.839 vs l.906:** J = (2C_0+1)pm and the block sum J appear in the same subsection. Rename one of them.
- **E5, l.920:** "$\sup_t|\PP(X_a\le t)-\Phi(t)|$" uses t, which is the block parameter in this proof. Use x.
- **E6, l.934:** "Their theorem is a sufficient condition … for a fixed set of rows." BCG2 Thm 1.1 assumes a symmetric law, and a column law of sign rows need not be symmetric. Add "when the column law is symmetric (adjoining the negated columns achieves this and changes no $M_T$)".
- **E7, l.839:** "take $p$ so small that $(2C_0+1)p<1$". This is unnecessary and can be dropped or kept.

## EXPOSURE
Residual risk lies only in inherited statements, which I used as audited: Lemma 4.1's three uses of D = o(m), and Section 5. My statement that §7.2–7.3 have exactly three uses of k ≤ N^{1−δ} comes from my own read of lines 694–739. I did not reread Gaposhkin Thm 2.2.13 because a prior report covers it, and for Pruss 1998 I checked only the title.

## RESOURCES
About 2 CPU-seconds, one core under nice, using `~/.venvs/claude/bin/python`. Script: `[local scratch script; path redacted]`. The BCG2 text was extracted with pdftotext.

## Coordinator dispositions (16 December 2026)

- E1: now "with a constant $B$ depending only on $C$" (the explicit value is not used later). Fixed.
- E2: now "no condition on the moments of order at most four, $R_s(S)$ included, is sufficient". Fixed.
- E3: Proposition 7.4(iii) and its proof now say the Gram matrices of pair products, $\|M_T\|$ and $R_s(S)$ agree. Fixed.
- E4: the label count in the sufficiency proof is renamed $J_0$. Fixed.
- E5: the Berry–Esseen supremum now runs over $x$. Fixed.
- E6: clause added that adjoining the negated columns makes the column law symmetric and changes no $M_T$. Fixed.
- E7: kept (harmless).
