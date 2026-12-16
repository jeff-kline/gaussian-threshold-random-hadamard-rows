# Cold Stage 2 audit of the new §6.2 and §7 text (2026-12-16)

**OVERALL VERDICT: VERIFIED. I found no mathematical errata. The optional improvements are editorial, plus one strengthening of Proposition prop:typeII that is available at no extra cost.**

Examiner: Claude Opus 5.5, cold read-only Stage 2 audit of the written text.
Target: `gaussian-threshold-random-hadamard-rows_release/paper/main.tex`, working tree (mtime 14:29). The audited material is `git diff HEAD -- paper/main.tex`: §6.2 (lines 522–554), §7 (lines 571–780) and §9 open questions (lines 1076–1083). I also audited the new bibitems DE, Ha, IK, LN, Pa and PG. I treated the unchanged §§2–6.1 as given and checked only the hypotheses under which they are invoked.

Exposure: I formed every verdict below before reading the background file `paley-stage2-2026-12-16.md`, which I opened at 14:38:50 CST. It agrees with my findings and changed no verdict. Its Claim 3(b) states "C ≤ 4.8", whereas the paper states C_H = 6 and proves 11/2. Both are valid upper bounds.

Scripts (venv `~/.venvs/claude/bin/python`, one core, `nice`) are in `[local scratch path redacted]`: `paley_check.py` and `typeII_cos_check.py`.

---

## 1. §6.2 cosine test (Theorem 1 converse)

**VERDICT: VERIFIED**

Text: "Under rule~(A) every column gives $\cos^s\beta$. Under rule~(B) a column with $h_u(y)=1$ gives $\cos^{s-2l}\beta\,\cos^l2\beta$ …"

- Column averages. In column y the summands ε_i h_i(y)β are independent symmetric with magnitude β, so the average is cos^s β. Under rule (B) a pair contributes ±βh_x(y)(1+h_u(y)), which has magnitude 2β or 0. The Walsh character h_u, u≠0, is balanced, so exactly half the columns of each type occur. Correct.
- Identities. Put t = tan²β. Then cos2β = cos²β(1−t) and 1 = cos²β(1+t). These give cos^{s−2l}β = cos^sβ(1+t)^l and cos^{s−2l}β cos^l 2β = cos^sβ(1−t)^l. So E_B is as written. In ((1+t)^l+(1−t)^l)/2 only even powers survive, each with a nonnegative coefficient, for every t ≥ 0. This holds even when t > 1, so the lower bound C(l,2)t² is valid.
- Constants. β = s^{−1/2} ≤ 1 < π/2, so tan β ≥ β gives t² ≥ 1/s². Also cos β ≥ 1−β²/2, and Bernoulli's inequality gives (1−1/(2s))^s ≥ 1/2. Together these give a gap of at least l(l−1)/(4s²). One of E_A and E_B is then at distance at least half the gap from e^{−1/2}, and an average at that distance forces some signing at that distance. Since cos is 1-Lipschitz, W_1 is at least this distance, and W_2 ≥ W_1.
- Numerics. The identity E_B = cos^sβ((1+t)^l+(1−t)^l)/2 holds to 1e−9 for all s<400 and 0≤l≤s/2. The minimum of gap/(l(l−1)/(4s²)) is 1.217, which is at least 1. Brute force on Walsh N=16, s=6, l=2, over all signings, gives E_A = 0.597776 and E_B = 0.618702, matching the formulas exactly.

**c(C) = 3α_C²/64: VERIFIED.**
- l ≥ α_C s − 1 holds because L_u ≥ D/128 ≥ s/(128C) ≥ α_C s and ⌊s/2⌋ ≥ s/2 − 1/2 ≥ α_C s − 1.
- If α_C s ≥ 4, then l ≥ 3α_C s/4 and l−1 ≥ α_C s/2, which gives 3α_C²/64.
- If α_C s < 4, then s+1 < 4/α_C + 1 ≤ 9/(2α_C) because α_C ≤ 1/2. The atom bound then gives W_2 > √π α_C/18. This exceeds 3α_C²/64 because √π/18 ≈ 0.0985 > 3α_C/64 ≤ 0.0234. I also checked numerically at α ∈ {1/2, 1/4, 1/128, 1/1280}.
- The sums used under both rules lie in A_s(S) with exactly s entries ±1/√s.

## 2. eq:atoms

**VERDICT: VERIFIED** (the Kolmogorov step is correct but terse)

- Kolmogorov bound. Let ν have r ≤ s+1 atoms and let K be its sup distance from Φ. Each end interval has normal mass at most K, and each of the r−1 interior intervals has mass at most 2K. So 1 ≤ 2K + 2K(r−1) = 2Kr, which gives K ≥ 1/(2r) ≥ 1/(2(s+1)). The text's "These masses sum to one, so…" is correct, but it hides this weighted count. The naive count over r+1 intervals would give only 1/(2(s+2)).
- W_2 bound. Take r intervals of radius ρ = √(2π)/(4(s+1)). Their normal mass is at most 2ρ r/√(2π) ≤ 1/2. So in any coupling, with probability at least 1/2 we have |X−Z| ≥ ρ, and W_2 ≥ ρ/√2 = √π/(4(s+1)). Correct.
- Atom count. An equal-weight sum of s sign rows takes values s^{−1/2}(s−2j), j = 0,…,s, which is s+1 values.
- *Optional:* add the line "if K is the distance, then 1 ≤ 2K+2K(r−1)".

## 3. Theorem 2 (E|X|) argument

**VERDICT: VERIFIED (intact)**

- Under rule (B), half the columns have variance (s−2l)/s → 1−2α and half have (s+2l)/s → 1+2α. The summands are at most 2/√s, and α ∈ [α_C, 1/2] because l/s ≥ α_C − 1/s.
- Uniform integrability follows from bounded second moments, and the case α = 1/2 is handled by Cauchy–Schwarz. Strict concavity gives the gap.
- The s_0(C) contradiction argument concerns a deterministic function of (s,l), and s → ∞ is assumed. Nothing in it depends on the cosine rewrite.

## 4. Hypothesis (H) and the remarks around it

**VERDICT: VERIFIED**

- ⟨g_ij, g_il⟩ = ⟨h_j, h_l⟩ = 0.
- Row and column negations and permutations preserve |⟨g_e, g_f⟩|.
- For Walsh, h_x h_{x+u} = h_u, so (H) fails.

## 5. Lemma lem:local

**VERDICT: VERIFIED**

I checked every step and constant.

- **(halfbound).** For fixed i, the products g_ij (j≠i) are orthonormal. Bessel gives ⟨A_T v, v⟩ = ½ Σ_i Σ_{j≠i} ⟨v, g_ij⟩² ≤ |T|/2.
- **(gram).** The Gram matrix has row sum at most 1+(L−1)C_H/√N, and the analysis operator squared equals the Gram norm. With L = C(m,2) this gives ‖A_T‖ ≤ 1 + C_H m²/(2√N).
- **Reduction.** m ≥ m_0 = ⌈2/τ⌉ gives τm − 1 ≥ τm/2, hence m > m_1 = τ√N/C_H.
- **First description.**
  - E_B A_B = π_2 A_T.
  - The expansion of ‖A_B v‖² is correct. Equal edges give ⟨A_B v, v⟩, edges sharing one label give 0, and the disjoint part of the T-expansion equals λ² − λ.
  - E‖A_B v − π_2λv‖² = π_2λ − π_4λ + (π_4 − π_2²)λ² ≤ π_2λ, using π_4 ≤ π_2². That inequality holds because (r−a)/(m−a) decreases in a, and r ≤ m.
  - The spectral step gives ‖(I−P)v‖ ≤ 2(π_2λ)^{−1/2}.
  - π_2 ≥ r²/(2m²) is equivalent to m(r−2)+r ≥ 0, which holds for r ≥ 2. Hence π_2λ ≥ τm^{1/2}/2 and ‖(I−P)v‖ ≤ 2√2 τ^{−1/2} m^{−1/4}.
  - tr(A_B²) = Σ⟨g_e, g_f⟩² ≤ r²/2 + C_H² r⁴/(4N). Then dim ≤ tr/c², with c = π_2τm/2 ≥ τr²/(4m), gives 8m²/(τ²r²) + 4C_H² m²/(τ²N) ≤ η_N m. Here r² ≥ m^{3/2}, m > m_1 and m ≤ k. The bound holds for every r-subset B of [N], so it applies to the predetermined nets.
  - Net size is (1+16/τ)^d for accuracy τ/8. ‖v − Pv/‖Pv‖‖ ≤ 2‖(I−P)v‖. ⟨A_T w, w⟩ ≥ λ − 2‖A_T‖‖v−w‖ ≥ λ − τm/4 > τm/2.
- **Second description.**
  - Row sums are at most 1. The heavy count L(η − C_H N^{−1/2}) < 1 gives L < 2/η once C_H ≤ N^{1/4}/2. The heavy weight is then at most 1 + 2C_H N^{−1/4} ≤ 2 (unordered), so ordered heavy weight inside T is at most 4.
  - τm − 4 ≥ τm/2 once τm ≥ 8. Since σ(j) ≤ 1, we get |G| > τm/4.
  - Retained score: variance ≤ θη. Chebyshev gives 64η/(θτ²) = 64N^{−1/8}/τ², and Markov over G gives at most 128N^{−1/8}/τ².
  - |U|: P(|U| > 2θm) ≤ 1/(θm), and θ m_1 = τN^{3/8}/C_H → ∞.
  - |Λ| ≤ 8|U|/(θτ) ≤ 16m/τ.
- **Counting.**
  - Descriptions number at most N^r (1+16/τ)^{η_N m} (2θm+1) N^{2θm}.
  - The rate ε_N → 0 uniformly in m > m_1, since r log N/m ≤ 2m_1^{−1/4} log N = O(N^{−1/8} log N) and 2θ log N → 0.
  - Inclusion: C(16m/τ, t)(k/N)^t ≤ 2^{16m/τ} e^{−τmℓ/8}.
  - The union bound is over predetermined descriptions and is unconditional, so it is legitimate even though B, U ⊆ S.
  - Σ_m exp{−m(τℓ/8 − 16 log2/τ − ε_N)} = o(1) because ℓ → ∞, which requires only k = o(N). It depends only on (τ, C_H, N, k/N), so the uniformity in n and in the array is delivered.
- **Trace remark.** ‖A_T‖ ≥ tr/n = |T|(|T|−1)/(2n). Correct.
- *Optional:*
  - η (= N^{−1/4}) clashes with η_N, and t (= ⌈τm/8⌉) clashes with t = tan²β in §6.2 and with the Kolmogorov variable. Rename one of each pair.
  - "every score σ(j) is at most one" deserves "(Bessel)".

## 6. Lemma lem:blockH (modified block lemma)

**VERDICT: VERIFIED**

- (Mo): ‖M_T‖ ≤ max(2τC_0 m, m_0(τ)) for every rational τ on good samples, which is o(m). The lemma's hypothesis k ≤ N^{1−δ} implies Lemma local's k = o(N).
- "Exactly three steps." I searched the proof of Lemma lem:block (lines 360–407) for every use of D:
  - line 367, the log(N/m) ≤ 2ℓ count;
  - line 376, the list sum from ⌈D⌉;
  - line 387, (opbound) ⇒ (prodcond);
  - line 390, the off-diagonal term O(D/m).

  (a), (b) and (c) cover all four uses; (c) covers both line 387 and line 390. There is no other use.
- (a) Since j log(eN/j) increases for j ≤ N and ℓ ≥ δ log N, the cost is at most J(1+ℓ/δ). So C_2 = (2C_0+1)/δ is independent of p, ρ and A, and C_0√(C_3 p)(1+|t|) → 0 as p ↓ 0 last.
- (b) The sum from m = 1 is o(1) because ℓ → ∞.
- (c) Σ_{i≠j∈T} ‖Π_T(v h_i h_j)‖² = Σ_l ⟨M_T vh_l, vh_l⟩ ≤ |T|‖M_T‖ = o(m²), uniformly in complex |v| ≤ 1. This is (prodcond). The off-diagonal term is O(‖M_T‖/m) = o(1).
- The order of limits N → ∞, ρ, A, p is unchanged, because (Mo) is an N → ∞ statement on good samples.

## 7. Theorem thm:nearorth, sufficiency and necessity

**VERDICT: VERIFIED**

- (i) With d = s: w_0² = s·max a² ≤ 1, Σ_{j≥1} w_j² ≤ 2Σ‖X_j‖² ≤ 2, and the total is at most 3. There are at most 2 + log_2 k ≤ 2 + ℓ/(δ log 2) blocks. These are exactly the hypotheses of Lemma boundary.
- (ii) The prefix plus block has fewer than s·2^{i+1} = 2m_i labels.
  - Label cost is at most 2m_i(1+ℓ/δ), and the net costs at most 2m_i log(1+2e^{2ℓ}).
  - The approximation error ε = O_t(e^{−2ℓ}) satisfies ε(1+ℓ)² → 0.
  - The O(ℓ²) pairs (m, M) stay below exp(B_0ℓ).
  - The constant part (E_S Σ_{l∈S} |E h_l|² ≤ k/N) is free of D.
- (iii) Dyadic start at s. Every run start j has m_j = 2^j s ≥ s → ∞, and m_j < k + s ≤ 2k. So m = min(m_j, k) → ∞, the coefficients are at most 1/√m_j ≤ √2/√m, and the combined size is at most (2^W+1)m. Lemma blockH therefore applies to every run, including the first, which may carry a fixed share of the energy. The tolerance/contradiction argument and Σb² ≤ 3 give total remainder o(1), so no initial blocks need discarding.
- Uniformity: every good-sample requirement has a probability depending only on (N, k, δ, C_H). Lemma lists is universal, Lemma local depends on C_H, and the constant term is universal. Lemma diag over sequences of arrays therefore delivers "uniformly in n and over arrays satisfying (H) with C_H".
- Necessity: equal weights s^{−1/2} on any s sampled labels give at most s+1 values, and eq:atoms gives both bounds deterministically.

## 8. Corollary cor:paley

**VERDICT: VERIFIED** (numerically confirmed)

- I+Q is as written, including h_x(x) = 1, h_x(∞) = −1 and h_∞ = 1. Q is skew-symmetric because χ(−1) = −1.
- The substitution y = x + (x'−x)/(1−z) gives (y−x)(y−x') = (x'−x)² z/(1−z)², so the sum is Σ_{z≠1} χ(z) = −1, and column ∞ adds +1. Row x is orthogonal to row ∞ because Σ_{y≠x} χ(x−y) = 0. Then QQ^T = qI and (I+Q)(I+Q)^T = (q+1)I.
- (H) with four finite labels: the product is χ(f), f monic quartic with distinct roots, so f is not cg². Weil gives at most 3√q. Five exceptional columns (x_1,…,x_4 where χ(0)=0 versus ±1, and ∞) add at most 5.
- (H) with ∞ and three finite labels: the product is (−1)³χ(g), g a cubic, giving at most 2√q + 4.
- The constant: (3√q+5)/√(q+1) < 3 + 5/√(q+1) ≤ 11/2, with equality in the last step at q = 3.
- Exhaustive numerics over all 4-subsets of rows, after checking H H^T = N I:

  | q | N | √N · max\|⟨g_e,g_f⟩\| | paper bound |
  |---|---|---|---|
  | 3 | 4 | 2.000 | 5.10 |
  | 7 | 8 | 2.828 | 4.57 |
  | 11 | 12 | 1.155 | |
  | 19 | 20 | 2.683 | |
  | 23 | 24 | 1.633 | |
  | 27 (F_3[x]/(x³−x+1)) | 28 | 2.268 | 3.89 |
  | 31 | 32 | 1.414 | |
  | 43 | 44 | 1.809 | |
  | 47 | 48 | 2.309 | |
  | 59 | 60 | 1.549 | |

  At q = 3, N = 4 there is no set of four finite labels, so only the border case occurs. All values are well below 6.
- The invariance sentence is correct, though redundant once (H) is invariant.

## 9. Walsh comparison paragraph

**VERDICT: VERIFIED**

At k = ⌊N^{4/5}⌋, μ ∼ N^{3/5} and H/log(2+H/μ) = O(log N), so D ∼ N^{3/5}. The Theorem 1 converse with C = 1 covers s = ⌈log N⌉ ≤ D. The Paley side follows from Corollary cor:paley with δ = 1/5.

## 10. Paley type II construction and Proposition prop:typeII

**VERDICT: VERIFIED**

- Q² = qI: −1 from the character sum and +1 from column ∞. (Q+I)² + (Q−I)² = 2(q+1)I, and the off-diagonal block is (Q+I)(Q−I) − (Q−I)(Q+I) = 0.
- h_z^+ + h_z^- = (2Q_z, −2e_z) and h_z^+ h_z^- = (1−2e_z, −1+2e_z). The matched inner product is (2/N)(q+1−4) = 1 − 8/N.
- Numerics at q = 5, 13, 17: H H^T = NI, the matched products have N·⟨,⟩ = N − 8 exactly, and the zero fractions for l = 1, 2, 3 are at least 1/2 − l/N.
- E L = k(k−1)/(2(N−1)) ≥ k²/(4N) for k ≥ 2.
- Cov ≤ 0 because (k)_4/(N)_4 ≤ ((k)_2/(N)_2)², so Var L ≤ E L. Chebyshev then gives P(L < E L/2) ≤ 4/E L → 0.
- l = s/2 ≤ k²/(8N) ≤ L. The zero fraction is (N/2 − l)/N.
- An atom of mass α forces Kolmogorov distance at least α/2.
- s ≤ k²/(4N) ≤ k/4, so a ∈ A_s(S).
- s = 2⌊k²/(8N)⌋ → ∞ and s/N → 0.
- Row negations are absorbed by the coefficient signs. Column negations and permutations preserve zeros and fractions.

**Optional improvement (substantive, cheap).** The cosine argument of §6.2 transfers verbatim to type II.
- Under rule (B), a matched pair contributes ±2β in every first-half column except column z, and 0 in every second-half column except column z.
- So outside at most 2l columns, rule (B) has exactly the Walsh two-law structure, and rule (A) gives cos^sβ in every column.
- Hence E_B − E_A ≥ l(l−1)/(4s²) − 4l/N.
- Combined with L ≥ μ/8 and eq:atoms for bounded s, this gives failure for every s ≤ Cμ (any fixed C, any parity), with constant ≍ min(1/2, 1/(8C))².
- For k ≥ √(N log N) the second-kind threshold then becomes exactly "s/μ → ∞ iff", matching the form of Theorem 1, instead of "s/μ → ∞ suffices; even s ≤ μ/4 fail".

## 11. The k²/N scale paragraph (unreviewed deduction)

**VERDICT: VERIFIED as written**

- When k ≥ √(N log N), μ ≥ H, so H/log(2+H/μ) ≤ μ/log 2 and μ ≤ D ≤ 1 + 2.45μ. So D ≍ μ.
- Theorem 1 applies to every array, so it covers type II along q ≡ 1 mod 4.
- Proposition prop:typeII's hypotheses hold: k/√N ≥ √(log N) → ∞, and k = o(N) from the setup.
- The N^{4/5} contrast sentence is correct.
- The open question's claim that the two bounds meet in order only for k ≥ √(N log N) is correct, since D ≫ μ below that.
- The paragraph does not overclaim. It asserts failure only for even s ≤ μ/4, not for every s ≤ Cμ. See §10 for how to close this gap.

## 12. Short character sums paragraph and citations

**VERDICT: VERIFIED.** The wording edits listed below are optional.

- **Davenport–Erdős.** Harper's introduction (arXiv 2203.09448v1, p. 2) confirms the Legendre symbol, H → ∞, (log H)/log q → 0. The Crossref DOI metadata matches (Publ. Math. Debrecen 2, 252–265).
- **Perret-Gentil.**
  - Theorem 2.14 (arXiv 1609.09334, PDF text) states: for a coherent family of trace functions and subsets I_q ⊆ F_q with F_q I_q-compatible, the sums over I_q + x, normalized by √|I_q|, converge to a Gaussian, real N(0,1) for real t, when q, |I_q| → ∞ with log|I_q| = o(log q).
  - Compatibility (Def. 2.11) is restrictive only for Kummer sheaves with deg f > 1. χ(x) has degree 1, so arbitrary sets are allowed.
  - Prop. 7.5 states that Kummer families are coherent. Theorem 2.16 is the quantitative version with a rate.
  - The paper's statement is accurate. The translate claim is also right: Σ_{x∈I} χ(x−y) is a sum over I − y.
  - *Optional:* "Both proofs use moments and Weil's bound". For Perret-Gentil's general trace functions the input is Deligne's theorem, which specializes to Weil for χ. Say so.
- **Harper.**
  - Theorem 1: for fixed A > 0 and H = q/log^A q, as q runs over all large primes with χ the Legendre symbol, S/√H does not converge in distribution to N(0,1). The proof exhibits a special sequence of primes along which the sums stay away from normal.
  - The paper's "do not converge to the normal law along a sequence of primes" is accurate. "as q runs through the primes (along a sequence of primes with highly biased χ the sums stay away from normal)" would be more precise.
  - Crossref confirms J. Inst. Math. Jussieu 24 (2025) 1395–1427, DOI 10.1017/S1474748025000039. The arXiv page lists no journal reference, but the DOI resolves.
  - *Optional credit:* Harper's abstract and introduction cite Lamzouri (2013), who extended Davenport–Erdős to non-real characters with a rate and conjectured a CLT for H = o(q/log q). Harper also proves the CLT for almost all characters on q^{1−o(1)} ≤ H = o(q). Mentioning Lamzouri's conjecture would sharpen "These results leave open … q^β, β < 1". That sentence is consistent with Harper's introduction: Lamzouri's conjecture covers that range and is open for the Legendre symbol.
- **Weil bound citations.**
  - [LN, Theorem 5.41]: confirmed through secondary sources only (arXiv 1902.04736 Thm 3.5; arXiv 2408.14330; arXiv 2608.29906). They quote it as: multiplicative character of order m > 1 over F_q, monic f not an m-th power, d distinct roots in the splitting field, |Σψ(af(c))| ≤ (d−1)q^{1/2}. This matches the paper's paraphrase, which uses "c·g^m" with a = c.
  - [IK, Theorem 11.23]: secondary sources (math.ucr.edu notes; arXiv 2404.09295 and 1904.12373 via search snippets) cite it as Weil's bound for complete multiplicative character sums. One source quotes it for a prime p with (m−1)√p, and another quotes it with the degree in place of the number of distinct roots.
  - I could not see either book and cannot confirm the exact wording.
  - *Recommendation:* if IK states the bound over F_p only, it does not cover prime powers such as q = 27. Cite LN as the primary source for prime powers, or check the IK statement.
- **Paley 1933.** Crossref matches (J. Math. Phys. 12, 311–320).
- All cite keys resolve, and every bibitem is cited.

## 13. Open questions (§9)

**VERDICT: VERIFIED**

At k = N/log N and m = √N, the label cost per name is log(eN/(pm)) ≈ (log N)/2, while ℓ = log log N.

## 14. Process-history words

**VERDICT: VERIFIED** (no history words)

- "instead", "replaces", "now holds" and "as before" refer to mathematical comparisons with earlier sections, not to drafting history.
- *Optional:* in lem:blockH (a), "In the original count" could read "In the proof of Lemma~\ref{lem:block}".

## 15. Build log

**VERDICT: VERIFIED (clean)**

- I read `build/main.log` (14:29, same mtime as main.tex) and did not rebuild.
- 33 pages. No undefined references or citations, no rerun request, no overfull boxes.
- 4 underfull hboxes, all in the bibliography (K1, K2, K3, Ro). None of these entries was added in the diff.

---

## Errata (correctness)

None.

## Optional improvements

1. Extend Proposition prop:typeII via the §6.2 cosine test to every s ≤ Cμ, any parity (§10). This makes the second-kind threshold exact for k ≥ √(N log N) and removes the "even s ≤ μ/4" caveat in the k²/N paragraph and in the §9 open question.
2. Add the weighted count 1 ≤ 2K + 2K(r−1) to the Kolmogorov step of eq:atoms.
3. Rename clashing symbols:
   - t = tan²β (§6.2) versus t in sup_t and t = ⌈τm/8⌉;
   - η versus η_N in Lemma local;
   - l (pairs) next to ℓ = log(N/k).
4. Name Deligne alongside Weil for Perret-Gentil, credit Lamzouri (2013) together with his conjecture, and refine the Harper phrasing (§12).
5. Cite LN as the primary source for prime powers, or confirm that IK Theorem 11.23 covers F_q.
6. Replace "In the original count" with an explicit reference to Lemma lem:block.
