STAGE: PROOF-AUDIT

VERDICT: VERIFIED. I found no correctness defect. The write-up is compressed. I reconstructed every load-bearing step below, and the author owes several of these reconstructions as exposition (ERRATA E1–E16); none of them is a gap. Sufficiency uses only orthogonality of the rows and h_i² = 1. It never uses closure of row products. Necessity is proved for Sylvester–Walsh matrices (n = N = 2^m).

| Section | Content | Verdict |
|---|---|---|
| 1 | Statement, table, D = o(k) recovery | VERIFIED (wording E1, E16) |
| 2 | ‖M_S‖ ≤ CD via the θ-trace martingale, split, Jensen, Markov; consequence (3) | VERIFIED |
| 3 | (4): block normal and independent of an unrestricted disjoint prefix; predictor, description cost, exceptional list, expansion (5), recovery | VERIFIED (compressed; reconstructed) |
| 4.0 | Dyadic blocks from d = ⌈D⌉, w_j bounds, block count O(1+ℓ) | VERIFIED |
| 4.1 | (6) cross-block linear terms by list/weight estimate (7); offset averaging (8); first-moment term | VERIFIED |
| 4.2 | (9) replacement by normal increments; b → 0 case; iteration; W2; uniformity | VERIFIED |
| 5 | Walsh obstruction: max matching load ≥ cD w.h.p. (average for μ ≥ H; second moment for μ < H); variance-mixture signing; strictly smaller score | VERIFIED |

CLAIM
File audited: weighted-switching-threshold-a7f30ba6-audited.md, sha256 a7f30ba65e99d22fbf79edbec4977b0d11338f37395e6d05bbdc47e614dc4fae (rechecked with shasum -a 256).

Setting. h_1..h_N are mutually orthogonal ±1 rows on n uniformly weighted columns, with n arbitrary and the array arbitrary. S is a uniform k-subset with k → ∞ and k = o(N). Put μ = k²/N, H = log N, ℓ = log(N/k) and D = 1 + μ + H/log(2+H/μ).

(i) Sufficiency. Let s = s_N ≤ k with s/D → ∞. Then
  sup { W2(column law of Σ_{i∈S} a_i h_i, N(0,1)) : Σa² = 1, max|a_i| ≤ 1/√s, a chosen after S } → 0
in probability, uniformly over input arrays. The only probabilistic inputs depend on (N, k) alone.

(ii) Necessity (Sylvester–Walsh, N = n = 2^m). If s = O(D), then w.h.p. some equal-magnitude signing (a_i = ±1/√s) on s adaptively chosen rows of S has W2 bounded below. If moreover s → ∞, it has switching value ≤ (κ√(2/π) + o(1)) n√s for some κ < 1.

(iii) Consequences. The table holds, D = o(k) holds, and the full-sample sign-row theorem is recovered.

No rate is claimed or proved.

EVIDENCE

§2, operator bound (2).
- B_j = Σ_{i∈I}(h_i h_j)⊗(h_i h_j)*. The functions h_i h_j (i ∈ I) are orthonormal because h_j² = 1, so B_j is the orthogonal projection onto their span, with tr B_j = |I|. Bessel after multiplying by h_i gives Σ_{j∉I} B_j ≤ |I|·I. Hence, drawing J without replacement, E[B_next | past] ≤ k/(N−k)·I.
- θ-trace inequality. Put f(t) = tr exp(θQ + tB). Then f'' ≤ tr(B² e^{…}) ≤ f' (Daleckii–Krein plus convexity, as in the VERIFIED switching audit). So f(θ) − f(0) ≤ (e^θ − 1) tr(B e^{θQ}). Part C checks this numerically for θ ∈ [0.05, 6] and rank-r projections: max LHS/RHS = 0.99998 over 300 instances.
- Recursion. With T = tr(e^{θQ} − I), we have tr(B e^{θQ}) = tr B + tr(B(e^{θQ} − I)) ≤ k + tr(B(e^{θQ} − I)), so
  E[T' | past] ≤ (1 + (e^θ−1)k/(N−k))T + (e^θ−1)k.
  Over ≤ k/2+1 steps, E T ≤ (e^θ−1)k² exp((e^θ−1)(k/2+1)k/(N−k)) ≤ (e^θ−1)k² exp(2μ(e^θ−1)) for large N. Since Q ≥ 0, e^{θ‖Q‖} ≤ 1 + T. Correct and dimension-free.
- Split. A pair is split with probability 2|I||J|/(k(k−1)). Since M_S sums over ordered pairs, E_split Q = |I||J|/(k(k−1))·M_S ⪰ M_S/4, for both parities of k. Convexity of the norm and Jensen give E_S e^{θ‖M_S‖/4} ≤ E_{I,J} e^{θ‖Q‖}.
- Markov. With θ = log(1+H/μ), e^θ − 1 = H/μ, so the bound is 1 + NH·e^{2H} = 1 + N³H. Then P(‖M_S‖ > 20H/θ) ≤ e^{−5H}(1+N³H) → 0. Also H/θ ≤ 1.6D, since log(1+x) ≥ (log 2/log 3)·log(2+x) for x ≥ 1 and log(1+x) ≥ x log 2 for x ≤ 1. Part E grid: max (H/θ)/D = 1.00.
- (3). Σ_{i≠j∈T}|⟨v h_i, h_j⟩|² = ⟨M_T v, v⟩ ≤ ‖M_S‖. Applying this to v h_l and summing over l ∈ T gives Σ_{i≠j}‖P_T(v h_i h_j)‖² ≤ |T|·‖M_S‖. Both hold for every |v| ≤ 1 and every T ⊂ S at once.
- Orthogonality only. Nothing uses that h_i h_j is a row. Sharpness: for Walsh, M_S is diagonal in the character basis, with ‖M_S‖ = 2 max_u load(u). Part A finds max load ≈ 0.8–0.9 D, and the Part B cross-check gives ‖M_S‖ = 14 = 2·max load. For Paley of order 1020, ‖M_S‖/D = 0.98–1.05 at k = 16–96; for Sylvester 1024 the ratio is 1.2–1.4. So (2) has the right order, and for Walsh it is sharp.

§3, statement (4). Hypotheses: m/D → ∞, m ≤ k; B flat (max ≤ C0/√m), ‖B‖ ≤ 1, at most C0m terms; P disjoint from B, ‖P‖ ≤ 1, at most C0m terms, arbitrary coefficients.
- Predictor. F is the set of the top ⌊δm⌋ coefficients of P. Every other P-coefficient is ≤ 1/√(δm), and every B-coefficient is ≤ C0/√m. Then 1 + I(e^{ix}−1)/δ = e^{ix}(1 + ξr) with r = 1 − e^{−ix}, so Y = v·Π_{T∖F}(1 + ξ_i r_i) and E_coins Y = v. The sup bound is exp((t²+u²)(1−δ)/(2δ²)), using that the labels are disjoint, so Σx² ≤ t² + u². Y depends only on F ∪ retained.
- Description count (point (b) of the brief). There are j ≤ (2C0+1)δm described labels when C0m bounds the combined support (E5). Choosing them costs j log(eN/j) ≤ 2ℓj + O_δ(m), because m ≥ D ≥ μ gives log(N/m) ≤ 2ℓ. Flags cost 2^j. On F, use a Euclidean ρ-net of the ball of radius |u| in R^{|F|}, at cost O_ρ(δm). It is Lipschitz into L² because |e^{ia} − e^{ib}| ≤ |a−b| and the h_i are orthonormal; flatness is not needed on F. Off F, the coefficients are flat, so the local logarithm (ix/δ + R(x), |R'| ≤ C_δ|x|) gives an m-free Lipschitz constant, with the net taken inside the allowed set. Total: C·δmℓ + K_{δ,t,u,C0,ρ}·m, where C depends only on C0. This takes the place of the flat O(k) net of the switching note: on F the exact exponential costs O(δm), and off F the flat-coefficient argument applies unchanged.
- Exceptional list. For a fixed top-Am list, P(|L∩S| ≥ C'δm) ≤ 2^{Am}(k/N)^{C'δm}. The union over descriptions has exponent −(C'−C)δmℓ + (K + A log 2)m. For C' > C, independent of δ, A and ρ, this tends to −∞ because ℓ → ∞. One event covers all m ≥ ⌈D⌉: the failure probability is ≤ Σ_m exp(−m((C'−C)δℓ − K')) → 0, even when D is bounded. Outside J0 = L∩S, the projected norm of Y on T is ≤ ρ + C_{δ,t,u}(2C0/A)^{1/2}.
- (5). Degree 1, diagonal: E[v h_j²] = E v because h_j² = 1; this is the only place the sign hypothesis enters (no variance description). Degree 1, off-diagonal: ((1−δ)/δ)·max_{i∉F} x_i²·Σ_{i≠j}|⟨v h_i, h_j⟩|² = O_δ(D/m). Replacement r → ix h: Bessel per i gives O_δ(Σx⁴) = O(1/m). Degree d ≥ 2: a canonical pair (overcount C(d,2)) with multiplier |w| ≤ 1; pointwise replacement costs O(m^{−3/2}), hence O(1/m) after summing squares; projected main terms cost O(m^{−2})·|T|·‖M_S‖ = O(D/m); the outer sum is ≤ (t²+u²)^{d−2}/(d−2)!. The factorial tail is uniform. All bounds use only |v| = 1 and (2), so they are uniform over B, P and the coins.
- Recovery. For B-labels (none lies in F), define c_j = ⟨v,h_j⟩ − itb_j E v. Then Σ b_j c_j = E[Bv] − it‖B‖²E v exactly, and ‖c‖ ≤ 1 + |t|. For omitted j, ⟨Y,h_j⟩ = c_j + e_j, so E_coins Σ_omitted b_j⟨Y,h_j⟩ = (1−δ)Σb_jc_j + O(E‖e‖²)^{1/2}. Split the left side three ways:
  - on J0, (Σ_{J0}b²)^{1/2}(‖c‖ + ‖e‖) ≤ C0(C'δ)^{1/2}(1+|t|+‖e‖);
  - off J0, ρ + O(A^{−1/2});
  - on the bad-coin event, P(bad)·sup‖Y‖ → 0.
  Order of limits: δ, then (A, ρ), then N → ∞; afterwards ρ → 0, A → ∞, δ → 0. This is consistent because C' is independent of δ, A and ρ.
- Limit. B is uniformly integrable because sup E B² < ∞, so E[B* e^{itB*+iuP*}] = itb² E e^{itB*+iuP*}. Fourier uniqueness in P* gives φ' = −tb²φ for the conditional characteristic function, so B* ~ N(0, b²) independent of P*. Second moments converge, so B² is uniformly integrable.

§4.0.
- w_0² ≤ d/s ≤ 2D/s → 0.
- For j ≥ 1, w_j² ≤ m_j·min_{block j−1} a² ≤ 2Σ_{block j−1} a², so Σ w_j² ≤ 2 + o(1). This survives a shortened last block, since block j−1 is full.
- Each of a bounded number of initial blocks has norm² ≤ 2^J d/s → 0.
- The number of blocks is ≤ 1 + log₂(2k/d) = O(1+ℓ), because d ≥ μ gives k/d ≤ N/k.

§4.1.
- Description of P_i + X_i: support < 2m_i, flags, and an e^{−2ℓ}-net of the coefficients. This is exp(O(m_iℓ)) choices. F' is t²-Lipschitz, so the net approximates Δ_i to O(t²e^{−2ℓ}) in L², and ‖Δ_i‖ ≤ t²w_i.
- (7). The residual weights satisfy b_l ≤ 1/M. Using P(A ⊂ S) ≤ (k/N)^{|A|} and convexity on λb_l ≤ ℓ/2, E exp((Mℓ/2)Σ_S b_l) ≤ exp(Me^{−ℓ/2}). Markov at x = C'(m/M + e^{−ℓ/2}) gives failure probability ≤ exp(−C'mℓ/2) once C'ℓ ≥ 2. The union over exp(Cmℓ) descriptions and O(ℓ²) deterministic scale pairs (m_i = 2^i⌈D⌉, M = ⌈√(m_i m_j)⌉) closes for C' > 2C.
- (6). Top-M part: √M·(w_j/√m_j)·‖Δ̃‖ = 2^{−(j−i)/4}O_t(w_iw_j). Rest: ‖X_j‖·(C'(2^{−(j−i)/2} + e^{−ℓ/2}))^{1/2}·‖Δ̃‖. Rounding costs O_t(e^{−2ℓ}).
- (8). F'(P_{j0}) = F'(0) + Σ_{i<j0}Δ_i. The separation probability is ≤ (j−i)/W, and Σ_r r2^{−r/4}·Σ_i w_iw_{i+r} ≤ C(2+o(1)), giving C_t/W. The e^{−ℓ/4} terms total O((1+ℓ)e^{−ℓ/4}) and the e^{−2ℓ} terms O((1+ℓ)²e^{−2ℓ}); both → 0. The F'(0) term is ≤ |t|(Σ_S|E h_l|²)^{1/2}, with E_S Σ_S|E h_l|² ≤ k/N by Bessel (Cauchy–Schwarz over labels).

§4.2.
- Y = B/b has ‖Y‖ ≤ 1 and max ≤ w_start/(b√m_start) ≤ 1/√m_start. It has ≤ 2^W m_start terms, and P has ≤ m_start labels. Hence (4) applies with C0 = 2^{W+1} and m = min(m_start, k), and m/D ≥ min(2^{j_start}, k/D) → ∞.
- If b stays positive: both sides of (9) are o(1).
- If b → 0: the Taylor remainder is ≤ b²E[Y² min(2t², t³b|Y|)] = o(b²) by uniform integrability of Y². Also e^{−t²‖B‖²/2} = 1 − t²b²‖Y‖²/2 + O(b⁴). Since F'' = −t²F, the quadratic terms combine to −(t²b²/2)(E[Y²F(P)] − ‖Y‖²E F(P)) → 0 by (4) and uniform integrability.
- Uniformity over runs with start index → ∞ follows by the subsequence criterion. Runs starting at a bounded index carry Σb² → 0 and are handled by the crude O_t(b²) bound.
- Iteration: E F(X) − e^{−t²/2} = Σ_r [E F(P_r + R_r) − e^{−t²‖R_r‖²/2}E F(P_r)]·Π_{r'>r} e^{−t²‖R_{r'}‖²/2}, with Σ‖R_r‖² = 1. Averaging over offsets and applying (8) gives limsup ≤ C_t/W, and then W → ∞.
- E X² = 1 exactly, and |φ(t) − φ(t')| ≤ |t − t'|, so convergence at rational t gives W2 → 0, uniformly by contradiction along good samples.

§5.
- μ ≥ H. The average load is C(k,2)/(N−1) ≈ μ/2, and D ≤ 1 + μ(1 + 1/log 2) ≤ 3μ.
- μ < H. Then μ ≤ (log 3)R (Part E grid max 1.0017), and D ≤ 1 + 2.1R. If R → ∞, then H/μ = N^{o(1)}, so k = N^{1/2+o(1)}.
- Second moment. Ratio = E q^{−|V∩V'|}.
  - Same shift (probability 1/(N−1)): |V∩V'| = 2|E∩E'|. The inclusion bound gives (1 + (r/M)q^{−2})^r with (r/M)q^{−2} = 8r/μ. Also log(1+8r/μ) ≤ 4 log(2+H/μ), so r log(…) ≤ 4c0H ≤ H/2 and the contribution is ≤ N^{−1/2}·N/(N−1) → 0.
  - Distinct shifts: the union of the two matchings consists of 4-cycles. Touch counts: 2U edges with both endpoints touched, ≤ 2r with one. The inclusion bound gives exp(2r²/(Mq))(1 + r/(Mq²))^{2U}, with Mq = k/4, so the first factor is exp(8r²/k) → 1. Also E z^U ≤ exp((r²/N)(z−1)), with z = (1+8r/μ)² = N^{o(1)} and r = O(H), so this → 1.
  - Hence the ratio is 1 + o(1), and Paley–Zygmund gives Z > 0 w.h.p. A common random ordering couples Bernoulli(k/2N) inside the uniform k-set w.h.p.
- Signing. In a fixed column, with random signs, the sum is a Rademacher sum whose pair coefficients are h_{i_p}(c)(1 + w_u(c))/√s ∈ {0, ±2/√s}. Its law depends only on w_u(c). Exactly half the columns have w_u = 1, and the structure among the singletons is irrelevant. So E_ε E_col|X| → √(2/π)(√(1−2α) + √(1+2α))/2 < √(2/π) deterministically, by strict concavity, for α ∈ (0, 1/2]. Some ε does at most this. Then W2 ≥ W1 ≥ |E|X| − √(2/π)|.
- Bounded s: the law has ≤ s+1 atoms, and quantization keeps W2 ≥ c(s0) > 0.
- Score: max_η = n√s·E_col|X_ε|, which gives the strictly smaller score when s → ∞. This is a statement about some signing. The maximum over both sign sets stays ≥ √(2/π) (random signing).
- Part D (N = 2^16, k = 256, 512, 1024): the observed column mean |X| matches the prediction to within finite-s error (e.g. 0.7685 vs 0.7707 at α = 1/4, 0.7489 vs 0.7454 at α = 1/3).

§1 table and D = o(k).
- k ≤ N^{1/2−c}: H/log(2+H/μ) ≤ 1/(2c), so D = O(1).
- k ~ √N: D ~ H/log H.
- k ≥ √(N log N): μ ≥ H, so D ≍ μ.
- D = o(k): for k ≤ N^{1/3}, the log term is ≤ 3; otherwise it is ≤ H/log 2 = o(k); and μ = k·(k/N) = o(k).
- The switching note's B/√k coefficients give s = k/B², which is covered.

COVERAGE
I checked items (a)–(e) of the brief in full: every inequality in §2–§5, the uniformity over coefficient vectors and over adaptively chosen supports, the order of limits in §3 and §4, the countable list of requirements, and the table.

The requirement list for the diagonal device, all countable:
- (2): one event;
- (3)-list events: one per rational (δ, t, u, C0, A, ρ), each covering all m ≥ ⌈D⌉;
- (7) events: one per rational t, covering all scale pairs;
- the first-moment event: one per rational threshold.

Not checked:
- priority and novelty;
- rates;
- extension to bounded real orthonormal systems (not claimed here);
- the measurement-loss note referenced in §6.

DEPENDENCIES
The proof is self-contained apart from standard facts: Bessel, Daleckii–Krein, Jensen, Paley–Zygmund, Lévy uniqueness with regular conditional laws, and W2 ⇔ weak convergence plus second moments. It reuses devices from the VERIFIED random-row-switching audit (trace martingale, predictor, local-log net) and the VERIFIED sharp-gap audit (dyadic runs, offset averaging, list/weight estimate). Each is re-proved here at the new scale; no statement is imported unproved. It does not depend on mixture-extension.md or erasure-threshold.md.

Citations owed (credit, not correctness):
- Matrix Chernoff / martingale: Ahlswede–Winter (IEEE Trans. Inf. Theory 48, 2002); Tropp (Found. Comput. Math. 12, 2012; monograph 2015). Without replacement: Gross–Nesme (arXiv:1001.2738).
- Daleckii–Krein: Bhatia, Matrix Analysis, §V.3.
- Characteristic-function Stein identity (Stein 1972; Tikhomirov 1980). Lindeberg's replacement method (1922) for the run-by-run telescoping in §4.2.
- Shape of the threshold. H/log(2+H/μ) + μ is the classical maximum load of N bins at mean ≍ μ: Gonnet (J. ACM 28, 1981); Raab–Steger, "Balls into bins — a simple and tight analysis" (RANDOM 1998). §5 is a balls-into-bins lower bound for the XOR-pair count, and readers will expect the comparison. Hypergeometric-vs-binomial domination: Hoeffding (JASA 1963).
- Priority search (inference; I did not search the literature): Bourgain's Λ(p) theorem (Acta Math. 162, 1989) and Talagrand's work on random subsets of bounded orthonormal systems, since (2) is a Λ(4)-type operator estimate with an explicit sharp scale; Salem–Zygmund-type CLTs for random or lacunary subsystems.
- Gale–Berlekamp: Brown–Spencer (1971), Fishburn–Sloane (1989), Alon–Spencer "Unbalancing lights".
- Internal: the owner's random-row-switching and sharp-gap notes, by Zenodo DOI once released.

ERRATA
Correctness defects: none.

Expository obligations (each reconstructed in EVIDENCE):
- E1. Line 19, "This last statement concerns all signings", is ambiguous. Say instead: the above-threshold limit holds uniformly over all s-subsets and signings; the below-threshold statement asserts that some signing does worse; the maximum over both sign sets is not claimed to fail.
- E2. §2: say that B_j is a projection because h_j² = 1. Say that Q ≥ 0 gives e^{θ‖Q‖} ≤ 1 + tr(e^{θQ} − I). Display the recursion E[T' | past] ≤ (1 + (e^θ−1)k/(N−k))T + (e^θ−1)k, and note that exp(2μ(e^θ−1)) needs N large.
- E3. §2: write the Markov step, P(‖M_S‖ > 20H/θ) ≤ e^{−5H}(1+N³H), and the bound H/θ ≤ 1.6D.
- E4. (3): the constant is the C of (2); state uniformity over all T ⊂ S and all |v| ≤ 1 at once.
- E5. Line 68: (2C0+2)δm is correct only if C0m bounds the combined support |T|; otherwise the bound is (4C0+1)δm. Say which.
- E6. §3: state that the coefficient C of δmℓ and the list constant C' are independent of δ, A and ρ. State that each parameter tuple gives one event for all m ≥ ⌈D⌉, and display the geometric sum.
- E7. (5): note that the diagonal uses E[v h_j²] = E v (sign rows), and mention the C(d,2) overcount and the coin factor ((1−δ)/δ)^d.
- E8. Recovery: write c_j, the identity Σb_jc_j = E[Bv] − it‖B‖²E v, and the three-way split (J0, off J0, bad coins).
- E9. (9), case b → 0: show F'' = −t²F and the cancellation.
- E10. Write the telescoping identity used to iterate (9).
- E11. §5: show |V∩V'| = 2|E∩E'| for the same shift, Mq = k/4, and (N/4)(r/M)² = r²/N. State the absolute constant c in "cD" (D ≤ 1 + 2.1R when μ < H). Note that per-column laws take exactly two forms, independent of singleton structure.
- E12. Line 99: use d ≤ 2D for w_0² = o(1).
- E13. Line 127: "Cauchy–Schwarz across runs" should read "across labels".
- E14. Notation collisions: F (test function in §4 vs top-label set in §3); B (block vs operator B_j); P (prefix vs projection P_T); M (N/2 in §5, M_S, and the cut M in (7)); Z (count vs normal); R (§5 vs the local-log remainder); I (split half vs indicators I_i); ℓ vs l. Rename them.
- E15. §5 bounded-s case: say that the W2 lower bound comes from quantization by ≤ s0+1 atoms.
- E16. Line 17: necessity is proved for Sylvester–Walsh with n = N = 2^m. Say "along Sylvester–Walsh orders" and name the counterexample family.

Optional generalisations (not defects):
- (2) is a standalone lemma: ‖M_S‖ = O(D) for every orthogonal sign system, with equality in order for Walsh (Part A).
- Bounded real orthonormal systems should give a variance-mixture version once V is described as in the switching note (not checked).
- Rates.

EXPOSURE
I reviewed only the frozen revision a7f30ba6. For background I read random-row-switching.md, sharp-gap.md, their Stage 2 audits, and packet-stage1.md (a statement-only packet containing no Stage 1 findings). I did not open stage1-initial.md or stage1-work/. No Stage 1 suspicions had been forwarded when this report was written.

RESOURCES
One script, stage2-work/checks.py, with output in stage2-work/checks.out. It ran under nice with single-threaded BLAS: 10.5 s wall, 9.9 s user CPU, peak RSS 0.67 GB.
- Largest objects: 1020×1020 and 1024×1024 Gram matrices (from 1024 × 4560 product arrays), length-2^20 bincounts, length-2^16 FWHTs. No matrix exceeded order 1024.
- About 40 minutes wall in total, within the 60 min / 1500 CPU-s allocation.

## APPENDIX: Stage 1 suspicions (stage1-initial.md, sha256 1be47565cc10ca933f07a7d4304acdb9a6e93de430dacf67bb5e7549355322e9, verdict NOT-BROKEN)

The main report above was sealed first, with verdict VERIFIED. I then took the coordinator's six points and afterwards read stage1-initial.md. Line numbers refer to the frozen file weighted-switching-threshold-a7f30ba6-audited.md.

Summary: points 1, 2, 3 and 6 are RESOLVED. Point 4 is RESOLVED for the file and carries a downstream wording warning. Point 5 is RESOLVED with an added erratum. Two numerical observations stay OPEN: the rate, and whether a Paley-type obstruction exists. Neither is claimed. The verdict stays VERIFIED.

1. Uniformity over a k-dimensional weight set, with k up to N/log N: RESOLVED for correctness; OPEN as a rate question.
   - The proof contains no chaining over the weight vector a. The only quantity that is uniform over a is the operator norm ‖M_S‖ (lines 33–46): one scalar event, which controls Σ_{i≠j}|⟨v h_i, h_j⟩|² for every unimodular v at once (lines 50–53).
   - Every union bound runs over descriptions of predictors, not over a.
   - The accounting with real weights:
     - §3 (lines 63–76). The predictor depends only on F ∪ retained, at most (2C0+1)δm labels. The F coefficients use an exact exponential plus a Euclidean net, at cost O(δm). The remaining coefficients are flat (O(1/√m)), so the local-log net costs O(m). Choosing the labels costs ≤ 2ℓ·(2C0+1)δm + O_δ(m), since m ≥ μ gives log(N/m) ≤ 2ℓ (line 70).
       Total cost: Cδmℓ + K m. Gain per list: (k/N)^{C'δm} = e^{−C'δmℓ}. Here C' > C is independent of δ, A and ρ. The balance closes because ℓ = log(N/k) → ∞. For k = N/log N, ℓ = log log N → ∞, which is enough.
     - §4.1 (lines 108–119). Descriptions at accuracy e^{−2ℓ} cost exp(O(mℓ)). The Markov gain is exp(−C'mℓ/2).
   - The generic finite-size terms are not absorbed into D; each vanishes separately on good samples:
     - O(D/m) and O(1/m) in (5) (line 84), with m ≥ 2^{j}⌈D⌉ at run starts → ∞;
     - O(√δ), ρ and O(A^{−1/2}) in the recovery (lines 76, 86), removed by the order of limits;
     - O((1+ℓ)e^{−ℓ/4}) and O((1+ℓ)²e^{−2ℓ}) in (8) (line 127);
     - the first-moment term O_P(√(k/N)) (line 127);
     - the bounded initial runs, O(Σ_{j≤J}w_j²) ≤ 2^J⌈D⌉/s → 0 (lines 97, 140).
     D enters only through ‖M_S‖ ≤ CD.
   - The plateau Stage 1 measured above threshold (about 0.14, 0.21, 0.32 at k = 128, 256, 512, n ≈ 4096) is consistent with a slow, unquantified o(1). It also appears for i.i.d. rows. The proof gives no rate; my inference is that it is at best like a power of 1/log log(N/k), as in the switching audit's point 4. Whether the true finite-size term is about √(k/n) is OPEN.
   - Wording owed: add "asymptotic only; no rate" to any summary (this joins E16).

2. Aggregate over product classes, not just the worst one: RESOLVED.
   - The proof never bounds max_u c_u alone. The off-diagonal degree-one error in (5) is
     ((1−δ)/δ)·max_{i∉F} x_i²·Σ_{i≠j∈T}|⟨v h_i, h_j⟩|² ≤ O(1/m)·⟨M_S v, v⟩ ≤ O(1/m)·‖M_S‖ (line 84, from (3), lines 48–53).
     This is a sum over all pairs, so over all product classes.
   - For Walsh, ⟨M_S v, v⟩ = Σ_u 2·load(u)·|v̂(u)|². Parseval caps Σ_u|v̂(u)|² at 1, so the aggregate over many directions costs at most the maximum load. A unimodular test function cannot correlate with many classes beyond its total energy.
   - For non-Walsh arrays the same holds without any class decomposition, because (2) bounds the full operator norm.
   - Consistency: the error in (5) is O(D/m) in mean square, that is, O(√(D/m)) in ℓ² norm. This matches Stage 1's multi-direction strength √(D/s): same threshold, rate √(D/s).

3. No untruncated moment step: RESOLVED.
   - Fourth or higher moments of finite column sums are used nowhere.
   - Limits are passed by uniform integrability from second moments: for B (lines 61, 90) and for Y = B/b in (9) (lines 136–139). The Taylor remainder is bounded by b²·E[Y² min(2t², t³b|Y|)], which needs only uniform integrability of Y².
   - W2 comes from characteristic functions together with E X² = 1 exactly (line 142).
   - §5 uses moments only of Rademacher sums in a fixed column, which have bounded coefficients. These are not moments of the column law.
   - The column-0 spike (mass 1/N, value Σa_i) is therefore invisible. Stage 1's bound of its W2² effect, ≤ k/N, is consistent with this.

4. Switching-consequence wording: RESOLVED for the file; a downstream wording warning applies.
   - Line 19 says: "Below the threshold there are choices giving a strictly smaller score if s→∞ … It is not a claim about failure of the maximum over both sets of signs."
   - The "choices" are the s rows and their signs. Column signs are then optimized. This agrees with Stage 1: all-equal signs give 0.559–0.570 against 0.564, and my Part D gives 0.541–0.569 at α = 1/2. Under the full max over row and column signs there is no decrease (Stage 1: 0.786–0.798 against 0.798). The file claims none.
   - The table (lines 21–25) and line 27 concern the Gaussian conclusion, not the Gale–Berlekamp value. Nothing in the file asserts that max over ε and η is affected.
   - Wording owed: E1 already asks that the ambiguous sentence "This last statement concerns all signings" be rewritten.
   - Warning for downstream text: the coordinator-level summary ("allow the adversary to discard rows and assign arbitrary real weights … Walsh matrices provide matching counterexamples") must not suggest that the switching value max_{ε,η} drops below threshold. The threshold governs uniform normality, equivalently min over signings; the Gale–Berlekamp maximum is (√(2/π)+o(1))n√s on both sides (by random signing from below, and by the theorem from above when s/D → ∞).

5. Dependence of claim B's constant: RESOLVED; erratum added.
   - In §5 (line 165), l/s ≥ min(c/C, 1/2) when s ≤ CD, where c is the absolute constant from "≥ cD sampled edges". The W1 gap is √(2/π)·(1 − (√(1−2α)+√(1+2α))/2) ≈ √(2/π)·α²/2 for small α. So the lower bound degrades like (c/C)² as C grows.
   - In the bounded-s case the constant depends on the bound s0.
   - In the regime k ≤ N^{1/2−c}, D = O(1), so s = O(D) forces s bounded, and claim B is the trivial quantization case.
   - E17 (new): line 17 should read "if s ≤ CD, the maximum stays at least c(C) > 0 w.h.p., where c(C) depends only on C".

6. Approximate products and covering: RESOLVED. The proof has no covering over a function g.
   - §2 (lines 33–46) bounds the operator norm of the entire sum M_S = Σ_{i≠j}(h_i h_j)⊗(h_i h_j)* directly, by the matrix-martingale trace argument. The θ-exponential moment is dimension-free, and the operator norm is a supremum over all unit vectors with no union bound.
   - Near-coincidences (many products h_i h_j correlated with a common unit vector g) appear exactly as a large ⟨M_S g, g⟩, and the bound O(D) covers them for every orthogonal sign array.
   - The only union bounds are over predictor descriptions, of size exp(O(δmℓ + m)) or exp(O(mℓ)), against inclusion-probability gains e^{−C'δmℓ} or e^{−C'mℓ/2}. They are not polynomial in N, and they need not be.
   - Walsh's extremality for exact pair classes is not used for sufficiency. Walsh is used only in §5, for necessity.

Numerical observations in stage1-initial.md, beyond the six points:
- Max u-pair load divided by D stays in 0.39–0.96 across regimes, up to k = N/log N. This agrees with my Part A (0.46–0.91) and confirms the threshold's shape. It also matches the balls-into-bins citation recommended above.
- Paley ascent is lower below threshold (0.15–0.33, against 0.40–0.50 for the Walsh pair obstruction). This is consistent with the statement, which claims necessity only for Walsh. Whether Paley or generic arrays have a weaker true threshold is OPEN. My Part B shows that ‖M_S‖ for Paley is also of order D, so the proof's bound cannot separate Paley from Walsh.

Net effect: the verdict stays VERIFIED. ERRATA gains E17 (point 5). Point 4 adds a downstream warning: no summary should suggest that the Gale–Berlekamp maximum changes at the threshold. Point 1 adds the scope phrase "asymptotic only; no rate". Two questions are recorded as OPEN: the rate (Stage 1's plateau), and whether a Paley-type obstruction exists.
