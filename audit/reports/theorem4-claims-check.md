# Theorem 4 claims-consistency check (cold, read-only)

Verdict: no error and no missing hypothesis in the theorem statements or proofs I re-derived; 1 gap in the reader-facing prose (abstract/README overstate Paley type II), 5 documentation items.

Verified: cosine converse algebra (E_B-E_A, constants l(l-1)/(8s^2), alpha_C cases, 3alpha_C^2/64, atoms bound sqrt(pi)/(4(s+1)), 1/(2(s+1))); C_H=6 arithmetic and Weil use; Prop 7.3 (E L, variance, fraction 1/2-s/(2N), Kolmogorov 1/4-s/(4N)); N^{3/5}, N^{-3/10}, ceil(log N) comparison; labels vs build/main.aux (Thm 4 = 1.4/Sec 7; Cor 5 = 7.3 Paley; Lemma 7.1 local; Prop 7.3; Secs 8-11 cyclic; "Five statements" = Lemmas 2.2, 2.3, 2.4, 3.1, 7.1); E|X| proof retained in 6.2 for Theorem 2, cosine for Theorem 1; Harper matches Theorem 1 of his paper (A>0 fixed, Legendre, sequence of primes); no "three results"/"Theorems 1-3" in paper, README, CITATION.cff; no process words in paper/README intro; no README math pitfalls found (no backslash-punctuation, no \operatorname, no math glued to letters).

## Findings

1. GAP (abstract + README intro, same sentence). "Paley matrices of the second kind contain matched pairs of rows, and for them it is not enough." Proposition 7.3 needs k/sqrt N -> infinity (and k=o(N)); for k <= N^{1/2-c} Theorem 1 gives that s -> infinity does suffice (D bounded). The README Theorem 4 bullet states the hypothesis correctly; the abstract does not. Fix: "...and for them, once k/sqrt N tends to infinity, it is not enough."

2. DOCUMENTATION (abstract, README intro, README Theorem 4 bullet). The Walsh-versus-Paley comparison (N^{-3/10} vs (log N)^{-1/2}; s >> N^{3/5} vs s=ceil(log N)) does not say the two families are taken along their own orders (N=2^m; N=q+1, q=3 mod 4). Paper 1.4 and 7.3 say so. Fix: add "each family along its own orders."

3. DOCUMENTATION (abstract). "it is enough that the largest coefficient tends to zero" omits that the nearly-orthogonal condition is a quantitative bound |E h_i h_j h_l h_r| <= C_H/sqrt N and that k -> infinity, and that the conclusion is in probability. Acceptable as a summary because the sentence begins "If the entrywise products of disjoint pairs are nearly orthogonal"; optionally write "bounded by a constant over sqrt N".

4. DOCUMENTATION (paper 1.4). "On Walsh matrices s must be larger than N^{3/5}". The converse gives failure for s <= C D for every fixed C, so the correct statement is "of larger order than N^{3/5}" (README says s >> N^{3/5}, correct). Fix the paper phrase.

5. DOCUMENTATION (ADMISSION.md). Scope line says Theorems 1-4, but the P1 row says "no earlier statement of Theorems 1-3" and does not mention the Paley search (audit/reports/paley-priority.md: Davenport-Erdos, Perret-Gentil, Harper, Lamzouri); the A1 row says "three source notes" and lists the assembled-paper audit as covering Section 6.1 only; the Theorem 4 / cosine / Section 7 evidence is only in audit/ledger.md (lines 106-108). Fix: extend both rows to Theorems 1-4 and cite paley-priority, paley-stage1/2 and section7-audit. README status line ("reviews first of each result and then of the whole paper") should be true for Theorem 4 at freeze; confirm a whole-paper pass after the fold-in.

6. DOCUMENTATION (README). The claim table lists Theorems 1-3 only; add Theorem 4, Corollary 5, Proposition 7.3 ("proved on paper"). Device bullet says Theorem 3 uses "Sections 8-10"; layout line says 8-11. Make consistent (8-11; Section 11 holds the lower-bound half).

7. DOCUMENTATION (paper 1.5). "Two arguments do most of the work in both problems" predates four results; use "in these problems". README "Earlier work": "Harper showed that normality can fail for intervals of nearly linear length" is correct but loses the paper's precision; consider "length q/(log q)^A, for the Legendre symbol along some primes".

8. DOCUMENTATION (freeze). VERIFICATION.md hash e08ed17a... for paper/main.pdf and MANIFEST.sha256 entries for main.pdf/main.tex do not match the working tree (main.pdf is f665e874...). Expected for a draft; regenerate at freeze.

Novelty labels: correct in abstract-adjacent text, README What is new and paper 7.3 (Theorem 4 new only for random polynomial-size samples with weights chosen after sampling; deterministic N^{o(1)} sets credited to Davenport-Erdos and Perret-Gentil).

## Dispositions (coordinator, 16 December 2026)

- Gap, Paley second kind in the abstract and README introduction: now "for them it is not enough once $k/\sqrt N\to\infty$". Fixed; shown to the author.
- Walsh "must be larger than $N^{3/5}$": now "of larger order than". Fixed.
- Abstract and README comparison not saying "each along its own orders": kept; the paper's introduction and Section 7 say it, and the abstract names each family separately.
- Abstract omitting the quantitative condition: kept as a summary, as the report allows.
- "both problems" in Section 1.5: now "all of these problems". Fixed.
- ADMISSION P1 and A1 rows: extended with the Paley search and the Theorem 4 evidence. Fixed.
- README claims table: row added for Theorem 4, Corollary 5 and Proposition 7.3. Fixed.
- Device bullet "Sections 8–10" against the layout line "8–11": both correct; the bullet names the sections with the grouping and the torus estimate, and the layout line includes Section 11. Kept.
- Hashes: regenerated at the commit.
