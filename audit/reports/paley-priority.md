# Paley Gaussian-threshold candidate: priority check (2026-12-16)

## Verdict: PARTLY KNOWN (the special case of equal weights on a subpolynomial shift set); the general statement NOT FOUND in the sources searched

Not evidence of novelty; about 18 sources opened, most abstract-level.

**Known** (full text read, pinpointed below): the Gaussian limit for column sums of shifted Legendre characters x -> chi(x-u), u in a shift set I, with equal weights, when |I| -> infinity and log|I| = o(log q). Davenport-Erdos proved it for intervals. Perret-Gentil proved it for arbitrary (deterministic) sets I in F_q, with a quantitative version. The proof method is the Weil-bound method of moments.

**Not found in any source searched:**
1. Arbitrary real weights, uniform over all weightings, chosen after the sample, with s -> infinity as the only condition.
2. Polynomial sizes k up to N^(1-delta) for a random set of shifts. All located results need log|I| = o(log q), and the moment method is described as breaking down beyond that range.
3. The operator estimate ||sum_{i<j in T} g_ij (x) g_ij|| = o(|T|) from four-row correlations.
4. The Paley Type II pair-cancellation obstruction.
5. Any Paley-versus-Walsh threshold comparison.

## Sources opened

| # | Source | Route | Access | Pinpoint and quote |
|---|---|---|---|---|
| 1 | Harper, arXiv 2203.09448 (2022) | arxiv.org/pdf, pdftotext | full text (30 pp; math glyphs partly garbled) | Abstract: "Davenport and Erdos, and more recently Lamzouri, proved central limit theorems for these sums provided H -> infinity and (log H)/log q -> 0 ... Lamzouri conjectured these should hold subject to the much weaker upper bound H = o(q/log q). We prove this is false for some chi, even when H = q/log^A q". Intro: the Davenport-Erdos method sums over x for fixed shifts (h_1..h_j) and uses Weil, which gives a contribution H^{j/2}/sqrt(q) -> 0; "if (log H)/log q -/-> 0 then this method seems to break down". Theorem 1 (Legendre symbol, H = q/log^A q): S/sqrt(H) fails to converge to N(0,1) along some primes. Harper's counterexamples are for deterministic interval shift sets; he states no result for random or arbitrary shift sets or for weights. |
| 2 | Perret-Gentil, arXiv 1609.09334, "Gaussian distribution of short sums of trace functions over finite fields" (Math. Proc. Camb. Phil. Soc. 2017) | arxiv.org/pdf | full text (42 pp) | Section 1.1: S(t, I+x)/sqrt|I| for x in F_q, with I a subset of F_q. **Theorem 2.14**: for a coherent family of trace functions t_q and subsets I_q of F_q such that F_q is I_q-compatible, the variable (S(t_q, I_q+x)/sqrt|I_q|)_x converges in law to a normal distribution "when q, |I_q| -> infinity with log|I_q| = o(log q)". Def. 2.11 and Ex. 2.12: the compatibility condition is vacuous unless the sheaf is a Kummer sheaf L_chi(f) with deg f > 1, so the Legendre character (deg 1) is always compatible. Hence **arbitrary shift sets** (not only intervals), equal weights, subpolynomial size. Theorem 2.16 and Remark 2.17: a Berry-Esseen-type rate. Section 1.2 recounts Davenport-Erdos [DE52], Mak-Zaharescu, Lamzouri. No weights; no polynomial-size range. |
| 3 | Nosal, arXiv 2512.02915, "On the distribution of very short character sums" | arxiv.org/pdf | full text read only to p. 1 | CLT for (1/sqrt(h_p)) sum_{X<n<=X+h_p} chi_p(n) for almost all p with X uniform in [g(p)], g(p) a divergent function growing slower than any power of p. The setting is intervals and a short range of starting points; not our setting. |
| 4 | OpenAlex records of the 15 papers citing Harper | api.openalex.org | titles and abstracts | None is a CLT with arbitrary weights or random shift sets. The close ones are "Large sieve inequality for sums of Legendre symbols over short intervals" (arXiv 2604.23661; second moments, intervals), "The limiting distribution of Legendre paths" (J. Ec. polytech. 2024; different object), "Balanced intersection size distributions..." (2605.23644; unrelated), "Short sums of trace functions over function fields" (2512.24080; cancellation bounds). |
| 5 | OpenAlex records of the 19 papers citing Perret-Gentil | api.openalex.org | titles and abstracts | Nothing on weights or random sets. Closest: "High-Dimensional Sample Covariance Matrices from Kloosterman Sums: A Marchenko-Pastur Limit" (arXiv 2612.01584; abstract truncated by my script; varies the prime, not a Paley row selection); "Ultra-short sums of trace functions" (Acta Arith. 2023; equidistribution over zeros of polynomials). |
| 6 | Mauduit-Sarkozy, Acta Arith. 82 (1997), "On finite pseudorandom binary sequences I: measure of pseudorandomness, the Legendre symbol" | OpenAlex metadata only | **no full text, no abstract: NOT READ** | I could not verify what it states. From memory only (unverified): it bounds the correlation measures of the Legendre sequence by Weil, which is the standard source of the four-row estimate the candidate uses. It does not appear to address normal approximation of weighted sums. |
| 7 | Bandeira-Fickus-Mixon-Wong, "The road to deterministic matrices with the RIP" (J. Fourier Anal. Appl. 2013); Bandeira-Mixon-Moreira, "A conditional construction of restricted isometries" (IMRN 2016); "Derandomizing restricted isometries via the Legendre symbol" (Constr. Approx. 2015) | OpenAlex listing | titles only, no abstracts, **not read** | Paley/Legendre-type frames and RIP via Gershgorin or a conjectured flat-RIP estimate. They concern spectral (RIP) control, not Gaussian approximation. |
| 8 | Bandeira-Fickus-Mixon-Moreira, "Random subsets of structured deterministic frames have MANOVA spectra" (PNAS 2017) | OpenAlex abstract | abstract | Empirical (the abstract says "Our results are empirical"): random subsets of ETF rows have MANOVA singular-value spectra. Nothing proved about Gaussian approximation. |
| 9 | arXiv 2611.14475, "Explicit restricted isometries with k = m^{2/3-o(1)}" | arxiv.org/abs | abstract | Gershgorin-type barriers for RIP of Legendre/Paley-type constructions; unrelated to Gaussian limits. |
| 10 | arXiv 2611.09010, Walsh survey; arXiv 2603.30013 counting partial Hadamard | arxiv.org/abs | abstract | No Paley or Gaussian-threshold content. |

## Dated search log (2026-12-16)

| Query | Endpoint | Count | Outcome |
|---|---|---|---|
| Paley Hadamard central limit random rows | OpenAlex works search | 179 | no relevant hit |
| CLT Legendre symbol character sums arbitrary shift sets weights | OpenAlex | 1318 | no relevant hit (noise) |
| Davenport Erdos character sums short intervals Gaussian | OpenAlex | 91 | Harper, Perret-Gentil, Nosal, Lamzouri-type papers (known line) |
| Paley Hadamard matrix rows random subset Gaussian approximation | OpenAlex | 76 | none relevant |
| random subset of rows Paley matrix RIP | OpenAlex | 223 | Bandeira et al. (row 7-9) |
| Legendre symbol sensing matrix compressed sensing | OpenAlex | 696 | RIP/sensing constructions only |
| Gaussian approx. linear combinations of Legendre symbols, shifts | OpenAlex | 2495 | none (noise) |
| pseudorandom measures Legendre sequence | OpenAlex | 53 | Mauduit-Sarkozy |
| CLT sums of characters over random sets of shifts | OpenAlex | 34196 | none relevant |
| Kloosterman paths short sums arbitrary sets | OpenAlex | 436 | trace-function papers (row 4-5) |
| random subset rows Hadamard CLT weighted sums | OpenAlex | 1611 | none |
| Salem-Zygmund CLT random subset characters | OpenAlex | 4 | none |
| random sign Gaussian marginals quasi-random rows Weil | OpenAlex | 38 | none |
| citers of Harper (15) and Perret-Gentil (19) | OpenAlex `cites:` filter | 15 / 19 | screened, see rows 4-5 |
| Paley Hadamard Gaussian; Legendre symbol central limit; short character sums weights | aiXiv /api/v1/papers | 2 / 5 / 25 | no relevant hit (the search is loose) |
| (feed scan) | Hexagon /rss/all (robots allow) | 50 latest items | no Paley / Legendre / character-sum CLT item |
| "Legendre symbol" "central limit"; Paley Hadamard Gaussian rows; short character sums weights Gaussian | `gh search repos` | 0 / 0 / 0 | none |
| "Legendre symbol" "central limit" shifts | `gh search code` | 0 | none |

## NOT PERFORMED

- **arXiv API** (export.arxiv.org/api/query): its robots.txt says `Disallow: /`. I read it only after sending two queries, which returned no useful results; the arXiv listing searches are therefore not performed and should not be read as "no hits". Individual arxiv.org/abs and /pdf fetches for named IDs were made.
- **Zenodo**: the query returned HTTP 403 ("unusual traffic"). Not performed.
- **Hexagon /list/YYMM pages**: only the 50-item RSS feed was scanned.
- **Full texts** of Davenport-Erdos 1952, Mauduit-Sarkozy 1997, Lamzouri, Mak-Zaharescu, Chatterjee-Soundararajan, Kowalski-Sawin, the Bandeira et al. papers: not opened (paywalled or not retrieved; some named only via OpenAlex metadata).
- No targeted search for a possible Talagrand-type or Walsh-threshold predecessor was made here.

## Credit the candidate must give

- **Davenport-Erdos (1952)**: first Gaussian law for sums of Legendre symbols over intervals via the Weil-bound moment method; the candidate is a generalization of this setting (rows = shifts, column = x).
- **Perret-Gentil (2017), Thm 2.14 and Remark/Defs 2.11-2.12**: the Gaussian law for arbitrary shift sets I of size q^{o(1)} with equal weights; so the "bounded-support/subpolynomial, equal-weights" case is already a theorem. The candidate's statement with k = s = |S|, log k = o(log N) is a corollary there for deterministic S.
- **Harper (2022)**: shows the moment method stops at log H ~ log q, and that for deterministic intervals the CLT fails at H = q/log^A q. This is the context that makes "random S, polynomial k" a genuinely different regime, and it should be cited when explaining why the candidate needs randomness of S.
- **Mauduit-Sarkozy (1997)** for the Weil-based correlation estimate on Legendre sequences, once the statement is checked against the actual paper.
- **Lamzouri (2013), Mak-Zaharescu (2011)** as part of the same line.

## Follow-up (one paragraph)

Before any sequel is committed: (a) obtain and read Mauduit-Sarkozy 1997 and confirm the exact correlation bound the proof uses (it needs four distinct shifts, so check the constant dependence on the number of factors); (b) read Lamzouri 2013 and Mak-Zaharescu for any weighted or random-set remarks; (c) run a Google Scholar / MathSciNet search for "random shifts" or "random sets of shifts" with the Legendre symbol and for "weighted short character sums" (not reachable through the free APIs above); (d) check Kowalski-Sawin on Kloosterman paths for arbitrary index sets, and the Talagrand-type "random subsets of characters" literature on whether a flat-weight Gaussian limit for random subsets of a quasi-orthogonal system is proved there. The explicit novelty to defend is the combination: polynomial k, arbitrary uniform weights, s -> infinity as the sole condition, plus the operator-norm lemma. The weakest point is that Perret-Gentil already covers the equal-weight subpolynomial case, so the paper's advantage must be stated in terms of the polynomial range and the weights.
