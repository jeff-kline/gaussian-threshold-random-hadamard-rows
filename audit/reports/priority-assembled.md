# P1 priority report, assembled (2026-12-16)

Claims: `audit/inputs/statements-draft-2026-12-16.md` A–D and README "What is new" / "Earlier work". The search record is in `audit/P1-SEARCH-LOG.md`. Evidence labels:
- FULL: the relevant theorem was read in the source.
- ABS: abstract or record only.
- SEC: known only through another source's description.

"Not found" means not found in the corpus logged. It is not a proof of absence.

## Verdicts

| Result | Verdict | One-line reason |
|---|---|---|
| **A** Worst-case Gaussianity over capped weights on a uniform random k-subset; threshold s/D→∞; Walsh necessity | **NOT FOUND IN SOURCES SEARCHED** | Weaker quantifiers are known: one fixed weight rule for most subsets (Bobkov 2004), most directions on the sphere (BCG), all spread arrays on a *suitably extracted* subsystem (Gaposhkin–Morgenthaler, SEC). No source has weights chosen after a uniform random sample of prescribed size, nor a threshold. |
| **B** All signings of all k sampled rows have mean absolute column value (√(2/π)+o(1))√k; failure for Walsh 4^m at positive density | **NOT FOUND IN SOURCES SEARCHED** | Brown–Spencer give the random-signing benchmark and the Hadamard upper bound for square boards. Rectangular and Hadamard-submatrix work (Pellegrino–Raposo, NAPRS 2026, Jung 2026) concerns worst-case boards and constants ≈1, not √(2/π) for random row subsets. |
| **C** Θ(γ) energy gap for ±1 functions on Z/n outside ⌊n^{1−γ}⌋ random frequencies | **NOT FOUND IN SOURCES SEARCHED** | Nearest are Λ(p) selection bounds (Bourgain; BIK1), which give only C_p^p M^{2−p} tail energy, and the hypercube Booleanity/sparsity results of Gur–Tamuz. Neither gives a two-sided γ-order gap on Z/n. |
| **D** Device: predict the characteristic function from a random retained part with a short description; union bound over descriptions; normal ODE | **PARTIALLY ANTICIPATED** | The counting step is used in BIK1 §2.4 and BIK3 §1.2 for random selection, in Λ(p) and L¹–L² problems: predictions recorded by short histories, with a union bound over all histories. Not found: applying it to an unbiased characteristic-function estimate from a retained random fraction, and closing with the Stein/Tikhomirov-type ODE. D's conditional mixture conclusions have known non-uniform ancestors (Bobkov 2004 Thm 5.2; Bobkov–Götze 2007 Thms 1.1–1.2; BBR 2018 Thm 1). |

Overall: no source found anticipates A, B or C. D's union-bound-over-descriptions step has a close recent precedent that the README should credit (see "Credit changes").

## Closest sources: what each proves, and relation to A–D

### Bobkov, Ann. Probab. 32 (2004) 2884–2907, arXiv math/0503583 (FULL)

- **Theorem 1.1.** Take orthonormal X_1..X_n with E X_iX_j=δ_ij and equal weights 1/√k on a k-subset τ. Then μ{τ : L(F_τ, F) ≥ δ} ≤ C k^{3/4} exp(−ckδ⁸), where F is the average law over τ and L is the Lévy distance.
- **Theorem 1.2.** Assume E X_j=0, sup E|X_j|³<∞ and (ΣX_j²)/n→1 in probability. Then for 1≪k≪n, all τ outside a set of measure C k^{3/4}exp(−ckδ⁸) satisfy L(F_τ, Φ) < δ+o(1).
- **Lemma 5.1 and Theorem 5.2.** In general the centre is a variance mixture Φ_R, where (ΣX_j²)/n ⇒ R².
- Relation:
  - A: "most subsets, one fixed weight rule". Applied to the system (ε_i h_i), it handles one signing rule at a time. The exceptional set k^{3/4}e^{−ck} is far too large for a union bound over 2^k signings or over weights chosen after sampling. Not A.
  - B: gives a typical fixed signing, not all signings.
  - Theorem 5.2's mixture centre is an ancestor of the mixture phenomenon in D, but for a typical subset with equal weights.
  - The README and manuscript describe this paper accurately.

### Bobkov–Götze, PTRF 137 (2007) 49–81 (FULL, Springer OA)

- **Theorem 1.1.** One index n_k is drawn uniformly from each consecutive block Δ_k with |Δ_k|→∞, under conditions a)–b) on a general L² system. For almost every selection the self-normalized sums are asymptotically N(0,1), and the normalized sums are N(0,ρ²) when ρ_N²⇒ρ².
- **Theorem 1.2.** For the cosine system with blocks {2k−1,2k}, √2 S_N ⇒ N(0,ρ²) almost surely, with ρ arcsine-distributed. The limit is a variance mixture.
- **Theorem 1.3.** Exponential concentration of F_τ around its mean over selections.
- The introduction describes Berkes (1979, random one-per-block selection gives the CLT) and Bobkov–Götze (2004, Bernoulli selection gives an almost sure CLT).
- Relation:
  - C/D: earliest located source for **variance-mixture limits of trigonometric sums with random frequencies**. Bazarova–Berkes–Raseta (2018) state that their Theorem 1 "yields the result of Bobkov and Götze" when blocks are contiguous.
  - Fixed unit coefficients and infinite sequences on (0,1). No uniformity over subsets, coefficients or phases. Not A–D, but **not credited in the README or manuscript** (credit change 1).

### Bobkov–Götze, Theory Probab. Appl. 48 (2004) 604–621 (ABS + SEC; full text not accessible)

- Abstract: "asymptotic behavior of distributions of normalized and self-normalized sums along suitable subsequences of noncorrelated random variables".
- BG 2007 (p. 51) describes it as follows. Each X_n is included independently with probability p_n (Bernoulli selection). When p_n→0 "in a certain stable way", (1.1)–(1.2) hold with probability one. The existence of a fixed subsequence with n_k ≤ m_k is deduced from this.
- Relation: a random-subsystem CLT for the unweighted sum, almost surely in the selection. Not A.
- The README calls it "conditions under which an orthogonal sequence has a subsequence with nearly normal sums". If BG 2007's description is right, that understates what was proved: the result is a randomized almost-sure CLT (credit change 2).

### Bobkov–Chistyakov–Götze, arXiv 1709.06848 = EJP 2018 (FULL)

- **Theorem 1.1:** E_θ ρ(F_θ,Φ) ≤ c(M_3³+σ_3^{3/2})/√n.
- **Theorem 1.2:** E_θ ρ ≤ c(M_2²+σ_2) log n/√n.
- **Theorem 1.3:** i.i.d. case, mixture centre G.
- θ is averaged uniformly over S^{n−1}, on the whole system. Walsh is named as an example satisfying (1.4), without proof.
- Relation: typical directions, not the worst capped direction. No subsampling. Not A or B.
- It does **not** use the second-order correlation condition. That condition belongs to BCG2 (credit change 4).

### Bobkov–Chistyakov–Götze, arXiv 1906.09063 = AOP 48 (2020), DOI 10.1214/19-AOP1388 (FULL)

- **Theorem 1.1:** if X is isotropic with a **symmetric distribution** and second-order correlation constant Λ (1.3), then E_θ ρ(F_θ,Φ) ≤ c (log n) Λ/n.
- Λ is the top eigenvalue of the covariance of (X_iX_j − EX_iX_j)_{i,j}.
- Relation: average over θ only. Not A.
- Check of the README/manuscript claim that the off-diagonal Gram block has "the same nonzero eigenvalues as the operator in Section 3":
  - The manuscript's M_S (§3) sums over ordered pairs i≠j.
  - BCG2 also indexes ordered pairs.
  - For sign rows the diagonal products are constant, and Cov(X_iX_j, X_kX_l) = ⟨h_ih_j, h_kh_l⟩ for i≠j, k≠l.
  - So the off-diagonal covariance block is the Gram matrix of {h_ih_j}, whose nonzero spectrum equals that of M_S. **The claim checks out** (my derivation, not a statement in BCG2).

### Bobkov–Chistyakov–Götze, arXiv 2308.02693 (2023) and arXiv 2011.09237 (FULL / grep)

- Two-sided and Poincaré-type bounds for E_θ distances.
- §14 of 2308.02693 treats the full Walsh system on {−1,1}^d (n=2^d−1) on average over θ.
- Not A.

### Bobkov–Chistyakov–Götze, *Concentration and Gaussian Approximation for Randomized Sums*, Springer 2023 (table of contents and blurb only; not open)

- Parts: Generalities; Selected Topics on Concentration; Analysis on the Sphere; First Applications to Randomized Sums; Refined Bounds and Rates. The blurb says it "extends Sudakov's theorem".
- From this a sphere-average framework is inferred. Content beyond the TOC was **not verified**.

### Banica, arXiv 1403.2108 (FULL, §1)

- Definition 1.2 defines the glow: the law of φ(a,b)=Σ a_i b_j H_ij for random sign vectors a,b of a square Hadamard H.
- Theorem 1.6 gives the binary glow moments, and Ω/N becomes Gaussian.
- The paper also treats complex Hadamard and Fourier matrices.
- Relation: random a and b on a full square matrix, a distributional statement. No maximisation over switches and no row subsets. Not B.
- README and manuscript describe it accurately.

### Guédon–Mendelson–Pajor–Tomczak-Jaegermann, arXiv 0801.3556 (FULL: Theorem 3, appendix)

- **Theorem 3** (proved by a random method): a subset I with |I|>n−k exists on whose span ‖·‖_{L²} ≤ C μ (log μ)^{5/2} ‖·‖_{L¹}, where μ = √(n/k · log k).
- **Appendix Lemma 4** (Walsh, credited to Rodríguez-Piazza; optimality to Bourgain): every subset Λ of density c contains a translate bΓ of a subgroup with |Γ| ≥ N log 2/(3 log(1/c)).
- Relation: L¹–L² comparison with polylog distortion, not the constant √(2/π). The appendix is a dense-set construction, while §6 of the paper needs only many disjoint pairs with one product. Not B.
- README and manuscript describe it accurately.

### Burstein–Iosevich–Krause

**BIK1, arXiv 2609.12566 (FULL):**
- A uniformly chosen subsystem of size ⌈N^{2/p}⌉ of N orthogonal functions bounded by 1 is Λ(p) for all complex coefficients, with probability ≥ 1−N^{−A}.
- Proof (abstract and §2.4): a greedy approximation in which "a single weighted bound on the cumulative number of updates controls a union bound over discrete update histories".

**BIK2, arXiv 2609.22568 (FULL abstract, §5.4 grep):**
- Restricted isometry and Fourier-ratio sampling bounds; matches the Walsh lower bound.

**BIK3, arXiv 2610.39025 (FULL §1–2):**
- Improves GMPT's exponent 5/2 to 1/2.
- Mechanism (§1.2): "we predict whether each … coefficient lies above, below, or near a threshold …; only the positions and labels of the corrections need to be recorded … a union bound over these histories controls a Rademacher process".
- The sampling is k independent draws with replacement, and the retained set is the complement. The authors state they give no estimate for a uniform set of prescribed size.

Relation:
- A–C: L^p and isometry bounds, not distributional. The manuscript's comparison (Λ(p) at p=2/(1−γ) gives only M^{2−p} tail decay) is consistent with BIK1's statement.
- D: **the "predictor with a short description, union bound over descriptions, applied to a random sample" mechanism appears in BIK1 and BIK3**. D is therefore partially anticipated at the level of the counting device. What remains distinct, as far as found:
  - the predicted object (an unbiased estimate of exp(itX) from a retained random fraction);
  - the conclusion (low correlation with sampled rows, which then forces the normal characteristic-function ODE).

### Bazarova–Berkes–Raseta, Studia Sci. Math. Hungar. 55 (2018) 141–152 (FULL, author PDF)

- **Theorem 1.** Take disjoint blocks of size d and n_k uniform on I_k. Almost surely N^{−1/2}Σ(sin 2πn_kx − λ_k(x)) ⇒ N(0,g) on (0,1), with g(x) = ½(1 − sin²(dπx)/(d² sin²(πx))).
- The introduction credits Salem–Zygmund (Bernoulli-selected frequencies give the CLT), Berkes [1] (one-per-block, |I_k|→∞, gives the CLT), Bobkov–Götze [2] (contiguous blocks of size d give a mixed normal limit) and Fukuyama (bounded gaps with σ²<½).
- Relation: fixed coefficients, no uniformity over sublists or coefficients, on (0,1) rather than Z/n. Not C or D.
- The README and manuscript statements about BBR are accurate, but the 2007 Bobkov–Götze source BBR builds on is missing (credit change 1).

### Brown–Spencer, Colloq. Math. 23 (1971) 165–171 (FULL pp. 166–168, read as images)

- Main theorem: n²/2 − n^{3/2}/2 + o(n^{3/2}) ≤ f(n) ≤ n²/2 − n^{3/2}/√(2π) + o(n^{3/2}).
- Part I: random column shifts, then optimal row shifts, give E Σ|row sums| = √(2/π) n^{3/2}(1+o(1)).
- Part II: a Hadamard matrix has l(H) ≥ n²/2 − n^{3/2}/2. Elsewhere a counting bound g(s,t) ≥ st/2 − K s^{1/2} t holds for s ≤ t.
- Relation: square boards. The random-signing value √(2/π) is a lower bound for every matrix; the Hadamard value is the Cauchy–Schwarz upper bound. Nothing on all signings of random row subsets. Not B.
- The README's description ("n√k times the mean absolute value … is the best total after column switches") is a correct restatement of the line-shift identity used in Part I.

### Pellegrino–Raposo, arXiv 2111.00445 (FULL §5)

- Theorem 5.1: R_15 ≥ 83, R_17 ≥ 107, R_18 ≥ 122, R_19 ≥ 139.
- Theorem 5.2: 1/√2 ≤ G_n/n^{3/2} ≤ 75√17/289.
- Both use deterministic Hadamard submatrices as near-square boards. Not B.

### Núñez-Alarcón–Pellegrino–Raposo–Serrano-Rodríguez, arXiv 2611.41426 (Nov 2026; FULL §1)

- Theorem A determines the least Bennett constants C(p,q) as a supremum over sizes, attained at five matrices of size ≤5.
- C(∞,∞) = 3√3/5.
- The normalised minima are "asymptotically bounded above by one" via Hadamard submatrices.
- Relation: worst-case (min over matrices) constants. Nothing on √(2/π) for thin random row subsets. Not B.
- It is relevant context for B's rectangular reading (see referee note below).

### Jung, Zenodo 10.5281/zenodo.24979055 and companions (Dec 2026; §1 FULL, others ABS)

- Square GB boards at orders 13–22, and G_n ≤ (433/57)^{3/2} n^{3/2}, from Hadamard submatrix bounds.
- Companion 24983237 raises the Brown–Spencer lower constant to 0.8036 for every square matrix, using "a normal approximation that is uniform in the matrix" (abstract).
- Relation: worst-case square boards. Not B. The uniform normal approximation there concerns random row switches on arbitrary matrices, not row subsets of orthogonal arrays.

### Other screened sources

- **Aistleitner–Berkes–Tichy survey, arXiv 2301.05561** (FULL §7): survey of random and bounded-gap CLTs and mixtures. It cites Bobkov–Götze 2007 for (28), the variance-mixture limit with random one-per-block frequencies. Nothing uniform over coefficients.
- **Berkes–Stefanescu–Tichy, arXiv 2606.07055** (ABS + grep): a uniform version of Aldous's subsequence principle for nonlinear functionals of *extracted lacunary subsequences*. Not random samples of prescribed size, and no threshold.
- **Freedman, 2007 class note** (FULL pp. 1–2): examples showing that orthogonality does not imply normality, including one built from products U_jU_k. Context only.
- **aiXiv 2610.03021 / Zenodo 23593510**: average over spherical directions. Not A.

## Sources whose full text was read vs abstract only

**Full text (relevant sections):**
- Bobkov 2004
- Bobkov–Götze 2007
- BCG 1709.06848, 1906.09063, 2308.02693, 2011.09237 (grep)
- Banica 1403.2108
- GMPT 0801.3556
- BIK 2609.12566, 2609.22568, 2610.39025
- ABT 2301.05561
- Berkes–Stefanescu–Tichy 2606.07055 (grep)
- BBR 2018
- Brown–Spencer 1971
- Pellegrino–Raposo 2111.00445
- NAPRS 2611.41426
- Jung zenodo.24979055
- Freedman note
- Episkoposian 2611.09010 (grep)

**Abstract or record only:**
- Bobkov–Götze 2004 (plus BG 2007's description)
- Banica 1306.6003 and 1310.1810
- Jung's three companion records
- Kalai–Schulman 1804.04828
- Chatterjee–Ledoux 0808.2521
- aiXiv 2610.03021
- Gur–Tamuz 1204.0944
- Hexagon 2612.02730, 2612.02125
- arXiv 2612.05438, 2612.24099, 2611.25662, 2611.26253
- 2112.05815, 2010.07251

## Not openly accessible or not obtained

- Bobkov–Götze, TPA 2004 (SIAM; the Bielefeld repository returned a bot wall).
- BCG book (Springer 2023; TOC only).
- Gaposhkin 1966 (Russian Math. Surveys) and Morgenthaler 1955 (Trans. AMS): not fetched. The manuscript's citation "[Ga, §1.5] whole arrays of weights on a suitably extracted subsystem" is unverified here.
- Bourgain 1989 (taken from BIK1's restatement).
- Talagrand 1998.
- Berkes 1979 (taken from BG 2007 and BBR).
- Levizov 1984, "Central limit theorem for the Walsh system", Mat. Zametki 36 (title found by web search; not read).
- Fishburn–Sloane 1989 (title only).
- Raab–Steger and Gonnet (maximum load; not fetched).
- arXiv 1306.6003 PDF (404, withdrawn).

## Credit changes for the README and paper

1. **Add Bobkov–Götze (2007)** to README "Earlier work" and to manuscript §1.5 ("Mixed Gaussian limits…"): S. G. Bobkov and F. Götze, "Concentration inequalities and limit theorems for randomized sums", PTRF 137 (2007) 49–81, doi:10.1007/s00440-006-0500-9.
   - Theorems 1.1–1.2: random one-per-block frequencies give almost sure (mixed) normal limits, and the arcsine mixture for blocks of two.
   - It precedes BBR. BBR itself presents its Theorem 1 as extending this result.
   - Suggested wording: "Berkes, and Bobkov and Götze, showed that choosing one random frequency from each block gives, almost surely, a normal or variance-mixture normal limit; Bazarova, Berkes and Raseta computed the mixing variance for blocks of fixed length with arbitrary gaps."
2. **Correct the description of Bobkov–Götze (2004).**
   - README "What is new" and "Earlier work", and manuscript §1.5, say it gives "conditions under which an orthogonal sequence has (contains) a subsequence with nearly normal sums".
   - According to BG 2007 (p. 51), BG 2004 proves an almost sure CLT for a **Bernoulli-random** selection (each index kept with probability p_n→0 in a stable way). The existence of a slowly growing fixed subsequence is a consequence.
   - Suggested wording: "Bobkov and Götze proved that, under conditions on the system, the normalized sums along a randomly thinned subsequence are almost surely asymptotically normal, and deduced slowly growing subsequences with this property."
   - Caveat: BG 2004 was not read directly. Verify against the paper before changing the theorem reference [BG, Theorem 1.1].
3. **Credit the description-counting device (D) to Burstein–Iosevich–Krause.**
   - The README "reusable device" bullet presents "an estimate with a short description … a union bound over descriptions" without precedent.
   - BIK1 (abstract and §2.4) and BIK3 (§1.2) use predictions recorded by short histories and a union bound over histories for random subsystems.
   - Suggested addition: "The union bound over short descriptions is related to the update-history counting of Burstein, Iosevich and Krause [BIK1, BIK3] for Λ(p) and L¹–L² selection; here the described object is an estimate of a characteristic function."
   - The README "not new" paragraph is the natural place. Maurey-type empirical approximation is a classical relative (memory, not checked in a source; optional).
4. **Second-order correlation condition: attribute it to BCG2 only.**
   - README "Earlier work" says BCG "bounded the average error … under a second-order correlation condition" and cites both 2017 and 2019.
   - The condition is in BCG2 (arXiv 1906.09063, (1.3) and Theorem 1.1, which also assumes a symmetric distribution). BCG1 (1709.06848) uses moment functionals M_3, σ_3 or M_2, σ_2.
   - Suggested wording: "…over directions on the sphere [BCG 2017, 2019]; the second of these works under a second-order correlation condition whose covariance block …".
   - The manuscript §1.5 ("[BCG2, (1.3)]") is already correct.
5. **Optional, for the "What is new" contrast sentence.**
   - "None of these results controls the worst weighting chosen after the sample is seen" is true of the results it lists.
   - Gaposhkin-type subsequence theorems (cited in Earlier work and manuscript §1.5) and the uniform subsequence principle (Berkes–Stefanescu–Tichy, arXiv 2606.07055) do give all-weights or uniform statements, on extracted (not uniformly random, not prescribed-size) subsystems.
   - Adding the clause "…on a uniform random sample of prescribed size" makes the novelty boundary exact. The manuscript already says this; the README bullet does not.
6. **Optional wording, Earlier work.** "compared L¹ and L² norms on large random spans": GMPT Theorem 3 and BIK3 are existence theorems proved by random selection. BIK3 says explicitly that it gives no estimate for a uniform set of prescribed size. "on large selected spans" would be exact.

No misstatement was found in the README's descriptions of:
- Bobkov 2004
- Banica 1403.2108
- GMPT appendix
- BBR 2018
- Brown–Spencer
- Bourgain/BIK1 selection size n^{2/p}

## Referee-risk notes (inference, not sourced)

- **B, rectangular reading.** For i.i.d. random sign matrices with k=o(n), one fixed row signing gives Σ_j|Σ_i ε_i a_ij| with mean n√(2k/π)(1+o(1)) and fluctuations O(√n·√k·t). A union bound over 2^k signings then gives the same √(2/π) two-sided limit uniformly over signings.
  - This is my derivation and was not found stated. A referee may raise it.
  - B's content is the derandomised version: rows of a fixed orthogonal array, randomness only in the choice of rows, with k=o(N) and failure at positive density for Walsh 4^m.
  - It would help to say this in one sentence.
- **A, sign rows with nonzero mean.** Bobkov 2004 needs E X_j=0. The paper's A allows arbitrary row means. The README already says Bobkov works "under conditions on the system".
