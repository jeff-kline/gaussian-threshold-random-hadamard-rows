# Prose checkpoint 1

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
