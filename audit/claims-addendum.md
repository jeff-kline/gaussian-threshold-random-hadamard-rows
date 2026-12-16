# Claims addendum (cold check of post-audit edits)

Date: 2026-12-16
SHA-256 paper/main.tex: b04f008f87d93b6faac57db95dc519e142b91b639ec03353756ab989cf6b52cc
SHA-256 README.md: d97a9bf65e67736b93d7348feb5a1ac07f0217b412429c53648d155f248a75d0

Verdict: no errors. Four findings, none blocking.

Checked and passing:
- Abstract "When s is large, the reason is ... many pairs with the same product": matches Section 6.2 (sec:smallmean), which uses l=min(floor(s/2), max L_u) same-product pairs, alpha >= min(1/2, 1/(128C)), for s->infinity and s<=CD. For bounded s the proof uses finitely many possible values instead (last paragraph of 6.2), so the "s is large" restriction is exactly right. Paper and README abstracts agree.
- BG 2004 "full measure" clause: bg2004.txt (remark after Theorem 1.2) says the index sequences form a set I with mu(I)=1 for certain probability measures mu (Bernoulli products). The paper's wording is supported, though the remark follows Theorem 1.2 and covers both theorems.
- BG 2007 Theorems 1.1-1.2 sentence matches priority-assembled.md: one index uniformly per block; blocks {2k-1,2k} for cosines; sqrt2 S_N => N(0,rho^2), rho arcsine; almost sure in the selection.
- BIK1 s2.4 / BIK3 s1.2 pointers match the report (union bound over update histories).
- Alon-Spencer s2.5 "Unbalancing lights" is the right section for the 4th edition; the paper's use (random-sign lower bound) is consistent with Brown-Spencer Part I.
- README "Consequently" for the +-1 approximation follows from eq:approx, 2-2E|X| -> 2-2kappa.
- Removed experiment sentence in the Open problems section leaves a well-posed question (kappa defined). Dropping "Theorem 1" from [RS] is safe. Paper and README sentences agree on BCG, GMPT, BBR, Brown-Spencer.

Findings:

1. sharpening. Paper s1.2 (the "How the proofs fit together" paragraph, line 154): "Burstein, Iosevich and Krause ... also record random selections by short histories". The report says BIK1/BIK3 record the predictions and corrections of a greedy approximation (BIK1: "update histories"; BIK3: "positions and labels of the corrections") and union-bound over those. The selection is not what is recorded. Fix: "also record the predictions made during a random selection by short histories of updates, and take a union bound over all histories". README's parenthetical ("a union bound over short histories of a random selection") has the same looseness; use the same fix.

2. gap (paper/README mismatch). README says "we rely on Gaposhkin's survey for this account" for Morgenthaler and Gaposhkin. The paper (s1.5 and bib) states "treats whole arrays of weights on a suitably extracted subsystem" with only "surveyed in [Ga]". The priority report lists Gaposhkin 1966 and Morgenthaler 1955 as not read, and the [Ga, s1.5] pointer as unverified; the paper dropped the section pointer, which is correct, but the paper still asserts the content. Fix: read Gaposhkin before release and restore a verified section pointer, or soften the paper to "as described in [Ga]". Use the same wording in both files. The README's "we rely on" is first-person process wording; prefer "as described in Gaposhkin's survey".

3. sharpening. BG 2007 sentence in the paper: "drew one index uniformly from each of a sequence of blocks; for the cosine system with blocks of length two they proved an almost sure normal limit whose variance is random". Theorem 1.1 needs |Delta_k|->infinity (limit N(0,1), or N(0,rho^2) when rho_N^2 => rho^2); length two is Theorem 1.2. The sentence is not wrong, but "almost sure normal limit whose variance is random" can be read as an almost sure limit of a random variable. Fix: "for almost every selection the sums converge in distribution to a normal law with variance rho^2, with rho arcsine-distributed for cosines and blocks of length two". README has the same phrasing; align.

4. documentation. README status line and line 48 say the proofs passed "process-separated AI reviews". This is process-history language, though it mirrors the predecessor-release convention and links to the ledger. The removal of "working notes" is good. If the repo rule bans process words in README, rephrase as "The proofs were checked by AI reviews recorded in the audit ledger." Also, the paper says "orthogonal sequence" for BG 2004 Theorem 1.1, whose hypothesis is orthonormal (EX_kX_j = delta_kj) plus (1.2)-(1.3); "orthonormal" is exact, in both files (the "no assumption on EX_n" remark in BG could be mentioned).
