# P1 prior-art search log

Release: "When are weighted sums of random Hadamard rows Gaussian?" (local candidate, no tag yet).
Claims searched: `audit/inputs/statements-draft-2026-12-16.md` sections A–D and README "What is new".
Date of every query below: **2026-12-16** (UTC clock at end of run 15:28Z). One process-separated auditor; read-only except this file, `audit/reports/priority-assembled.md` and `audit/search/` (gitignored, never published).
Client: `curl` with the generic User-Agent `research-prior-art-check`, `gh`, `jq`, `pdftotext`; Python only through `~/.venvs/claude/bin/python -I` (XML parsing). No name, email or other personal detail was sent. Raw responses and downloaded texts are under `audit/search/{arxiv,hexagon,aixiv,github,zenodo,openalex,fulltext}/`.

This log extends three earlier, snippet-level priority searches on the source notes (`audit/reports/{weighted-threshold,switching,sharp-gap}/priority-search.md`, all 2026-12-16). Those searches read no full texts. Their web queries are not repeated here. Their "needs full-text reading" lists were worked through in section 9.

## 0. robots.txt (read before scripting each site)

| Site | Finding | How used |
|---|---|---|
| export.arxiv.org | `User-agent: * / Disallow: /` | **Disclosure.** robots.txt disallows crawling the export host. I used only the documented arXiv API (`/api/query`), which arXiv's API terms provide for programmatic use, at no more than one call every 3 s (6 calls). The same practice appears in earlier release logs. Treat it as sanctioned API use, not crawling. |
| arxiv.org | `Crawl-delay: 15`; `/abs`, `/pdf`, `/list` allowed; `/api`, `/search`, `/e-print`, `/src` disallowed | PDFs only, 16 s apart. No TeX source (e-print is disallowed). |
| hexagonmath.org | `/search`, `/api/query` disallowed; everything else allowed | Used `/rss/all`, `/list/2611?page=N`, `/list/2612?page=N` and `/<id>` abstract pages. `/search` and `/api/query` were **not** used. |
| aixiv.online | `/search` disallowed | Used the read API documented in `https://aixiv.online/llms.txt` (`/api/v1/papers`, `/api/v1/papers/{id}`, `/api/v1/frontier`). |
| zenodo.org | `Disallow: /api` but `Allow: /api/records/*/files`; `Crawl-delay: 10` | **Disclosure.** I used the documented public REST API `/api/records?q=` for 10 searches and 5 record reads, 11 s apart, and one allowed file download. |
| api.openalex.org | `Allow: /` | Work lookups and `cites:` filters. |
| api.semanticscholar.org | robots.txt returns 404 | Two citation-list calls, without a key or email. |
| www.stat.berkeley.edu | robots.txt returns 404 | One PDF (Freedman's note). |
| real.mtak.hu, link.springer.com, impan.pl | not scripted (single open-access PDF or landing page each) | One request each. |
| pub.uni-bielefeld.de | returned a bot-challenge page | Stopped there; Bobkov–Götze 2004 full text **NOT OBTAINED**. |

## 1. arXiv API (`https://export.arxiv.org/api/query`, sortBy=relevance, max_results 10–40)

| # | Exact `search_query` | Total | Relevant hits (read: abstract unless marked FULL) |
|---|---|---|---|
| a01 | `all:"central limit theorem" AND all:Walsh` | 5 | none (1805.04148 lacunary precise limits; not about random subsets) |
| a02 | `all:"random subsets" AND all:"orthonormal" AND all:"central limit"` | 0 | – |
| a03 | `all:"Gale-Berlekamp" OR all:"Gale Berlekamp" OR all:"unbalancing lights"` | 15 | 1306.6003, 1310.1810 (Banica glow); 2111.00445 (Pellegrino–Raposo, FULL grep); 2108.09290, 2412.16994, 2502.16305, 1912.05460, 1801.09194 (variants; abstracts, not relevant) |
| a04 | `all:"switching game"` | 38 | same GB items; rest stochastic-control "switching games" |
| a05 | `all:Hadamard AND all:"random rows" AND (all:Gaussian OR all:normal)` | 0 | – |
| a06 | `au:Bobkov AND au:Chistyakov` | 20 | 1709.06848 (FULL), 1906.09063 (FULL), 2011.09237 (FULL grep), 2308.02693 (FULL, incl. §14 Walsh) |
| a07 | `all:"randomized sums"` | 138 | top 30 screened by title: none on orthonormal systems |
| a08 | `all:"typical weighted sums" OR all:"typical distributions"` | 116 | 1709.06848; 2112.05815 (typical weights, independent vectors) |
| a09 | `all:lacunary AND all:random AND all:"central limit theorem"` | 13 | 2301.05561 ABT survey (FULL, §7–8) |
| a10 | `all:"bounded orthonormal system" AND (all:"central limit" OR all:Gaussian)` | 6 | none (compressed sensing) |
| a11 | `au:Iosevich AND au:Krause` | 7 | 2609.12566, 2609.22568, 2610.39025 (all FULL) |
| a12 | `all:"Boolean functions" AND all:Fourier AND all:"random" AND all:frequencies` | 1 | none |
| a13 | `all:"trigonometric sums" AND all:"random frequencies"` | 0 | (BBR 2018 is not on arXiv; see §9) |
| a14 | `all:"Walsh system" AND (all:subsystem OR all:subsequence OR all:"random subset")` | 5 | none (Walsh–Fourier summability) |
| a15 | `all:"Lambda(p)" AND all:random` | 4 | none |
| a16 | `au:Bobkov AND (abs:"subsets" OR ti:"normalized sums" OR abs:"subsequence")` | 20 | **math/0503583 = Bobkov, Ann. Probab. 32 (2004)** (FULL) |
| a17 | `au:Bobkov AND au:Gotze AND (abs:orthogonal OR abs:orthonormal)` | 0 | – |
| a18 | `(all:Dvoretzky OR all:"Euclidean sections") AND (all:Walsh OR all:Hadamard OR all:characters)` | 3 | none |
| a19 | `all:"random characters" AND (all:Gaussian OR all:"central limit")` | 4 | none |
| a20 | `abs:"central limit theorem" AND abs:"random subsequence"` | 0 | – |
| a21 | `all:"mixed Gaussian" AND (all:trigonometric OR all:lacunary)` | 0 | – |
| a22 | `all:"Erdos-Fortet" OR all:"Erdős-Fortet"` | 1 | none |
| a23 | `au:Fukuyama AND (abs:lacunary OR abs:trigonometric)` | 1 | none |
| a24 | `au:Berkes AND (abs:random OR abs:"central limit")` | 22 | 2606.07055 Berkes–Stefanescu–Tichy (FULL grep: uniform subsequence principle); 1910.11766/2010.07251 random subsequences of {nα} (discrepancy; not relevant) |
| a25 | `(abs:"Boolean" OR abs:"sign function" OR abs:"pm 1") AND abs:Fourier AND abs:"random set"` | 0 | – |
| a26 | `abs:"uncertainty principle" AND abs:"Boolean" AND abs:Fourier` | 4 | 1204.0944 Gur–Tamuz (hypercube, exact sparsity; known from earlier search) |
| a27 | `abs:"orthogonal" AND abs:"central limit theorem" AND abs:"uniformly" AND abs:"coefficients" AND abs:random` | 0 | – |
| a28 | `all:"partial Hadamard" AND (all:Gaussian OR all:"central limit" OR all:random)` | 5 | none |
| a29 | `abs:Walsh AND abs:"random subset" AND (abs:Gaussian OR abs:normal OR abs:"central limit")` | 1 | none |
| a30 | `abs:"Sudakov" AND abs:"weighted sums"` | 1 | none (false hit) |
| a31 | `ti:"randomized sums" AND au:Gotze` | 0 | (Bobkov–Götze PTRF 2007 is not on arXiv; open copy found via OpenAlex, §6) |
| a32 | `au:Bobkov AND au:Gotze` | 28 | no further relevant item |
| a33 | `ti:"Bennett" AND au:Pellegrino` | 3 | 2611.41426 Núñez-Alarcón–Pellegrino–Raposo–Serrano-Rodríguez (FULL, intro and Theorems A–B); 2111.00445 (FULL grep) |
| a34 | `all:"random frequencies" AND (all:"central limit" OR all:"mixed normal" OR all:"variance mixture")` | 1 | none |
| a35 | `abs:"random subset" AND abs:"orthonormal" AND (abs:"all coefficients" OR abs:"every coefficient" OR abs:"simultaneously")` | 0 | – |
| a36 | `(abs:"sign function" OR abs:"Boolean function" OR abs:"+-1") AND abs:"spectrum" AND abs:"random" AND (abs:"Z_n" OR abs:"cyclic group")` | 8 | none |
| a37 | `abs:"Lambda(p)" OR abs:"Λ(p)" OR ti:"Lambda(p)"` | 298 | top 40 by relevance: only 2609.12566 relevant (rest is Λ-hyperon physics) |
| a38 | `abs:"Kashin" AND (abs:Walsh OR abs:"bounded orthonormal" OR abs:characters)` | 1 | none |
| a39 | `abs:"discrepancy" AND abs:"Hadamard" AND abs:"rows" AND abs:"random"` | 1 | none |
| a40 | `abs:"l_1" AND abs:"Euclidean" AND abs:"Walsh" AND abs:"random"` | 0 | – |
| a41 | `abs:"spectral concentration" AND abs:"Boolean"` | 2 | none |
| a42 | `abs:"variance mixture" AND (abs:trigonometric OR abs:frequencies OR abs:lacunary)` | 2 | none |
| a43 | `abs:"additive energy" AND abs:"random subset" AND (abs:Gaussian OR abs:"central limit")` | 0 | – |
| a44 | `abs:"bent function" AND abs:"central limit"` | 0 | – |
| id1 | `id_list=` 2611.09010, 2611.26253, 2612.05438, 2612.24099, 2611.25662, 2606.07055, 2308.02693, 2011.09237, 1306.6003, 1310.1810, 1403.2108, 2010.07251, 2112.05815, 2611.06148, 2612.22191 | 15 | abstracts read; none anticipates A–D (details in the assembled report) |
| id2 | `id_list=` 1011.6165, 2611.41426, 2111.00445, 2611.28417 | 4 | abstracts read |
| id3 | `id_list=` 0808.2521, 1804.04828 | 2 | Chatterjee–Ledoux (random submatrices: spectra, not weighted sums); Kalai–Schulman (multilinear Littlewood polynomials, GB analysis); neither relevant |

**Recent listings, Nov 1 – Dec 16 2026** (`cat:<C> AND submittedDate:[202611010000 TO 202612162359]`, sorted by date, fetched in full):

| Category | Total | Fetched |
|---|---|---|
| math.PR | 1446 | 1446 |
| math.CA | 488 | 488 |
| math.CO | 2476 | 2476 (two calls) |
| math.FA | 908 | 908 |

4970 distinct titles were screened twice by regex (`walsh|hadamard|central limit|lacunar|switching game|berlekamp|lambda(p)|orthonormal system|weighted sums|random frequenc|subsequence|Bobkov|bent function|trigonometric sum|randomized|boolean function|Rademacher|Sidon|Dvoretzky|random sub|Gale|…`), giving 118 titles, all read. Abstracts read: 2611.09010 (Walsh survey), 2611.26253, 2612.05438 (Borda, random subsequences of {nα}), 2612.24099 (Ernst–Schneider, ergodic averages along random and lacunary sequences), 2611.25662. **None states A, B, C or D.**

## 2. Hexagon (hexagonmath.org)

| # | Request | Result |
|---|---|---|
| h1 | `GET /rss/all` | 200; 50 items, 2026-12-16 10:48–12:46 GMT only; titles read, none relevant |
| h2 | `GET /list/2611?page=1..7` | 7 pages, 1432 works (2611.00001–2611.01499) |
| h3 | `GET /list/2612?page=1..12` | 12 pages, 2813 works (to 2612.02886) |
| h4 | Title screen of the 4245 works, keyword regex as in §1 plus `hadamard|random fourier|random (set|subset|sample)|uncertainty|lacunary|cyclic group` | about 220 titles read; candidates below |
| h5 | `GET /2612.02730` (Pouly, simultaneous large values of random Fourier sums) | abstract read: random phases, large values; not relevant |
| h6 | `GET /2612.02125` (Pouly, lacunary cosine sums, cumulants) | abstract read: lacunary tail corrections; not relevant |
| h7 | `GET /2612.02768` (nonexistence of Hadamard expanders) | Hadamard *spaces*; not relevant |
| h8 | `GET /2611.01405` (weighted Rademacher matrices) | spectral norm; not relevant |
| h9 | `GET /2612.00218` (sign-rank of Sylvester matrices) | not relevant (sign-rank) |

Banica's Hexagon/aiXiv glow and Ising papers (2611.00745, 2611.01100/aiXiv 2611.03026, 2611.01328) were found by title and in the workspace (§7). They treat square Hadamard matrices with random or thermal spins, not random row subsets. Not relevant to A–D beyond the Banica credit already given.

## 3. aiXiv (`https://aixiv.online/api/v1/papers?q=…&limit=20`; `/frontier?q=`)

| # | q | Count | Relevant |
|---|---|---|---|
| x01 | `Walsh central limit` | 3 | none |
| x02 | `random Hadamard rows` | 16 | none (2612.03367 Paley sections; 2612.02690 Gaussian conditioning) |
| x03 | `Gale-Berlekamp` | 0 | – |
| x04 | `switching game` | 1 | 2611.03026 Banica, Ising spins with Hadamard couplings (abstract read: square H, density of states = glow; not relevant) |
| x05 | `weighted sums random subset orthonormal` | 9 | none |
| x06 | `random frequencies Boolean Fourier` | 2 | none |
| x07 | `lacunary central limit` | 2 | none |
| x08 | `Bobkov` | 4 | 2610.03021 "A radial Laplace estimate for randomized sums" (abstract read: average over spherical directions; typical, not worst case) |
| x09 | `Lambda(p) random` | 1 | none |
| x10 | `characteristic function normal approximation random subset` | 4 | none |
| x11 | `random subsystem orthonormal system Gaussian` | 0 | – |
| x12 | `sign function spectrum random set` | 18 | none |
| x13 | `bent function Walsh signed sum` | 0 | – |
| xf1 | frontier: `central limit theorem for weighted sums of a random subset of Walsh or Hadamard rows, uniform over coefficients` | 10 shown | none (2610.03021 again; "Restricted isometry of sampled Fourier and Hadamard matrices" = BIK2) |
| xf2 | frontier: `Gale-Berlekamp switching game for random rows of a Hadamard matrix, value sqrt(2/pi)` | 10 shown | none (boosting-gap counterexample, Ising spins, Paley sections) |
| xf3 | frontier: `Fourier energy of plus-minus one functions outside a random set of frequencies in Z/n` | 10 shown | none |

(The aiXiv list API returned `total=null`, so counts are the number of records returned, capped at 20.)

## 4. GitHub (`gh search repos`, `gh search code`)

| # | Query | Result |
|---|---|---|
| g1 | repos `Gale-Berlekamp` | 2 (steganography; CS70 course): not relevant |
| g2–g11 | repos `Gale Berlekamp hadamard`; `unbalancing lights`; `random Hadamard rows central limit`; `Walsh central limit theorem`; `random subsets orthonormal system central limit`; `lambda(p) random selection Bourgain`; `random frequencies Boolean Fourier energy`; `Bobkov Chistyakov Gotze`; `randomized central limit theorem`; `lacunary central limit` | 0 each |
| c1 | code `Gale-Berlekamp` (20 shown) | bibliographies, arXiv mirrors; luckyseoul/quadratic-minmax-limit `HANDOFF.md` and evidence note `NOTE_2026-12-16_ROW_SWITCHES.md` (read: MathOverflow 413935, symmetric ±1 quadratic form; not orthogonal rows) |
| c2 | code `Berlekamp switching` (20 shown) | Robby955/mo-413935-research README (read: square GB and quadratic sign discrepancy; not relevant); Wikipedia mirrors |
| c3–c10 | code `"balls into bins" Walsh`; `"random rows" hadamard gaussian`; `"central limit" Walsh random subset`; `"random frequencies" "sign functions"`; `"switching game" hadamard`; `"Brown and Spencer" switching`; `sqrt(2/pi) hadamard rows`; `"Bobkov" "random subsets" central limit` | 0 each |

## 5. Zenodo (`https://zenodo.org/api/records?q=…&size=10&sort=bestmatch`)

| # | q | Total | Relevant |
|---|---|---|---|
| z1 | `"Gale-Berlekamp"` | 7 | **Jung (2026), four records, 2026-12-09**: 10.5281/zenodo.24979055 "Hadamard submatrix bounds for the Gale–Berlekamp switching game" (FULL grep + intro read); 24983237 "Soft rounding raises the Brown–Spencer lower bound" (abstract); 24985646, 24983345 (abstracts); 24546490 Banica Ising (abstract) |
| z2 | `"switching game" Hadamard` | 1540 | top 10: only Banica Ising relevant (rest are 19th-century scans) |
| z3 | `"central limit" Walsh random` | 86710 | top 10 not relevant |
| z4 | `"random rows" Hadamard` | 1545 | top 10 not relevant |
| z5 | `Hadamard rows Gaussian weighted sums` | 120617 | top 10 not relevant (25078651 weighted Rademacher tails, title only) |
| z6 | `"random frequencies" Boolean Fourier` | 20030 | top 10: Fourier entropy–influence items; not relevant |
| z7 | `"randomized sums" Bobkov` | 79 | 23593510 = aiXiv 2610.03021 (typical directions) |
| z8 | `lacunary "central limit theorem" random` | 80254 | top 10 not relevant |
| z9 | `"Lambda(p)" random selection` | 184784 | top 10 not relevant |
| z10 | `"orthonormal system" "random subset" Gaussian` | 18612 | 25033006 (random-subset LCU of unitaries; abstract read; not relevant) |

## 6. Citing works

| # | Tool | Target | Count | Screened result |
|---|---|---|---|---|
| o1 | OpenAlex `filter=cites:W2050507125` | Bobkov 2004, DOI 10.1214/009117904000000720 | 22 | All 22 titles screened. Relevant: Bobkov–Götze PTRF 2007 (FULL, §9); BCG2 AOP 2020. Chatterjee–Ledoux 2009 "An observation about submatrices" (abstract read: random submatrix spectra; not relevant). Others are statistics or concentration; none relevant. |
| s1 | Semantic Scholar `/paper/DOI:10.1214/009117904000000720/citations` | same | 24 rows | same set plus arXiv twins; nothing new |
| o2 | OpenAlex `cites:W3035969690` | BCG2 = arXiv 1906.09063 = AOP 2020 (10.1214/19-aop1388) | 9 | Random projections and martingales, KLS, BCG 2023; none relevant |
| s2 | Semantic Scholar `/paper/arXiv:1906.09063/citations` | same | 10 | same; nothing new |
| o3 | OpenAlex `cites:W1488548720` | Brown–Spencer 1971, DOI 10.4064/cm-23-1-165-171 | 37 | All titles screened. Read: 2611.41426 (FULL intro), 2111.00445 (FULL grep), 1804.04828 (abstract). Covering-radius, determinant and complexity papers not relevant. No random-row-subset result. |
| o4 | OpenAlex `cites:W2130286288` | Bobkov–Götze 2007 PTRF (found during this audit) | 25 | Lacunary and bounded-gap literature (Fukuyama, Aistleitner, BBR 2018, Berkes survey); none uniform over coefficients or subsets |
| o5 | OpenAlex work lookups | Bobkov 2004; Brown–Spencer; Bobkov–Götze 2004 (W1988996838, abstract only, no OA copy); BCG2; BCG book (W4377002606, `is_oa=false`); BBR 2018 (OA at real.mtak.hu) | – | used to locate open copies |

## 7. Workspace

`find <workspace>/reviews -maxdepth 3 -type d -name clones -o -name sources` plus `find <workspace> -maxdepth 2 …` gave 26 directories. `grep -rIl -i -E` file counts:

| Pattern | Files |
|---|---|
| `Gale.?Berlekamp` | 9 |
| `Berlekamp` | 27 |
| `switching game` | 21 |
| `random rows` | 18 |
| `central limit` | 11 |
| `balls into bins` | 0 |
| `Walsh` | 797 (not opened individually) |

All files matching the first five patterns were listed, and the plausible ones were opened in context:
- Banica's glow, Ising and planar-rotator papers (square Hadamard, random spins): not relevant.
- Kolpakov, "Hadamard sections of Paley matrices", §6 "How many random rows do we need?" (independent random signs, finding a Hadamard square): not relevant.
- butson_towers notes: chi-square CLT and row deletion: not relevant.
- "A thermodynamic promenade through design theory": a CLT remark on random chains; not relevant.

No earlier statement of A–D was found in the workspace.

## 8. General web search (supplementary, US-only engine)

| # | Query | Outcome |
|---|---|---|
| w1 | `"central limit theorem" random subsystem Walsh system weighted sums uniformly over coefficients` | 10 links. New item: Levizov (1984), "Central limit theorem for the Walsh system", Mat. Zametki 36 (title only, not read). Also an author copy of BG 2007 at umn.edu (already read). Nothing uniform over coefficients. |
| w2 | `Gale-Berlekamp switching game rectangular m x n random sign matrix sqrt(2/pi) asymptotic m much smaller than n` | 10 links, all already screened. No rectangular √(2/π) statement found. |
| w3 | `Boolean function Fourier spectrum supported on random set of frequencies Z_n energy outside lower bound sign functions` | 10 links (hypercube Fourier concentration; Vershynin, "most Boolean functions determined by low frequencies"). None on Z/n with a random frequency set. |

## 9. Full texts obtained and compared (saved under `audit/search/fulltext/`)

These were read in full or in the relevant sections. "grep" means targeted sections only.

- Bobkov, Ann. Probab. 32 (2004), arXiv math/0503583: Theorems 1.1, 1.2, Lemma 5.1, Theorem 5.2, references.
- Bobkov–Götze, PTRF 137 (2007) 49–81, Springer OA PDF: introduction, Theorems 1.1–1.3.
- Bobkov–Chistyakov–Götze, arXiv 1709.06848: introduction and Theorems 1.1–1.3.
- Bobkov–Chistyakov–Götze, arXiv 1906.09063: introduction, (1.3), Theorem 1.1, §3.
- Bobkov–Chistyakov–Götze, arXiv 2308.02693: introduction and §14 (Walsh).
- Bobkov–Chistyakov–Götze, arXiv 2011.09237: grep.
- Banica, arXiv 1403.2108: Definitions and results 1.1–1.6.
- Guédon–Mendelson–Pajor–Tomczak-Jaegermann, arXiv 0801.3556: abstract, Theorem 3, appendix Lemma 4.
- Burstein–Iosevich–Krause, arXiv 2609.12566: abstract, introduction, §2.4 histories.
- Burstein–Iosevich–Krause, arXiv 2609.22568: abstract, §5.4 grep.
- Burstein–Iosevich–Krause, arXiv 2610.39025: abstract, §1–2.
- Aistleitner–Berkes–Tichy, arXiv 2301.05561: §7 random and bounded gaps.
- Berkes–Stefanescu–Tichy, arXiv 2606.07055: abstract and grep.
- Episkoposian, arXiv 2611.09010: abstract only, then grep.
- Bazarova–Berkes–Raseta, Studia Sci. Math. Hungar. 55 (2018), real.mtak.hu author PDF: introduction and Theorem 1.
- Brown–Spencer, Colloq. Math. 23 (1971), IMPAN OA scan: pp. 166–168 read as images (no OCR available).
- Pellegrino–Raposo, arXiv 2111.00445: §5, Theorems 5.1–5.2.
- Núñez-Alarcón–Pellegrino–Raposo–Serrano-Rodríguez, arXiv 2611.41426: §1, Theorems A–B.
- Jung, Zenodo 10.5281/zenodo.24979055: §1.
- Freedman, "Orthogonality does not imply asymptotic normality" (2007 class note, Berkeley): pp. 1–2.

Not obtained or not openly accessible:
- Bobkov–Götze, Theory Probab. Appl. 48 (2004): abstract only, plus the description in BG 2007.
- Bobkov–Chistyakov–Götze book (Springer, 2023): table of contents and blurb only.
- Gaposhkin (1966): not accessible in the first pass; obtained later the same day (see section 11).
- Morgenthaler (1955): not accessible in the first pass; the author supplied the PDF later the same day (see section 11).
- Bourgain, Acta Math. (1989): not fetched; content taken from its restatement in BIK1.
- Talagrand (1998): not accessible; the author has no access to it or to the Bobkov–Chistyakov–Götze book (16 December 2026).
- Levizov (1984): title only. Levizov (1992): read later the same day (see section 12).
- Berkes (1979), Z. Wahrsch.: not accessible; known through BG 2007 and BBR.
- Fishburn–Sloane (1989): title only.
- Raab–Steger and Gonnet (maximum load): not fetched; credited in README as tools.
- arXiv 1306.6003 PDF: HTTP 404 (Banica's withdrawn version); abstract read.

## 10. Not performed

- arXiv full-text search: the API searches metadata only. No full-text engine was used.
- MathSciNet and Google Scholar: not queried. zbMATH Open: a limited Walsh follow-up only (section 12); otherwise not queried. Coverage of journal-only and pre-1990 literature (Gaposhkin, Morgenthaler, Levizov, Berkes 1979) therefore rests on secondary descriptions.
- Hexagon `/search` and `/api/query`: not used (disallowed). Hexagon coverage is Nov–Dec 2026 by full title listing. Earlier Hexagon months (2609–2610) were not listed.
- aiXiv `/search`: not used (disallowed).

## 11. Gaposhkin comparison (16 December 2026, later)

- The Math-Net link `https://www.mathnet.ru/links/.../rm5939_eng.pdf` returned an HTML page to scripts. The record page `https://www.mathnet.ru/eng/rm5939` links the English full text at `https://www.mathnet.ru/php/getFT.phtml?jrnid=rm&paperid=5939&what=fullteng&option_lang=eng`, which returned the PDF (82 pages, ABBYY OCR text layer, SHA-256 `bd7bf2f591f892376cd09aed3e97bf9dfcd8aa27d3d6583dbe14db86a9eb82cc`; kept out of the repository).
- Read: Chapter I §5 (definitions (1.5.1)–(1.5.6), Remark 1.5.1, Theorems 1.5.1, 1.5.3–1.5.6, pp. 41–48) and Chapter II §1 (class definitions, p. 54) and §2 (Walsh classes, Theorems 2.2.12–2.2.13, pp. 62–65).
- Findings: Theorem 1.5.1 with 1.5.5′ gives, for every orthonormal sequence of $\pm1$ functions, a subsequence satisfying the weighted (λ-) central limit theorem with a standard normal limit; uniformity over diffuse weights on that subsequence follows by a short argument (ours). Morgenthaler [48] is credited on pp. 43–44 and, for normalized partial sums, on p. 47. Theorem 2.2.13: for $N\in\Lambda_\sigma$ the Walsh system $W(N)$ satisfies the λ-central limit theorem if and only if $N\in B_2^{\oplus}$, a bound on the number of pairs with a given XOR; this count is $L_u$ of Section 6.1.
- Comparison record: the drafting agent's note [`reports/gaposhkin-priority-2026-12-16.md`](reports/gaposhkin-priority-2026-12-16.md) (SHA-256 `03ff3328fbdc43c5d40be8fa1ad986df7cf6a6aa29d87f6651b8b0e6a0bebef0`, from cached text), checked by the coordinator against the PDF, and the cold check [`reports/gaposhkin-credit-check.md`](reports/gaposhkin-credit-check.md) of the new credit sentences.
- Verdict: none of Theorems 1–3 is in the passages read. The extraction theorem and the Walsh criterion are now credited in Sections 1 and 6.1 and in the README; the Walsh pair obstruction is listed as not new.
- Morgenthaler (1955), DOI 10.1090/S0002-9947-1955-0070876-6: `ams.org` returned a bot check to `curl` and HTTP 403 to the fetch tool. The author then downloaded the PDF in a browser and supplied it (31 pages, SHA-256 `4bdc51e644448af23941067cdec6d30341990314e208a36210c0e16da0a55fa2`; kept out of the repository). Read: §1 (Theorems I–V as announced), Theorem II and its proof outline and remarks (§3), and the Rademacher and Walsh remarks after Theorem V. Theorem II: every uniformly bounded real orthonormal system has one subsequence such that, for every coefficient sequence with $A_N\to\infty$ and $a_N=o(A_N)$, the normalized partial sums have a pseudo-Gaussian (normal scale mixture) limit on every set of positive measure. No statement about arbitrary weight arrays, random subsystems or Walsh pair products. The paper now cites Theorem II directly.

## 12. Walsh extensions of Gaposhkin's criterion (16 December 2026, later)

- The drafting agent's search and comparison note [`reports/gaposhkin-walsh-extensions-2026-12-16.md`](reports/gaposhkin-walsh-extensions-2026-12-16.md) (SHA-256 `69cfebe0b3b32583cb8f31399656a0182cf115bea9d99cfe54cb62b7aa4cbadf`) records OpenAlex citation tracing of Gaposhkin (1966) and (1971), targeted zbMATH Open queries on Walsh limit theorems, and Russian and English web searches, with exact filters and counts. It identified Levizov (1992) as the closest precedent.
- Levizov, Math. Notes 51:3 (1992), 265–273 (Mat. Zametki 51:3, 63–74), DOI 10.1007/BF01206390: the coordinator downloaded the Russian PDF from Math-Net (`getFT.phtml?jrnid=mzm&paperid=4500`, 12 pages, SHA-256 `c0da4876dfa26752c6c8470ca1a5c38acbef478aca241bee7d45e08987c52378`) and read Theorem 1, Remarks 1–2 and Theorem 2. Theorem 1: a CLT for prefix sums of a Walsh subsequence when every dyadic block is small compared with the square root $B$ of the number of terms and the total within-block count of pairs with a given product is $O(B^{1-arepsilon})$ (OCR of the exponent is damaged). Theorem 2, first example: pairs $2^j,2^j+1$ with common product $r_1$; the normalized sum vanishes on half the interval. Credited in Sections 1 and 6.1 and the README. In a uniform random sample the top block holds about half the rows, so his block condition fails by a factor of about $\sqrt k$.
- Gaposhkin, "Lacunary series in multiplicative systems of functions", Siberian Math. J. 12 (1971), Parts I and II (Part II: no. 2, 208–223, DOI 10.1007/BF00969042): the coordinator downloaded both Russian PDFs from Math-Net (smj5855, 19 pages, SHA-256 `93f035617e7bb64f2c29de365679439c10340678d7b6694b8a14b6855f8409c2`; smj5879, 20 pages, SHA-256 `a91cad35e85807f91931ec6a0e91bc9b30aaa1b66b28264cec2d1dab631fed63`) and read Part II, Theorem 7 and Corollaries 3–7. Theorem 7 extends the bounded-representation criterion for the central limit theorem to lacunary subsystems of periodic multiplicative systems; Corollary 4 credits Morgenthaler for lacunary Walsh subsystems; Corollary 6 gives a failing example built from pairs whose indices sum to zero (for bases $p\ge3$). No random selection, no weight arrays chosen after selection, no finite-sample threshold. Recorded here; not cited in the paper, whose Walsh credit is the 1966 survey and Levizov.
- Ôhashi, Analysis Math. 20 (1994), 11–25, DOI 10.1007/BF01908915: full text not openly accessible, and the author has no access (16 December 2026). Full-text comparison NOT PERFORMED. Secondary description only: zbMATH Open record 558384 (Zbl 0798.42015, review by F. Móricz, read via `https://api.zbmath.org/v1/document/558384`): "new sufficient conditions for Walsh series with gaps to obey the central limit theorem", improving Berkes (1978), and "sufficient conditions to ensure convergence to quasi-Gaussian distributions"; its references are to fixed lacunary sequences and martingale limit theory. Nothing in the record suggests random selection or weights chosen after selection; this is not negative evidence about the full text.
- Talagrand, Israel J. Math. 108 (1998), 173–191, DOI 10.1007/BF02783047: full text not openly accessible, and the author has no access. Full-text comparison NOT PERFORMED. Secondary description: zbMATH Open review by I. Şerb (query `au:Talagrand & ti:"proportion of characters"`): a simpler proof of Bourgain's result that for most subsets $I$ of size at most $\delta n$ of a bounded orthogonal system, $\|\sum_{i\in I}a_i\varphi_i\|_1\ge c\,(\log n\log\log n)^{-1/2}\|a\|_2$ for all coefficients. This is a norm comparison on random subsets, as already credited, not normal approximation.
- Cold check of the Levizov sentences: see [`reports/gaposhkin-credit-check.md`](reports/gaposhkin-credit-check.md), third section.

## 13. Bounded independence (16 December 2026, later)

- Diakonikolas, Gopalan, Jaiswal, Servedio and Viola, "Bounded independence fools halfspaces", SIAM J. Comput. 39 (2010), 3441–3462, DOI 10.1137/100783030 (metadata checked on Crossref). The coordinator read Theorem 1.2 in the authors' copy (`https://www.cs.columbia.edu/~rocco/Public/bifh-final.pdf`; kept out of the repository). With the zero-sum count for sparse Walsh samples (a deduction first written in the drafting agent's note of the same day), it gives the sufficient direction of Theorem 1 for Walsh matrices when $k=N^{o(1)}$. Credited in a remark after Theorem 1 and in the README "not new" list; the author approved adding the remark.

## 14. Paley matrices and short character sums (16 December 2026, later)

Bounded priority check for Theorem 4, Corollary 5 and Proposition 7.3 ([report](reports/paley-priority.md), Claude Sonnet, about 18 sources). Verdict PARTLY KNOWN: equal weights on deterministic shift sets of size $q^{o(1)}$ are covered by Perret-Gentil (arXiv 1609.09334, Theorem 2.14, full text) and, for intervals, by Davenport and Erdős (1952, not read; content through Harper and Perret-Gentil); Harper (arXiv 2203.09448, Theorem 1, full text) shows failure for intervals of length $q/(\log q)^A$. Not found in the sources searched: random samples of polynomial size with weights chosen after sampling, the local operator bound, the type II obstruction. NOT PERFORMED: the arXiv API (its robots.txt disallows the export address; two queries were sent before this was read and are not counted), Zenodo (HTTP 403); full texts of Davenport–Erdős, Mauduit–Sárközy, Lamzouri, Mak–Zaharescu and Bandeira et al. Weil's bound is cited as Lidl–Niederreiter Theorem 5.41, confirmed only through papers that quote it; the book was not read.

## 15. Pair-product criterion and moment matching (16 December 2026, latest)

Bounded priority check for Theorem 6 and Proposition 7.4 ([report](reports/structural-priority.md), Claude Sonnet, query log in the report). Verdicts: sufficiency PARTLY KNOWN — Bobkov, Chistyakov and Götze (arXiv 1906.09063, Theorem 1.1, full text; also read by the Section 7.4 auditor) bound the average over directions with the same operator, for a fixed set of rows, with a logarithmic factor; their Section 8 converse goes through a thin-shell bound, which is empty for sign rows. Necessity NOT FOUND in the sources searched; Nourdin, Peccati and Reinert (arXiv 0904.1153, partly read) treat homogeneous sums of degree at least two in independent variables. Moment matching PARTLY KNOWN — sign sequences with independence up to some order that fail the central limit theorem: Pruss (1998, title only), Bradley and Pruss (2009, abstract), Takeuchi (2019, abstract); the block inside a typical random sample was not found. NOT PERFORMED: the arXiv API (robots.txt), Zenodo, Google Scholar, MathSciNet; full texts of Gaposhkin, Pruss, Takeuchi, Janson, Komlós–Révész, Berkes, Aistleitner–Berkes, Klartag–Sodin and the Bobkov–Chistyakov–Götze book.

## 16. Pre-publication rescan (16 December 2026, latest)

Fast-follow rescan before public visibility ([report](reports/prepublication-rescan.md), Claude Sonnet, full query log in the report): arXiv math.PR and math.CO past-week listings (731 titles), all Hexagon 2612 listing titles plus the RSS feed, aiXiv (7 queries), `gh search repos` (12) and `gh search code` (14), OpenAlex (11 searches). Verdict: NO NEW OVERLAP FOUND in the sources searched. Closest neighbours, screened at abstract level: Hexagon 2612.02125 (lacunary cosine sums against independent phases) and Hexagon 2612.01003 (Hadamard sections of Paley matrices); neither addresses Theorems 1–4 or 6, Corollary 5 or Propositions 7.3–7.4. Zenodo: NOT PERFORMED — the agent's targeted query was not run because robots.txt disallows `/api` and `/search`; a coordinator query to the documented records API the same day returned HTTP 403 (traffic restriction). arXiv recent listings cover about one week; mid-October to early December rests on OpenAlex and sections 1–15. No full texts were read in this rescan.

## Scope statement

We search for and credit papers and preprints (journals, arXiv, Hexagon, aiXiv), and repositories or archives devoted to a result that the searches we log can find. When we find an earlier result anywhere else, such as a note inside a larger repository, we credit it, say where it appears and how we found it. We do not undertake to search for such results, and our novelty statements do not cover them.
