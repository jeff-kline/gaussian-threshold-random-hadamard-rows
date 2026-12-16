# Cold claims check of the new title, abstract and introduction

16 December 2026. Process-separated read-only check (Claude Sonnet, fresh context) of the approved title and abstract (paper and README), the first three paragraphs of the Introduction, the remark after Theorem 1, and the README definition of $D$, against Theorems 1–3, Lemma `lem:load`, Section 6.2 and Section 1.5. No mathematical error was found.

| # | Item | Finding | Label | Disposition |
|---|---|---|---|---|
| 1 | Remark after Theorem 1 | Correct: for second-moment-one laws, $W_2$ convergence, weak convergence and (Pólya) uniform convergence of distribution functions coincide; valid through sequences, not as an inequality. Uniformity over arrays should point to the diagonal argument. | gap (minor) | Added "as in the diagonal argument of Lemma `lem:diag`". |
| 2 | "For a guarantee valid for every orthogonal sign array, the largest coefficient must be small compared with $D^{-1/2}$" | Necessity is proved only along $N=2^m$. | gap | Introduction now says "at least along the orders $N=2^m$". The approved abstract says "sharp for Sylvester–Walsh matrices", which are of order $2^m$; unchanged. |
| 3 | $k\sim\sqrt N$ example | Correct. | none | — |
| 4 | Pairs at the threshold | Matches Lemma `lem:load` and §6.2, including $s$ larger than the paired part. | none | — |
| 5 | Signed sums and cyclic sentences | Faithful to Theorems 2 and 3. | none | — |
| 6 | "Extending an earlier result of Morgenthaler, Gaposhkin showed …" | Matches §1.5; Gaposhkin's general theorem covers arrays for bounded systems, stated here for sign functions. | none (nuance) | Approved wording kept. |
| 7 | "Finding those pairs … is the step added here to Levizov's construction" | Reads as the only addition; §6.2 also builds the failing sum. | gap | Now "What is new in this direction is the proof that a random sample contains enough such pairs, and the resulting failure of normality for every $s\le CD$", matching the README. |
| 8 | Consistency | ADMISSION punctuation and stale "for now"; README $D$ sentence broke a colon-introduced list; stale old title in `audit/claims.md` and `audit/RELEASE-PLAN.md`. | documentation | Fixed: ADMISSION sentence rewritten; the $D$ definition moved to the end of the README introduction; superseding notes added to the two audit records (history kept). |
