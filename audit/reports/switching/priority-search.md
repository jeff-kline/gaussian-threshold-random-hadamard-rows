# Priority search: random-row switching theorem (2026-12-16)

Scope and honesty note. About 20 searches (arXiv API listing and abstracts, general web search). Abstracts were read for the arXiv items below; most classical items (Brown-Spencer, Schechtman 1981, Talagrand, Rudelson, Gross-Nesme) were seen only as search snippets or bibliographic records, not full texts. A "NOT FOUND" means not found in this pass, not proved absent. No arXiv search returned a match for the key phrases (Dvoretzky + random Walsh; uniform Gaussianity of signed sums of random rows).

## Overall verdict: NOT FOUND (no full or substantial anticipation located); several neighbours need human full-text reading.

## 1. Gale-Berlekamp switching game: PARTIAL (background only; no k << n Hadamard-submatrix result found)
- arXiv 1801.09194 (verified from arXiv API): Araujo and Pellegrino, "A Gale-Berlekamp permutation-switching problem in higher dimensions" (v1 2018-01-28). Abstract: exact parameters for a higher-dimensional generalization of unbalancing lights. It is not a random-rows / Hadamard theorem. The coordinator's description of it as the source of the "classical problem" is fine; it does not anticipate the claim.
- Brown-Spencer 1971 lower bound (1+o(1))sqrt(2/pi) n^{3/2} via random strategy; upper bound cn^{3/2}, c = 2 sqrt(ln2) (snippet of arXiv 2412.16994 abstract, read). Alon-Spencer Thm 2.5.1 attribution seen only via secondary snippets. Carlson-Stolarski 2004 and Bennett-type improvements: arXiv 2111.00445 (abstract read: improved upper bounds on constants, C <= sqrt(8/5) for Bennett). These concern the square game over ALL matrices (worst-case matrix), constant not pinned down. The candidate is a different statement: matrix is orthogonal-row, rectangular k x n, exact constant sqrt(2/pi).
- Rectangular: arXiv 2108.09290 (abstract read) is about MINIMIZING imbalance (|yAx| <= 2), the opposite objective. arXiv 2412.16994 (abstract read, Geometric Variants) treats boards with a, b switches and dense boards, Theta(A^{3/4}); no orthogonality, no exact constant. Gordon-Witsenhausen, Fishburn-Sloane, Roth-Viswanathan: not retrieved; need human check (these concern covering-radius / minimization side).
- Trivial sandwich worth noting: for k orthogonal rows, Cauchy-Schwarz gives max <= n sqrt(k) exactly, random signing gives >= (sqrt(2/pi)-o(1)) n sqrt(k). So the candidate closes the factor sqrt(pi/2) gap. I did not find this stated anywhere. Evidence: absence in searches only.
- Banica "glow": arXiv 1403.2108 (Oper. Matrices 9 (2015) 457-474, abstract read) and withdrawn 1310.1810 / 1306.6003. Closest conceptual neighbour: distribution of <a,Hb> for RANDOM signs a,b of a full Hadamard matrix becomes Gaussian as N -> infinity. That is the typical value, not the max over switchings, and not for row subsets. PARTIAL relation only; cite as context. Full text not read.

## 2. l_1 vs l_2 on spans of random rows: NOT FOUND for the exact claim; strongest neighbours listed
- Schechtman, "Random embeddings of Euclidean spaces in sequence spaces", Israel J. Math 40 (1981) 187-192, doi 10.1007/BF02761909 (abstract only): for n <= dm most n x m +-1 matrices embed l_2^n in l_1^m. Constants not sqrt(2/pi)(1+-o(1)); fully independent random signs, not rows of a fixed orthogonal matrix. Not anticipating.
- Guedon-Mendelson-Pajor-Tomczak-Jaegermann, arXiv 0801.3556 (abstract read): for bounded orthonormal systems, a subset of size > n-k with L1 ~ L2 up to mu (log mu)^{5/2}. Distortion factor, not 1+o(1); deterministic-existence subset, not a random subset at density -> 0. Recent improvement arXiv 2610.39025 (abstract read, Oct 2026): exponent 1/2. Still polylog distortion. Not anticipating the sharp constant; but it is the nearest "bounded orthonormal system" l_1-l_2 literature, and any reviewer will ask for comparison. Talagrand "Selecting a proportion of characters" (Israel J. Math 1998) and Bourgain Lambda_p: not retrieved; human check.
- Note the regime difference: those results compare L1 and L2 for ALL coefficient vectors in a span of dimension ~ n/polylog. The candidate concerns only +-1 (flat) coefficients and dimension k = o(N) (and l_1 over n columns). Whether the flat restriction makes the problem materially easier is a question for the audit, not the literature.
- Chernoff-type paper (esi1688, snippet only): Hadamard n x n plus delta n random-sign rows gives an l_1^{(1+delta)n} Euclidean section. Different mechanism (adds random rows). Need human reading to see whether it implies any exact-constant statement for sub-selections.
- Dvoretzky with exact sqrt(2/pi) constant: for Gaussian/random-orthogonal sections this is classical (FLM, Milman); I did not retrieve a source for structured random subspaces with the exact constant. Tropp SRHT (arXiv 1011.1595) is l_2 only (snippet).
- Rudelson, "Almost orthogonal submatrices of an orthogonal matrix", Israel J. Math 111 (1999) 143-155, doi 10.1007/BF02810682 (bibliographic record only; arXiv math/9606213): about l_2 isometry of column subsets. Not l_1. Likely relevant tools.

## 3. Uniform CLT over all sign combinations: NOT FOUND
No result found stating that, for random k-subsets of rows of an arbitrary orthogonal sign matrix, ALL 2^k signed sums are simultaneously close to Gaussian in W_2 over columns. Searches for Walsh/Sylvester random-subsystem Gaussianity returned nothing relevant. Classical Walsh-system results (lacunary / Rademacher-type CLTs, Komlos) were not retrieved; human check recommended for "central limit theorem for random subsystems of Walsh / trigonometric systems" (Salem-Zygmund, Gaposhkin, Berkes) — these treat fixed or lacunary subsequences, not uniformity over 2^k signings.

## 4. Matrix Chernoff / sampling without replacement: tool exists, not an anticipation
Gross-Nesme arXiv 1001.2738 (snippet-level): Hoeffding's argument gives without-replacement matrix Chernoff. Tropp 2015 monograph arXiv 1501.01571 and SRHT paper 1011.1595 apply it. Any proof using h_i h_j^T products via these tools is standard technology; novelty would lie in how it is used. Not an anticipation.

## 5. Discrepancy / partial Hadamard: NOT FOUND
No result on max_eps ||eps^T H_S||_1 for random row subsets found. Related: Banica glow (above); Kahane-Salem-Zygmund constants arXiv 2006.12892 (title only, from search listing; not read) - random-matrix worst case, not structured.

## Needs human full-text reading (priority order)
1. Banica 1403.2108 (does it contain any max-over-switchings or subset statement).
2. Brown-Spencer 1971 and Alon-Spencer Sec 2.5 (confirm the known gap sqrt(2/pi)..1 and whether orthogonal/rectangular case was noted).
3. Schechtman 1981; Talagrand 1998 Israel J.; GMPT 0801.3556 and 2610.39025 (check whether a 1+o(1) l_1-l_2 statement for flat vectors on random subsets follows).
4. Esi preprint 1688 (Chernoff-type estimates, Hadamard + random rows).
5. Gordon-Witsenhausen / Fishburn-Sloane / Roth-Viswanathan (not retrieved).
6. Searches I could not run effectively: Google Scholar / MathSciNet cited-by of Brown-Spencer; MathOverflow.
