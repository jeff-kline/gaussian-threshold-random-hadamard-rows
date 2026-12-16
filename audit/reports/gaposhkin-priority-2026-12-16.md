# Gaposhkin (1966) and the random Hadamard row theorems

Local priority note for the release agent · 16 December 2026

**Recommendation.** Expand the credit in the introduction and at the start of “A frequent product.” The passages checked give substantial precedents for two ingredients. Gaposhkin's weighted central limit theorem already implies uniform Gaussian approximation over diffuse coefficients on a suitable fixed sign subsystem. His Walsh criterion already identifies the multiplicity of a common pair product as decisive in a specific lacunary class. I found no statement in the passages checked that gives any of Theorems 1–3 in full.

**Where the distinction lies.** Theorem 1 asks what a uniformly sampled set of prescribed size supports, with high probability, across arbitrary finite orthogonal sign arrays. It identifies a threshold for the largest allowed coefficient and proves a matching obstruction on Walsh arrays. Keep these features together in the priority claim. Uniformity over weights, the use of $W_2$, and the XOR obstruction each have antecedents or elementary reductions.

## Scope and sources

I compared Jeffery Kline, *When are weighted sums of random Hadamard rows Gaussian?*, candidate §1 and the relevant proof statements, against selected passages of V. F. Gaposhkin, [*Lacunary series and independent functions*](https://doi.org/10.1070/RM1966v021n06ABEH001196), Russian Math. Surveys **21** (1966), no. 6, 1–82. See [Math-Net English edition](https://www.mathnet.ru/eng/rm5939) and [Russian original](https://www.mathnet.ru/rus/rm5939), Uspekhi Mat. Nauk **21** (1966), no. 6 (132), 3–82. Below, [Ga] means this survey. Pages refer to the English translation unless marked otherwise.

I used search-indexed text from Math-Net's English and Russian PDFs, checking key formulas against the Russian text. This was a targeted reading of the survey itself. Direct PDF retrieval did not yield a usable local copy. No page images were verified. The text extraction contains errors, so use the numbered statements for a follow-up check. I did not independently read Morgenthaler [48], the earlier papers cited by Gaposhkin, or the other outstanding P1 sources in this pass.

Candidate identifiers for reproducing the comparison

```text
HEAD           bf95453431091a4a428685a20da0794581dad031
paper/main.tex 40ee93dfcea148b586bc4ea9e6531b5bc1f54e0d5d5f16bc7b1c1b26709604f4
README.md      2325ce2d2141d8ba4acba4c182708084f4a56694b558e251b1e572806cc2600c
```

The two file digests are SHA-256. Line numbers below refer to that candidate.

## 1. What the extraction theorem actually gives

[Ga], Chapter I, §5, pp. 42–44, equations (1.5.1)–(1.5.2), (1.5.4), (1.5.1′) and Remark 1.5.1. The rows of a real $\lambda$-matrix satisfy
$$
\sum_j \lambda_{rj}^2\longrightarrow 1,\qquad
\sup_j|\lambda_{rj}|\longrightarrow 0.
$$
The weighted theorem quantifies over every such matrix on the chosen system. It gives convergence in distribution under normalized measure on each fixed measurable $E$ of positive measure. The limit has the law of $\sqrt{g(U)}Z$ with $U$ uniform on $E$ and $Z$ an independent standard normal. In particular $g=1$ gives the standard normal. The property passes to subsequences.

**Theorem 1.5.1, p. 44, equation (1.5.7).** The sufficient direction needed here says that weak convergence to zero in $L^2$ and weak convergence of the squares in $L^1$ to a density $g$ of unit mass along a subsystem permit further extraction for the weighted theorem. For an infinite orthonormal sequence of signs on $[0,1]$, Bessel's inequality gives the first condition and every square equals one. Thus a single extracted subsystem works with $g=1$. Theorem 1.5.5′, p. 47, explicitly states the extraction conclusion for uniformly bounded orthonormal systems. The sign assumption matters for specifying the variance.

**Textual caution.** In the cached English Theorem 1.5.1 the norm subscript and the quantifier before (1.5.7) read as $L^1$ and “every”. The Russian text gives $L^2$ normalization and existence of a subsystem. The sign application satisfies both normalizations and both weak conditions on every subsequence. No resolution of the discrepancy is needed for this comparison. Avoid asserting a printed erratum. The survey refers back to [23] for special matrices and omits the general proof here.

**Morgenthaler.** Read pp. 43–44 together with the paragraph immediately following Theorem 1.5.5′ on p. 47. The latter credits Morgenthaler [48] for the special case (1.5.5)–(1.5.6), normalized prefixes of one coefficient sequence with diverging squared mass and negligible largest normalized term. Attribute this through [Ga]. Keep the general matrix statement attached to [Ga] unless [48] is checked directly. This is a lower bound on what the attribution supports, without claiming a limit on what Morgenthaler proved. The Walsh discussion on p. 65 cites a different Morgenthaler paper, [94].

### A consequence for the novelty claim

Here is a deduction from [Ga], in the candidate's metric. Fix one good extracted sign sequence $(\psi_j)$. Then
$$
\lim_{\delta\downarrow 0}
\sup_{\substack{b\ {\rm finitely\ supported},\ \|b\|_2=1\\
                 \|b\|_\infty\le\delta}}
W_2\left(\mathcal L\left(\sum_j b_j\psi_j\right),\mathcal N(0,1)\right)=0.
$$

Indeed, failure would give a sequence of bad vectors with caps tending to zero and error bounded below. Stack them as the rows of a single $\lambda$-matrix. Taking $E=[0,1]$ gives weak convergence to the normal. Orthonormality gives second moments exactly one, hence convergence in $W_2$, a contradiction. Taking coefficients $\pm 1/\sqrt{s}$ on any $s$ indices also gives uniform convergence of the absolute first moment to $\sqrt{2/\pi}$, since $x\mapsto |x|$ is 1-Lipschitz. These consequences are deductions here, not formulations quoted from [Ga].

Thus one may choose the weights after seeing the good subsystem. What is missing is the probability that a uniform $k$-subset of a given finite population is good at a specified cap. The extraction statement gives no control of how many indices survive among the first $N$, or of an error bound uniform over changing systems.

## 2. The closest Walsh precedent

[Ga], Chapter II, §1, p. 54, (2.1.2)–(2.1.3) and the definition following (2.1.6), then §2, pp. 62–63, (2.2.3) and the class definitions. Write $I$ for the survey's fixed increasing sequence of positive integer labels. The class $\Lambda_\sigma$ consists of finite unions of sequences with successive ratios bounded below by some $q>1$ on each sequence. For Walsh characters $w_iw_j=w_{i\oplus j}$, where $\oplus$ is bitwise XOR. Membership in $B_2^\oplus$ means
$$
\sup_{u\ne 0} L_u(I)<\infty,\qquad
L_u(I)=\#\{(i,j)\in I^2:i>j,\ i\oplus j=u\}.
$$

**Theorem 2.2.13, English p. 65, Russian p. 66.** Within $\Lambda_\sigma$, the Walsh $\lambda$-CLT holds if and only if $I\in B_2^\oplus$. The English extraction mangles the class symbol. The Russian statement clearly gives $B_2^\oplus$, consistent with the preceding definitions. Also see Theorem 2.2.12 for sufficient conditions and Remark 2.2.4 for rearrangements. Retain the $\Lambda_\sigma$ restriction whenever stating the equivalence.

The count is exactly the candidate's unordered pair count in §6.1 (line 485), with $\|M_S\|=2\max_{u\ne0}L_u(S)$ because the operator counts ordered pairs. A direct way to see the obstruction is that $r$ pairs of a common nonzero XOR are disjoint. Giving all $2r$ endpoints coefficient $1/\sqrt{2r}$ makes the sum vanish wherever $w_u=-1$, half the space. Unbounded $r$ would violate the weighted CLT even with vanishing coefficients. This argument explains the overlap. It does not attribute a particular proof to the survey.

**Why this leaves a finite threshold to prove.** Walsh labels below $2^m$ have the same joint law on the dyadic interval model as on a uniform column of the finite Walsh matrix, up to indexing. The constant label is sampled with probability $k/N=o(1)$. The distinction persists even with that identification. A fixed $I\in\Lambda_\sigma$ has only $O_I(\log N)$ labels below $N$. At $k\sim\sqrt N$ a sample cannot fit in that fixed sequence for large $N$. Embedding each finite sample into a different infinite sequence would require uniform control absent from the fixed-sequence result. At this scale $D\sim\log N/\log\log N$. The candidate allows $s\to\infty$ with $s\asymp D$ and still finds, with high probability, a bad choice with vanishing largest coefficient. For $s/D\to\infty$ it proves uniform normality even though the maximum Walsh pair count can diverge.

## 3. Assessment by candidate statement

**Theorem 1 (line 77) — substantial partial overlap.** With $k\to\infty$, $k=o(N)$ and $1\le s\le k$, the candidate uses
$$
D=1+\frac{k^2}{N}+\frac{\log N}{\log(2+N\log N/k^2)}.
$$
It proves the simultaneous $W_2$ conclusion at cap $s^{-1/2}$ when $s/D\to\infty$, uniformly in the length and the $N$ orthogonal sign rows, without centering. For Walsh orders $2^m$ and $s\le CD$, some signing of exactly $s$ sampled rows stays at distance at least $c(C)>0$ with high probability. The extraction and XOR results above supply neither this sampling law nor the two sides of this threshold. The high-probability bound $\max_u L_u\ge D/128$ in §6.1 and the argument for arbitrary arrays are material distinctions.

**Theorem 2 (line 107) — qualitative counterparts on fixed systems.** The deduction in §1 gives both signed first-moment extrema on one good subsystem. Conversely the $2r$-row example in §2 has $\mathbb E|X|\le\sqrt{\mathbb P(X\ne0)\mathbb E X^2}\le1/\sqrt2<\sqrt{2/\pi}$ by Cauchy–Schwarz. This explains a deficit on a support supplied by the repeated pairs. The candidate controls all signings of the whole sparse sample and all $s$-subsets above threshold. It also obtains a deficit for prescribed $s\to\infty$, $s\le CD$, even when $s$ exceeds the available paired support. At positive density $k/N\to\lambda\in(0,1]$ on Walsh orders $4^m$, it constructs a whole-sample signing with limiting first moment $\mathbb E|\sqrt\lambda+\sqrt{1-\lambda}Z|>\sqrt{2/\pi}$. I found none of these sampling statements in [Ga]. The small first moment concerns a choice of signs and does not bound the best switching score from above.

**Theorem 3 (line 134) — related trigonometric theory, different conclusion.** Chapter II, §1, Theorems 2.1.13–2.1.14 treat weighted limit laws for fixed trigonometric systems, including a bounded pair-representation criterion in $\Lambda_\sigma$. The candidate samples $\lfloor n^{1-\gamma}\rfloor$ distinct nonzero frequencies on $\mathbb Z/n$ for fixed $0<\gamma<1$. It optimizes over all nonconstant sign functions and permits arbitrary Fourier coefficients, including a large one. The quantity is the minimum fraction of nonconstant energy missed. I found no analogue of the high-probability bounds $10^{-23}\gamma\le\Delta(S)\le32\gamma$ in the checked passages.

**Mixtures in the proofs (lines 410 and 601).** Credit [Ga] for normal scale mixtures and for testing on each fixed $E$. By simple-function approximation such testing already permits joint limits with a fixed bounded measurable observable. See also Theorem 1.5.6 and the vector discussion near (1.5.14), pp. 48–49. The candidate allows the accompanying sum $A$ to change with the sample. In §4.2 its support has size $o(k)$ and may overlap the sample, and the variance is the changing sum $\sum a_i^2 h_i^2$. In §8 a growing cyclic sublist of size $m$ can be accompanied by a sum on $o(m)$ other sampled labels. The limiting variance may depend on the accompanying limit. The checked passages do not furnish those simultaneous choices on random finite samples.

## 4. Suggested edits for the release agent

In the earlier-work paragraph at line 165, replace the portion starting “In a different direction” with the following, keeping the preceding Bobkov discussion.

```tex
Gaposhkin~\cite[Chapter~I, \S5, Theorems~1.5.1 and~1.5.5$'$]{Ga}
shows that an infinite orthonormal sequence of sign functions has a
subsequence on which every array of unit coefficient vectors with
largest absolute entry tending to zero gives a standard normal limit.
This already implies uniformity on that subsequence, since any sequence
of violating vectors would itself form such an array.
Gaposhkin~\cite[p.~47]{Ga} credits Morgenthaler~\cite{Mo} with the case
of normalized initial segments of a single coefficient sequence.
Theorem~\ref{thm:threshold} asks how small the largest coefficient must
be on a uniform random sample of prescribed size from an arbitrary
finite orthogonal sign array.
```

In §6.1 after defining $L_u$ and giving the operator identity, consider adding the following.

```tex
The same multiplicity occurs in Gaposhkin's Walsh criterion
\cite[Chapter~II, \S2, Theorem~2.2.13]{Ga}. For a fixed infinite
sequence of Walsh indices that is a finite union of lacunary sequences
with Hadamard gaps, the weighted central limit theorem holds exactly
when the number of pairs with any given nonzero XOR is uniformly
bounded. Here we estimate this multiplicity in a random finite set
and relate its size to the allowed coefficients.
```

For README lines 23 and 34, mention both classical results and keep the comparison specific to Gaussian approximation. One possible short version follows.

> Gaposhkin obtained uniform normal limits for diffuse weights on suitably extracted sign systems. For finite unions of lacunary Walsh sequences he characterized the weighted central limit theorem by bounded multiplicity of pairwise XORs. Our question is how large a coefficient a uniform random sample of prescribed size can tolerate while still giving Gaussian approximation for every allowed weighting.

**Search record.** Preserve the failed download in the history at `audit/P1-SEARCH-LOG.md:222–235`. Append a dated entry for targeted primary-text comparison of [Ga], Chapters I §5 and II §§1–2, with Russian cross-checks of (1.5.4), (1.5.7) and Theorem 2.2.13. If updating `ADMISSION.md:9`, distinguish cached access to these passages from full-paper review. Keep the full-read count unchanged on this evidence. Morgenthaler remains secondhand here. For independent verification, prioritize the paragraph below Theorem 1.5.5′ on English p. 47 and Theorem 2.2.13 on Russian p. 66. A useful follow-up search is for later quantitative or random-subset extensions of the Walsh $B_2^\oplus$ criterion.

This note makes no gate decision. No candidate file was changed.
