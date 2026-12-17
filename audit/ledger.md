# Audit ledger

Each finding gets one label (error, gap, missing hypothesis, sharpening, documentation) and a disposition.

## Source-note audits (16 December 2026)

| Note | Stage 1 | Stage 2 | Priority | Record |
|---|---|---|---|---|
| Weighted threshold (Theorem 1) | NOT-BROKEN | VERIFIED | not anticipated in sources read | [reports/weighted-threshold](reports/weighted-threshold/README.md) |
| Random-row switching (Theorem 2) | NOT-BROKEN | VERIFIED | not anticipated in sources read | [reports/switching](reports/switching/README.md) |
| Sharp gap (Theorem 3) | NOT-BROKEN | VERIFIED | not anticipated in sources read | [reports/sharp-gap](reports/sharp-gap/README.md) |

Corrections found in those audits and their dispositions are in each folder's README. The drafting record of the assembled draft is [reports/draft-review-log.md](reports/draft-review-log.md).

## Assembled paper

| Review | Verdict | Record |
|---|---|---|
| Stage 1, isolated attack on the statement packet (SHA-256 e7c7e85e…) | NOT-BROKEN; report sealed, SHA-256 f64b05ffb3f660613376ac703b2d7aaa6e40b7a51daa05ffaf0c408ca7c0046d | [stage1-assembled.md](reports/stage1-assembled.md) |
| Stage 2, end-to-end proof audit of `paper/main.tex` (SHA-256 c7ea91c6…) | VERIFIED, including the new uniform bound $\max L_u\ge D/128$ of Section 6.1 and the constant $c(C)$; the forwarded Stage 1 suspicions are resolved in the report; nine documentation or optional findings, no gap; report SHA-256 bb01a6708c892b0e71a1c81de3d8945bcd3466d4e7c521dd6ac09da420d4265b | [assembled-paper.md](reports/assembled-paper.md) |
| Prior-work search on the assembled claims | no earlier statement of Theorems 1–3 found; device partly anticipated (history counting of Burstein, Iosevich and Krause); report SHA-256 972c4adf…, log SHA-256 9246a2e6… | [priority-assembled.md](reports/priority-assembled.md), [P1-SEARCH-LOG.md](P1-SEARCH-LOG.md) |
| Claims-consistency audit | no error or missing hypothesis; documentation and sharpening findings; report SHA-256 ef476c06… | [claims.md](claims.md) |

### Dispositions of the proof-audit findings

| # | Label | Finding | Disposition |
|---|---|---|---|
| 1 | documentation | Abstract says "within ε in distribution" rather than naming $W_2$ | Kept: the author chose this wording on 16 December 2026; it is implied by Theorem 1, which names $W_2$. |
| 2 | documentation | Abstract: "because the sample then contains many pairs" explains the failure only when $s\to\infty$; for bounded $s$ discreteness suffices | Fixed in the abstract and README introduction; the author approved the new wording on 16 December 2026. |
| 3 | documentation | Balls-into-bins sentence of Section 1.1 overstated what Gonnet and Raab–Steger cover | Fixed: sources scoped to their ranges, sparse range by the first and second moment method, link to Lemma $\max L_u\ge D/128$. |
| 4 | missing hypothesis (summary only) | "What can be reused" omitted hypotheses of the expansion and boundary lemmas | Fixed: $|T|=O(m)$, orthogonal subspaces, approximant count, weighted list bound, $\sum w_j^2\le3$ added. |
| 5 | documentation | Symbol collisions; new collision $a_0$ (inclusion constant vs $10^{-12}$) | $a_0$ in Section 10 renamed $\theta_0$ (5 occurrences, scoped to Section 10). Other collisions (F, I, $D_i$ vs $D$, $L_u$ vs $L$, q, e, R, B, M) are local and unchanged. |
| 6 | documentation | Role of AI accurate for the Section 6 strengthening only with this audit on record | This audit is on record. |
| 7 | documentation | Theorem 2: name $\epsilon\in\lbrace -1,1\rbrace^S$; mark the positive-density clause as outside the sparse regime | Fixed. |
| 8 | documentation | Section 11 numerics: local search gives lower bounds; densities | Fixed. |
| 9 | sharpening | Section 6.1 inequality can be stated with a smaller constant | Not applied; the stated inequality is correct. |

### Dispositions of the prior-work findings

| # | Finding | Disposition |
|---|---|---|
| 1 | Bobkov–Götze (2007) missing | Added to the paper (Section 1.5, bibliography) and README (both sections). DOI checked on Crossref. |
| 2 | Description of Bobkov–Götze (2004) possibly inaccurate (report had read only the abstract) | Checked against the paper itself (author's copy): Theorem 1.1 is as described. Added that such subsequences have full measure for suitable random selections. |
| 3 | Union bound over short descriptions related to Burstein–Iosevich–Krause | Credited in Section 1.4 and the README device bullet. |
| 4 | Second-order correlation condition belongs to the 2019 paper only | README fixed; the paper already had it right. |
| 5 | "on a uniform random sample of prescribed size" | Added to README. |
| 6 | "random spans" → "selected spans" | README fixed. |

### Dispositions of the claims-audit findings

| # | Label | Disposition |
|---|---|---|
| 1–3 | sharpening | "Equivalently" → "Consequently". The row length $n$ and "of order $2^m$" are left as in the approved introduction; Theorem 1 and the README bullet carry them. |
| 4 | documentation | ADMISSION scope sentence now distinguishes the separate mixture note from the paper's Proposition 4.2 and Section 8. |
| 5 | documentation | ADMISSION P1 row updated. |
| 6 | gap (citation pinpoints) | Gaposhkin pinpoint dropped ("surveyed in [Ga]"), README says we rely on Gaposhkin's survey; Raab–Steger theorem pinpoint dropped. Bourgain's Theorem 1 was read by the drafting review. |
| 7–9 | sharpening | README: Morgenthaler and Gaposhkin added to "What is new"; Bazarova–Berkes–Raseta wording matches the paper; Burstein–Iosevich–Krause credit reworded as in the paper. |
| 10 | documentation | Alon–Spencer added to README Earlier work. Orrick stays in the paper only. |
| 11 | documentation | README status reworded without process history. The paper header "Draft" stays until the tag, as in Paper II. |
| 12 | documentation | `date-released` and DOI are added after archiving, per the release route. |
| 13 | documentation | The unreproducible numerical observation was removed from Section 11; the rate question remains. |
| 2 (proof audit) | abstract | The Walsh "because" sentence replaced; approved by the author 16 December 2026. |

### Path redactions before the first commit

Local paths (home directory, scratch folder) were replaced by repository-relative paths or `~`, `<workspace>`, `<scratch>` in these files. No other text changed. The sealed hashes above are those of the unredacted reports.

| File | SHA-256 before | SHA-256 after |
|---|---|---|
| `audit/P1-SEARCH-LOG.md` | `9246a2e6c2b941eb2a62ca0493086d323a80412195ca33df5f32775d4a5093a9` | `88e648d030f8b4fd6e16ea5f0eec9c577a0cfab10bd6d5347e3ad5b0addee0d1` |
| `audit/work/stage2-assembled/wdiff.py` | `dc0a1db31a07015ad4aa08cffbf7c0f7d6f9c9b68e11ac16a3f4911701b540e6` | `57f954d294af7eb68d031099361f8282e7571b688b8816ea7bb644b4187ccc4d` |
| `audit/work/stage2-assembled/mdiff.py` | `9a5add8b4e6d6400d4dab1b5af5166059a8f3edfd6fc64b55c01575a70f2a690` | `ff2b69b5ed1a31a6bd8f7f5b1bdde3336193b72ad880307c51e36ebfc91a0c2a` |
| `audit/reports/stage1-assembled.md` | `f64b05ffb3f660613376ac703b2d7aaa6e40b7a51daa05ffaf0c408ca7c0046d` | `6a6075f2d86c06a37bbd9342e660c106a48ffc714d874deeea6052497affc675` |
| `audit/reports/assembled-paper.md` | `bb01a6708c892b0e71a1c81de3d8945bcd3466d4e7c521dd6ac09da420d4265b` | `c9e6417c0c7f293daa0b1676f5ca711098cf2d87335a8817126b2745e263dbc8` |
| `audit/reports/prose-pass-changes.md` | `d490093fd4a4035735f7db5a697d5740a9b3bdb79be1fba439b6355a510f3c2b` | `12039464c1f61513037a63d362fa83918c7f25fe28e60e80906624fea6556293` |

The scripts the reviewers ran are kept in [`work/`](work/).

### Cold check of edits after the claims audit

[claims-addendum.md](claims-addendum.md) (SHA-256 7757dd9fa2ce5a52ea2c8f3fc278c899690df1f6b6635d8a777d7ef23ddfb493): no error; four findings, all fixed in the paper and README.

| # | Label | Disposition |
|---|---|---|
| 1 | sharpening | Burstein–Iosevich–Krause: they record the predictions and corrections of a greedy approximation by short histories. |
| 2 | gap | Morgenthaler and Gaposhkin now credited \"according to Gaposhkin's survey\" in paper and README; first-person wording removed. |
| 3 | sharpening | Bobkov–Götze (2007): Theorem 1.1 (growing blocks) and Theorem 1.2 (blocks of length two, mixture of centered normal laws) separated. |
| 4 | documentation | Bobkov–Götze (2004): \"orthonormal sequence\". \"Process-separated AI reviews\" is the standard disclosure wording and stays. |

### Gaposhkin comparison (16 December 2026, later)

The drafting agent's comparison, [gaposhkin-priority-2026-12-16.md](reports/gaposhkin-priority-2026-12-16.md) (SHA-256 03ff3328fbdc43c5d40be8fa1ad986df7cf6a6aa29d87f6651b8b0e6a0bebef0), recommended expanding the credit. The coordinator checked its readings against the Math-Net PDF (see [P1 log, section 11](P1-SEARCH-LOG.md)) and added credit sentences in Section 1 (mechanism paragraph and *Choosing a subsystem*), Section 6.1 and the README. A cold Sonnet check, [gaposhkin-credit-check.md](reports/gaposhkin-credit-check.md) (SHA-256 d2f7efeb8b2f1a0d7d14f53e8a800502398abfb4a64416c3c150f2c941703c0b), found no misattribution; its gaps, missing hypotheses and documentation findings were all fixed. No theorem or proof changed. P1 stays PARTIAL; the author's earlier acceptance predates this comparison.

Morgenthaler (1955), supplied by the author, was then read and his Theorem II cited directly in place of the credit through Gaposhkin's survey; a second cold check found no error (see the second section of [gaposhkin-credit-check.md](reports/gaposhkin-credit-check.md)).

Levizov (1992), found by the drafting agent's follow-up search ([note](reports/gaposhkin-walsh-extensions-2026-12-16.md)) and read by the coordinator in the Russian original, is now credited in Sections 1 and 6.1 and the README; a third cold check found two gaps and two documentation points, all fixed (see the third section of [gaposhkin-credit-check.md](reports/gaposhkin-credit-check.md)). Gaposhkin (1971), Part II, was read and recorded in the P1 log. No theorem or proof changed.

### New title, abstract and introduction (16 December 2026, later)

The author approved the title *Uniform Gaussian approximation for weighted sums of random Hadamard rows* and a new abstract ([record](approved-prose-2026-12-16.md)). The paper's abstract, the first three paragraphs of its Introduction, a remark after Theorem 1 (equivalence of $W_2$ and distribution-function convergence for these sums) and the README introduction were updated. A cold check ([retitle-claims-check.md](reports/retitle-claims-check.md)) found no mathematical error; three gaps and the documentation points were fixed. No theorem or proof changed.

### Sparse-Walsh remark and final consistency read (16 December 2026, later)

The author accepted P1 as PARTIAL again and approved a remark after Theorem 1: for Walsh matrices and $k=N^{o(1)}$ the sufficient direction also follows from bounded independence (Diakonikolas et al. 2010). A final cross-surface claims-consistency read ([final-claims-consistency.md](reports/final-claims-consistency.md)) verified the remark step by step and found no error, gap or missing hypothesis; four of five documentation touch-ups were applied and one kept with reason. No theorem or proof changed.

### Theorem 4 and the cosine converse (16 December 2026, latest)

The author approved folding in Theorem 4 (arrays with nearly orthogonal pair products; Paley matrices of the first kind as Corollary 5; the type II obstruction as Proposition 7.3) and replacing the central-limit proof of Theorem 1's converse by a cosine comparison of two sign rules, which gives $c(C)=3\alpha_C^2/64$. Evidence: an isolated failure search on the statements ([paley-stage1](reports/paley-stage1.md): no counterexample), a proof audit of the scoping argument ([paley-stage2](reports/paley-stage2.md): VERIFIED), and a cold proof audit of the written Sections 6.2 and 7 ([section7-audit](reports/section7-audit.md): VERIFIED, no correctness errata); review record and dispositions in [paley-review-record](reports/paley-review-record.md); the argument as first written is kept in [audit/inputs](inputs/paley-threshold-scope-2026-12-16.md). The abstract paragraph, introduction subsection, roadmap and README changes were approved by the author ([record](approved-prose-2026-12-16.md)); the abstract adds "with $\delta>0$ fixed" to the approved paragraph for an exact quantifier.

### Theorem 6 and Proposition 7.4 (16 December 2026, latest)

The author approved folding in a criterion by products of pairs (Theorem 6: necessity for every $k=o(N)$, sufficiency when $\log(N/s)=O(\log(N/k))$) and a moment-matching example (Proposition 7.4) showing that no condition on moments of order at most four decides the question for nearly linear samples, and then freezing version 1.0.0 to further extensions. Evidence: isolated failure search ([structural-stage1](reports/structural-stage1.md): NOT-BROKEN), proof audit of the source argument ([structural-stage2](reports/structural-stage2.md): VERIFIED, five optional errata applied), cold audit of the written Section 7.4 ([section74-audit](reports/section74-audit.md): VERIFIED, errata E1–E6 fixed); record and hashes in [structural-review-record](reports/structural-review-record.md); source argument in [audit/inputs](inputs/structural-criterion-2026-12-16.md). Lean round 2 machine-checks the finite part of Proposition 7.4 for every admissible $t$ (CI run 49928966598). Prose approved by the author ([record](approved-prose-2026-12-16.md)).

### History rewrite before public visibility (16 December 2026, latest)

Before any public step, a scan of every commit found a line of private assessment in an audit README and local scratch-script paths in four audit reports. With the author's approval the history was rewritten with `git filter-repo` (that line removed, the paths replaced by "[local scratch path redacted]"; no other change), the previous private repository was renamed with the suffix `_DELETE_ME_` for the author to delete, and the rewritten history was pushed to a fresh private repository under the original name. Commit identifiers before this entry differ from those cited in earlier records (for example CI runs were made on the earlier identifiers); the content of every tracked file is unchanged apart from the five redacted lines. A cold review then found that Section 7.4 said no fourth-moment condition "is sufficient"; it now says no such condition can be both necessary and sufficient, which is what Proposition 7.4 shows.
