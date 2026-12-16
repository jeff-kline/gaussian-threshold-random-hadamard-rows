STAGE: PROOF-AUDIT

VERDICT: VERIFIED. I found no correctness defect. The write-up is compressed. Below I reconstruct every load-bearing step; the author owes the reconstructions as exposition (ERRATA 2–9), but none is a gap. The only hypothesis used is k → ∞ with k = o(N). There is no hidden polynomial sparsity, so k = N/log log N is covered.

| Section | Content | Verdict |
|---|---|---|
| 2 | Operator bound (3): B_j bounds, without-replacement conditional mean, trace inequality, dimension-free recursion, Jensen, random split; then (4) | VERIFIED |
| 3 | Description bound for every k = o(N): union arithmetic, Lipschitz net, A and V encoding, Bessel top-Dk list, predetermined family | VERIFIED |
| 4 | Expansion (5), recovery of (2), uniformity over post-sample choices, order of limits | VERIFIED (compressed; reconstructed) |
| 1 | (2) ⇒ conditional normal law ⇒ W2; uniform interpretation; switching value (1) and min–max | VERIFIED |
| 5 | Walsh failure at positive density | VERIFIED |

CLAIM
File audited: random-row-switching-d9e600ef-audited.md, sha256 d9e600efe04eeca412af23ef289161531fca619bb42bbd2452f1eb1bb998ea6a (rechecked with shasum -a 256).

(i) Bounded real orthonormal systems. Let h_1..h_N be real orthonormal with |h_i| ≤ K, and let S be a uniform k-subset with k → ∞ and k = o(N). Then, with probability → 1, the following holds uniformly over every coefficient vector a supported on S with Σa_i² = 1 and max|a_i| ≤ B/√k, and every real A on at most r_N = o(k) labels (a fixed sequence), with bounded coefficient norm plus a bounded constant. For each fixed (t,u,z):
  E[(X − itV) e^{itX+iuA+izV}] = o(1).
Hence every subsequential joint limit along good samples is (A*, V*, √V* Z), with Z independent of (A*, V*).

(ii) Sign rows (K = B = 1, V = 1, A = 0). The quantity max over all 2^k signings of W2(column law of k^{-1/2}Σ ε_i H_ij, N(0,1)) tends to 0 in probability. Consequently max_ε max_η and min_ε max_η both equal (√(2/π)+o_P(1)) n√k.

(iii) For Walsh matrices of order n = N = 4^m with k/n → λ ∈ (0,1], some signing has normalized value → F(√λ) > √(2/π) in probability. So no statement uniform over all matrices survives at positive density.

The constants B, K and the parameters t, u, z are fixed. There is no rate.

EVIDENCE

Section 2, (3).
- B_j bounds. Write the inner product as ⟨f,g⟩ = E f ḡ. For w ∈ L²: ⟨B_j w, w⟩ = K^-2 Σ_{i∈I} |⟨w h_j, h_i⟩|² ≤ K^-2 ||w h_j||² ≤ ||w||². So B_j ≤ I, by Bessel after multiplying by h_j. Next, tr B_j = K^-2 Σ_{i∈I} E h_i²h_j² ≤ |I| ≤ k. Finally ⟨Σ_j B_j w, w⟩ = K^-2 Σ_{i∈I} Σ_j |⟨w h_i, h_j⟩|² ≤ |I| ||w||², by Bessel after multiplying by h_i. Correct.
- Conditional mean. Given I, J is a uniform subset of [N]∖I. Expose it one label at a time. The next label is uniform on the remaining pool R, with |R| ≥ N − k. Since B_j ≥ 0, E[B_next | past] = |R|^-1 Σ_{j∈R} B_j ≤ (N−k)^-1 Σ_{j∉I} B_j ≤ k/(N−k)·I. Correct. This is a direct supermartingale argument, so no reduction to sampling with replacement (Gross–Nesme) is needed.
- Trace inequality. Let f(t) = tr e^{D+tB}. The Daleckii–Krein divided difference gives f'' = Σ_{ij} |B_ij|² (e^{λ_i} − e^{λ_j})/(λ_i − λ_j) = Σ|B_ij|² ∫_0^1 e^{sλ_i+(1−s)λ_j} ds. By convexity this is ≤ Σ|B_ij|² (e^{λ_i}+e^{λ_j})/2 = tr(B² e^{D+tB}). Since 0 ≤ B ≤ I, B − B² ≥ 0, so tr((B−B²)e^H) ≥ 0 and f'' ≤ f'. Hence f'(t) ≤ e^t f'(0), and integrating gives f(1) − f(0) ≤ (e−1) tr(B e^D). Correct for every Hermitian D; positivity of D is not needed here. Numerically (stage2-work/checks.py, Parts A–B): the divided-difference formula matches finite differences to 7e-5 relative error. The ratio LHS/RHS is ≤ 0.982 over 300 random instances, and both f''/tr(B²e^H) and tr(B²e^H)/f' are ≤ 0.994.
- Recursion. Here D ≥ 0 is the running sum, so e^D − I ≥ 0, and all operators have finite rank, so traces are finite. Then tr(B e^D) = tr B + tr(B(e^D − I)). The first term is ≤ k deterministically. The conditional mean of the second is ≤ (k/(N−k)) tr(e^D − I). So
  E[T_{next} | past] ≤ (1 + (e−1)k/(N−k)) T + (e−1)k, where T = tr(e^D − I).
  With T_0 = 0 and at most k steps, E T ≤ (e−1)k² exp((e−1)k²/(N−k)). Correct and dimension-free.
- Jensen. D ≥ 0 gives e^{||D||} − 1 ≤ T. Hence E||D|| ≤ E log(1+T) ≤ log(1 + E T) = O(log 2k + k²/(N−k)). This is o(k) exactly because k/(N−k) → 0. Correct.
- Split. Each ordered pair i ≠ j in S has probability |I||J|/(k(k−1)) of falling in I×J. So E_split[Σ_{I×J}] = |I||J|/(k(k−1)) M_S. By convexity of the norm, ||M_S|| ≤ (k(k−1)/(|I||J|)) K² E_split||D|| ≈ 4K² E_split||D||. Averaging over S, the pair (S, split) has the law of (I uniform, then J uniform from the rest). Hence E_S||M_S|| = o(k). Correct.
- (4). Σ_{i≠j}|⟨v h_i, h_j⟩|² = ⟨M_S v, v⟩ ≤ ||M_S|| when |v| ≤ 1. For the second sum, apply the same bound to w = v h_l, which has ||w||_2 ≤ 1, and sum over l ∈ S: Σ_{i≠j}||P_S(v h_i h_j)||² ≤ k||M_S|| = o(k²). Both bounds are uniform over all multipliers. Markov converts the expectation bound to "||M_S|| ≤ εk with probability → 1" for each rational ε. Correct.
- Walsh calibration (Part E). For Walsh, M_S is diagonal in the character basis, with entries r(l) = #{(i,j) ∈ S², i ≠ j, i⊕j = l}. At N = 2^20, ||M_S||/k was 0.012, 0.016, 0.038, 0.056, 0.131, 0.255 for k/N = 0.001, 0.008, 0.031, 0.05, 0.125, 0.25. That is ≈ k/N, consistent with the k²/N term.

Section 3.
- Union arithmetic. For a fixed list L with |L| ≤ Dk, P(|L∩S| ≥ s) ≤ C(Dk,s)·(k)_s/(N)_s ≤ 2^{Dk}(k/N)^s. With s = ⌈4pk⌉, the total is ≤ exp((2p+o(1))k log(N/k) + O(k) + Dk log 2 − 4pk log(N/k)) = exp(−(2p−o(1))k log(N/k) + O(k)) → 0. Here O(k) depends on (p, t, u, z, K, B, ρ, D). This uses only log(N/k) → ∞, i.e. k = o(N).
- Count. Unordered retained subsets: log Σ_{j≤2pk} C(N,j) ≤ 2pk log(eN/2pk) + log(2pk+1) = 2pk log(N/k) + O_p(k).
  - Coefficients: take a ρ-net of the allowed set {c ∈ R^T : ||c|| ≤ 1, max|c_i| ≤ B/√k}, chosen inside that set, with size e^{O_ρ(k)}. The set depends only on k, which is deterministic.
  - A: support cost r log(eN/r) = r log(N/k) + k·(r/k)log(ek/r) = o(k log(N/k)) + o(k), using r/k → 0. The coefficient net and constant cost e^{O(r)}. For a single label the cost is log N = log(N/k) + log k = o(k log(N/k)).
  - V: V' = m^-1 Σ_l h_{i_l}², with i_l drawn i.i.d. with probabilities a_i², has E V' = V pointwise and E||V−V'||² ≤ K⁴/m. The cost is m log N = o(k log(N/k)) + o(k).
  No step uses log N ≍ log(N/k). Hence k = N/log log N (log(N/k) = log log log N → ∞) is covered, and so is very slowly growing k.
- Lipschitz bound. The prefactor is |1 + (e^{ix}−1)/p|² = 1 + 2(1−cos x)(p^-2 − p^-1) ≤ 1 + x²(1−p)/p². So every partial product is ≤ exp(t²K²(1−p)/(2p²)) pointwise, independently of k (Part F: ratio ≤ 1.000000, and the factor identity holds to 3e-15). Once |t|BK/√k is below a p-dependent threshold, the local logarithm ℓ(x) = log(1 + (e^{ix}−1)/p) = ix/p + R(x) is analytic, with |R'(x)| ≤ C_p|x|.
  - Linear part: by orthonormality, ||(it/p)Σ(c_i − c'_i)h_i||_2 = (|t|/p)||c − c'||.
  - Remainder: pointwise, |Σ R(t c_i h_i) − R(t c'_i h_i)| ≤ C_p t²K² Σ(|c_i|+|c'_i|)|c_i − c'_i| ≤ 2C_p t²K² ||c − c'|| by Cauchy–Schwarz.
  - Exponentiating: |e^w − e^{w'}| ≤ max(e^{Re w}, e^{Re w'})|w − w'|, and both real parts are bounded by the sup bound. Both endpoints lie in the allowed set, which is why the net is taken inside it.
  The Lipschitz constant into L² is therefore independent of k. The multiplier e^{iuA+izV} is |u|- and |z|-Lipschitz into L², by orthonormality and the bounded partial product. Correct.
- Predetermined family. A net element is a tuple (T ⊂ [N], c in the net of R^T, A-support U ⊂ [N], A-coefficients, constant, indices i_1..i_m ∈ [N]). Its function Y_net, and therefore its top-Dk list, is a function of the population system alone. It depends on neither S nor the coins. Net elements with T ⊂ S are simply members of the family; their list may contain T (|T| ≤ 2pk < 4pk), and the union bound needs no conditioning. The requirement is genuinely met.
- List. Σ_j|⟨Y_net, h_j⟩|² ≤ ||Y_net||² ≤ C², so every label outside the top Dk has |⟨Y_net, h_j⟩|² ≤ C²/(Dk). Over the at most k labels of S∖L the sum is ≤ C²/D. By Bessel, (⟨Y − Y_net, h_j⟩)_j has ℓ² norm ≤ ||Y − Y_net|| ≤ ρ. With J_0 = L ∩ S, |J_0| ≤ 4pk. The set J_0 depends on the coins through T, which is harmless. Correct.

Section 4.
- Algebra: 1 + I(e^{ix}−1)/p = e^{ix}(1 + ξr), with r = 1 − e^{−ix} and ξ = I/p − 1. So Y = v Π(1 + ξ_i r_i) and E_coins Y = v.
- Expansion. ⟨Y,h_j⟩ = Σ_T ξ_T ⟨v r_T, h_j⟩, and the ξ_T are orthogonal in the coins with E|ξ_T|² = ((1−p)/p)^{|T|}.
  - Degree 1, i = j: |r_j − it a_j h_j| = O(t²K²a_j²), so the cost is O_p(Σa_j⁴) = O(B²/k).
  - Degree 1, i ≠ j: the replacement error is bounded by Bessel over j for each i (Σ_j|⟨w_i, h_j⟩|² ≤ ||w_i||² = O(a_i⁴)). The main term is t²((1−p)/p)(B²/k)·Σ_{i≠j}|⟨v h_i, h_j⟩|² = o(1) by (4).
  - Degree 2: |r_i r_j + t²a_i a_j h_i h_j| = O(k^{-3/2}), so the squared sum over k² pairs is O(1/k). The main term is ≤ t⁴(B⁴/k²)·o(k²).
  - Degree d ≥ 3: assign each T a canonical pair, at most a C(d,2) overcount. With U = T∖{pair} and multiplier w_U = v r_U / Π_U||r_l||_∞ (|w_U| ≤ 1), the inner pair sum is o(1) uniformly in w_U, because (4) is uniform over multipliers. The outer sum is ≤ (t²K²)^{d−2}/(d−2)!, since ||r_i||_∞ ≤ |t|K|a_i|.
  - Tail beyond degree l: ≤ Σ_{d>l} ((1−p)/p)^d (t²K²)^d/d!, uniformly.
  All error bounds depend only on Σa⁴, ||M_S||/k, p, t, K, B and l. They use only |v| = 1, so they hold uniformly over a, A, u, z and the coins. Correct.
- Recovery. The identity Σ_j a_j b_j = E[vX] − it E[vV] = LHS of (2) is exact. ||b|| ≤ 1 + |t|K² by Bessel and Σa_j²(E v h_j²)² ≤ K⁴. Let e be the error vector in (5); for omitted j, ⟨Y,h_j⟩ = b_j + e_j. On the event "≤ 2pk retained":
  |Σ_{omitted} a_j b_j| ≤ (Σ_{J_0}a_j²)^{1/2}(||b|| + ||e||) + (ρ + C/√D) + ||e||, with Σ_{J_0}a_j² ≤ 4pk·B²/k = 4pB².
  Off that event, the sum is bounded by ||b||. The coin expectation of the left side is (1−p)Σa_j b_j. This yields the displayed bound: 2B√p(1+|t|K²) + ρ + C_{p,t,K}/√D + o(1).
- Order of limits. Given ε, choose p with 2B√p(1+|t|K²)/(1−p) < ε/3, then ρ and D, then N large. The requirements (||M_S|| ≤ ε'k, and the list event for the rule (p,t,u,z,ρ,D,B,K,r_N)) are countable, so the diagonal device applies. C_{p,t,K} grows as p → 0, but D is chosen after p. Correct.

Section 1.
- Passage to the limit. Tightness follows from E X² = 1, sup E A² < ∞ and 0 ≤ V ≤ K². In the limit of (2), the linear factor X passes because a bounded second moment gives uniform integrability of X; V is bounded. Then extend from rational triples by continuity.
- Conditional law. For each t, the finite complex measure (X* − itV*)e^{itX*}dP, pushed forward to (A*, V*), has vanishing Fourier transform. So E[X*e^{itX*} | A*, V*] = itV*φ(t) a.s. for rational t, and by conditional dominated convergence (E[|X*| | ·] < ∞ a.s.) for all t. Thus φ' = −tV*φ, so φ = e^{−t²V*/2}.
- W2. Second moments match: E X*² = E V* = lim E V = 1 = E X². Weak convergence plus convergence of second moments gives W2 convergence.
- Uniform interpretation. Suppose P(max_ε W2 > δ) ≥ η along a subsequence. Pick samples in the bad event intersected with ever longer finite lists of good events, together with a bad signing for each. The resulting sequence satisfies (2) for every rational triple. Its limit is N(0,1) (V = 1), with second moment 1, so W2 → 0, a contradiction. Correct; this is the same device as in the VERIFIED sharp-gap audit.
- (1). max_η Σ ε_i H_ij η_j = Σ_j|Σ_i ε_i H_ij| = n√k E_col|X_ε|, and |E|X_ε| − √(2/π)| ≤ W1 ≤ W2 uniformly in ε. This gives (1) for both max_ε and min_ε. The lower bound is also elementary: average over random ε and apply the bounded-summand CLT.

Section 5.
- Construction. Σ_{x,y}(−1)^{x·y+x·u+y·v} = Σ_x(−1)^{x·u}·2^m[x = v] = √n(−1)^{u·v}. Part D at n = 4096 confirms this exactly (error 0).
- Binomial selectors with q = k/n. After flipping column (u,v) by (−1)^{u·v}, the normalized mean is q√n/√k = √(k/n), and the variance is 1 − q. Distinct columns have covariance q(1−q)Σ_r H_rc H_rc' = 0, by column orthogonality of the square Walsh matrix. The summands are ≤ k^{-1/2}. Lindeberg and Cramér–Wold apply to arbitrary sequences of column pairs, and fourth moments are bounded. Hence Cov(|c|,|c'|) → 0 uniformly over pairs, and the column average converges in probability. At λ = 1 the variance tends to 0.
- Coupling. Use a common random ordering. By row orthogonality, the mean-square change over columns is |K' − k|/k = O_P(k^{-1/2}).
- Monotonicity. F'(a) = 2Φ(s) − 1 − 2sφ(s) with s = a/√(1−a²); its derivative in s is 2s²φ(s) > 0, so F' > 0. Part C: the formula matches finite differences to 7 digits and Monte Carlo to 1e-3. F(√λ) = 0.798607, 0.803058, 0.824933 at λ = 0.1, 0.25, 0.5, against √(2/π) = 0.797885.
- Simulation (Part D, uniform k-subsets, n = 4096). The mean |column sum|/√k was 0.799–0.802 at λ = 0.25 (F = 0.8031), 0.823–0.831 at λ = 0.5 (F = 0.8249), and exactly 1 at λ = 1. Correct.

Finite-size observation (Part G, informational only; local search gives lower bounds on the max). For Sylvester n = 1024 with random rows, local search found max normalized values 0.795–0.803 (k = 16), 0.817–0.820 (32), 0.828–0.833 (64) and 0.839–0.850 (128). The values grow with k/N at fixed N, as the theorem predicts for density bounded away from 0. For comparison, iid ±1 rectangles of the same shapes gave 0.877–1.006, so orthogonality matters at finite size. This neither proves nor refutes anything asymptotic. The isolated Stage 1 examiner is running the fuller version of this probe.

COVERAGE
I checked every item the coordinator listed under (a)–(e):
- every step of (3) and the derivation of (4);
- every encoding cost, the Lipschitz constant, the predetermined-family property, and the top-Dk Bessel list;
- every degree of (5), the recovery inequality, the uniformity over post-sample choices, and the order of limits;
- the passage to W2, the violating-sequence argument, (1), and the min–max;
- §5 in full.

I also checked whether k = o(N) is the only rate used:
- §2 needs k²/(N−k) = o(k);
- §3 needs log(N/k) → ∞, with the side costs r log(N/r) and m log N each shown to be o(k log(N/k)) + o(k) under r = o(k) alone;
- §4 needs k → ∞.
It is.

Not checked:
- priority and novelty (outside this lane; see DEPENDENCIES);
- rates;
- the companion mixture-extension.md (the tiny-subsample version is explicitly not claimed here).

DEPENDENCIES
The proof is self-contained apart from standard facts: Bessel's inequality, the Daleckii–Krein formula, Jensen, Lévy uniqueness and regular conditional laws, Lindeberg and Cramér–Wold, and W2 ⇔ weak convergence plus convergence of second moments. It does not depend on sharp-gap.md, stability.md or the 2026 selection preprint. It reuses the predictor and description device of the VERIFIED sharp-gap audit, but proves everything it needs afresh in this setting.

Citations owed (all for credit, not correctness):
- §2 is a matrix-martingale Chernoff argument. Cite Ahlswede–Winter (IEEE Trans. Inf. Theory 48, 2002) and Tropp (Found. Comput. Math. 12, 2012; and the monograph "An Introduction to Matrix Concentration Inequalities", 2015). The trace inequality is a Lieb-free substitute for Tropp's step; a reader will expect the comparison. For sampling without replacement, Gross–Nesme (arXiv:1001.2738) is the standard reference, although the proof here handles it directly.
- Daleckii–Krein: cite Bhatia, Matrix Analysis, §V.3.
- The characteristic-function Stein identity (Stein 1972; Tikhomirov 1980).
- Likely prior art to examine (inference only; I did not search the literature):
  - Bourgain's Λ(p) theorem for random subsets of bounded orthonormal systems (Acta Math. 162, 1989) and Talagrand's later work. Statement (3) is a Λ(4)-type operator estimate, so the priority search should compare against these.
  - Salem–Zygmund-type CLTs for lacunary or random subsystems.
- Gale–Berlekamp. Cite Brown–Spencer (1971) and Fishburn–Sloane (1989) together with Alon–Spencer "Unbalancing lights" (§2.5 in recent editions). The link in the file points to a third-party-hosted PDF of the book; a bibliographic citation is safer.

ERRATA
Correctness defects: none.

Expository obligations (each reconstructed above):
1. §2: "for positive D" should read "for Hermitian D". Positivity is used only later, in the recursion (e^D − I ≥ 0) and in Jensen (e^{||D||} − 1 ≤ tr(e^D − I)). Say so there.
2. §2: write the recursion explicitly: tr(B e^D) = tr B + tr(B(e^D − I)), with tr B ≤ k deterministic and only the second term averaged.
3. §2: state the Markov step from E||M_S|| = o(k) to "||M_S|| ≤ εk with high probability for each rational ε", and add it to the countable requirement list.
4. §3: O_p(k) should be O_{p,t,u,z,K,B,ρ,D}(k), with D entering through 2^{Dk}. Show the side-cost computation r log(eN/r) = o(k log(N/k)) + o(k), which needs r/k → 0 and not merely r = o(k log(N/k)).
5. §4 (5), degree ≥ 3: mention the canonical-pair overcount C(d,2) and the coin-variance factor ((1−p)/p)^d. The stated tail (t²K²/p)^d/d! is a valid upper bound.
6. §4 recovery: write the displayed inequality with ⟨Y,h_j⟩ = b_j + e_j for omitted j. Spell out the J_0 term (Σ_{J_0}a_j²)^{1/2}(||b|| + ||e||) and the bad-coin term P(> 2pk retained)·||b||.
7. §4: state the order of limits once: p, then (ρ, D), then N → ∞; afterwards ρ → 0, D → ∞, p → 0.
8. §1: "Equivalently as a consequence" should read "As a consequence". The converse also holds, by uniform integrability, but it is not proved.
9. Notation collisions: K is both the sup bound and the binomial count K' in §5; I and J are both split halves and the coin indicators I_i; D is both the list multiplier and the running operator sum in §2. Rename them.

Optional generalisations (not defects): explicit rates (E||M_S|| = O(log k + k²/N) is already quantitative); complex-valued bounded orthonormal systems (the proof appears to need only |v| = 1, which requires real X, A, V; not checked).

EXPOSURE
I reviewed only the frozen revision d9e600ef. For background I read audit-sharp-gap-2026-12-16/stage2-proof-audit.md and packet-stage1.md (the statement packet, which contains no Stage 1 findings). I did not open stage1-initial.md, stage1-work/ or sharp-gap.md itself. No Stage 1 suspicions had been forwarded when this report was written.

RESOURCES
One script, stage2-work/checks.py, with output in stage2-work/checks.out. It ran under nice, single-threaded BLAS, in 4.4 s wall and 3.5 s user CPU. Largest objects: one 4096 × 64 by 64 × 64 product (n = 4096 Walsh), 128 × 1024 local search, and length-2^20 FWHT vectors. No matrix exceeded order 4096. Total about 30 minutes wall, well within the 45 min / 1200 CPU-s allocation.

## APPENDIX: Stage 1 suspicions (Stage 1 report stage1-initial.md, sha c57279f2..., verdict NOT-BROKEN)

I read stage1-initial.md after sealing the main report above. Line numbers refer to the frozen file random-row-switching-d9e600ef-audited.md. Summary: 1, 2, 3, 6 and 7 are RESOLVED with no change. Point 4 is OPEN; it is a rate question, not a correctness question, and needs a scope sentence. Point 5 is RESOLVED for what §5 claims; generic failure at positive density stays OPEN. The verdict stays VERIFIED.

1. n unbounded relative to N (e.g. n = 2^N): RESOLVED.
   §1 (line 23) takes an arbitrary probability space. For sign rows it is the uniform measure on the n columns, and only row orthonormality and |h_i| ≤ 1 are used. Every probabilistic bound depends on N and k alone:
   - §2 (lines 46–59): the operators have finite rank. Every bound uses tr B_j ≤ k, Σ_j B_j ≤ kI and tr(e^D − I), and the result is E||M_S|| = O(K²(log 2k + k²/(N−k))). The ambient dimension, which can be as large as n, never appears ("dimension-free", line 53).
   - §3 (lines 72–86): all descriptions are tuples of population labels in [N] plus fixed-accuracy Euclidean nets. Costs are 2pk log(N/k), o(k log(N/k)), and m log N. The list probability 2^{Dk}(k/N)^{⌈4pk⌉} involves only k and N.
   - §4: (5) uses Bessel in L²(Ω) and sup bounds. Neither involves n.
   I found no union bound over columns and no concentration in n. Hence Claim W holds for every isotropic measure on {±1}^N, as Stage 1 observes. This is consistent with Stage 1's finding that the excess does not depend on n.

2. Uniformity over 2^k signings: RESOLVED. The exponent comes from where the coordinator says it does.
   The proof never enumerates signings and never uses concentration in S of a fixed functional. Uniformity has two sources.
   - (a) The operator bound (3) and (4) (lines 44, 61–66). It controls Σ_{i≠j}|⟨v h_i, h_j⟩|² ≤ ||M_S|| for all multipliers |v| ≤ 1 at once, so a single scalar event, ||M_S|| ≤ εk, covers every signing.
   - (b) The description bound (lines 70–86). Signings enter only through the predictor Y, which depends on at most 2pk retained labels, their coefficients up to a fixed-accuracy net, and (A, V). The net costs exp(2pk log(N/k) + O(k)). Against it stands the per-list failure probability 2^{Dk}(k/N)^{4pk} = exp(−4pk log(N/k) + O(k)). The net exponent is −(2p − o(1))k log(N/k) + O(k), which tends to −∞. The e^{O(k)} net cost is of the same order as 2^k, and the log(N/k) gain beats it. This is the only place k = o(N) enters with force.
   Column orthogonality is not used in §1–§4. It is used only in §5 (line 113, "Any two distinct columns have zero covariance by orthogonality"), where the Walsh matrix is square, so N = n there legitimately.

3. Moment methods versus spikes: RESOLVED.
   - X enters only in L². (2) is linear in X times a unimodular factor (line 30). The passage to the limit uses uniform integrability of X from E X² = 1 (line 37), and W2 comes from weak convergence plus convergence of second moments (line 37: "Weak convergence with convergence of second moments gives Wasserstein-2 convergence").
   - No third or higher moment of X appears anywhere. V is bounded (0 ≤ V ≤ K²).
   - The predictor sup bounds (line 80) are pointwise per factor: |1 + (e^{ix} − 1)/p|² ≤ 1 + x²(1 − p)/p² with x = t a_i h_i. Their product is controlled by Σ a_i² = 1, not by the size of X. The local logarithm (line 83) needs only each |t a_i h_i| ≤ |t|BK/√k to be small, not X.
   - A character spike (one column with X = √k) is invisible to every step.
   - The only fourth moments in the file are in §5 (line 113), for a fixed signing under independent selectors, where they are uniformly bounded.

4. Slow o(1): OPEN as a rate question. Scope advice only; not a defect.
   - The proof gives no explicit rate. My inference, not a proved bound: the sup constant is C_{p,t,K} ≈ exp(t²K²/(2p²)) and must satisfy D ≫ C². The union bound then needs log(N/k) ≳ D/p, so p can shrink only like (log log(N/k))^{-1/2}, and the excess bound 2B√p(…) decays at best like (log log(N/k))^{-1/4}, before any loss in passing from characteristic functions to W2.
   - This is far slower than Stage 1's observed ≈ 0.14√(k/N).
   - The frozen file states (√(2/π) + o_P(1)) (line 15) and makes no practical-sharpness claim. The coordinator-level summary ("The constant is exact. The sampling range is sharp.") should add: "asymptotic only; no rate is proved; numerically the excess is about 0.14√(k/N) at n ≤ 8192 for Walsh, Paley and random orthonormal rows; whether the true rate is √(k/N) is open."
   - A matching lower bound of order √(k/N) is also open. §5 gives only λ²/12-order margins, so §5 cannot explain the 0.14√λ that Stage 1 observes.

5. Claim P: RESOLVED for what §5 states; generic positive-density failure OPEN.
   - Concentration of the bent signing's value is proved on line 113. Independent selectors give asymptotically independent Gaussian pairs: Cramér–Wold with Lindeberg (summands ≤ k^{-1/2}), uniformly over arbitrary sequences of column pairs, with bounded fourth moments. Hence Cov(|c|, |c'|) → 0 uniformly over distinct pairs. The variance of the column average is n^{-1}Var + (average off-diagonal covariance) → 0, so the average converges in probability. The coupling to a uniform k-subset (common ordering, row orthogonality, error |K' − k|/k → 0 in probability) completes the argument. I reconstructed the proof in the main report; Part D matches F(√λ), and so does Stage 1 (+0.00509 against +0.00517 at λ = 1/4).
   - n = 4^m is required for the flat (bent) signing. It suffices for the stated purpose, which is that no statement uniform over all matrices holds at positive density (line 115). Wording owed: "Walsh matrices of order 4^m" rather than "Walsh matrices".
   - Optional generalisation (my inference, sketched but not checked in full). For a square orthogonal family with a signing whose normalized full transform w = n^{-1/2}H^Tε has a bounded empirical law with E w⁴ < 3, the same argument gives a column limit mixture of N(√λ w, 1 − λ). Using ψ(x) = E|x + Z| = √(2/π)(1 + x²/2 − x⁴/24 + …), the excess is √(2/π)λ²(3 − E w⁴)/24 + O(λ³). The flat case E w⁴ = 1 recovers F. Sylvester of order 2·4^m (w ∈ {0, √2}, E w⁴ = 2) also qualifies.
   - Stage 1's numerics for Paley and random rows suggest generic failure, at the larger scale 0.14√λ. That is OPEN and not claimed.

6. Very slowly growing k (k ≪ log N): RESOLVED. Each item uses only k → ∞ and log(N/k) → ∞.
   - Union bound (line 74): exponent −(2p − o(1))k log(N/k) + O_{params}(k) = −k(2p log(N/k) − O(1)) → −∞. It does not require k to grow at any rate.
   - Side costs: m log N ≤ m log(N/k) + m log k = o(k log(N/k)) + o(k), since m is fixed and k → ∞. The A support costs r log(eN/r) = o(k log(N/k)) + o(k) when r/k → 0. When k ≪ log N, k log(N/k) ≈ k log N, so m log N / (k log N) = m/k → 0.
   - Retention (line 82): P(Bin(k, p) > 2pk) ≤ e^{−pk/3} → 0 with p fixed before N → ∞.
   - CLT-type errors: Σ a_i⁴ ≤ B²/k (line 97), and the pair replacement is O(k^{-3/2}) per pair, so O(1/k) in total. ||M_S||/k = O(log k / k + k/N) (line 59). The local-log threshold |t|BK/√k (line 83) also vanishes. All of these vanish as k → ∞, at any rate.
   - The proof has no Berry–Esseen step. The CLT comes from the characteristic-function identity, so only qualitative k → ∞ is needed. Exact independence for Walsh with k < m independent rows is consistent with this.

7. The min-over-ε side is separate content: RESOLVED.
   - Line 17 asserts it. It follows from uniform W2: |E_col|X_ε| − √(2/π)| ≤ W1 ≤ W2 for every ε, and max_ε W2 → 0 in probability (lines 11, 37). Hence min_ε max_η and max_ε max_η are both (√(2/π) + o_P(1)) n√k.
   - Stage 1 is right that "random signs plus CLT" (line 17) gives only the average over ε, hence only the lower bound on the max. The min-side lower bound excludes heavy-tailed signings, and it is covered only by the uniform statement.
   - Wording owed: line 17 should say that both the max-side upper bound and the min-side lower bound come from the uniform W2 statement. The CLT remark covers neither.

Net effect: none on correctness. Add to ERRATA:
- (10) a rate and scope sentence (point 4);
- (11) "Walsh matrices of order 4^m" (point 5);
- (12) the min-side attribution (point 7).
Record two open questions:
- the true rate (conjecturally √(k/N));
- positive-density failure for generic or Paley matrices.
