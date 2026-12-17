# Prose checkpoint 1

> **Note (16 December 2026, latest):** the abstract and README introduction were trimmed after the entries below; the last two sections of this file give the text now in force, and earlier abstract wordings recorded here are superseded.

APPROVED by the author 2026-12-16 ("approved."): the abstract below, with the README introduction repeating it (Bobkov link, formula in a GitHub math block, no Brown–Spencer link). Title: option 1, chosen "for now". Slug: not yet chosen. Revised 2026-12-16 (author: "approved."): the Walsh sentence now ends "…stays a fixed distance from normal. When $s$ is large, the reason is that the sample contains many pairs of rows with the same product." Paper to state that no rate is proved and list the rate as an open question (author agreed to qualitative release).

16 December 2026. Replaces the agent draft's title and abstract. Claims checked against manuscript.md Theorems 1–3 and §1.5.

## Title

When are weighted sums of random Hadamard rows Gaussian?

Chosen by the author 2026-12-16 ("1 for now").

## Abstract

Take $N$ mutually orthogonal rows with entries $\pm1$, for example rows of a Hadamard matrix, and choose $k$ of them at random, with $k\to\infty$ and $k/N\to0$. Treat each row as a function of a column chosen uniformly at random. Bobkov showed that, under conditions on the system, the sum of the rows of a typical random subset, suitably normalized, is nearly normal. We ask how much an adversary who sees the sample can change this. The adversary puts real weights on the sampled rows, with squares summing to one and each weight at most $1/\sqrt s$ in absolute value. We show that if $s/D\to\infty$, where

$$D=1+\frac{k^2}{N}+\frac{\log N}{\log(2+N\log N/k^2)},$$

then, for every array and every fixed $\varepsilon>0$, with probability tending to one every such weighted sum is within $\varepsilon$ in distribution of a standard normal variable. For Sylvester–Walsh matrices this fails when $s/D$ stays bounded: some signed sum of $s$ chosen rows with equal weights stays a fixed distance from normal. When $s$ is large, the reason is that the sample contains many pairs of rows with the same product. Up to constant factors, $D$ is the classical maximum load when $k^2$ balls are thrown into $N$ bins; at $k\approx\sqrt N$ it is about $\log N/\log\log N$.

In particular, with probability tending to one, every signed sum of all $k$ sampled rows has mean absolute value $(\sqrt{2/\pi}+o(1))\sqrt k$ over the columns, as a sum of $k$ independent random signs would. For Walsh matrices of order $4^m$ this fails at every fixed positive sampling density, so the condition $k/N\to0$ cannot be dropped.

The same method answers a question about random Fourier modes. Choose $\lfloor n^{1-\gamma}\rfloor$ distinct nonzero frequencies modulo $n$ at random, for fixed $0<\gamma<1$. With probability tending to one, the smallest fraction of its variance that a nonconstant $\pm1$ function on the integers modulo $n$ leaves outside these frequencies lies between $10^{-23}\gamma$ and $32\gamma$. So the order $\gamma$ is sharp.

Both proofs keep a small random part of a sum and use it to predict the characteristic function of the whole sum. So short a prediction can correlate with only a few of the randomly chosen rows, and this forces the characteristic function of a normal law, or, in the cyclic case, of a mixture of normal laws.

## README introduction (follows the status line)

Take $N$ mutually orthogonal rows with entries $\pm1$, for example rows of a Hadamard matrix, and choose $k$ of them at random, with $k\to\infty$ and $k/N\to0$. Treat each row as a function of a column chosen uniformly at random. [Bobkov](https://www-users.cse.umn.edu/~bobko001/papers/2004_Concentration_of_norm.sums.pdf) showed that, under conditions on the system, the sum of the rows of a typical random subset, suitably normalized, is nearly normal. We ask how much an adversary who sees the sample can change this. The adversary puts real weights on the sampled rows, with squares summing to one and each weight at most $1/\sqrt s$ in absolute value. We show that if $s/D\to\infty$, where

```math
D=1+\frac{k^2}{N}+\frac{\log N}{\log(2+N\log N/k^2)},
```

then, for every array and every fixed $\varepsilon>0$, with probability tending to one every such weighted sum is within $\varepsilon$ in distribution of a standard normal variable. For Sylvester–Walsh matrices this fails when $s/D$ stays bounded: some signed sum of $s$ chosen rows with equal weights stays a fixed distance from normal. When $s$ is large, the reason is that the sample contains many pairs of rows with the same product. Up to constant factors, $D$ is the classical maximum load when $k^2$ balls are thrown into $N$ bins; at $k\approx\sqrt N$ it is about $\log N/\log\log N$.

In particular, with probability tending to one, every signed sum of all $k$ sampled rows has mean absolute value $(\sqrt{2/\pi}+o(1))\sqrt k$ over the columns, as a sum of $k$ independent random signs would. For Walsh matrices of order $4^m$ this fails at every fixed positive sampling density, so the condition $k/N\to0$ cannot be dropped.

The same method answers a question about random Fourier modes. Choose $\lfloor n^{1-\gamma}\rfloor$ distinct nonzero frequencies modulo $n$ at random, for fixed $0<\gamma<1$. With probability tending to one, the smallest fraction of its variance that a nonconstant $\pm1$ function on the integers modulo $n$ leaves outside these frequencies lies between $10^{-23}\gamma$ and $32\gamma$. So the order $\gamma$ is sharp.

Both proofs keep a small random part of a sum and use it to predict the characteristic function of the whole sum. So short a prediction can correlate with only a few of the randomly chosen rows, and this forces the characteristic function of a normal law, or, in the cyclic case, of a mixture of normal laws.

## Obstacle and reach (release plan)

- Obstacle: bounds over the random sample for one fixed set of weights decay only like $e^{-ct^2}$, which cannot survive a union over $2^k$ sign choices, let alone all real weights. Bobkov's theorem and the Bobkov–Chistyakov–Götze bounds treat typical subsets or average directions, not the worst choice made after sampling. No source we found names the worst case as open: OBSTACLE PARTIAL (no citation stating it open).
- Reach: the cyclic energy gap (Theorem 3) is a second problem advanced by the same prediction device, with its hypotheses checked in a separate two-stage audit. REACH PRESENT.

## Open checks before the abstract leaves draft status

- Gale–Berlekamp link: Brown–Spencer DOI 10.4064/cm-23-1-165-171 verified on Crossref 2026-12-16.
- Bobkov citation: the paper cites [Bo] Theorems 1.1–1.2; confirm "under conditions on the system" matches (centering, third-moment bound, law of large numbers for squares).
- Priority: full texts of Bobkov–Chistyakov–Götze, Banica, Bazarova–Berkes–Raseta compared in §1.5 by the drafting agent; independent P1 pass pending.

## Revision approved 16 December 2026 (later): title and abstract

After the Gaposhkin, Morgenthaler and Levizov comparisons the author asked for a fresh framing. Two fresh Opus agents drafted proposals from a results-and-context packet without the current text (`reviews/partial-trilogy-2026-12-15/framing-2026-12-16/`); the author then iterated with the drafting agent and the release agent.

- Title approved: *Uniform Gaussian approximation for weighted sums of random Hadamard rows* (no question in the title).
- Abstract approved verbatim as in `paper/main.tex` and the README introduction: no formula for $D$, no game, history in the first paragraph (Morgenthaler, Gaposhkin), distribution-function (Kolmogorov) form of the conclusion, the $k\sim\sqrt N$ example, the common-product mechanism, signed sums and the cyclic result. Review status, positive-density exception and detailed credit left to the introduction and README.
- The Kolmogorov form needs the remark after Theorem 1 (equivalence with $W_2$ for second-moment-one laws), added the same day.

## Revision approved 16 December 2026 (latest): Theorem 4 paragraph and introduction subsection

The author approved ("approved") the following abstract paragraph, to follow the Sylvester–Walsh paragraph, and the introduction subsection, README changes and roadmap sentence in the draft reproduced below. They are to be applied after the cold audit of Section 7.

## Abstract: one new paragraph, inserted after the Sylvester–Walsh paragraph

The threshold comes from pairs of rows with a common product. If the entrywise products of disjoint pairs of rows are nearly orthogonal, as in Paley matrices of the first kind, then for samples of size at most $N^{1-\delta}$ it is enough that the largest coefficient tends to zero. For example, when $k\sim N^{4/5}$, the largest coefficient must be of smaller order than $N^{-3/10}$ for Sylvester–Walsh matrices, while order $(\log N)^{-1/2}$ suffices for Paley matrices of the first kind. Paley matrices of the second kind contain matched pairs of rows, and for them it is not enough.

(About 90 words. The abstract would grow from about 270 to about 360 words.)

## Introduction: new subsection after "A cyclic Fourier question"

**Arrays with nearly orthogonal pair products.** The Walsh obstruction uses many pairs of rows with one common product. Suppose instead that products of disjoint pairs of rows are nearly orthogonal: for some fixed $C_H$,
$$|\mathbb E\,h_ih_jh_lh_r|\le C_H/\sqrt N\quad\text{for distinct } i,j,l,r.$$
Paley matrices of the first kind satisfy this with $C_H=6$, by Weil's bound for character sums. Walsh matrices do not, since the product of rows $x$ and $x+u$ is row $u$ for every $x$.

*Theorem 4.* Under this condition, fix $0<\delta<1$ and let $k\le N^{1-\delta}$. Then every admissible weighted sum is nearly normal, uniformly and with probability tending to one, as soon as $s\to\infty$. Nothing weaker suffices, since a sum with $s$ equal weights takes at most $s+1$ values.

At $k=\lfloor N^{4/5}\rfloor$, for example, $D\sim N^{3/5}$. On Walsh matrices $s$ must be larger than $N^{3/5}$, while on Paley matrices of the first kind $s=\lceil\log N\rceil$ suffices; each family is taken along its own orders. The condition cannot be dropped for Paley matrices. Those of the second kind contain a matching of rows whose sums vanish on half the columns, and a growing number of such pairs defeats normality (Proposition 7.3). For equal weights on deterministic sets of shifts of size $N^{o(1)}$, the normal limit follows from earlier work on short character sums (Davenport and Erdős; Perret-Gentil).

## Other changes, all following from the above

- §1: "We prove three results" becomes "four results".
- The §1.5 roadmap gets one sentence: Section 7 replaces Lemma `lem:operator` by a bound on the product operator of every large subset of the sample, then repeats Sections 4–5 with dyadic blocks starting at size $s$.
- The README introduction gets the new abstract paragraph.
- README "What is new" gains a Theorem 4 bullet: the explicit converse constant, and the Paley corollaries of both kinds.
- README "not new" gains a bullet: equal weights on short deterministic shift sets (Davenport–Erdős; Perret-Gentil).

The author also approved ("approved", 16 December 2026) two scope additions to that paragraph, in the abstract and the README introduction: "with $\delta>0$ fixed" and "once $k/\sqrt N\to\infty$".

## Lean description approved 16 December 2026

The author approved ("approved") the README paragraph beginning "No theorem depends on a numerical computation." and the paper's "Formal verification" paragraph as checked in `audit/lean-prose-check.md`, and chose option A ("A") for the abstract, added at the end of its first paragraph and in the README introduction:

> Lean 4 checks the deterministic steps of the Sylvester–Walsh converse; the probabilistic steps and the sufficiency direction are proved on paper.

Option B (no abstract sentence) was not chosen.

After a cold check found that sentence overstated ([check](lean-prose-check.md), section "Abstract sentence check"), the author approved ("approved", 16 December 2026) this replacement in the abstract and README introduction:

> Lean 4 checks the comparison of two sign rules behind the Sylvester–Walsh converse; the rest of the converse and the other results are proved on paper.

and, in the same message, "of the following deterministic steps" in the paper's Formal verification paragraph and "checks these deterministic steps" in the README Lean paragraph.

## Theorem 6 and Proposition 7.4 prose approved 16 December 2026

The author approved ("approved") wordings 1–7 and 9–12 of the draft for Theorem 6 and Proposition 7.4: the abstract and README introduction sentences, the introduction opening, the end of Section 1.4, the roadmap sentence, the credit sentence under "Choosing a direction", the README What is new entry and credit sentences, the Lean paragraph additions in the paper and README, and the README claims-table row; the abstract's Lean sentence is unchanged. Abstract text added at the end of its fourth paragraph:

> More generally, for samples of size at most $N^{1-\delta}$ from any array, the sums whose largest coefficient is at most $1/\sqrt s$ are uniformly close to normal exactly when every set of at least $s$ sampled rows has pair products whose Gram matrix has norm small relative to the size of the set. For nearly linear samples, no condition on four rows at a time can decide this.

After the claims check ([report](reports/theorem6-claims-check.md)) and the round 2 Lean prose check ([report](lean-prose-check.md)), the author approved ("approved", 16 December 2026) changes A–D: the abstract and README introduction now say "For nearly linear samples, of size $N^{1-o(1)}$, rectangular examples show that no condition on four rows at a time can decide this." followed by the Lean sentence, moved from the third paragraph and reworded: "Lean 4 checks the comparison of two sign rules behind the Sylvester–Walsh converse and the moment computation behind the nearly linear examples; the rest is proved on paper." The introduction opening and roadmap name the rectangular arrays and define nearly linear; the README What is new entry defines $t$ and $r$ and says square arrays and Paley matrices remain open.

## Trimmed abstract approved 16 December 2026

The author approved ("approved with the lean update") a trimmed abstract of about 270 words, mirrored in the README introduction, replacing the 469-word version. The Lean sentence reads: "Lean 4 checks how pairs of Sylvester–Walsh rows with a common product yield a lower bound on how far a weighted sum is from normal, and the moment computation behind the nearly linear examples; the rest is proved on paper." Full text:

> Extending an earlier result of Morgenthaler, Gaposhkin showed that every infinite orthonormal sequence of sign functions contains a subsequence on which normalized weighted sums are asymptotically Gaussian whenever the largest absolute coefficient tends to zero. We determine how small that coefficient must be when the sign functions are rows sampled uniformly at random from a finite array.

> Let $S$ be a uniform sample of $k$ rows from an array of $N$ mutually orthogonal sign vectors, where $k\to\infty$ and $k=o(N)$. We find an explicit threshold depending only on $k$ and $N$. For any coefficient bound of smaller order, the distribution functions across columns of all normalized weighted sums satisfying that bound converge uniformly to the standard normal distribution function, in probability over the sample and uniformly over all such arrays. For Sylvester–Walsh matrices this condition is also necessary.

> For example, when $k\sim N^{4/5}$, the largest absolute coefficient must be $o(N^{-3/10})$ for Sylvester–Walsh matrices, while for Paley matrices of the first kind it need only tend to zero.

> For $k\le N^{1-\delta}$, with $\delta>0$ fixed, we characterize uniform Gaussian approximation for any array and any prescribed coefficient bound using only joint moments of order at most four. For nearly linear samples, we construct two arrays with identical moments through order four and opposite Gaussian behavior.

> As a consequence, the smallest and largest mean absolute values of normalized signed sums of the whole sample both tend to $\sqrt{2/\pi}$ in probability. The same method gives the sharp order of a Fourier approximation problem for sign functions on cyclic groups.

> Lean 4 checks how pairs of Sylvester–Walsh rows with a common product yield a lower bound on how far a weighted sum is from normal, and the moment computation behind the nearly linear examples; the rest is proved on paper.

After the claims check of the trimmed abstract ([report](reports/abstract-trim-check.md)), the author approved ("approved", 16 December 2026) three fixes, in the abstract and README introduction: "For Sylvester–Walsh matrices, whose orders are powers of 2, no larger coefficient bound suffices."; "...using only joint moments of order at most four of the sampled rows."; "For nearly linear samples, of size $N^{1-o(1)}$, we construct two rectangular arrays with identical moments through order four and opposite Gaussian behavior."

README status line for the public candidate, approved by the author ("3. approved", 16 December 2026): "**Status.** Release candidate for version 1.0.0, 16 December 2026, not yet admitted ([release record](../ADMISSION.md)). It has no tag, archive or DOI yet. The proofs passed process-separated AI reviews, first of each result and then of the whole paper; no independent human expert has examined them. Admission is a release decision, not peer review." The author declined an expert read before public visibility ("2 no").

Admission paragraph on where the repository lives, and public visibility, approved by the author ("approved.", 16 December 2026): "The repository is jeff-kline/gaussian-threshold-random-hadamard-rows on GitHub, public since 16 December 2026. Before it became public it was recreated from a rewritten history that removed one line of private assessment and some local paths ([ledger](ledger.md)). The archive route is Zenodo's GitHub integration; because the repository was recreated, Zenodo must be switched on for it again before any release. The author controls visibility, push, tag, release and any result-site update, and enables the integration in Zenodo. Admission requires a public archive with verified version metadata and file identity."

(Links in the two quotations above are adjusted to resolve from this folder.)
