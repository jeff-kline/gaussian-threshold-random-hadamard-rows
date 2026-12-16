# Pair-product criterion: bounded priority search (2026-12-16)

Scope: statements A, B (Claims A, B, C of the packet) and D (Claim D), from `structural-stage1-packet-2026-12-16.md`. Read-only except this file. Duplicate searches in `paley-priority-2026-12-16.md` and `P1-SEARCH-LOG.md` were not repeated; items from P1-SEARCH-LOG are marked "(P1 log)" and I did not re-read them. Not evidence of novelty.

## Verdicts

| Part | Verdict |
|---|---|
| A (iff criterion, uniform over diffuse weights) | **PARTLY KNOWN.** A sufficiency statement for typical weights is in BCG 2020. A Walsh-only iff is Gaposhkin (P1 log). The uniform-over-diffuse iff for general orthonormal sign systems and random S: NOT FOUND IN SOURCES SEARCHED. |
| B/C (necessity via random Gaussian coefficients / Rademacher padding; k = o(N)) | **NOT FOUND IN SOURCES SEARCHED.** |
| D (4-wise-independent-moment arrays failing the equal-weight CLT) | **PARTLY KNOWN.** The phenomenon "k-wise independent signs, CLT fails" is known. The random-subset embedding with the threshold r <= log N/(3 log(2N/k)) and the atom of mass 2/3: NOT FOUND. |

## The two anchors the task flagged

### 1. Bobkov-Chistyakov-Goetze (BCG), "Normal approximation for weighted sums under a second order correlation condition", Ann. Probab. 48 (2020), arXiv 1906.09063

Read: full text via pdftotext (Introduction, Section 2, Section 8, Section 10 partly; layout garbled in places). Compared: eq. (1.3), Theorem 1.1, Corollary 1.2, Section 8.

- (1.3): X in R^n is isotropic and has "second order correlation constant" Lambda if Var(sum a_ij X_i X_j) <= Lambda sum a_ij^2 for all real a_ij. The text says Lambda is the maximal eigenvalue of the covariance matrix of (X_iX_j - E X_iX_j).
- **Theorem 1.1**: X isotropic, symmetric distribution, Lambda finite. Then E_theta rho(F_theta, Phi) <= c (log n) Lambda / n. Here rho is the Kolmogorov distance and E_theta is the average over theta uniform on S^{n-1}.
- **Identification (my inference, not stated in BCG).** Take X_T = (h_i(y))_{i in T}, with y a uniform column. For +-1 rows the diagonal entries X_i^2 - 1 vanish and E X_iX_j = 0 for i != j. So the covariance matrix in (1.3) is the Gram matrix of pair products, and Lambda(X_T) = ||M_T||_op in the packet's notation. BCG's quantity Lambda/n is therefore exactly ||M_T||/|T|.
- **Overlap with A (sufficiency).** For a fixed T with symmetric law of y -> (h_i(y)), BCG gives E_theta rho <= c log|T| · ||M_T||/|T|. This is a sufficiency statement in the same operator-norm quantity.
- **Differences from A.**
  - The statement is an average over the sphere, not a supremum over diffuse weights, and a typical theta on the sphere is a specific diffuse vector.
  - It has an extra log|T| factor, which Claim A does not need.
  - The metric is Kolmogorov, not W2.
  - It is for one fixed T. There is no random-S, no k = o(N) regime, and no max|a_i| <= s^{-1/2} supremum.
  - Symmetry is assumed. BCG says the symmetry can be dropped at the cost of a third-order-correlation term and refers to [B-C-G4]. The non-symmetric version in arXiv 2011.09237 (abstract and Theorem 1.1 statement only) is stated under a Poincare constant lambda_1, not Lambda.
- **Necessity.** Not in BCG. The converse in Section 8 goes from E_theta rho small to a thin-shell bound Var|X| <= c(log n)^beta (and, for log-concave X, to a Poincare constant bound). For +-1 rows |X_T|^2 = |T| is constant, so the thin-shell condition holds trivially and gives nothing about Lambda.
- **Consequence (inference).** Claim D's arrays have ||M_T|| = 2. By BCG, typical weights on any block are then asymptotically Gaussian, while equal weights on the block are not. D is therefore consistent with BCG and shows that the typical-weights theorem cannot be upgraded to all diffuse weights from fourth-order data. This sharpens the contrast between A (uniform) and BCG (average).
- Also noted from P1 log (not re-read): BCG 2308.02693, Section 14 (Walsh); BCG 1709.06848 (typical distributions).

### 2. Nourdin-Peccati-Reinert (NPR), "Invariance principles for homogeneous sums: universality of Gaussian Wiener chaos", Ann. Probab. 38 (2010), arXiv 0904.1153

Read: full text via pdftotext, Sections 1.1-1.3 only (definitions, Theorems 1.2, 1.10, the remark on d=1 and the "Walsh chaos is not universal" remark). Theorem 7.x proofs not read.

- Setting (Definition 1.1): Q_d = sum f(i_1..i_d) X_{i_1}...X_{i_d} with X_i **independent** centered unit variance and f symmetric, vanishing on diagonals, d >= 2.
- Conditions are contractions f ⋆_r f (Theorem 1.10 etc.), the same family as the fourth-moment theorem (de Jong, Nualart-Peccati).
- NPR state explicitly that Theorems 1.2 and 1.10 have no analogue for d = 1: for d = 1 one needs the Lindeberg condition max|f_n(i)| -> 0.
- **Verdict on contractions.** NPR's contraction conditions do **not** give A's sufficiency or necessity. The summands X_i are independent and the nonlinearity is in the sum, whereas A concerns linear sums of dependent, merely orthonormal h_i, with all the structure in the joint law of the column y. No orthonormal-system statement appears in the parts I read. The remark "Walsh chaos is not universal" concerns replacing Gaussian by Rademacher X_i in a chaos, which is unrelated to D.
- 139 OpenAlex citers of NPR (W2106466894): titles screened. Nothing about orthonormal sign systems with weights. The only trigonometric/lacunary-flavoured item, "Fluctuations in Salem-Zygmund almost sure CLT" (EJP 2023, abstract read), treats i.i.d. random coefficients.

## Other sources

| Source | What was read | Relevance |
|---|---|---|
| Bobkov-Goetze, TVP 49(2) 2005 letter "Complement to ..." (umn.edu PDF) | Full text (3 pp.), Theorems 1-3 | Quotes Gaposhkin (1966, 1971, 1972), Morgenthaler 1955, Berkes 1979. Gaposhkin Theorem 5 / [10, Theorem 6]: the existence of a subsequence i_n with CLT for all admissible weights is **equivalent** to X_{i_n}^2 -> rho_0^2 weakly in L1 with X_{i_n} -> 0 weakly in L2. This is a criterion for existence of a **subsequence**, not a criterion on a given random set of rows, and not in pair-product form. |
| Gaposhkin 1966, Thm 1.5.1, 2.2.13; Levizov 1992, Thm 1, 2; Morgenthaler 1955 Thm II | (P1 log) Read in full by the prior audit; I did not re-read | Walsh iff via pair multiplicity B_2; Levizov's pairs with a common product give an atom at 0 (the Walsh case of D with r = 2). |
| Bradley-Pruss, arXiv 0810.1707 (SPA 2009) | Abstract | Strictly stationary N-tuplewise independent bounded sequence with CLT failing. |
| Pruss, PTRF 111 (1998) "A bounded N-tuplewise independent and identically distributed counterexample to the CLT" | OpenAlex metadata only, no abstract. **Not read.** | Same theme. |
| Takeuchi, IEICE Trans. Fundamentals E102.A (2019) 738, "A family of counterexamples to the CLT based on binary linear codes" | OpenAlex abstract | d-tuplewise independent sign sequences of length n for every d = 2..n-1, built from [n,k,d+1] binary linear codes, with CLT failure; "d-tuplewise independence is too weak ... even if d grows linearly in n". This is the closest published match for D's sign-array idea. I did not read the full text and cannot say whether it addresses weights, random subsets of a larger array or the atom size. |
| Benjamini-Kozma-Romik, ECP 11 (2006), arXiv math/0405601 | OpenAlex abstract | Pairwise/k-wise independent steps; bounded walk; no stationary distribution mod m. (The task wrote "Benjamini-Gurel-Gurevich-Peled"; the matching title in OpenAlex is by Benjamini, Kozma, Romik.) No sign-CLT statement. |
| Janson 1988 "Some pairwise independent sequences for which the CLT fails" | Title only | Not read. |
| arXiv 2111.12571, 2011.09237, 2308.02693 | Abstracts / statements as above | No statement of A-D. |

## Query log (all 2026-12-16, UTC)

Client: curl with generic User-Agent `research-prior-art-check`, WebSearch, WebFetch, `gh`. No personal data sent.

| Time | Query / action | Count | Outcome |
|---|---|---|---|
| 22:32 | arxiv.org/robots.txt | - | `/abs`, `/pdf`, `/list` allowed, `/api` and `/find` disallowed. Crawl-delay 15 s respected. **arXiv API/search NOT PERFORMED.** |
| 22:32 | arxiv.org/pdf/1906.09063 | - | BCG full text read |
| 22:33 | arxiv.org/abs/0909.2330 (guessed NPR id) | - | Wrong paper (gr-qc). Discarded. |
| 22:33 | OpenAlex search NPR title | 5 | Found W2106466894 = arXiv 0904.1153 |
| 22:33 | arxiv.org/pdf/0904.1153 | - | NPR full text, partial read |
| 22:33 | OpenAlex `cites:W3035969690` (BCG 2020) | 9 | Screened; none relevant. Includes KLS-related and random-projection papers. |
| 22:33 | OpenAlex `cites:W4377002606` (BCG book) | 22 | Screened by title; none relevant. |
| 22:33 | OpenAlex `cites:W2106466894` (NPR), 3 pages | ~139 | Screened by title; none relevant. |
| 22:33 | OpenAlex title lookups: Poincare/weighted sums; Salem-Zygmund fluctuations; two-sided bounds | 3 | Abstracts read |
| 22:33 | arxiv.org/abs/0810.1707 | - | Abstract read |
| 22:34 | arxiv.org/pdf/2011.09237 | - | Theorem 1.1 statement and Section 5 grep |
| 22:34 | aiXiv `/api/v1/papers?q=` x4 (pair products orthonormal central limit; second order correlation condition weighted sums; uniform Gaussian approximation orthonormal sign system; k-wise independent central limit failure) | 10/10/6/0 | Loose matches; only "A radial Laplace estimate for randomized sums" (known, P1 log) is near. Nothing relevant. |
| 22:34 | Hexagon `/rss/all` | 50 items | Titles grepped for gauss/CLT/orthonormal/Rademacher/Walsh/Hadamard/lacunary: no hits |
| 22:34 | `gh search repos` x4 and `gh search code` x4 (same four phrases plus "pair product Gram operator norm Gaussian", "Walsh central limit random subset") | 0 repos; code: 2 irrelevant files for "second order correlation condition" | None relevant |
| 22:34-35 | OpenAlex works search x7 (CLT orthonormal sign fourth moment; k-wise independent Rademacher CLT; pairwise independent CLT fails; Walsh subsystem CLT; weighted sums diffuse coefficients; Gram pair products; tuplewise exchangeable) | 1688 / 1284 / 26859 / 5 / 2538 / 3293 / 6 | Hits: Pruss 1998, Bradley-Pruss 2009, Takeuchi 2019, Benjamini-Kozma-Romik 2006. Rest noise. |
| 22:35 | OpenAlex abstract lookups for Takeuchi, BKR, Pruss | 3 | Pruss abstract null |
| 22:35 | WebSearch x2 (iff criterion with pair products / Gaposhkin-Walsh) | 10 each | Found the BG 2005 letter; no pair-product Gram statement. |
| 22:35 | umn.edu `2004_TVP_BG_complement.pdf` | - | Full text read |

## NOT PERFORMED / not read

- arXiv API and arXiv full-text search (disallowed or metadata-only). Zenodo, Google Scholar, MathSciNet, zbMATH.
- Full texts: Gaposhkin 1966/1971/1972, Pruss 1998, Takeuchi 2019, Janson 1988, Komlos-Revesz, Berkes (CLT for lacunary/weakly multiplicative systems), Aistleitner-Berkes, Klartag-Sodin, Bobkov concentration papers, Nualart-Peccati, de Jong, Mossel-O'Donnell-Oleszkiewicz, Chatterjee, BCG book. Komlos-Revesz and Klartag-Sodin were not searched at all beyond BCG's own citation of Klartag-Sodin.
- A priority search on the random-subset threshold k = o(N) with log hypotheses (Claim A's hypothesis and the r <= log N/(3 log(2N/k)) bound) found nothing, but the sources above do not discuss random sampling of rows.

## Recommended credit

Cite BCG 2020 Theorem 1.1 (and the identification Lambda(X_T) = ||M_T||) as the typical-weights sufficiency; cite Gaposhkin and Levizov for the Walsh iff and pair examples; cite Pruss, Bradley-Pruss, Takeuchi for k-wise independence with CLT failure. Say that A's novelty rests on uniformity over diffuse weights, necessity, and the random-subset regime.
