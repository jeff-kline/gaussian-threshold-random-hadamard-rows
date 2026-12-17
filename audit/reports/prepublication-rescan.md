# Pre-publication prior-art rescan (2026-12-16/17)

Claude Sonnet 5.5, bounded, read-only except this file. Extends `audit/P1-SEARCH-LOG.md` sections 1-15 (not repeated). Clock at run: 2026-12-17 00:16 UTC. Client: `curl` with generic User-Agent `research-prior-art-check`, `gh`; no name or email sent. Python only via `~/.venvs/claude/bin/python -I`.

## Verdict: NO NEW OVERLAP FOUND (scoped to the sources below)

Nothing found in the sources searched, posted roughly 2026-10-15 to 2026-12-17 and emphasizing December, addresses Theorems 1-4, 6, Corollary 5 or Propositions 7.3, 7.4. Coverage is by title scan (arXiv, Hexagon), abstract or snippet (items below), and metadata search (OpenAlex). Nothing was read at full-text level. Three neighbours are listed so the owner can see why they do not overlap.

## Neighbours read at abstract level (none overlaps)

- Hexagon 2612.02125, "Short relations, cumulants and precise deviations for lacunary sums": lacunary cosine sums versus independent phases, tail correction factors and cumulants for frequency ratio tending to an algebraic number. Same neighbourhood as the cosine test and Gaposhkin/Levizov lacunary literature. It gives tail corrections for deterministic lacunary frequencies, not uniform Gaussian approximation over weights for random samples of an orthogonal array. No overlap with Theorems 1-6.
- Hexagon 2612.01003, "Hadamard sections of Paley matrices": Hadamard submatrices of the quadratic-character matrix, with a random-signs height estimate. Concerns finding Hadamard submatrices, not weighted CLTs; no overlap with Theorem 4, Corollary 5 or Prop. 7.3.
- arXiv 2612.20988 (math.PR), "First absolute moments of partial sums do not characterize the Gaussian law": independent copies, atomic law with E|S_n| = sqrt(2n/pi) for all n. Touches the sqrt(2/pi) constant of Theorem 2, but about i.i.d. sums, not sampled rows. No overlap.
- arXiv 2611.09010, "Walsh Analysis in the Twenty-First Century" (survey, 6 Nov): convergence, summability, universality; the abstract mentions "finite covariance calculations" but no weighted CLT or random sampling. Low-risk neighbour; its body was not read.
- Zenodo 10.5281/zenodo.25167831 ("optimal supports for k-wise independent bits", landing-page snippet) and 10.5281/zenodo.24812179 ("Gaussian moment matching and the largest admissible dimension", snippet): k-wise independence and moment matching respectively, in other settings. Both are snippet-level only (truncated); a full abstract was not obtained. No sign of overlap with the DGJSV-based remark or Prop. 7.4.
- aiXiv 2612.01949 / 2609.00254: asymptotic counts of partial Hadamard matrices (de Launey-Levin); unrelated to weighted sums.

Titles flagged on the listings and dismissed on title or abstract: Hexagon 2612.00933 (quantum permutation moments), 2612.01750, 2612.02093, 2612.02124, 2612.02730; arXiv 2612.22191, 2612.16727, 2612.17292, 2612.24099 (ergodic averages along lacunary sequences; Gaposhkin mentioned only in OpenAlex ranking).

## Query log

| # | Date | Source / exact query or URL | Result |
|---|---|---|---|
| 1 | 2026-12-17 | robots.txt: arxiv.org, hexagonmath.org, aixiv.online, api.openalex.org, zenodo.org | arXiv: `/list` allowed, crawl-delay 15 (obeyed, 16 s gaps). Hexagon: `/search`, `/api/query` disallowed (unused). aiXiv: `/api/v1` allowed. OpenAlex allowed. Zenodo: `/api` and `/search` disallowed (see rows 17-18) |
| 2 | 12-17 | arxiv.org/list/math.PR/pastweek?show=500 (and /recent?show=500, same 246 entries) | 246 titles scanned; 4 flagged, 1 read (2612.20988) |
| 3 | 12-17 | arxiv.org/list/math.CO/pastweek?show=500 (and /recent?show=500, same 485 entries) | 485 titles scanned; 0 relevant (Hadamard designs, OA, bent/Golay entries are unrelated) |
| 4 | 12-17 | arxiv.org/abs/2612.20988, 22191, 16727, 17292, 24099 | 5 abstracts read |
| 5 | 12-17 | hexagonmath.org/rss/all | 50 items (latest 2026-12-17 00:00Z), titles scanned, none relevant |
| 6 | 12-17 | hexagonmath.org/list/2612?page=1..14 (page 3 needed one retry; 14 empty) | 2993 titles, keyword-filtered (hadamard, walsh, rademacher, orthonormal, sign, character, paley, CLT, gaussian, wasserstein, random subset, weighted sum, k-wise, Fourier, cyclic, Lean, fourth, moment, Berry, lacunary, Sylvester); ~270 hits, about 12 read at title level, 7 at abstract level (hexagonmath.org/ID pages) |
| 7 | 12-17 | aixiv.online/api/v1/papers?q=random+Hadamard+rows+Gaussian | 8 papers, none relevant |
| 8 | 12-17 | ...papers?q=Walsh+central+limit+weighted+sums | 2 papers; 2611.03103 (Hadamard phase geometry), unrelated |
| 9 | 12-17 | ...papers?q=Paley+matrix+central+limit | 1 paper (2611.03103) |
| 10 | 12-17 | ...papers?q=uniform+Gaussian+approximation+orthogonal+sign+vectors | 15 papers, none relevant |
| 11 | 12-17 | aixiv.online/api/v1/frontier?q= (3 queries: Hadamard rows weighted sums; CLT random subset orthonormal sign functions; pair products fourth moment criterion) | no matching problem; nearest are partial Hadamard counting and Khintchine stability (2609.00100); unrelated |
| 12 | 12-17 | `gh search repos` x8: "Hadamard rows" Gaussian threshold; Walsh "weighted sums" CLT; "random Hadamard" Wasserstein; gaussian-threshold; Paley "central limit"; "random Hadamard rows"; Walsh "central limit" Lean; Hadamard "weighted sums" Gaussian approximation | 0 relevant. "gaussian-threshold" returned 15 unrelated image-thresholding repos. "random Hadamard rows" returned only the owner's own repo |
| 13 | 12-17 | `gh search repos` x4: Walsh central limit theorem; Hadamard central limit random subset; orthonormal sign functions central limit; weighted central limit Walsh Gaposhkin | 0 results each |
| 14 | 12-17 | `gh search code` x7 (unquoted): Hadamard rows Gaussian threshold; Walsh weighted sums CLT; pair products criterion Walsh; Paley central limit; random Hadamard Wasserstein; Walsh central limit Lean; Hadamard rows weighted sums normal approximation | 0 results each. Quoted-phrase variants (7) also returned 0. Control query `Walsh CLT` returned 2 unrelated files (rom1504/math) |
| 15 | 12-17 | OpenAlex `works?search=...&filter=from_publication_date:2026-10-01`: random Hadamard rows Gaussian approximation (962); Walsh functions CLT weighted sums (357); Paley matrix CLT random subset (113); orthonormal sign functions CLT subsequence (752); k-wise independent signs CLT (2913); random Fourier modes approximation sign function cyclic group (710); Lean formalization Walsh CLT (100) | top 8 each scanned by title; neighbours above; no overlap |
| 16 | 12-17 | OpenAlex, from 2026-10-15: Gaposhkin weighted CLT orthonormal system (1); BCG Gaussian approximation directions fourth moment (5); Gaussian approximation weighted sums rows of Hadamard matrix random sample (411); Sylvester Walsh matrix rows common product weighted sum normal (19) | top 6 scanned; no overlap |
| 17 | 12-17 | Zenodo `/api/records?q=` targeted query | NOT PERFORMED: robots.txt disallows `/api` (earlier log used it and disclosed this). Coverage substituted by OpenAlex rows 15-16, which index Zenodo DOIs |
| 18 | 12-17 | Zenodo landing pages `zenodo.org/records/{25167831,24812179,23593509}` (allowed) | 3 snippets read; no overlap. `/api/records/25167831` request was refused (non-JSON) and abandoned |
| 19 | 12-17 | arxiv.org/abs/2611.09010, 2611.08446 | abstracts read; no overlap |

## Limits

arXiv recent/pastweek lists cover about one week only, so arXiv from roughly 2026-10-15 to 2026-12-09 rests on OpenAlex metadata search (rows 15-16) and the earlier log. OpenAlex ranks by relevance; a work without these words in its title or abstract would be missed. `gh search code` returned nothing even for loose queries, so its null results carry little weight. Hexagon keyword filtering used titles only; 2612 coverage is complete for that month's listing at the time fetched (2993 works). No full texts read. Not a substitute for a human recheck of arXiv math.PR new submissions on the release day.
