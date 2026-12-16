# Priority search: sharp energy gap (Claims G, M, U, T)

Date 2026-12-16. Read only the Stage-1 statement packet (not the proofs).
Evidence levels: FULL = full text read; ABS = arXiv/publisher abstract read;
SNIP = search-engine snippet or summary only; MEM = my recollection, unverified.
No full text of any paper was read. Several fetches returned 403 or compressed PDFs.
Every "NOT FOUND" below means "not found by about 15 web and arXiv queries", not "does not exist".
The arXiv API full-text search was flaky, so the search was mostly web search.

## Verdicts

| # | Item | Verdict |
|---|------|---------|
| 1 | Sharp energy gap Theta(gamma) for signs vs random S of size n^{1-gamma} | NOT FOUND (no direct hit) |
| 2 | Gaussian-mixture limits, uniform over subsets of a random frequency set, adversarial coefficients, finite cyclic groups | PARTIAL (non-uniform mixture limits exist; the uniform statement was not found) |
| 3 | Stein / characteristic-function identity via random subsample plus union bound, for trig sums | NOT FOUND |
| 4 | Barthe / Forster / BL with heat flow for L^4 of trig polynomials with rank(J) >= gamma|J| on random frequency sets | NOT FOUND (ingredients exist; the combination was not found) |
| 5 | Lambda(p) random sets with sign/Boolean functions; uncertainty principle for Boolean functions on Z_n with random spectrum | NOT FOUND (closest: Bourgain/Talagrand selection; Burstein-Iosevich-Krause; Gur-Tamuz) |

## Item 1: sharp gap / signs not nearly spectrally supported on a random set

No source found. Searches combined: Boolean or sign function, Fourier support or concentration,
random set, Lambda(p), Sidon, Z_N. The nearest hits are not the same statement:

- Gur and Tamuz, "Testing Booleanity and the Uncertainty Principle", arXiv:1204.0944. ABS.
  A function on {-1,1}^n with a k-term Fourier expansion is Boolean or differs from +-1 on a
  fraction >= 2/(k+2)^2 of the cube. This is a hypercube result about exact sparsity, not about
  energy outside a random set in Z_n. It is the nearest "sparse spectrum vs Boolean" source.
- Iosevich, Li, Yu, "Spectral synthesis, Fourier extension, and arithmetic in Z_N^d", arXiv:2609.25404. ABS.
  Uses the Fourier ratio ||f^||_1/||f^||_2 and random supports, and invokes the Burstein-Iosevich-Krause
  Lambda(p) selection estimates. It concerns Fourier-l^p bounds, not sign functions.
- The Fourier-ratio line in Z_N (arXiv:2511.19560 "The Fourier Ratio and complexity of signals") is
  SNIP only.
- The classical Z_N uncertainty principle (|supp f| |supp f^| >= N) and its Tao-type sharpening for
  prime N are standard. They are exact-support statements, not energy outside a random set.
- Compressed-sensing results (Candes-Romberg-Tao; Rudelson-Vershynin restricted isometry for random
  Fourier rows; MEM) address random FREQUENCY sets of size about s log^c n and recovery of s-sparse
  vectors. Different question. A referee will probably raise it as context.
- The sparse-spectrum, large-energy-gap conclusion looks like it needs ||f||_infty = 1, so every
  Lambda(p) argument sees f only through ||f||_p = 1 for all p. I found no source that exploits
  this against random S. Absence of evidence only.

Cannot rule out: Fourier-analytic "sign function / Boolean function with spectrum in a Sidon or
Lambda(p) set" folklore, for instance Rudin-type or Bourgain-type remarks on {+-1} functions
(Rudin 1960 "Trigonometric series with gaps", MEM). Needs a human check.

## Item 2: Gaussian-mixture limit theorems for trigonometric sums

What each source proves, as far as I could establish:

- Kac (1946); Salem-Zygmund (1947); Erdos-Gal. Lacunary n_{k+1}/n_k >= q > 1 gives a Gaussian CLT for
  fixed unit coefficients (survey: Aistleitner-Berkes-Tichy, arXiv:2301.05561, ABS/SNIP). Not a mixture.
- Erdos-Fortet example n_k = 2^k - 1. The CLT fails for a trigonometric polynomial with a non-Gaussian
  (mixture) limit. This is in the survey as a failure of the CLT (SNIP). That the limit is a variance
  mixture is MEM, not verified.
- Aistleitner-Berkes, "On the central limit theorem for f(n_k x)", Probab. Theory Related Fields
  146 (2010). Metadata verified via citations only (SNIP; abstract not retrieved). Necessary and
  sufficient Diophantine condition for the CLT: counts of solutions of a n_k + b n_l = c are o(N).
  Fixed deterministic (n_k), unit weights, x uniform on [0,1]. It concerns when the limit is Gaussian,
  not what the limit is when it is not. A 2025 paper, Fruehwirth and Hauke-Treuer, "On a Problem of
  Kac concerning Anisotropic Lacunary Sums", arXiv:2501.12763 (ABS), extends the CLT to weight schemes
  c_{k,N} under Diophantine conditions. Still a Gaussian conclusion.
- Bobkov-Gotze: sequences with bounded gaps 1 <= n_{k+1} - n_k <= L whose normalized sums have a
  limit that is a variance mixture of centered Gaussians. Known only through the Bazarova-Berkes-Raseta
  introduction (SNIP). This is a deterministic constructed sequence. Exact reference not retrieved.
- Fukuyama, bounded-gap trigonometric series and the Erdos-Fortet sequence (Fukuyama-Miyamoto,
  Studia Sci. Math. Hungar. 49 (2012) 52-78; SNIP). LIL and discrepancy results. I did not confirm any
  mixture theorem there.
- Bazarova-Berkes-Raseta, "On trigonometric sums with random frequencies", Studia Sci. Math. Hungar.
  55 (2018) 141-152 (SNIP; full text blocked at core.ac.uk 403). Frequencies n_k drawn uniformly from
  blocks (or from intervals), normalized sum of sin(2 pi n_k x). Almost surely in the random frequencies,
  the limit in x is a mixed Gaussian N(0, g). This is the closest source in KIND (random frequencies and
  a mixed-Gaussian limit). It differs from Claim M as follows, subject to full-text confirmation.
  - Coefficients are the plain unit sum, not adversarial.
  - The mixing variable g is a function of x only, because blocks are fixed deterministic.
  - The setting is the real line / [0,1], not Z_n.
  - There is no uniformity over subsets T of a random R, and no joint limit (A, X) with a
    conditioning sum A.
- Berkes survey of the uniform theory of lacunary series, which lists random gaps (core.ac.uk/download/84456912.pdf; SNIP).
  Not read.
- Aistleitner-Berkes-Tichy survey, "Lacunary sequences in analysis, probability and number theory",
  arXiv:2301.05561 (ABS). It is the place to check for any mixture result I missed. Only its abstract
  was read. It treats a subsequence-extraction CLT in the spirit of Nikishin.
- Conze-Le Borgne; Bobkov-Gotze (their own papers on f(n_k x) or moments); Berkes "On the CLT for
  lacunary series" (PTRF 2010, "lacunary" with random gaps): not retrieved. NOT checked.

Verdict for Claim M: nothing found that gives a mixed-normal limit uniform over (a) all sub-collections T of
a random frequency set, (b) all coefficient vectors with a K/sqrt(s) sup-norm bound, (c) joint with an
auxiliary short sum A, in finite cyclic groups Z_n. The qualitative mixture phenomenon (Erdos-Fortet,
Bobkov-Gotze, random-frequency mixed Gaussian) is known; the uniform, adversarial-coefficient, finite-group
form would be the new part. This remains a snippet-level judgment. A human should read BBR 2018 and the
ABT survey.

## Item 3: Stein / exchangeable-pair proof of mixture CLT for trig sums

NOT FOUND. Searched Stein, exchangeable pairs, Chatterjee, lacunary and trigonometric sums, random
subsample. Hits were generic Stein-method surveys (arXiv:1404.1392) and Stein's method plus Malliavin (arXiv:1404.4784);
neither is about trigonometric sums with arithmetic dependence. "Predict the characteristic function from a
random subsample of clusters with a union bound over descriptions" has no match found. Other general routes to
a mixed limit (martingale CLT with stable convergence, method of moments) are standard and likely what the
literature uses.

## Item 4: Barthe / Forster / Brascamp-Lieb / heat flow for torus L^4

Exact citations (verified at ABS/SNIP level):

- Barthe, F., "On a reverse form of the Brascamp-Lieb inequality", Invent. Math. 134 (1998) 335-361,
  doi:10.1007/s002220050267, arXiv:math/9705210. Optimal transport proof of reverse BL; also reproves BL.
  Forward BL "geometric" (Barthe) position: SNIP.
- Forster, J., "A linear lower bound on the unbounded error probabilistic communication complexity",
  J. Comput. System Sci. 65(4) (2002) 612-625, doi:10.1016/S0022-0000(02)00019-3. Radial isotropic
  position, used for sign-rank of Hadamard matrices. Statement not read. For the radial-isotropic theory
  see Hardt-Moitra / "On Radial Isotropic Position: Theory and Algorithms", arXiv:2005.04918 (SNIP).
  Note: Forster's concern is sign-rank of a +-1 matrix, thematically near "signs and spectra".
- Carlen-Lieb-Loss, "A sharp analog of Young's inequality on S^N and related entropy inequalities",
  J. Geom. Anal. 14 (2004), arXiv:math/0408030 (SNIP): heat-flow monotonicity proof.
- Bennett-Carbery-Christ-Tao, "Finite bounds for Holder-Brascamp-Lieb multilinear inequalities",
  Math. Res. Lett. 17 (2010), arXiv:math/0505691 (ABS). Rank criterion for finiteness.
  Companion: "The Brascamp-Lieb inequalities: finiteness, structure and extremals", GAFA 17 (2008),
  arXiv:math/0505065 (SNIP): heat-flow monotonicity.
- Torus case: the BL constant on T^d is 1 or infinity, finite iff a rank inequality holds (SNIP, from
  Bennett-Jeong, "Fourier duality in the Brascamp-Lieb inequality", arXiv:2011.13762, ABS; they treat
  finitely generated discrete abelian groups and their Pontryagin duals).
  Also Bennett-Cowling, "Brascamp-Lieb inequalities on locally compact abelian groups", arXiv:2412.11514
  (ABS). These are the closest to a "rank condition on frequency sets in Z^r gives L^p bounds on T^r"
  statement. They are about the BL constant, with no application to random frequency sets or Lambda(p).

No source found that (a) applies Barthe/Forster position or BL plus heat flow to fourth moments of
trigonometric polynomials with rank(J) >= gamma|J|, or (b) derives such a rank condition from random
sampling. Nothing like "E Y^4 <= 12 L ||Y||_2^4" for lists of random-set frequencies was found.
The ingredients are classical; the application is not found. Fourth-moment bounds via additive energy
and Rudin-style combinatorics (Sidon, Lambda(4)) are the standard alternative and give the same type of
statement. A human should compare Claim T with Rudin's Lambda(4) / additive energy bounds, since E Y^4
of a trig polynomial is the additive energy form.

## Item 5: Bourgain Lambda(p), random sets, sign / Boolean functions

- Bourgain, "Bounded orthogonal systems and the Lambda(p)-set problem", Acta Math. 162 (1989) 227-246.
  (Full text not read; reference from the 2025 exposition.) Random selection of N^{2/p} elements from a
  bounded orthogonal system is Lambda(p) with high probability, uniformly in coefficients.
- Talagrand, "Sections of smooth convex bodies via majorizing measures", Acta Math. 175 (1995) 273-300.
  Alternative proof via chaining (SNIP; reference details MEM).
- Jung-Langowski-Ortiz-Vu, "Expository article ... Lambda(p)-set problem", Expo. Math. 43(5) (2025),
  arXiv:2504.18533 (ABS).
- Burstein-Iosevich-Krause, "Bourgain's Lambda(p) selection theorem: a greedy proof with polynomial failure
  bounds", arXiv:2609.12566 (ABS). Selection of ceil(N^{2/p}) from N orthogonal functions bounded by one,
  Lambda(p) inequality for all coefficient vectors, failure probability N^{-A}. Contains the same style of
  statement as Claim U (uniform over all coefficients, w.h.p. in the random set). The sharpest relevant
  precedent for the "w.h.p. in the random set, then for ALL coefficient vectors" quantifier structure.
  Claim U is stronger in kind (it controls Y^2 1{|Y| > 4/t}, an Lambda(p)-like tail energy with
  specific log-free constant), but a human should check whether Lambda(p) at p slightly above 2 gives
  Claim U in some range of density. Note: |S| = n^{1-gamma} = n^{2/p} gives p = 2/(1-gamma), so S is Lambda(p) for that p by Bourgain/BIK (on the n-dimensional
  orthogonal system of characters, which are bounded by one). This is a different regime from the packet's L = ceil(2/gamma);
  a human should check whether the Lambda(p) bound at this p already yields part of Claim U/T.
- Li-Queffelec-Rodriguez-Piazza, "On some random thin sets of integers", arXiv:0904.2507 (ABS): random
  thin sets with Lambda(q) and Rider/Rosenthal properties. Context only.
- Boolean-function uncertainty: Gur-Tamuz, arXiv:1204.0944 (hypercube, exact sparsity). Anything on
  Z_n with a random spectrum: NOT FOUND.

## Sources needing full-text reading by a human (priority order)

1. Bazarova-Berkes-Raseta 2018 (random frequencies, mixed Gaussian). Compare hypotheses with Claim M.
2. Aistleitner-Berkes-Tichy survey arXiv:2301.05561, especially the sections on Erdos-Fortet, Bobkov-Gotze
   and any mixed-limit theorem.
3. Aistleitner-Berkes PTRF 2010 (statement of Diophantine criterion; any remark on the non-Gaussian limit).
4. Bobkov-Gotze (mixture limit with bounded gaps); exact paper not identified by me.
5. Burstein-Iosevich-Krause arXiv:2609.12566 and Bourgain 1989: does Lambda(p) with
   p = 2/(1-gamma) already give a quantitative form of Claim U or the L^4 bound in Claim T?
6. Bennett-Carbery-Christ-Tao arXiv:math/0505691 / math/0505065 and Bennett-Jeong arXiv:2011.13762: confirm the
   rank condition on tori matches Claim T's use, and whether a random-frequency application exists.
7. Gur-Tamuz arXiv:1204.0944 and the Fourier-ratio papers (Iosevich et al.) for any Z_n sign-function
   statement.
8. Rudin 1960 "Trigonometric series with gaps" (J. Math. Mech.) and Katznelson / Kahane on sign
   functions with Sidon or Lambda(p) spectrum (MEM only; not located).

## Caveats

- Search tool is US-only, snippet-based, and sometimes summarizes with errors; every "closest source"
  claim above that is labeled SNIP should be rechecked.
- I did not search Chinese/Russian-language or older (pre-1990) literature beyond naming Kac, Salem-Zygmund,
  Erdos-Gal, Gaposhkin (named in a SNIP summary as linking CLT to Diophantine counts), and Rudin.
