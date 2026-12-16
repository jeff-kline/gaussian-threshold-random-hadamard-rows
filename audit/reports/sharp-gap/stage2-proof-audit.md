STAGE: PROOF-AUDIT

VERDICT: VERIFIED. One erratum in the constant check: the constant in (10) is 12*sqrt(12) < 42, not 4*sqrt(12) < 14. All five inequalities of the constant check still hold with C = 42, so (1) holds with c = 10^-23 and C = 32 as stated. The write-up is heavily compressed. I reconstructed every load-bearing step below. The reconstructions are expository obligations for the author, not gaps.

| Section | Content | Verdict |
|---|---|---|
| 1 | Upper bound 32*gamma (square wave, disjoint lists, second moment) | VERIFIED |
| 2(a)-(d) | Patterns, clusters with sample-dependent D, pair-product (2), list property, weight bounds (3)/(4), meshes, diagonal logic | VERIFIED |
| 3 | Normal mixture (5): adaptive shifts, (6), predictor Y, list J, product expansion (7), Z_j fourth moment, identity (8), ODE | VERIFIED (compressed; reconstruction below) |
| 4 | Torus limit, rank >= gamma*\|J\|, log-det position, heat-flow identity (9) | VERIFIED |
| 5 | Uniform large-value bound (10): dyadic runs, (11), remainder via 3/4, W -> infinity after n | VERIFIED; constant is 12*sqrt(12), not 4*sqrt(12) |
| 6 | Small variance / bounded head / q appreciable / q small; constant check | VERIFIED with corrected C |

CLAIM
File audited: sharp-gap-6a41adde-audited.md, sha256 6a41addeac8af1e3871b5a2073ccea28cba7cecf88a9805747ec7819f3387b01 (rechecked with shasum -a 256). Statement: fix 0 < gamma < 1. Let S be a uniform set of floor(n^{1-gamma}) nonzero frequencies in Z/n. Then with probability tending to one,
  10^-23 * gamma <= inf over nonconstant f: Z/n -> {+-1} of (sum_{j not in S cup {0}} |f^(j)|^2) / Var f <= 32 * gamma.
The limit is taken for each fixed gamma; there is no uniformity in gamma. The scope is cyclic groups, and this restriction is essential. In G = Z_3^k with gamma < 1/2, the expected number of pairs {a,-a} contained in S is about n^{1-2gamma}/2, which tends to infinity, and a second-moment argument puts such a pair in S w.h.p. Then f = g o chi_a, with g nonconstant on the three cube roots of unity, has all its Fourier mass on {0, a, -a}, so the infimum is 0. The proof uses cyclicity in exactly two places. (i) Section 2(a): an integer matrix with nonzero determinant Delta has kernel of size <= |Delta| on (Z/n)^k (Smith form), so k*x = 0 has <= k solutions. (ii) Through (a), Section 4: no label has bounded order. The abstract should say "cyclic".

EVIDENCE

Section 1. The coefficient formula 2|sin(pi l floor(q/2)/q)| / (q |sin(pi l/q)|) is correct. It is <= 1/|l| because q sin(pi|l|/q) >= 2|l| for |l| <= q/2. For odd q and even l it equals 1/(q cos(pi l/2q)) <= sqrt2/q <= pi/(2q); for even q it is 0. The variance is 1 - 1/q^2. The ratio is at most (2/(2b-1) + pi^2/(4q))/(1 - 1/q^2) <= 1.98/b <= 4/b when b >= 2 and q > 4b, and 4/b <= 32*gamma because b >= 1/(8 gamma) for gamma <= 1/8. Probabilistic part: the requested frequencies +-(2j-1)a are distinct because the order of a exceeds 4b. There are O(b^2) frequencies of order <= 4b. Each list meets O_b(1) others. For disjoint A, B, P(A cup B in S) <= P(A in S) P(B in S) holds by direct hypergeometric computation. Since 2b*gamma <= 1/2, E N >= n^{1/2}, and Chebyshev gives N > 0 w.h.p. Numerically (stage2-work/checks.py, part B) the exact ratio is at most 0.051*(4/b) for b = 2..40 and q from 4b+1 to 4b+299, plus q = 4096, 4097, 10001. The bound 2/(2b-1) is loose; the true omitted odd energy is <= 1/(2b).

Section 2.
- P(v labels in R) <= (3n^-gamma)^v: union over sign choices, with P(v given elements in S) <= (k/N)^v. Correct.
- (a): the nonsingular-minor and Smith-form kernel bound gives O(n^r) solutions. The expected count is O(n^r)(3n^-gamma)^v -> 0 when r < gamma*v. A single label of bounded order (v = 1, r = 0) is excluded, so no torus vector u_i vanishes.
- (b): a connected m-set has O_{h,m}(n^{h+1}) descriptions (choice of D, root, signed tree). The union bound runs over all D at once, so D may depend on the sample. A family of r disjoint connected (L+1)-sets has O(n^{h+r}) descriptions. Since gamma(L+1) > 2, choosing r > h gives h + r < gamma*r*(L+1). Hence at most r-1 large components, each of bounded size: O_{h,gamma}(1) exceptional vertices. The statement is hereditary for induced subgraphs. Correct.
- (c), proof of (2). Heavy vertices: incidence counting gives at least c*s vertices with >= c*s^2 triples, since a vertex has <= 8 s^2 triples. Seed: the expected triple count is >= q^3 c s^2 with variance O(s^3) (overlapping pairs of triples), so Chebyshev fails with probability O(1/s). The prediction list has size <= 256 s/c (each triple predicts <= 16 values). The union bound (s+1) n^{2qs} 2^{O(s)} (3n^-gamma)^{cs/2} tends to 0 when 2q < gamma*c/2. The HS step: repeated-index terms are O(s^2), and distinct terms number o(s^3), so ||M||_HS^2 = o(s^3). Then sum ||P_T(v h_i h_j)||^2 = tr(M_vbar P_T M_v M) <= sqrt(s) ||M||_HS = o(s^2), uniformly over every multiplier with |v| <= 1. This matches stability.md (2)-(3), already VERIFIED in audit-stability-2026-12-15/stage2-proof-audit.md.
- (d), list property: n^{bs} 2^{Ds} (3n^-gamma)^{2bs/gamma} = 2^{Ds} 3^{2bs/gamma} n^{-bs}, summable in s and tending to 0. The count bound 2bs/gamma does not depend on D. The description's own labels may lie in R; the union bound covers that case and needs no conditioning.
- (4): expand prod(1 + 1_{i in R}(e^{tm w_i} - 1)) into nonnegative terms and apply the inclusion bound (negative association is not needed). Convexity gives e^{tmw} - 1 <= m w (e^t - 1) for m w <= 1. Markov with lambda = C(s/m + n^{-gamma/2}) gives exponent <= -(gamma C/2) s log n - (gamma C/2 log n - 3) m n^{-gamma/2}. The union over n^{bs} vectors and the n^2 pairs (s,m) closes for large C. (3) follows when m/s <= n^{gamma/2}. Mesh: n^{O(s)} choices with uniform error s*n^{-10}. Lipschitz images of a fixed number of sums need Lipschitz only, not boundedness. This matters because g in Section 5 is unbounded but 2-Lipschitz.
- Diagonal logic. If the conclusion fails with probability >= eps along n_k, choose N_k -> infinity with P(requirements 1..N_k hold) >= 1 - eps/2. Then pick a deterministic sample in the intersection, together with a counterexample f_k. The sequence satisfies every fixed requirement eventually. I enumerated the requirements actually used: (a) per system; (b) per h; (2) per rational density c' with a fixed s_0(c'); (4) per rule; and the list rules of Section 3, indexed by rational (p, t, u, z), m, D, grid and A-length fraction eps. Sections 5 and 6 each use one rule. The family is countable. Correct.

Section 3 (reconstructed in full; quantifier order at the end).
- Clusters and V_D. ||X_C||_inf^2 <= 2|C| ||X_C||_2^2, so 0 <= V_D <= 2L||X||^2. E V_D = ||X||^2 by orthogonality. For same-cluster pairs, one frequency of h_i h_j is a signed sum of <= L shifts, and there are (2h+1)^L such sums. The other frequency is +-2i + d'. Doubling has kernel <= 2 and j ranges over <= L values, so its multiplicity is bounded, and the dropped part has squared norm O_{h,L,K}(1/s). Correct.
- D_m. D_{m+1} adds the <= m^3 frequencies with |coefficient| >= 1/m in v_m, for the first m triples (Parseval). Links at stage m persist at stage l >= m because D_l contains D_m. A pair separates only if its stage-l component exceeds L, which covers O_l(1) vertices by (b). Those pairs carry total |a_i a_j| <= O_l(1) L K^2/s -> 0. Hence B_l >= B_m - o(1) and ||V_{D_l} - V_{D_m}||_inf <= 2(B_l - B_m) + o(1). After the diagonal extraction, |V*_l - V*_m| <= 2(beta_l - beta_m) a.s. (closed condition), where beta_m = lim B_m increases to at most L lim||X||^2. Hence V*_m -> V uniformly a.s. Correct.
- (6). Suppose i and j are nonexceptional and lie in different stage-m clusters. Then they lie in different components of the D_m-graph, so no +-i+-j is in D_m. Hence |v_{m-1}^(+-i+-j)| < 1/(m-1) for every triple of index <= m-1, and |<v_{m-1} h_i, h_j>| <= 2/(m-1). Also |v_m - v_{m-1}| <= |z| |V_{D_m} - V_{D_{m-1}}|. Hence, uniformly over such pairs,
  limsup_n max |<v_m h_i, h_j>| <= tau_m := 2/(m-1) + 2|z|(beta_m - beta_{m-1}) -> 0.
  tau_m depends on the triple (through |z|) and on the subsequence, which is harmless (see the order of limits). Exceptional vertices: the cleanest reading is to delete E_m from T at stage m. Since |E_m| = O_m(1), the sup norm of X_E is O_m(s^{-1/2}). v_m, X and V_{D_m} then change by o(1) uniformly, the joint limit laws are unchanged, and on T \ E_m every component has size <= L. Correct.
- Y. U prod_C[1 + I_C(e^{itX_C} - 1)/p] = v prod_C[1 + xi_C r_C], verified algebraically and numerically (part D: error 4e-15; E_coins Y = v to 7e-16). |1 + (e^{i theta} - 1)/p|^2 = 1 + 2(p^-2 - p^-1)(1 - cos theta) <= exp(p^-2 t^2 X_C^2), so ||Y||_inf <= exp(p^-2 t^2 2LK^2) and the same holds for partial products. Retained labels: mean ps, variance <= pLs, so P(> 2ps) -> 0.
- Description exponent. Retained labels cost n^{2ps}. The phase and coefficient grid costs n^{O(1)} per label, for an absolute O(1). Cluster pointers cost n^{2ps}. A costs n^{(1+O(1)) eps ps}: since A has o(s) labels, eventually <= eps*p*s for any fixed eps. The character approximation of V_{D_m} costs n^{O_m(1)}. Gridding errors are o(1) in L^2 (telescoping over <= 2ps factors with bounded partial products; ||U - U'||_2 <= |z| O(s^{-1/2})). So the count is n^{b ps} with b absolute, independent of p, m, L, D. Correct.
- J. Apply (d) with size parameter sigma = ps and list length Ds = (D/p) sigma, giving |J| <= 2b ps/gamma independent of D. Apply (4) with m = Ds: the sampled weight beyond the top Ds is <= C_{b,gamma}(p/D + n^{-gamma/2}) ||Y~||^2. Since T is contained in R, T \ J lies beyond the top Ds. Also |<Y,h_j>|^2 <= |Y^(j)|^2 + |Y^(-j)|^2. Correct.
- (7). Random coefficients prod_S xi_C are orthogonal across distinct S. Degree-1 replacement costs <= p^-1 (t^4/4) sum_C ||X_C||_inf^4 = O(1/s). Degree l >= 2: for each S' of size l-2, set w_{S'} = v prod_{S'} r/prod||r||_inf, which is coin-free with |w| <= 1. Then
  sum_{|S|=l} ||P_T(v prod_S r)||^2 <= sum_{S'} prod_{S'} ||r||_inf^2 * sum_{C != C'} ||P_T(w_{S'} r_C r_{C'})||^2.
  The inner sum is <= 2 t^4 L^2 K^4 s^-2 sum_{i != j} ||P_T(w h_i h_j)||^2 + O(1/s) = o(1). This is uniform in S' precisely because (2) is uniform over multipliers. The outer sum is <= (2t^2 L K^2)^{l-2}/(l-2)!. The tail beyond degree r is <= sum_{l>r} (2t^2 L K^2/p)^l / l!, uniformly in n. Correct.
- Identity. sum_j a_j b_j = E[(X - itV_D) v] exactly; numerically, part D gives error 1e-17. b_j + Z_j is the h_j-coefficient of P_T(v + itv sum xi_C X_C) when xi_{C(j)} = -1. Z_j is independent of I_{C(j)} and has mean zero. So E_coins sum_{omitted} a_j(b_j + Z_j) = (1-p) sum a_j b_j exactly. Bounds:
  - ||b||_2 = O(1): Bessel, and ||X_C||_inf^2 <= 2|C| ||X_C||_2^2.
  - |c_{C,j}| <= L K tau_m/sqrt(s) and sum_C |c_{C,j}|^2 <= 2LK^2/s: (6), Cauchy-Schwarz within C, and Bessel for vbar h_j.
  - E|Z_j|^4 <= C s^-2 (p^-2 + tau_m^2 p^-3), with C depending only on K and L: E xi^4 <= p^-3, and odd pairings vanish.
  - Holder over the coin-dependent J: (K/sqrt s)(2b ps/gamma)^{3/4}(sum_all E|Z_j|^4)^{1/4} <= C(p^{1/4} + sqrt(tau_m)).
  - The b-part is <= K sqrt(2bp/gamma) ||b||.
  - Outside J: <= K (C_{b,gamma} p/D)^{1/2} C_p + o(1).
  - Bad coin event: o(1) times K C_p. The (7) error contributes o(1).
- Order of limits, reconstructed. Fix the subsequence once, which fixes the beta's and hence tau_m; fix a triple (t,u,z) and m beyond its index; fix rational p and D. Then
  limsup_n |E[(X - itV_{D_m}) v_m]| <= (1-p)^-1 [C_p D^{-1/2} + C sqrt(p/gamma) + C(p^{1/4} + sqrt(tau_m))].
  The left side converges to Phi_m = E[(X* - itV*_m) e^{itX* + iuA* + izV*_m}]. X passes because sup E X^2 < infinity gives uniform integrability of X; V is bounded. Phi_m does not depend on p or D. Send D -> infinity, then m -> infinity (Phi_m -> Phi by uniform convergence of V*_m and domination), then p -> 0 to get Phi = 0. This is (8) for rational triples. Continuity extends it to real triples.
- ODE. The finite complex measure (X* - itV) e^{itX*} dP, pushed to (A*, V), has vanishing Fourier transform, so E[X* e^{itX*} | A*, V] = itV phi(t) a.s. for every rational t. E[|X*| | A*, V] < infinity a.s. gives differentiability and continuity in t, so phi' = -tV phi, phi(0) = 1, and phi = e^{-t^2 V/2}. E V = lim||X||^2 gives uniform integrability of X^2, and E X*^4 = 3E V^2 <= 6L(lim||X||^2)^2. Correct.

Section 4.
- Haar limit: E e(c.theta) = 1_{c in Lambda_n} -> 1_{c in Lambda}, which is the Fourier transform of Haar measure on Lambda^perp (double annihilator). Rank: the J-rows of a basis of Lambda_R^perp span a space of dimension |J| - dim(Lambda_R cap R^J). Rational relations supported on J clear to integer relations in Lambda, so (a) gives rank >= gamma|J|.
- Position. Cauchy-Binet gives det(I + sum e^{t_i} u_i u_i^T) = sum_S e^{t(S)} Gram(u_S), and Gram(u_S) >= 1 for independent integer S. The greedy matroid bound gives max weight >= integral_0^inf rank{t_i > lambda} d lambda >= gamma sum t_i^+. Coercivity follows from gamma - 1/L >= gamma/2. Stationarity gives e^{t_i} u_i^T M^-1 u_i = 1/L, so sum v_i v_i^T = L(I - M^-1) <= L I. Numerically (part E), the minimiser on 20 random integer configurations satisfying the rank condition (gamma = 0.45, L = 5) has stationarity residual < 1e-16 and max eigenvalue <= 3.48 <= L.
- (9). d/dt E(P_t Y)^4 = -12 E[(P_t Y)^2 |grad P_t Y|^2] on each coset of G_0. The pointwise bound gives |grad P_t Y|^2 <= ||V V^T|| ||c||^2 <= 2L sum a_i^2 lambda_i e^{-2 lambda_i t}. Using integral of lambda e^{-2 lambda t} dt = 1/2 and E(P_t Y)^2 <= ||Y||^2, E Y^4 <= 12L||Y||^4. The limit at infinity is 0 because u_i != 0. Correct.
- Citation owed: the log-det/position argument is a Forster-Barthe radial-isotropic-position argument (F. Barthe, Invent. Math. 134 (1998); J. Forster, JCSS 65 (2002)). The proof given is self-contained, so the citation is for credit, not correctness.

Section 5.
- F >= x^2/4 for |x| > 4/t. sum w_j^2 <= 1 + 2 sum a^2 <= 3.
- (11). The top m = ceil(2^{(i+j)/2}) labels give 2 w_i w_j 2^{-(j-i)/4}. The rest, by (4) with s ~ 2^i, give C w_i w_j (2^{-(j-i)/4} + n^{-gamma/4}). Correct.
- Offsets: separation probability <= (j-i)/W. sum_r r 2^{-r/4} < infinity, and sum_i w_i w_{i+r} <= 3, so the cross cost is <= C_gamma/W. The n^{-gamma/4} terms total O(log n n^{-gamma/4}).
- Remainder. The max coefficient of B/a is <= 2^{-j0/2} <= 2^{W/2}/sqrt(#terms). F''^2 <= t^2 x^2 and ||P + uB|| <= 1. Truncate, apply Cauchy-Schwarz, and use Section 3 or Section 4 along subsequences: remainder <= (sqrt(12L) t + o(1)) a^2 uniformly over runs. Summing: limsup E F(Y) <= 3 sqrt(12L) t + C_gamma/W, hence E[Y^2 1_{|Y|>4/t}] <= 4 E F(Y) <= 12 sqrt(12) sqrt(L) t. The text's "4 sqrt(12)" drops the factor 3 from sum a^2 <= 3.

Section 6.
- Small variance. Minority mass >= v/4. 4d/L <= 1/8 gives E[Y^2 1_{|Y|>=1/2}] >= v/32. t = 10 sqrt(v0/L) <= 1 and 4/t < (1/2) sqrt(L/v0).
- Head. ||H||^2 >= v0/(2L). The average squared displacement is 2||H||^2 >= a/L (requires u_i != 0), so connectedness gives an exact y. dist(D, {0, +-2}) <= dist(m+H(.+y)) + dist(m+H). (9) applied to D gives a <= 4(d+b) + 12a^2.
- q appreciable. The diagonal choice of J_n is standard. <B, g(P)> -> 0 by the top-Ds part D 2^{-J_n} -> 0 plus the (4) tail O(1/D). g(P) = f on {|B| <= 1/4, |e+M| <= 1/4}, and the factor 64 is correct. t = 20 sqrt(q) is admissible (16 sqrt(q) suffices). q <= sqrt(q) ||f - g(P)|| gives q <= 1280 C sqrt(b) q + 64 d/L.
- q small. ||X||^2 >= r - q_J - o(1), because the tail after k-1 exceeds r. The middle omitted mass is r_inf - r_J -> 0. X has >= (r-q)k/2^J terms with |a| <= 2^J/sqrt(s), and A uses o(s) labels, so (5) applies. P(within sigma/8 of +-1) <= 1/(2 sqrt(2 pi)) gives E dist^2 >= sigma^2/80. Numerically (part C) the minimum of E dist^2/sigma^2 over a (mu, sigma) grid is 0.36. Lower semicontinuity and conditioning are correct.
- Constants with C = 12 sqrt12 = 41.57 (part A): 10 C sqrt(v0) = 0.0042 < 1/32; 1280 C sqrt(b) = 5.3e-4 < 1/2; 4(d+b) + 12a^2 = 4.0e-16 < a; 64d = 6.4e-21 < eta b/2 = 5e-20; (1-eta) b/100 = 9.99e-19 > d + eta b = 1.0001e-19. Final: delta >= d v/L >= (d/3) gamma v = 3.3e-23 gamma v.

COVERAGE
Checked: every section, every case of Section 6, both directions, and all items (a)-(d) the coordinator listed for Section 3. Also checked: Section 5 (11), the remainder, uniformity over runs and the order of W; Section 4 rank, position and (9); Section 2 (a)-(d), the diagonal logic, sample-dependent D, and (4). The coordinator's spot-checks were re-derived independently, not assumed. Not checked: priority and novelty (outside this lane); any claim of sharpness beyond the order gamma; the non-asymptotic sample size (the note disclaims it).

DEPENDENCIES
Discharged inside the file: all sampling estimates. These coincide with stability.md Section 2, independently VERIFIED in audit-stability-2026-12-15. The rest uses standard facts: Smith normal form, Pontryagin duality for closed subgroups of T^v, Cauchy-Binet, matroid greedy, Levy uniqueness, regular conditional distributions, and integration by parts on tori. No dependence on the stability theorem, compression constants, or the 2026 selection preprint. Remaining: the priority check; citations for the Barthe/Forster position (credit), the characteristic-function Stein identity (credit), and the owner's compression.md and stability.md for the description/list mechanism (internal credit).

ERRATA
Correctness defects: none that affect the theorem.
1. Constant in (10): replace "4 sqrt12 < 14" by "12 sqrt12 < 42". All constant-check inequalities still hold (numbers above). (1) is unchanged.

Expository obligations (write-up must supply them; each was reconstructed above):
2. (6): state tau_m = 2/(m-1) + 2|z|(beta_m - beta_{m-1}). Note that it depends on the triple, holds once m exceeds the triple's index, and is uniform over nonexceptional pairs. Replace "the previous stage put the four relevant large frequencies in D_m" by the explicit argument.
3. Exceptional vertices: say "delete E_m from T at stage m". The two current half-sentences ("omit ... entirely" and "can be removed in mean square ... cost o(1)") are equivalent but read as two different devices.
4. Description count: state that the rule admits A with at most eps*p*s labels for a fixed eps, so the exponent is (b + O(eps)) p s with b absolute.
5. State the order of limits once, as displayed above: subsequence, then triple, m, p, D; then n -> infinity, D -> infinity, m -> infinity, p -> 0.
6. Notation collisions: b (Section 1 harmonic count, description exponent, vector b_j, Section 6 constant); D (shift set vs list multiplier); t ((4) exponent vs triple vs (10)); m (stage vs mean vs rank cut); a (coefficients vs Section 6 constant). Rename them.
7. Section 1: omitted odd energy <= 1/(2b) is the sharper bound; 2/(2b-1) is fine.
8. (4) uses only the inclusion bound after expansion; no negative association is needed. Section 1's covariance sign follows by direct computation.
9. Scope: say "cyclic" in the headline and give the Z_3^k (gamma < 1/2) example, showing that the cyclic hypothesis is used (Section 2(a)).

Optional generalisations (not defects): explicit gamma-dependence of the convergence rate; groups whose elements of each bounded order number O(1), to which the argument should extend verbatim since only (a) uses cyclicity (inference, not checked).

EXPOSURE
Reviewed only the frozen revision 6a41adde. For cross-reference I read stability.md Section 2 and the header and Section 2 of audit-stability-2026-12-15/stage2-proof-audit.md. I did not open stage1-initial.md, stage1-work/ or packet-stage1.md. No Stage 1 suspicions had been forwarded when this report was written.

RESOURCES
One script, stage2-work/checks.py (output in stage2-work/checks.out): niced, one core, 11.8 s wall, 11.4 s CPU. Largest objects: length-24001 grids and n = 4099 vectors; no matrices above order 5. About 45 minutes total wall time, well within the 60 min / 1500 CPU-s allocation.

## APPENDIX: Stage 1 suspicions (forwarded by the coordinator; Stage 1 report stage1-initial.md, sha 8df0f1af..., verdict NOT-BROKEN)

I addressed each suspicion against the frozen proof (6a41adde). Line numbers refer to that file. I did not read stage1-initial.md itself. Only the coordinator's summary of the suspicions was used. All seven are RESOLVED. None changes the verdict.

1. Energy definition (S versus S∪(−S)): RESOLVED.
   Lower bound (line 28, "Enlarge to S∪(−S)"): {j ∉ S∪{0}} contains {j ∉ S∪(−S)∪{0}}, so the energy outside S is at least δ = ||f − m − Y||². This holds for any f, not only real f. The order-two frequency n/2 lies in S with probability o(1) and is discarded (line 28).
   Upper bound (line 18): each requested list consists of all 2b frequencies ±(2j−1)a, and "fully sampled" means all of them lie in S itself. The probability ≍ n^{−2bγ} counts both signs. Hence the omitted energy is exactly the even harmonics plus the odd |l| ≥ 2b+1 harmonics, as computed. Calibration: Stage 1's 2/π² per ± pair matches part B of my numerics (exact ratio about 0.2/b).

2. Quantifier order: RESOLVED.
   Every probabilistic input is a property of R alone. Each is stated uniformly over all objects chosen later.
   - (a) is a union over all v-tuples of labels (line 36).
   - (b) is a union over all D (the n^h factor) and all connected sets (line 38).
   - (2) is uniform over all T ⊆ R, all phases and all multipliers (line 40). Its proof is a union over seeds, counted as n^{2qs}, against (3n^{−γ})^{cs/2} (line 46). It is not a union over T.
   - The list property and (3)/(4) are each uniform over all descriptions of one fixed rule (lines 50–65). T, a, phases and A are encoded in the description, which is why they may be chosen after R.
   The requirements form a countable list: (a) per system, (b) per h, (2) per rational density, and one per rule, with rules indexed by rational (p, t, u, z), m, D, grid and A-length fraction. The countable list and the diagonal device (line 34) give the event E_n = {first N_n requirements hold} with P(E_n) → 1. On E_n, every subsequent step is deterministic and applies to arbitrary T, a, A, f chosen after R. The coins of Section 3 are independent of R, and the list property holds for every description, hence for every coin outcome. The unions over exponentially many descriptions are explicit and are paid for by the inclusion bound: n^{bs}·2^{Ds}·(3n^{−γ})^{2bs/γ} = 2^{Ds}3^{2bs/γ}n^{−bs}.

3. Relation heights: RESOLVED.
   2(a) concerns a fixed system (line 36). Section 4 (line 150) passes to a subsequence on which each fixed c ∈ Z^v either eventually holds or eventually fails. E e(c·θ) = 1_{c∈Λ_n} → 1_{c∈Λ} for each fixed c. Λ is a subgroup, and on the compact torus pointwise convergence of Fourier coefficients is weak convergence. 1_Λ is the transform of Haar measure on Λ^⊥ (double annihilator). This confirms the coordinator's view.
   Height-√n relations (pigeonhole) never enter: for a fixed c they fail eventually, so they are not in Λ. Λ ∩ Z^J is finitely generated, so the rank statement on J uses a fixed generating system. All downstream uses take limits of bounded continuous functionals only: Section 5 bounded runs, the Section 6 head, and (9). So only the limit law matters.

4. Torsion for composite n: RESOLVED.
   - The relevant rank is the rational rank. (a)'s count O(n^r) comes from the Smith form: the kernel of a nonsingular minor on (Z/n)^{v−r} has size ≤ |Δ|, which covers torsion multiplicity. Example: i' = i + n/2 satisfies the fixed relation 2(i' − i) = 0, which has rational rank 1. The count is 2n = O(n¹), so (a) excludes the pair exactly when 1 < 2γ.
   - In the limit, Λ_R ∋ (−1, 1), so u_i = u_{i'} on G_0, and G has two components. The rank of {u_i, u_{i'}} is 1 ≥ 2γ, which is consistent with γ ≤ 1/2. A single label of bounded order (N·i = 0) has r = 0 and is excluded, so no u_i vanishes.
   - Disconnected Haar: the claim (9) is coset-wise. On each coset of G_0, Y is a trigonometric polynomial in y with frequencies u_i and coset-dependent phases. The gradient bound is pointwise. E(P_t Y)² ≤ E Y² holds coset-wise, and averaging uses orthogonality on all of G (line 150, "full Haar law preserves orthogonality"). The Section 6 head step translates by y ∈ G_0, which leaves Haar measure on G invariant. Its averaged displacement Σ a_i²·E_y|e(u_i·y) − 1|² = 2||H||² uses only u_i ≠ 0.
   - V depending on x mod d: take pairs (i, i + n/2) in T. Then E[e^{itX}(−1)^x] = O(1) whenever the conditional variances on even and odd x differ. So n/2 has a large coefficient in v_m and enters D_{m+1} (line 87). The pairs become clusters, and V_D contains h_i h_{i+n/2}, whose low frequency n/2 lies in the bounded character list (line 85). The dependence on x mod 2 is therefore carried by V, not by A*.
   - The independence of Z from (A*, V) does not depend on what V is. It comes from (8) holding for all (t, u, z), with the Fourier uniqueness argument in (A*, V) (line 146). Cosets i + kn/d with d > L: the fixed relations d·(i_{k+1} − i_k) = 0 (d fixed), or AP relations (d growing), give r ≤ 2 < γd, so (a) excludes them. This is consistent with clusters of size ≤ L.

5. (10) for unbounded sums: RESOLVED. This was my top priority after Section 3; detailed in the main report, Section 5.
   (10) is not derived from a fourth moment of Y. Section 5 telescopes E F(Y) over runs.
   - Quadratic remainders. Only L² enters: E F''(P + uB)² ≤ t²||P + uB||² ≤ t². Fourth moments enter only for the limit law of each normalised run B/a (Section 3: 6L; Section 4: 12L). The passage uses truncation at M plus uniform integrability of (B/a)² (line 192, and line 146: "We never assume a fourth moment bound for the untruncated finite sums").
   - Linear terms. These are cross-run pairs, bounded by the sampling estimate (11), which is a list/description bound and not a moment bound.
   - No log loss. Σ_runs a_run² ≤ Σ w_j² ≤ 3 is summable. The cross terms decay as 2^{−(j−i)/4}·(j−i)/W. The n^{−γ/4} and n^{−5} terms are multiplied by at most (log₂ n)² pairs.
   - Uniformity over the growing number of runs. The per-run error is o(1)·a_run², uniformly, by the contradiction argument: an adversarial sequence (n, Y_n, run_n) is still a sequence of sums on R to which Sections 3/4 apply.
   - Consistency check: the flat full sum Y = Σ_{i∈R} h_i/√|R| has E Y⁴ ≍ n^{1−2γ}, coming from x = 0 with mass 1/n. Its L² mass above any fixed level tends to 0, so it does not contradict (10).

6. Dimension-freeness: RESOLVED.
   The torus dimension k ≤ v is arbitrary, and nothing depends on it:
   - position lemma: Σ v_i v_iᵀ = L(I − M⁻¹) ≤ L·I, with coercivity constant γ − 1/L ≥ γ/2;
   - (9): the constant 12L uses only that operator bound;
   - the Section 6 head contradiction a ≤ 4(d + b) + 12a² has absolute constants;
   - Section 3's 6L is dimension-free.
   Calibration: Stage 1's exact maximum ≈ 0.95L over 21 configurations is consistent with ≤ 12L. My part E found max eigenvalue ≤ 3.48 ≤ L = 5 on 20 configurations of dimension up to 4.

7. Middle-scale profiles: RESOLVED.
   - Runs are flat for every decreasing profile, because coefficients are sorted. The run maximum sits in its first block j0, and |a_i| ≤ w_{j0}2^{−j0/2} ≤ a·2^{−j0/2} ≤ a·2^{W/2}/√count. So K = 2^{W/2} is fixed whatever the profile.
   - Section 6, q small (lines 238–244): A = constant + ranks ≤ 2^{−J_n}k uses o(k) labels and has L² ≤ ||Y|| + |m| ≤ 2. X = ranks (2^{−J}k, 2^J k] has K = 2^J with J fixed, and at least (r − q)k/2^J terms, so A sits on o(s) labels.
   - A profile spreading mass over unboundedly many dyadic scales beyond k gives q = lim_j lim_n tail(2^j k) close to r. This is the q-appreciable case: the far tail B carries q, the middle M → 0, and B is handled by (10) itself together with the list estimate for ⟨B, g(P)⟩.
   - Mixed profiles fall on one side of ηr.
   - The only sums over the number of scales in error terms are in Section 5: geometric decay, plus (log n)²n^{−γ/4} → 0. No unbounded sum over scales multiplies an error that does not vanish.

Net effect on the verdict: none. The verdict stays VERIFIED, with the constant erratum C = 12√12 and the expository obligations listed in ERRATA. I recommend that the write-up add the torsion example of item 4 and the flat-sum consistency check of item 5, since both are natural reader objections.
