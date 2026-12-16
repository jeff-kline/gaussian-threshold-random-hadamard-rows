# Cold check of the Gaposhkin and Morgenthaler credit sentences

16 December 2026. Process-separated read-only check (Claude Sonnet, fresh context) of six sentences added to `paper/main.tex` and `README.md` after the Gaposhkin comparison. The checker read the diff, the paper's Theorem 1 and Section 6, and the OCR text of the English translation of Gaposhkin (1966), Chapter I §5 and Chapter II §§1–2. Summary of its findings and their dispositions.

| # | Sentence | Finding | Label | Disposition |
|---|---|---|---|---|
| 1 | Extraction theorem for $\pm1$ sequences | Supported. Weak convergence to zero in $L^2$ is automatic (Bessel), and $g=1$ for $\pm1$ functions. Cite Theorems 1.5.1 and 1.5.5′. | documentation | Paper cites both and says the hypotheses hold automatically with $g=1$. |
| 1a | README version | Omitted the normalization $\sum a_i^2=1$ of a λ-matrix. | missing hypothesis | Added "with squared weights summing to one" and "unit weight vectors". |
| 1b | README "survey proves" | The survey states the general case and says its proof is as in Gaposhkin's paper [23]. | documentation | Now "Gaposhkin proved, and stated in general form in his survey". |
| 2 | Uniform $W_2$ deduction | Valid by contradiction; should be labelled as ours and say why weak convergence gives $W_2$ convergence. | gap (presentation) | Paper now says "We deduce the following uniform form, which [Ga] does not state", gives the contradiction and the second-moment step. README says what "uniform" means. |
| 3 | Morgenthaler credit | p. 47 credits Morgenthaler with Theorem 1.5.5′ for the special form (1.5.5)–(1.5.6); pp. 43–44 credit him without that restriction. | gap | Paper cited pp. 43–44 and 47 and said "at least for normalized partial sums"; superseded the same day by a direct citation of Morgenthaler's Theorem II (see below). |
| 4 | Theorem 2.2.13 | Supported, including the definition of $\Lambda_\sigma$. Weighted sums need unit coefficient vectors; "product" means product of Walsh functions. | missing hypothesis (minor), documentation | "unit coefficient vectors" added in §6.1; README says "pairs of functions with any given product". |
| 5 | $L_u$ and $B_2^{\oplus}$ | Same count: $w_nw_m=w_{n\oplus m}$, and unordered pairs $\lbrace x,x+u\rbrace$ correspond to solutions of $n_{k_1}\oplus n_{k_2}=u$ with $n_{k_1}>n_{k_2}$. | none | — |
| 6 | README novelty sentences | Both accurate; the Walsh "what is new" also covers the failure of normality for $s\le CD$. | sharpening | Added "and the resulting failure of normality for $s\le CD$". |

No misattribution was found.

## Morgenthaler credit (second check, same day)

After the author supplied Morgenthaler (1955), the paper and README cite his Theorem II directly. A second process-separated Sonnet check against the OCR text found no error: the restated hypotheses ($\sum_k a_k^2=\infty$, $a_N^2=o(a_1^2+\dots+a_N^2)$) are equivalent to his; one subsequence serves every such sequence; the limit is a normal scale mixture with $f$ built from the squares, so $f\equiv1$ for $\pm1$ functions. Volume 79 was taken from Crossref. Disposition: "real" and "on a finite interval" added to the paper's statement (documentation); the other optional wording suggestions were not adopted.

## Levizov credit (third check, same day)

A process-separated Sonnet check of the Levizov sentences against the Russian OCR text confirmed Theorem 1, Remark 2 and the first example of Theorem 2, and the top-block calculation. Findings and dispositions: (gap) Levizov's count is a total over blocks and is capped at $O(B^{1-arepsilon})$ — the paper now says "the total number ... up to a power less than one of the square root $B$"; (documentation) the pair example shows that the pair-count condition, not both conditions, is essential — fixed; (gap, scope) his theorem concerns prefix sums of infinite sequences — the paper now says "the finite analogue of his block condition fails by a factor of about $\sqrt k$"; (documentation) issue number and Russian original added to the reference; the English title "Lacunary Walsh series" was confirmed on Crossref. README wording aligned.
