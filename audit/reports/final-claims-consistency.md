# Final claims-consistency audit (read-only), 2026-12-16

Surfaces: paper/main.tex (title, abstract, Sec. 1, Sec. 11, Role of AI), README.md, CITATION.cff, ADMISSION.md (head, P1 row).

## Task A: cross-surface consistency

Verdict by item: title, principal results, hypotheses, numbers, credits, "no rate", old title, process vocabulary, cross-references all agree. Findings below are minor.

1. none. Title identical in main.tex (title, pdftitle, header), README, CITATION.cff, ADMISSION.md. Old title "When are weighted sums..." appears only under audit/.
2. none. Theorems 1-3 are stated consistently (k->infinity, k=o(N), uniform sample, weights after sampling, arbitrary orthogonal array, converse along Walsh orders 2^m, s<=CD, positive-density Walsh 4^m example, F_3^m contrast zero for gamma<1/2 and 1/2 for gamma>1/2 matching Sec. "Why the group matters").
3. none. Numbers agree: 10^{-23}gamma and 32gamma (eq. gap, README, proof end); D/128 (intro and Sec. 6); sqrt(2/pi); k~sqrt N gives D~H/log H, so threshold sqrt(log log N/log N); ceil(log N/log log N) rows. "No rate": README and paper (after Thm 1; Open questions) agree.
4. documentation. README "What is new", Theorem 2 bullet: "Under the same conditions on k, ... For Walsh matrices of order 4^m at sampling density lambda>0 ...". The density example has k/N->lambda, which violates k=o(N); the paper says "Outside the sparse regime". Fix: "Outside the sparse regime, for Walsh matrices ..."
5. documentation. README "What is new": "Morgenthaler had proved this for normalized partial sums of one coefficient sequence". The paper and README "Earlier work" say one subsequence serves every such coefficient sequence. Fix: "for normalized partial sums, with one subsequence serving every coefficient sequence".
6. documentation. Role of AI says AI assisted "numerical checks"; README says "no computational component". Not contradictory, but reconcile ("exploratory numerical checks; no theorem depends on one").
7. documentation. The bounded-independence remark (DGJSV) is credited in the paper and README "not new" list but is absent from the ADMISSION P1 row and (grep) from audit/P1-SEARCH-LOG.md and CORRECTIONS.md. Gaposhkin (1971) and Oashi (1994) appear in ADMISSION but not in the paper credits (acceptable, but note). Fix: add one sentence to P1 saying the DGJSV comparison was checked against the cited theorem text.
8. documentation. Abstract and README intro speak of distribution functions; the README "What is new" Theorem 1 bullet states only W2 and does not point to the W2/Kolmogorov equivalence (paper paragraph after Thm 1). Optional one-clause fix.
9. none. No "agent", "lane", "external pass" in reader-facing prose; "process-separated AI reviews" is used consistently. No undefined-reference or multiply-defined warnings in build/main.log. Section numbers cited in README (2-10) match main.tex. Novelty: "new" appears only for the Walsh pair-count proof/failure for s<=CD, matching README. No overstatement found.

## Task B: the "very sparse samples" remark

- Sequential reveal bound. none. For a set of j<=d positions, the last revealed label is uniform on at least N-k+1 unused labels (zero label included), so P<=1/(N-k). Number of sets <= k^d for k>=2. Union bound k^d/(N-k)=1-o(1) for k=N^{o(1)}, fixed d.
- No short zero-sum set implies d-wise independence. none. Every product over a nonempty subset of at most d sampled rows is a nontrivial character, so has mean zero; all Fourier coefficients of order <=d vanish, so the d-marginals are uniform. Needs n=N=2^m uniform column, which holds.
- DGJSV Theorem 1.2. none (one trivial gap). The bound is uniform over real weights and thresholds, and independence is a property of S alone, so it covers all a in A_s(S) and all t at once. The indicator {sum<=t} is a halfspace up to the sign(0) tie convention, which the text does not mention. Fix (optional): "(with ties assigned to either side)". Note the text lines 70-80 state k-wise independence with k>=C eps^-2 log^2(1/eps), consistent with "d large in terms of eps".
- Berry-Esseen. none. Sum|a|^3 <= max|a| * sum a^2 <= s^{-1/2}, with sum a^2=1.
- Appeal to the preceding paragraph. none. Kolmogorov uniform in probability is equivalent to (main) given second moment one. D is bounded for k=N^{o(1)} (mu=N^{-1+o(1)}, log(2+H/mu)=(1-o(1))H, so D<=2+o(1)), so s/D->infinity iff s->infinity; the claim "every s->infinity" is exactly the theorem on this range. The text does not state that D is bounded here, but the three-regime paragraph covers it.
- Pigeonhole. none. C(k,r) >= N^{alpha r}/r! with alpha*r >= 1+alpha > 1, so C(k,r)>N for large N; two distinct r-subsets with equal sums give a symmetric difference of size between 2 and 2r with zero sum, so the product of those rows is constant and order-2r independence fails. This shows the route fails for fixed alpha; the text claims no more.
- README sentence ("For Walsh matrices and very sparse samples, k=N^{o(1)}, the sufficient direction ... bounded independence fools halfspaces") matches the paper. It omits Berry-Esseen, which is harmless.

## Verdict

No errors, gaps in proof, or missing hypotheses found; the remark is correct, and the surfaces are consistent apart from documentation touch-ups (items 4-8) that can be fixed in one pass or left.

## Dispositions (coordinator, 16 December 2026)

1. README Theorem 2 bullet: now "Outside the sparse regime, for Walsh matrices of order $4^m$ …". Fixed.
2. README Morgenthaler sentence in "What is new": now "the case of normalized partial sums, with one subsequence serving every admissible coefficient sequence". Fixed.
3. Role of AI says "numerical checks": numerical checks did assist the derivations but are not evidence for any claim; the README's "no computational component" refers to the evidence. Kept as is.
4. Bounded-independence credit added to the P1 log (section 13) and the ADMISSION P1 row. Gaposhkin (1971) and Ôhashi stay in the records only; the paper's Walsh credit is Gaposhkin (1966) and Levizov. Fixed.
5. README Theorem 1 bullet now notes the equivalence with uniform convergence of distribution functions. Fixed.
Task B tie convention for sign(0): not material (perturb the threshold); kept.
