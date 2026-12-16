STAGE: PROOF-AUDIT

VERDICT: VERIFIED. No correctness defect was found in Theorems 1–3 as stated in paper/main.tex. The strengthened Lemma 6.1 (max_u L_u ≥ D/128 in every regime) and the compactness argument at (17) are correct. With them, c(C) and c_1(C) depend only on C. Every correction recorded in the three source-audit READMEs is present in substance. The exception is the notation-collision obligation (weighted E14, gap item 6): it was only partly carried out, and one new collision (a_0) was introduced. The errata below are documentation, missing-hypothesis-in-summary, and sharpening items. None of them is a gap.

CLAIM: paper/main.tex, SHA-256 c7ea91c652dedaa09e00459930f637d04a53ae5d7e974141c3692acec9bcd71e (891 lines). This is not the hash recorded at prose-pass hand-off (9e290eff…), so the file changed after that log was written. My comparison was made directly against audit/inputs/manuscript-draft-2026-12-16.md, so it covers those later changes. Scope:
- Theorem 1: sufficiency for every orthogonal ±1 array when s/D → ∞, uniformly in n and the array. Converse on Sylvester–Walsh n = N = 2^m: s ≤ CD forces sup W_2 ≥ c(C).
- Theorem 2: min_ε and max_ε of E|X_ε| tend to κ under (1). E|X_{T,ε}| → κ uniformly when s/D → ∞. Walsh 2^m small value κ − c_1(C) when s → ∞ and s ≤ CD. Walsh 4^m bent signing with limit F(√λ) > κ at density λ ∈ (0,1].
- Theorem 3: P{10^{-23}γ ≤ Δ(S) ≤ 32γ} → 1 for fixed γ ∈ (0,1), cyclic groups.
- Asymptotic only; no rate is claimed or verified.

EVIDENCE

A. Sections 6.1–6.2: the new strengthening (task 2 and coordinator point 1). Status: VERIFIED.
- The identity ‖M_S‖ = 2 max_{u≠0} L_u holds. M_S is diagonal in the character basis, and each entry counts the ordered pairs with x+y = u.
- Case μ ≥ H. Every unordered pair of S has exactly one shift, so Σ_u L_u = C(k,2) and max L_u ≥ C(k,2)/(N−1) ~ μ/2. Since H/μ ≤ 1, D ≤ 1 + μ + μ/log 2 ≤ 3μ once μ ≥ 1.8, which holds because μ ≥ H → ∞. So max L_u ≥ D/6·(1−o(1)) ≥ D/128. This step is deterministic.
- Case μ < H. Put x = H/μ > 1. The function log(2+x)/x is decreasing, and its value at x = 1 is log 3. Hence μ ≤ R log 3 and D ≤ 1 + 2.0986R ≤ 1 + 2.1R (checked numerically on x ∈ (1, 1001]).
- Subcase R < 32. Then D/128 < 0.533 < 1, and any two labels of S form a pair with a nonzero shift. So max L_u ≥ 1 ≥ D/128, deterministically, for k ≥ 2.
- Subcase R ≥ 32, second-moment identity. q = k/(2N) and r = ⌊R/16⌋ ≥ R/32. The identity E U²/(E U)² = E q^{−|V∩V'|} is exact, since E U² = Σ q^{|V∪V'|}.
- Same shift (probability 1/(N−1)). Then |V∩V'| = 2|E∩E'|. The specified-edge inclusion bound is (r)_j/(M_0)_j ≤ (r/M_0)^j. With q^{−2}/M_0 = 8/μ this gives (1+8r/μ)^r. Also 8r/μ ≤ x/(2 log(2+x)) ≤ x, so log(1+8r/μ) ≤ log(2+x), which is stronger than the stated 4 log(2+x). Then r log(1+8r/μ) ≤ (R/16)·4 log(2+x) = H/4 ≤ H/2, so the contribution is ≤ e^{H/2}/(N−1) → 0.
- Distinct shifts. The union of two matchings is a disjoint union of 4-cycles (plane cosets). If both u-edges of a cycle lie in E, both u′-edges are fully touched. A single u-edge touches two u′-edges at one endpoint each, so at most 2r edges are touched at one endpoint. Expanding over E′ gives the product bound exp(2r²/(M_0 q))(1+8r/μ)^{2U_2}, with M_0 q = k/4. The cycle expansion gives E z^{U_2} ≤ exp((r²/N)(z−1)).
- Both exponentials tend to 1. R ≥ 32 implies H/μ ≤ N^{1/32}, so k ≥ √(NH)·N^{−1/64} and 8r²/k = O(H² N^{−31/64}) → 0. Also z = O(N^{1/16}) and r = O(H), so (r²/N)z → 0. The ratio is 1+o(1), and P(U > 0) → 1.
- Coupling. The Bernoulli sample is the first Bin(N,q) labels of a uniform ordering. Its mean is k/2 and its variance is ≤ k/2, so by Chebyshev it lies inside S with high probability. Monotonicity gives L_u ≥ r. Finally r ≥ R/32 = 4R/128 ≥ (1+2.1R)/128 ≥ D/128 for R ≥ 0.53.
- Regimes covered: bounded D (R < 32, or μ ≥ H with μ bounded impossible since H → ∞), D → ∞, k near √N (R ≍ H/log H ≥ 32), and k² ≫ N log N (μ ≥ H). No regime is missing. The case split depends on the index, but every bound is uniform in the case parameters.
- Numerical check, Walsh random samples, m = 12–20, four regimes, 5 reps each. The minimum max L_u/D was 0.37–0.90. D/128 held in all 20 settings.
- §6.2 converse. The construction takes l = min(⌊s/2⌋, max L_u) pairs, and l ≥ min(⌊s/2⌋, s/(128C)). Each column sees one of two laws, which depend only on (l, s) and h_u(y). The averaged value E_ε E|X| = g(l,s) is therefore a deterministic function, the mean of the Rademacher quantities E|s^{−1/2}(2A_l + B_{s−2l})| and E|s^{−1/2}B_{s−2l}|. It is not a sample-dependent quantity.
- Coordinator 1b. No conditional Gaussianity of the remainder, and no property of the sample beyond Lemma 6.1, is needed when 2·max L_u < s ≤ CD. The s − 2l singletons carry independent random signs, and "some signing does at least this poorly" is an averaging argument.
- Compactness. Suppose g(l_j, s_j) > κ − c_1 along s_j → ∞. Extract l_j/s_j → α ≥ α_0 = min(1/2, 1/(128C)). The triangular CLT with summands ≤ 2/√s, together with uniform integrability from bounded second moments, gives the limit in (17). At α = 1/2 the variance-zero half contributes 0. So the limit is ≤ κ − φ(α_0) with φ(α) = κ(1 − (√(1−2α)+√(1+2α))/2) increasing, a contradiction for c_1 = φ(α_0)/2. Hence c_1 depends on C only.
- Small s. For s < s_0(C), X takes ≤ s_0+1 values. Intervals of radius ρ(C) with (s_0+1)·2ρ/√(2π) ≤ 1/2 carry normal mass ≤ 1/2, so W_2 ≥ W_1 ≥ ρ/2. Here ρ depends only on C, and this step needs no sample property. So c(C) = min(c_1(C), ρ(C)/2), for D bounded or unbounded.
- Numerical check of g(l,s) against the limit (17): s = 200 to 4000. Every g ≤ limit < κ, and the agreement is within 2·10^{-3}.

B. Theorem 1 sufficiency (§§2–5): re-derived step by step.
- Lemma 2.2(i)–(ii). The exponential-moment product bound, the convexity step e^{Mℓu/2} − 1 ≤ Mu(e^{ℓ/2} − 1), and the Markov exponent were all re-derived. The union over exp(B_0 ℓ) pairs closes with C_B > 2(B + B_0 + 1).
- Lemma 2.3. Squared modulus 1 + 2(p^{−2} − p^{−1})(1 − cos U) ≤ e^{U²/p²}. Algebra Y = vΠ(1 + ξ_C r_C).
- Lemma 2.3, degree ≥ 2. For each fixed complement set O, the multiplier w_O is common to all pairs disjoint from O. So the uniform-in-w condition (7) is applied with one w per O, and summing Π_O‖r‖²_∞ then gives K_1^{d−2}/(d−2)!. This ordering is what makes the step valid, and the text's "absorb them into v" is consistent with it.
- Lemma 2.3, tail. (K_1/p)^d/d!.
- Lemma 2.4. The bound w_j² ≤ 2‖X_{j−1}‖² and Σ w_j² ≤ 3 hold. The top-M/complement split with M = ⌈√(m_i m_j)⌉ gives (10). The offset average gives (j−i)/W·2^{−(j−i)/4}, summable. Errors O((1+ℓ)e^{−ℓ/4} + (1+ℓ)²ε).
- Lemma 3.1, operator bounds. 0 ≤ B_j ≤ Id, tr B_j ≤ |I|, Σ_j B_j ≤ |I|Id (Bessel on wh_j and wh_i). Conditional mean ≤ k/(N−k).
- Lemma 3.1, trace convexity. f'' ≤ tr(B² e) ≤ f′ (Daleckii–Krein divided differences, B² ≤ B), hence f(θ) − f(0) ≤ (e^θ − 1)f′(0).
- Lemma 3.1, recursion and Markov. The recursion is as displayed, and the iteration gives 1 + yk²e^{2μy}. With θ = log(1+H/μ) this equals 1 + HN³. Split average ≥ M_S/(4K²), via |I||J|/(k(k−1)) ≥ 1/4 for both parities. Markov e^{−5H}(1 + N³H). H/θ ≤ 1.6D in both cases (log 3/log 2 = 1.585 checked). So 20·1.6 = 32.
- (12). Testing on v and on vh_l, with ‖vh_l‖_2 ≤ 1.
- Lemma 4.1, description cost. (2C_0+1)pm labels, and log(N/m) ≤ 2ℓ for m ≥ μ. So C_2 = C_2(C_0), and C_3 is independent of p, A, ρ.
- Lemma 4.1, correlations. Off-list correlations total ≤ √(C_0/A)·‖Y_net‖, which is (13). The off-diagonal mean square is ((1−p)/p)·max x²·32D = O(D/m).
- Lemma 4.1, recovery identity. c_j = ⟨v,h_j⟩ − itb_j E v, and Σ b_j c_j = E[Bv] − it‖B‖² E v. The three-way split reproduces (15). The order of limits and Stein identity with V = σ² close the argument.
- §5, block sizes. d = ⌈D⌉ ≤ 2D, w_0² ≤ 2D/s, k/d ≤ N/k, so there are O(1+ℓ) blocks. Encoding D_i costs O(m_iℓ). ε = O(e^{−2ℓ}), so ε(1+ℓ)² → 0.
- §5, constant part. Constant part of g ≤ |t|(Σ_S|E h_l|²)^{1/2}, whose sample expectation is ≤ k/N.
- §5, (16). Lemma 4.1 applies with m = min(m_j, k) and C_0 = 2^W + 1. Case b → b_* > 0: independence. Case b → 0: the Taylor remainder is C_t b² E[Y² min(1, b|Y|)] = o(b²) by uniform integrability of Y², and the quadratic term cancels via F'' = −t²F.
- §5, uniformity and telescoping. The contradiction argument makes the remainder uniform over runs, and the initial runs carry ≤ 2^{j_0+W}d/s → 0. The telescoping identity was checked, with Π q_r = e^{−t²/2} by orthogonality. The final W_2 step uses E X_a² = 1 exactly.

C. Coordinator points 2–5.
- Point 2 (arrays with nonzero means). The sufficiency proof uses only real orthonormality, h_i² = 1 (diagonal E[vh_j²] = E v), and the operator bound of Lemma 3.1. Lemma 3.1 is stated for any bounded orthonormal system, and nowhere is exact product closure used; Walsh structure enters only in §6. Nonzero row means are handled twice.
  - In §5, Σ_{l∈S}|E h_l|² has expectation ≤ k/N (Bessel against the constant), so |E X_a| ≤ (Σ_{i∈S} μ_i²)^{1/2} → 0 in probability, uniformly over a.
  - Inside Lemma 4.1, the case (t,u) = (0,0) makes v ≡ 1 and c_j = E h_j, and the list argument itself forces E B → 0. The identity carries the means automatically; no centering is assumed.
- Point 3 (fourth moments). No step of the proof of Theorem 1 uses a fourth moment of a finite column sum.
  - Uniform integrability of B² and Y² comes from Lemma 4.1: the limit identity forces lim‖B‖² = E(σZ)².
  - The Walsh equal-weight spike at column 0 has mass 1/N and value ≈ √k. It contributes k/N → 0 to the second moment, so it does not break uniform integrability of the squares, although E X⁴ ≈ 3 + k²/N may diverge.
  - The L⁴ remark after Lemma 3.1 is explicitly restricted to bounded D and is not used.
  - §6.3 uses fourth moments only of the independent-selector sums at fixed columns.
- Point 4 (Proposition 4.2 quantifiers). The supremum is over:
  - a with supp ⊆ S, ‖a‖_2 = 1, max|a_i| ≤ B_0/√k;
  - A with ≤ r_N = o(k) population labels (overlap with S allowed), bounded coefficient norm (equivalently bounded in L², not pointwise), and an optional bounded constant.
  The conclusion is o_P(1) for each fixed triple. A enters only through the unimodular U = e^{i(uA+zV)}, so pointwise bounds are not needed: the net is Lipschitz in L² via |e^{iuA} − e^{iuA′}| ≤ |u||A − A′|. The support cost is log C(N, r) ≤ r log(eN/r) = rℓ + r log(ek/r) = o(kℓ), not r log N, so the case where r log N is large relative to k is handled. Two further remarks:
  - Proposition 4.2 is not load-bearing for Theorems 1–3. Theorem 1 uses only Lemma 4.1, whose prefix P is described only through F (pm labels), so there is no union bound over P's support.
  - Lemma 4.1's quantifiers are as stated: on good samples, for every B, P meeting the hypotheses, whenever ‖B‖² → σ² and P ⇒ P_*.
- Point 5 (Theorem 2 wording). (3) defines X_ε = X_{S,ε} for ε ∈ {−1,1}^S, so "min_ε E|X_ε|" and "max_ε E|X_ε|" range over all 2^k signings of the full sample. Both limits are asserted. The positive-density clause names "a signing ε", namely the bent signing of §6.3, not an extremum. This is unambiguous, but see erratum 7 for a one-word improvement.

D. Theorem 2 reframing (task 3).
- The identity holds: max_η Σ_{i∈T,j} ε_i h_i(j)η_j = Σ_j |Σ_i ε_i h_i(j)| = n√s·E|X_{T,ε}|, with E uniform over the n columns. Identity (4), 2 − 2E|X| with E X² = 1, also holds.
- Line-by-line comparison against the sources:
  - The switching note proves max_{ε,η} G and min_ε max_η G = (κ + o_P(1))n√k, which is exactly min/max_ε E|X_ε| → κ.
  - The weighted note's "score / (n√s) → √(2/π)" above threshold is the uniform E|X_{T,ε}| clause, and it follows from (2) via |E|X| − κ| ≤ W_1 ≤ W_2.
  - The weighted §5 and the switching §5 give the two Walsh clauses.
- The only addition is that c_1(C) depends only on C. That is the E17 strengthening, now proved by Lemma 6.1 (A above).
- The paper does not claim that the Gale–Berlekamp maximum over both row and column signs drops below threshold, in line with the weighted audit's binding positioning.
- §1.2 states the random-sign lower bound correctly. Each column law is exactly that of a Rademacher sum, so the claim needs neither orthogonality nor a bound on n.

E. Theorem 3 (§§7–10).
- §7.1, square wave.
  - The harmonic formula and ≤ 1/|l| hold, since sin x ≥ 2x/π.
  - Even harmonics: 0 for even q, and 1/(q cos) ≤ π/(2q) for odd q.
  - Ratio ≤ 4/b_0 ≤ 32γ for γ ≤ 1/8. Numerically, the exact ratio is 0.0004–0.095, against 4/b_0 ≥ 0.16, for γ ∈ {1/8, 1/9, 1/20, 1/100} and three q each.
  - Request count: mean ≳ √n, with nonpositive covariance.
- §7.2.
  - The inclusion bound (3n^{−γ})^{|E|} holds.
  - Finite relations: O(n^r) via the Smith form.
  - Clusters: connected-list counts n^{h+1}, and r disjoint (L+1)-lists counted n^{h+r} against γr(L+1) > h + r.
- Lemma 7.1.
  - Seed argument: the predicted list has size O(m/c) because seed triples ≤ (2q_0m)³ and the threshold is q_0³cm²/2. The bound n^{2q_0m}·2^{O(m)}·(3n^{−γ})^{cm/2} closes with 2q_0 < γc/2.
  - HS count o(m³), and |tr(M_{w̄}Π_T M_w M_T)| ≤ √m·‖M_T‖_HS.
- §8.
  - 0 ≤ V_D ≤ 2B_D ≤ 2L‖X‖².
  - ‖V_l − V_r‖_∞ ≤ 2(β_l − β_r).
  - τ_r = 2/(r−1) + 2|z|(β_r − β_{r−1}): four exponentials × 1/(2(r−1)) each, plus the sup-norm change of v.
  - Σ_C|d_C|² ≤ t²LK²/m by Bessel on v̄h_j.
  - The fourth-moment bound (20).
  - The Hölder bound C(p^{1/4} + √τ_r).
  - The order of limits.
- §9.1, position function.
  - Cauchy–Binet with integer Gram determinants ≥ 1, and the matroid-greedy/threshold integration give coercivity with 1/L ≤ γ/2.
  - Stationarity gives Σ v_i v_iᵀ = L(I − M^{−1}).
  - Gradient bound via the Gram operator.
  - Heat-flow identity E Y⁴ = 12∫E[(P_tY)²|∇_M P_tY|²]dt, so ≤ 12L‖Y‖⁴.
- Proposition 9.2. F ≥ x²/4 for |x| > 4/t, F''² ≤ t²x², remainder ≤ a²∫E[U²F''], E F''² ≤ t². The total 3·√(12L)t ×4 = 12√12·√L·t = 41.57√L·t < 42√L·t.
- §10. All five constant inequalities were re-derived and checked numerically:
  - 420√v_0 = 0.0042 < 1/32;
  - 4(d_0 + b_1) + 12a_0² < a_0;
  - 1280·42·√b_1 = 5.4·10^{−4} < 1/2;
  - 64d_0 < ηb_1/2;
  - (1−η)b_1/100 > d_0 + ηb_1.
  Also d_0/L ≥ d_0γ/3 ≥ 10^{−23}γ. Further steps checked:
  - the minority-mass step (mass ≥ v/8);
  - the connectedness step for ‖D_y‖² = a_0/L;
  - dist to {0, ±2} ≤ 4(d_0+b_1)/L;
  - the g(P) = f condition;
  - the Cauchy–Schwarz q ≤ limsup‖f − g(P)‖²;
  - normal mass ≤ 1/(2√(2π)) within σ/8 of two points, so E dist² ≥ σ²/100.
- §10.4, F_3^m example. n^{1−2γ}/2 opposite pairs. Δ = 0 for γ < 1/2. Δ = 1/2 by conjugate symmetry for γ > 1/2.

F. Corrections from the three source-audit READMEs (task 1).
- Weighted E1–E17: all present, except that E14 is partial (erratum 5).
  - E1, E16: §1.2 and Theorem 1 ("Sylvester–Walsh … n = N = 2^m", "no rate").
  - E2–E4: §3 recursion, Markov and 1.6D displayed; uniform over T and v.
  - E5: (2C_0+1)pm with C_0m combined support.
  - E6: constants independent of p, A, ρ; one event over all m ≥ ⌈D⌉; geometric sum displayed.
  - E7: diagonal E[vh_j²] = E v, the C(d,2) overcount, the coin factor.
  - E8: c_j, the identity, the three-way split.
  - E9: F'' = −t²F.
  - E10: telescoping display.
  - E11: |V∩V′| = 2|E∩E′|, M_0q = k/4, r²/N, D ≤ 1 + 2.1R, two column laws.
  - E12: d ≤ 2D.
  - E13: "over labels".
  - E15: quantization.
  - E17: c(C), now proved.
- Switching items 1–12: all present.
  - 1: Hermitian A; positivity used in the recursion and the trace.
  - 2: tr B ≤ k deterministic.
  - 3: exponential Markov replaces the expected-norm step.
  - 4: r log(eN/r) display.
  - 5: overcount and coin factor.
  - 6: recovery terms in Prop 4.2.
  - 7: order of limits.
  - 8: "As a consequence".
  - 9: K′, I/J, Q.
  - 10: no rate, plus the §11 heuristic labelled.
  - 11: "orders 4^m".
  - 12: min side attributed to the uniform statement.
- Gap items 1–9 plus appendix: all present, except item 6, which is partial (erratum 5).
  - 1: 12√12 < 42 in (24).
  - 2: τ_r in (19) with its triple dependence.
  - 3: a single deletion device at a fixed stage.
  - 4: A allowed ≤ pm labels with b absolute.
  - 5: order of limits after (22).
  - 7: odd-tail estimate.
  - 8: inclusion-bound covariance.
  - 9: "cyclic" plus the F_3 example.
  - Appendix: torsion/order-two example in §8 and §9.1; flat-sum spike in §9.

G. Prose-pass equivalence (task 4).
- Mechanical check 1. I extracted all 1208 math segments of main.tex and searched the draft after macro normalization. Script: audit/work/stage2-assembled/mdiff.py. Thirty-six segments are new. All lie in the abstract/§1 additions or the Theorem 2 reframing; two are macro-normalization artifacts (u_i u_i\Tr).
- Mechanical check 2. A word-level diff of §§2–11 (math masked) against the draft. Script: audit/work/stage2-assembled/wdiff.py. Every non-math change is one of the logged rewordings ("allows", "We need this", "Indeed the expected number", "Their sum cancels", "which is eventually enough", "affects even") or label/reference markup. I found no change of quantifier, inequality direction, hypothesis or order of limits.
- The Theorem 1 statement and setup (1) are verbatim. §11 and Role of AI changed as the log describes.

H. Introduction additions (task 5).
- E X_a² = ‖a‖² = 1 = E Z² is correct by orthonormality. Saying "second moment" rather than "variance" is right, since rows need not be centered.
- The three regimes and the ⌈log N⌉ / ⌈log N/log log N⌉ examples are correct.
- D = o(k) is proved in §1.2.
- The i.i.d. comparison is correct: sensitivity 2/(n√k) and bound 2^{k+1}e^{−nε²/2}.
- The S^± identity is correct by Parseval for real f°.
- The balls-into-bins sentence and the "What can be reused" paragraph: see errata 3 and 4.
- §11 presents the numerics as "a heuristic observation only" and asks the other items as questions. No heuristic is presented as a result. See erratum 8 for a wording point.

COVERAGE
- Sections 6.1–6.3, 2, 3, 4.1, 5 and 1: every load-bearing step re-derived.
- Proposition 4.2: checked at the level of its stated changes to Lemma 4.1. It is not load-bearing.
- Sections 7–10: every constant, every displayed inequality and every case re-derived. Two parts were re-derived at sketch level and cross-checked against the gap Stage 2 reconstruction rather than rebuilt line by line: the combinatorial bookkeeping of §8.1 (common subsequence, lost pairs O(1/m), the r³ shift count) and the lattice/Haar facts of §9.1 (rank identity (23), double annihilator).
- Not checked:
  - Bibliographic accuracy and the content of the cited external works (Bobkov's hypotheses in §1 and §1.5, [Go]/[RS] theorem ranges, BCG (1.3), Banica, GMPT, BBR). None is used as a black box in a proof. The proofs use only standard facts: Daleckii–Krein, Smith normal form, the triangular CLT, McDiarmid, the Rothaus bent identity.
  - Priority.

DEPENDENCIES
- Standard facts used inside the proofs: the Daleckii–Krein divided-difference formula [Bh §V.3]; McDiarmid's bounded differences (intro comparison only); the triangular-array CLT; Smith normal form; Cauchy–Binet; the Rothaus bent identity (proved in-line).
- Background read: the three audited source notes and the stage2-proof-audit reports with their appendices; the three READMEs; draft-review-log.md; prose-pass-changes.md; switching/stage1-initial.md, only to source the §11 numerics.
- Not read, as instructed: stage1-assembled.md, priority-assembled.md.

ERRATA
1. documentation. Abstract, ¶1: "within ε in distribution of a standard normal variable". The theorem measures W_2, which here is equivalent to convergence in law because E X_a² = 1. Fix: "within ε of a standard normal law in the quadratic Wasserstein distance W_2".
2. documentation / sharpening. Abstract, ¶1: "…stays a fixed distance from normal, because the sample then contains many pairs of rows with the same product". The pair mechanism explains the failure only when s → ∞. For bounded s the failure is lattice discreteness (§6.2, last paragraph). The pairs exist whatever s is, so "then" is misleading. Fix: "…because the sample always contains at least D/128 pairs of rows with a common product, enough to dominate a sum of s ≤ CD rows". Alternatively, drop the causal clause from the abstract.
3. documentation (citation scope). §1.1, line 93: "Up to constant factors, D is the classical maximum load when k² balls are thrown independently into N bins [Go,RS]." I believe this to be true over the full range k → ∞, k = o(N). However, [RS, Theorem 1] covers m ≥ N/polylog N balls and [Go] covers m = N. The regime m = k² ≤ N/polylog N (where the maximum load is ≈ ⌈log N/log(N/m)⌉, bounded when m ≤ N^{1−c}) is classical but not in the cited theorems. The paper never uses the sentence, and §6.1 still calls it a resemblance. Fix: add "(see [RS] for k² ≥ N/polylog N)", or write "is of the order of the classical maximum load". Make §1.1 and §6.1 consistent.
4. missing hypothesis (in a summary). §1.4, "What can be reused".
   - Lemma 2.4 is summarised as needing only O(1+ℓ) blocks and ε(1+ℓ)² = o(1). It also needs (a) at most exp(Bm_iℓ) predetermined approximants per block; (b) the weighted bound (6) for their population weights at (m_i, ⌈√(m_im_j)⌉); (c) Σw_j² ≤ 3; (d) labels attached to mutually orthogonal subspaces.
   - Lemma 2.3 also needs |T| = O(m).
   - Fix: list these, or say "under the hypotheses stated there".
5. documentation (lost correction, partial). Weighted E14 and gap item 6 asked for notation collisions to be removed. Several remain, and one is new:
   - a_0: the inclusion constant in Lemma 2.2 and §7.2 (a_0 = 3) versus a_0 = 10^{−12} in §10. This one is new.
   - F: the top-label set in Lemma 4.1 versus the test function in §5 and §9.2.
   - I (split half, §3) versus I_C (coins).
   - D_i (increments, §2.3, §5, §9.2) versus the threshold D.
   - L_u (loads) versus L = ⌈2/γ⌉.
   - q: selection probability (§6.1), order (§7.1), tail limit (§10).
   - e: error in §10 versus the characters e_j versus the error vector e_j in §4.
   - R: §6.1 versus the cyclic label set.
   - B: block versus operator B_j.
   - M: cut versus matrix M (§9.1) versus middle part (§10.2).
   Fix: rename at least a_0 in §10 (e.g. y_0), F in Lemma 4.1 (e.g. 𝓕), and D_i (e.g. Δ_i).
6. documentation. Role of AI: "Process-separated AI reviews checked the proofs". The strengthening in §§6.1–6.2 (Lemma 6.1 uniform D/128, the compactness at (17)) was not in any of the three audited notes. This sentence becomes accurate for the assembled text only with this audit. Fix: keep it, but have the release record name this report as the review of the assembled paper.
7. documentation (optional). Theorem 2. Write "min_{ε∈{−1,1}^S}" and "max_{ε∈{−1,1}^S}". Mark the positive-density clause as lying outside (1), since it contradicts k = o(N): "Outside the sparse regime, at positive density, …". The current text is not wrong, because (3) fixes the range of ε. Also "a signing ε of the entire sample" could add "(the bent signing of §6.3)".
8. documentation. §11, "A rate of convergence". The cited experiments (switching Stage 1) were at fixed densities k/N from 1/2 down to 1/64, with local search, which gives lower bounds on the maximum; they found best-found excess ≈ 0.14√(k/N). Fix: "…suggest that the best-found excess of the maximum over √(2/π), at fixed densities between 1/64 and 1/2, scales like √(k/N)". This makes the lower-bound nature and the range explicit.
9. sharpening (optional). §6.1. The proof gives log(1+8r/μ) ≤ log(2 + H/μ), stronger than the stated "≤ 4 log(2+H/μ)". This yields (1+8r/μ)^r ≤ e^{H/16}. No change is needed for correctness.

EXPOSURE
- Read: paper/main.tex (all); the three audited input notes (statements and §5 of the weighted and switching notes); the manuscript draft (§1 in full, the rest by mechanical diff); the three README.md files; the three stage2-proof-audit.md reports (errata and Stage 1 appendices); draft-review-log.md; prose-pass-changes.md; a grep of switching/stage1-initial.md for the §11 numbers.
- Not opened: audit/reports/stage1-assembled.md, priority-assembled.md (absent).
- The coordinator's addendum (five Stage 1 suspicions) arrived mid-audit. Its points are addressed in EVIDENCE A and C, in the main body.

RESOURCES
- Script audit/work/stage2-assembled/checks.py, output in checks.out alongside it. Run under nice with OMP/OPENBLAS/MKL/VECLIB threads = 1 on the venv interpreter.
- What it checked: Walsh max pair load versus D at N up to 2^20 (k up to 7625; bincount vectors of length 2^20); exact Rademacher values g(l,s) for s ≤ 4000; FFT square-wave ratios; the §6.1 and §10 constant inequalities.
- No matrix was formed. The run took a few seconds of CPU on one core, about 60 minutes wall in total.
