# Review log for the first manuscript

16 December 2026 · private working copy · source (working-notes file `manuscript.md`, not in this repository) · reading PDF (working-notes file `manuscript.pdf`, not in this repository) · statement-only packet (working-notes file `statements.md`, not in this repository)

**For the coordinator.** Send only the statement packet to an isolated examiner. Give the manuscript to a separate proof reader and to the priority reader. This log contains the previous findings. Keep it from the isolated examiner until findings have been recorded. The manuscript and every change in it are unaudited as a work. I wrote and integrated the draft. I did not commission independent review. No theorem here has a claimed formal verification or a claimed human review.

**Scope.** One article, with Theorem 1 as the mathematical lead. Theorem 2 is the main application and a separate sharpness example at positive density. Theorem 3 is the second application of the proof method. It does not follow from Theorem 1. Keep them together for this review because §§2.1–2.3, the normal identity and the coefficient-scale argument are materially shared. A reader interested just in the threshold can stop after §6. A reader interested in cyclic groups can go from §2 to §7. If the exposition is later split, both parts need those tools. No claim of resolution of an externally posed problem, priority, grade or release readiness.

## Provenance

The handoff (working-notes file `../handoff-draft-2026-12-16.md`, not in this repository) and the later coordinator digest (working-notes file `../audit-findings-for-paper.md`, not in this repository) governed scope. I read the three audit summaries and full reconstruction reports with their addenda. The summaries record an internal isolated failure search followed by proof reconstruction in the same model family. The three input notes matched the named frozen copies byte for byte. The draft directory is outside a Git checkout. Preserve a copy of the reviewed bytes before revising.

| Text | Audited source SHA-256 | Stage 2 with addendum SHA-256 |
|---|---|---|
| [Weighted](../inputs/weighted-switching-threshold-a7f30ba6-audited.md) · [report](weighted-threshold/stage2-proof-audit.md) | a7f30ba65e99d22fbf79edbec4977b0d11338f37395e6d05bbdc47e614dc4fae | 5333ed3ea0c386ff050a070f64d1af6531fb3015a04258b215b6e2b899e4b5d9 |
| [Switching](../inputs/random-row-switching-d9e600ef-audited.md) · [report](switching/stage2-proof-audit.md) | d9e600efe04eeca412af23ef289161531fca619bb42bbd2452f1eb1bb998ea6a | 7b679c6166ceb4565fdbdc8246b93e23cbf2057a400151fa192111f7730009a4 |
| [Gap](../inputs/sharp-gap-6a41adde-audited.md) · [report](sharp-gap/stage2-proof-audit.md) | 6a41addeac8af1e3871b5a2073ccea28cba7cecf88a9805747ec7819f3387b01 | 77ffce79e6968a4cc3c0d6a00406d5b4421864e9f8345aebb5f6094b1514e744 |

**Internal credit.** The short description, omitted-label prediction and product arguments grew out of the author's compression (working-notes file `../compression.md`, not in this repository) and stability (working-notes file `../stability.md`, not in this repository) notes. The exponential predictor, conditional mixture and dyadic boundaries are in the gap and switching notes. The weighted argument combines them with the optimized trace parameter and the disjoint-prefix device. These private notes are provenance, not cited as published papers or assumed as black boxes. The three related releases in §1.5 use the local CITATION.cff version DOIs. In particular [K2] uses 25263931 from v1.1.0, later than 25249135 in the old overview. None of their formal results is evidence for this manuscript.

## What changed mathematically and where to attack

| Draft | Dependency and fresh review point |
|---|---|
| §§1.2–1.3 | Added the iid comparison using bounded differences, and the centered sign correlation identity. Check the squared sensitivities $kn(2/(n\sqrt k))^2=4/n$, the two optimizations and the use of the symmetric frequency set only in the identity. Equation (4) uses uncentered signs. |
| §2 | Lemmas 2.1–2.4 combine special cases from all three notes. Check the order of choosing descriptions and samples, the size of the union in (6), the restriction of the projection in (8) to $T$, uniformity in the multiplier, and the $W$-independent constant in (11). The earlier notes do not state these exact common lemmas. |
| §3 | Lemma 3.1 combines the bounded-real-system normalization with the weighted note's free exponential parameter. Check the factor $K^2$, ordered pairs, positivity and dimension removal. For sign rows the connection with [BCG2] is by the two Gram operators of the same synthesis map. The last paragraph is an added direct $L^4$ consequence. |
| §§4–5 | Lemma 4.1 allows a disjoint prefix of comparable length. Proposition 4.2 allows overlap only with a short auxiliary sum at full sample scale. The latter is from the audited switching source, not the separate mixture-extension file. Verify that an additive approximation error never accumulates over a growing number of runs. |
| §§6.1–6.2 | **Strengthening for E17.** The source proves a matching load when $D\to\infty$ and invokes quantization for bounded $s$. A bound on $s$ can itself be arbitrarily large among sequences with the same $C$. To justify dependence only on $C$, I supplied the uniform version $\max L_u\ge D/128$. For $\mu<H$ and $R<32$ any one edge suffices. For $R\ge32$ take $r=\lfloor R/16\rfloor$, use $H/\mu\le N^{1/32}$ and $(1+8r/\mu)^2=O(N^{1/16})$ in the four-cycle calculation. Recheck this modification and the compactness argument at (17). This stronger explicit lemma needs its own review. |
| §6.3 | Use the full square Walsh array only here for column orthogonality. The sample law is transferred by common ordering. No optimality claim at positive density. |
| §§7–8 | The cyclic argument uses hereditary (7) from relation counts, not the row operator bound at the full sample size. Check the seed count, the common subsequence of variances, fixed-stage deletion, the gridded predictor and the coin-dependent exceptional list. In (20) the top-list complement follows directly by summing at most $m$ entries bounded by total energy divided by $A_0m$. |
| §§9–10 | Check disconnected Haar components, truncation of normalized runs, and the two orders of tail limits in (26). Only fourth moments of limit laws enter (24). The added ternary comparison has distinct regimes on the two sides of $1/2$. |

## Corrections accounted for

### Weighted audit

| Items | Disposition |
|---|---|
| E1, E16, E17 | §§1.1–1.2, 6.1–6.2. Necessity on Sylvester–Walsh $2^m$, separation depending on $C$, score example only for $s\to\infty$. Uniform normality implies score control. The converse is not asserted. The maximum for the entire $k$-set has no $s$ in it. We avoid extending that upper bound below threshold to every adaptive $s$-subset. No rates. |
| E2–E4 | §3, (12). Projection for signs, trace with identity removed, recursion at large $N$, split, Markov at $20K^2H/\theta$, $1.6D$ comparison and simultaneous sublist estimates. |
| E5–E6 | §4.1. $C_0m$ bounds the combined support. The retained set plus exact flags has size at most $(2C_0+1)pm$ on good coins. Leading constants independent of $p,A,\rho$. The geometric sum appears before (14). |
| E7–E8 | §2.2 and (14)–(15). Coin variance to degree $d$, pair overcount, factorial tail, diagonal identity for signs, vector $c$, omitted pairing, exceptional labels and bad coins. |
| E9–E10 | §5, (16). Taylor cancellation with $F''=-t^2F$, uniform integrability, bounded initial runs and explicit telescoping product. |
| E11, E15 | §§6.1–6.2. Equal-shift intersection, four-cycle counts, constants, two column laws and a normal-density proof of finite quantization. |
| E12–E14 | §§2–6. $d\le2D$, Cauchy–Schwarz across labels. Use $\Pi_T$ for projection, $Q$ for the running operator sum, $M_0$ for matching size, $I_C$ for independent indicators, $A_0$ for the list multiplier when there is an auxiliary sum. Symbols local to different sections are reintroduced. |

### Switching audit

Items 1–3 are in §3. The stronger exponential Markov argument replaces the expected-norm version and implies its high-probability conclusion since $D=o(k)$. Item 4 is in §§4.1–4.2, with explicit deterministic parameter dependence and the $r\log(eN/r)$ cost. Items 5–7 are in §2.2 and (14)–(15), with the bounded-system changes in §4.2. Items 8–9 are in Proposition 4.2 and the separated symbols for split, count and lists. Items 10–12 are in §§1.1–1.2 and 6.3. The positive-density counterexample is for orders $4^m$. Both extremes come from uniform $W_2$. No numerical rate fit appears. The unrelated arXiv citation was removed, and [AS] is bibliographic.

### Gap audit

| Items | Disposition |
|---|---|
| 1 | (24) uses $4\cdot3\sqrt{12}=12\sqrt{12}<42$. The three comes from the sum of block weights. In §10 the checks are $420\sqrt{v_0}=0.0042<1/32$, $4(d_0+b_1)+12a_0^2<a_0$, $1280\cdot42\sqrt{b_1}=0.0005376<1/2$, $64d_0<\eta b_1/2$, $(1-\eta)b_1/100>d_0+\eta b_1$. No finite sample size. |
| 2–5 | §§8.1–8.3. Equation (19) gives $\tau_r$. Oversized components are split for variance bookkeeping, then their vertices are deleted once for the fixed-stage estimate. The rule allows at most $pm$ auxiliary labels. Limits are stated following (21). |
| 6–8 | Separate $\mathcal D$ for shifts, $A_0$ for list length factor, $m_f$ for mean, $k_*$ for rank cut, $b_0$ for harmonic count. §7.1 keeps the looser valid odd-tail estimate and justifies disjoint-request covariance. §2.1 proves the weight bound from inclusion probabilities. |
| 9 and addendum | Theorem 3 is cyclic for fixed $\gamma$. §§7.2, 8, 9 and 10.4 give the minor argument, order-two example, fourth-moment spike and ternary cases. We use the lower bound from the point zero alone, sufficient to show divergence for $\gamma<1/2$. No blanket bounded-exponent claim. |

## P1. Prior art remains open

This is a comparison of identifiable statements for drafting. It is not a comprehensive search or an adjudication of priority. All searches here are dated 16 December 2026. Earlier logs are [switching](switching/priority-search.md), [weighted](weighted-threshold/priority-search.md), [gap](sharp-gap/priority-search.md) and erasure (working-notes file `../priority-erasure-2026-12-16/priority-search.md`, not in this repository). I checked all five hashes in the source packet (working-notes file `../source-comparison-2026-12-16/README.md`, not in this repository). The fifth PDF on sparse signal recovery is background for a possible companion.

| Sources | Evidence used and limits |
|---|---|
| [Bo], [BG], [Ga], [Mo] | Added close comparisons from [Bobkov, Theorems 1.1–1.2 and §5](https://www-users.cse.umn.edu/~bobko001/papers/2004_Concentration_of_norm.sums.pdf), [Bobkov–Götze, Theorem 1.1](https://www-users.cse.umn.edu/~bobko001/papers/2003_TVP_Eng2004_BG.pdf), and [Gaposhkin, §1.5](https://www.mathnet.ru/links/cdde52952e29cd523f5328c612da2a40/rm5939_eng.pdf). Equal positive weights on typical subsets and weighted CLTs on extracted subsystems are essential credit. Morgenthaler attribution via Gaposhkin and bibliographic index. Check the original and descendants for finite uniform selection theorems. |
| [BCG1], [BCG2], [Ba], [GMPT] | Local texts, targeted theorem and definition checks. See in particular [BCG2] (1.3), [Ba] Theorem 1.6 and [GMPT] journal p. 1091. Use the specific versions in the bibliography for numbering. Compare published versions before release. |
| [BBR], [Bou], [Ta], [BIK1–3] | Checked [BBR Theorem 1, (1.4)](https://real.mtak.hu/83524/7/paper_MTMT2.pdf) and [Bourgain Theorem 1](https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/6430-11511_2006_Article_BF02392838.pdf). Talagrand via GMPT. BIK at arXiv abstract level here, plus the earlier reader's theorem comparisons for the last two. Compare their short-description arguments directly in the next priority pass. |
| [AS], [BS], [FS], [Or], [Ro], [K1–3] | Switching references distinguish unbalancing, square extremal play, closed-quadruple transformations and bent functions. Local release metadata for the author's three background items. No claim of extending their formal work. |
| [AW], [Bh], [Br], [Fo], [GN], [Go], [Ho], [Li], [Mc], [RS], [St], [Ti], [Tr] | Method credit and background. Bibliography is provisional. Some details were checked against publisher records, others against the audit citations. Check exact theorem locators, editions, titles, pagination and links before publication. In particular the occupancy comparison is an analogy only. |

**Search record.** Web queries included the following strings. Published titles and identifiers linked in the bibliography also served as direct lookups.

- “Bobkov random subcollections orthogonal random variables central limit theorem sampling k subset typical distributions”, “weighted central limit theorem orthonormal systems universal subsequences lacunary Gaposhkin all coefficients randomized subsequence”, “orthogonal subsystems central limit theorem random subsequences k Bobkov optimal all coefficients uniform”, “Morgenthaler central limit theorem orthonormal systems 1955 title”.
- “random frequencies Fourier concentration Boolean functions cyclic groups random sets Lambda p Bourgain Talagrand”, “Bourgain bounded orthogonal systems Lambda p 1989 theorem Talagrand random subsets norms”, “Michel Talagrand Selecting characters Bourgain theorem 1998 embedding Lp orthogonal systems sets 1998”, “Burstein Iosevich Krause 2610.39025 2609.22568 bounded orthogonal selection arxiv”.
- “Brown Spencer Fishburn Sloane switching game Gale Berlekamp unbalancing lights Alon Spencer references”, “Gale Berlekamp switching game rectangular asymptotic constant sqrt 2 pi unbalancing lights n m random rows optimal”, “Gale Berlekamp game rectangular unbalancing ±1 matrices asymmetric optimal constant pi arxiv”. The balancing variant arXiv:2108.09290 minimizes absolute imbalance, a different optimization.
- Method and metadata lookups used author and title terms for Brown–Spencer, Alon–Spencer, Raab–Steger, Gonnet, Tikhomirov, Gaposhkin, Bobkov, Barthe, Forster, Bazarova–Berkes–Raseta, Orrick, Rothaus, McDiarmid, Ahlswede–Winter and Tropp.
- Workspace text search across **/sources/** and **/clones/** excluding .git, .venv, .lake and node_modules, using weighted central limit theorem, typical weighted sums, random frequencies, random orthonormal systems, random Walsh submatrices, Gale–Berlekamp, random subsets of bounded orthonormal systems, Bobkov–Götze and Gaussian column sums or mixtures. Hits included the December 9 ingredient and skew reviews, December 14 problem and rigidity sweeps and December 6 Ryser material. The excerpts mainly concerned full-matrix glow, optimization, complexity or unrelated mixtures. No inference from silence, and the grep did not inspect binary documents.

**Still outstanding.** The five priority reads requested by the coordinator should be full comparisons of Banica, GMPT, BIK 2610.39025 and both BCG papers against the assembled draft. Also check BBR, Gaposhkin, Bobkov, Talagrand, the lacunary literature including Aistleitner–Berkes, and random additive representation counts. Run the release-standard search across journals, recent preprints, AI research venues, GitHub repositories and code, Zenodo, citing papers and local archives before any novelty wording. That independent lane is deliberately separate from this draft.

## A1 and R1. What is ready

The paper is ready for the next internal proof and priority reviews. It has no computational hypothesis. The build is a presentation check only. The author should reconsider the title and the balance of the two applications after the next examination. A cross-provider review remains outstanding.

There is no new release repository, tag, deposit, external communication or release decision. The AI disclosure describes only what occurred. Update it for the actual review record if a release is later prepared. No earlier notes or released repositories were edited.

The switching curve, weight profile, mixture extension, erasure results, compression and stability theorems, beyond-half growth and Walsh repair threshold are excluded. No closed audit of the curve was found here. In particular no table entry is imported at $16L$ (digest reports 0.7829 versus 0.7776). A future inclusion needs an adjudicated source and a new check of the assembled manuscript. GMPT Lemma 4 and BIK are cited for context. Detailed recovery comparisons including Błasiok–Lopatto–Luh–Marcinek–Rao belong with the erasure work.

## Reproduction

From this directory, the following commands check the input sources and build the reading copy. Ruby 2.6.10, pdfLaTeX from TeX Live 2021 and Poppler were available locally. The Ruby converter supports this manuscript's limited Markdown syntax. Keep heading numbers and equation tags explicit. The PDF contains build metadata, so its hash identifies the delivered copy only. Use the Markdown hash as the primary audit target.

~~~
cmp ../random-row-switching.md ../audit-switching-2026-12-16/random-row-switching-d9e600ef-audited.md
cmp ../weighted-switching-threshold.md ../audit-weighted-threshold-2026-12-16/weighted-switching-threshold-a7f30ba6-audited.md
cmp ../sharp-gap.md ../audit-sharp-gap-2026-12-16/sharp-gap-6a41adde-audited.md
(cd ../source-comparison-2026-12-16 && shasum -a 256 -c sources.sha256)
shasum -a 256 manuscript.md statements.md build.rb manuscript.pdf
ruby build.rb
pdfinfo manuscript.pdf
pdfinfo -dests manuscript.pdf
pdfinfo -url manuscript.pdf
pdftotext -layout manuscript.pdf -
~~~

The build completed twice per run with no box, missing-character or citation warnings on the delivered version. The PDF has 25 pages, 35 bibliography targets and 25 external link annotations. Selected pages were rendered and inspected. Links have not all been independently followed.


### Delivered SHA-256 values

~~~
0faad0e77b548964482cea6d1baf7620fe56757e598982ee9fb6b6c8d94e6d93  manuscript.md
e7c7e85ef1e73cee9b599bf58b47ee641cd6d0657a2629b881d10a139ea9fe9f  statements.md
8fdbc334a1eb04500aff4299493f66c8c59ea9d2a74343b2073756b3a5a3ff35  build.rb
d1a397cb7ebe5ed83c44417f056d63a88ff22e534d4d584d1c38964f458dc95e  manuscript.pdf
~~~
