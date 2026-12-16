# Priority search: weighted switching threshold (Claim A sufficiency, Claim B Walsh necessity)

Date 2026-12-16. Read only packet-stage1.md. Evidence levels: ABS = abstract/search-engine summary of the
paper's content read; SNIP = search snippet only; MEM = recollection, unverified; FULL = full text read.
No full text was read (one PDF fetch, Freedman's note, returned compressed binary). About 12 web queries and
4 arXiv API queries (API returned almost nothing useful). "NOT FOUND" means not found by these queries only.
Prior searches in the program (not redone): ../audit-switching-2026-12-16/priority-search.md,
../audit-sharp-gap-2026-12-16/priority-search.md.

## Verdicts

| # | Item | Verdict |
|---|------|---------|
| 1 | Uniform CLT / Berry-Esseen for spread combinations of random subsets of orthonormal/Walsh systems | PARTIAL (typical-direction and random-selection versions exist; the adversarial-uniform statement with explicit threshold D was not found) |
| 2 | Thresholds k^2/N and log N/log log N from pair structure / additive energy of random subsets of F_2^m | NOT FOUND as a Gaussianity threshold (ingredients are standard: additive energy, Lambda(4), balls-in-bins max load) |
| 3 | Fourth-moment / invariance-principle (MOO, Nualart-Peccati) analogues | NOT FOUND as sufficiency; MOO is structurally the wrong setting (see below) |
| 4 | Adversarial subsets of random frequency sets and Gaussian behaviour | NOT FOUND |

Overall: no source found that anticipates Claims A and B. Nearest neighbours are (a) Sudakov / Bobkov-Chistyakov-Goetze
typical weighted sums (random coefficients, not adversarial) and (b) Berkes-school lacunary CLTs (fixed or random
index sets, fixed coefficients, trigonometric mostly). Neither gives uniformity over adversarial spread coefficients
with a sharp threshold.

## Item 1: uniform CLTs for spread combinations

Closest sources:

- Sudakov typical distributions; Diaconis-Freedman; Bobkov, Chistyakov, Goetze, "Berry-Esseen bounds for typical
  weighted sums", EJP 2018, arXiv:1709.06848. ABS/SNIP. For orthonormal-type (second-order correlation) vectors
  X_1..X_n, most unit coefficient vectors theta (w.r.t. the sphere measure) give sum theta_i X_i close to N(0,1),
  with Kolmogorov rates ~1/sqrt n or (log n)/n under extra conditions (companion: AOP 2020, arXiv:1906.09063).
  The Walsh system on {-1,1}^d is named among examples (SNIP from index entries; unverified which theorem).
  Versus candidate: they prove "most theta", not "all theta with max|a_i| <= 1/sqrt s"; the system is the whole
  basis (n = N), not a random k-subset; no threshold for failure. Different quantifier. Candidate's Claim A is a
  worst-case-over-theta statement, which the typical-weights theory cannot give.
- D. Freedman, "A central limit theorem for orthogonal ..." (file cltortho.pdf, Berkeley), SNIP: reported as showing
  orthogonality alone does not give asymptotic normality (example with chi-square limit along a subsequence). I could
  not read it (compressed PDF). Consistent with the candidate: Walsh pair structure is such a non-Gaussian mechanism.
  Needs full-text reading to see whether it is a Walsh-type example.
- Lacunary theory: Salem-Zygmund/Kac; Erdos-Fortet; Aistleitner-Berkes 2010 (necessary and sufficient Diophantine
  count condition for CLT of f(n_k x)); survey Aistleitner-Berkes-Tichy arXiv:2301.05561. ABS/SNIP. Berkes (1979, SNIP):
  for random +-1 selection of indices, cos(2 pi n_k x) satisfies the CLT; Bazarova-Berkes-Raseta (SNIP) random
  frequencies with mixed-Gaussian limits (already covered in the sharp-gap search). These concern x uniform on the
  circle, fixed coefficients (1 or fixed weights), and a.s./in-probability statements for a random index set. Closest
  analogue in spirit: "random index set => CLT". None addresses weights chosen after seeing the index set, nor a
  threshold in the sample size. Berkes lists Walsh as a system with comparable lacunary theory (SNIP) but I found no
  Walsh random-subset CLT statement.
- Hadamard sketching / SRHT (Tropp arXiv:1011.1595; arXiv:1706.03665 sketching CLT; arXiv:1202.5500
  Kane-Meka-Nelson style JL normal approximation for samples without replacement; arXiv:2203.01599 "Uniform
  Approximations for Randomized Hadamard Transforms"). SNIP. These use random sign diagonals D (an extra independent
  randomization), which destroys the Walsh pair obstruction. The candidate has no random signs and says the result
  holds for every orthogonal sign matrix. Different hypotheses; likely the first objections a referee raises, so cite
  them as context. 1202.5500 (normal approximation for sums of a without-replacement sample of independent variables)
  is the closest technical neighbour for the sampling step; it needs independence of the underlying variables.
- Bobkov-Nazarov (LNM 1807/Progr. Prob. 2003, SNIP): large deviations / Khinchine inequalities for typical linear
  functionals; not a CLT for spread coefficients on the cube as far as I could see.

## Item 2: k^2/N and log N/log log N thresholds

- Additive energy / Sidon sets in F_2^m (arXiv:2501.11184, 2411.12911, 2203.13174): standard definitions and large
  Sidon subsets by random deletion. SNIP. The threshold k ~ sqrt N is the birthday threshold for coincidences
  u_i + u_j = u_k + u_l with a fixed difference; log N / log log N is classical max load. These explain heuristically
  why D has the claimed shape but I found no paper that connects them to Gaussianity of sums of characters over the
  sample. Not anticipated, as far as found.
- Bourgain Lambda(p) selection (Acta Math 162, 1989); Mockenhaupt-Schlag random majorant (arXiv:math/0207226);
  greedy-proof note arXiv:2609.12566. SNIP. These give norm equivalence (K_p bounded) for random subsets of size
  N^{2/p}; at p = 4 that is size sqrt N, matching the k ~ sqrt N regime. They control L^p norms of all coefficient
  vectors (a_i) with the same random set, which is a uniform-over-coefficients result, but only an upper moment
  bound, not distributional closeness to a Gaussian, and not the sharp threshold. Nearest in structure to the
  sufficiency at k up to about sqrt N; a referee may ask how Claim A relates to Lambda(4) for random sets
  (Lambda(4) gives sup over a of ||sum a_i h_i||_4 / ||a||_2 <= C, not 3).
- Burstein-Iosevich-Krause arXiv:2609.22568 (already used in the program; SNIP in this session): Lambda(p)-type
  estimates for random sets in Z_N; not re-read here.

## Item 3: fourth-moment and invariance principles

- MOO (arXiv:math/0503503): Lindeberg replacement for low-influence multilinear polynomials in INDEPENDENT coordinates.
  ABS/SNIP. In the candidate the randomness is the column index x (uniform on {+-1}^m for Walsh), each row h_u(x) is a
  monomial chi_u(x) of degree |u|, so sum a_u chi_u(x) is a high-degree polynomial in independent bits with total
  influence concentrated by Hamming weight, and low coefficient max|a_u| does not imply low influence of coordinates.
  A degree-1 CLT does not apply. For general orthogonal sign matrices (Paley etc.) there is no independent-coordinate
  structure at all. So MOO does not anticipate Claim A (my analysis, label: inference). The Walsh failure is exactly a
  high-degree phenomenon (products of rows are rows), which low-influence invariance can not exclude.
- Fourth moment for Rademacher chaos: Doebler-Krokowski (arXiv:1706.00751), Zheng, Nourdin-Peccati-Reinert
  (arXiv:0810.2890), SNIP. Doebler-Krokowski show there is no exact fourth moment theorem for Rademacher chaos of
  order >= 2 and max influence matters. A single character chi_u is itself a chaos of order |u|, so a sum of k random
  characters is not within a fixed chaos. Relevant only as a warning that moment-4 control is not sufficient in
  general; the candidate's proof method (whatever it is) is not touched by these.
- No source found treating "sum over random subset of Walsh characters with arbitrary spread weights" via
  fourth-moment methods.

## Item 4: adversarial selection from random frequency sets

- Random subset sums in finite abelian groups arXiv:2610.40712 (SNIP): distribution of the SUM of a random k-subset
  of group elements; different object (subset sums of elements, not sums of characters over a sample).
- Compressed sensing / RIP for random Fourier or Walsh rows (Candes-Tao, Rudelson-Vershynin, Bourgain, Haviv-Regev;
  MEM): uniform over s-sparse x for random row sets, for isometry of the matrix, not Gaussianity of the column law.
- Kashin-Tzafriri / Talagrand selection of characters (MEM). Not about Gaussianity.
- No source found on adversarially chosen weights over a random sample and Gaussian behaviour. NOT FOUND.

## Sources needing full-text reading before a "novel" claim is made

1. Bobkov-Chistyakov-Goetze, EJP 2018 (arXiv:1709.06848) and AOP 2020 (arXiv:1906.09063): check whether any theorem
   is uniform over a large set of theta (e.g. max|theta_i| small) for Walsh. Highest risk of partial overlap.
2. Freedman, cltortho.pdf (stat.berkeley.edu/~census/cltortho.pdf): need an OCR/plain-text copy.
3. Aistleitner-Berkes-Tichy survey arXiv:2301.05561 Section 4 and Berkes 1979 on random index selection: find the
   Walsh statements, and whether a quantitative random-subset CLT with explicit threshold exists.
4. Bourgain 1989 Lambda(p) paper: confirm that random sets give only L^p, no CLT.
5. arXiv:1202.5500 (normal approximation for without-replacement sample sums): technical overlap with the sampling step.
6. Bazarova-Berkes-Raseta (core.ac.uk/download/84456913.pdf): confirm scope.
7. arXiv:2203.01599 (uniform approximations for randomized Hadamard transforms): confirm that it requires random signs.

Caveat: web search here is weak at theorem-level matching, and the arXiv API returned nothing for four queries.
Verdicts are "not found", not "absent". A cautious positioning: cite BCG typical-weights and Freedman as context for the
quantifier difference, Berkes random-selection CLT and Lambda(4)/Bourgain selection as nearest random-set results.
