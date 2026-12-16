# Extensions of Gaposhkin’s Walsh criterion

Local priority note for the release agent · 16 December 2026 · Targeted follow-up to [the comparison with Gaposhkin (1966)](gaposhkin-priority-2026-12-16.md)

**Recommendation. Add Levizov (1992) alongside Gaposhkin (1966) in §6.1.** The example in Levizov’s Theorem 2 is a direct precedent for the common-product cancellation in the introduction. His Theorem 1 also allows growing XOR multiplicities under a dyadic block condition. A separate line of work already connects coefficient size with the spacing of Walsh indices. Avoid claiming novelty for any of these ingredients in isolation.

**Priority judgment.** I found no earlier result in the checked statements that gives the candidate’s sharp scale for a uniformly random set of prescribed size, even restricted to Walsh matrices. The substantive advance over the closest source is to handle samples with many indices in a single dyadic block, estimate the largest pair multiplicity in the random sample, and control all permitted choices of weights. The sufficient direction also handles arbitrary finite orthogonal sign arrays. The closest unresolved reads are Ôhashi (1994) and Gaposhkin (1971), Part II. This is a qualified finding, with no change to P1.

## Exact comparison target

The comparison began at `bf95453431091a4a428685a20da0794581dad031`, *When are weighted sums of random Hadamard rows Gaussian?*, Theorem 1, the sparse part of Theorem 2, and §6.1. The TeX and README digests then matched the earlier note. During this search the release advanced independently to `dd18c81a85c0ec9111fba47146734231b175abe9`. I checked the TeX diff. It adds Gaposhkin and Morgenthaler credit and leaves the theorem statements unchanged. The insertion below targets the updated §6.1. I did not redo the cyclic prior-art search.

Let $S$ be a uniform $k$-subset of $N$ labels, with $k\to\infty$ and $k=o(N)$. The paper asks for an event of probability tending to one on which **every** unit real vector supported in $S$ with $\|a\|_\infty\le s^{-1/2}$ gives a column law near standard normal in $W_2$. Its sufficient condition is $s/D\to\infty$, where
$$
D=1+\frac{k^2}{N}+\frac{\log N}{\log(2+N\log N/k^2)}.
$$
For Walsh $N=2^m$ and $s\le CD$, the paper finds, with high probability, a violating signed choice on exactly $s$ labels. For $s\to\infty$ it also gets a strict deficit in the absolute first moment. The choices may depend on the sample. A theorem for every coefficient array on one fixed good sequence can already imply a uniform conclusion there, as the earlier note explains.

## 1. The closest match

S. V. Levizov, [*Lacunary Walsh series*](https://doi.org/10.1007/BF01206390), Math. Notes **51** (1992), 265–273. I read the relevant [Russian text at Math-Net](https://www.mathnet.ru/rus/mzm4500) through indexed PDF text, including Theorem 1, the counting argument, Remarks 1–2, the first example of Theorem 2 and the references. Page numbers here are Russian, Mat. Zametki **51** (3), 63–74. See also [zbMATH 484262](https://zbmath.org/484262). The bibliography lists Gaposhkin’s 1966 survey and both 1971 papers. Remark 2 explicitly compares the growth allowed here with the earlier bounded-count condition.

**What is counted.** Group the selected indices of a fixed sequence into blocks $[2^j,2^{j+1})$. Through block $J$, write $M$ for the number selected, $b$ for the largest block size, $B=\sqrt M$ and $\lambda=b/B$. Let $\Psi(J,u)$ count pairs with nonzero XOR $u$ whose members belong to the **same** block, summed over blocks up to $J$. Counting both orders changes a constant. The group subtraction in §1 is defined by multiplication of Walsh functions. It means XOR.

**Theorem 1, pp. 63–64, (2), (1.2)–(1.3).** For the normalized unweighted prefix sums, sufficient hypotheses are $\lambda\to0$ and $\max_{u\ne0}\Psi(J,u)=O(B\lambda^{\varepsilon-1})$ for some $\varepsilon>0$. In particular, a growing count is compatible with a CLT. Remark 1 on p. 69 indicates a bounded-coefficient extension with the normalization adapted to coefficient energy. The indexed formula for that normalization is garbled. I would not quote it or assign a general triangular-array conclusion to that remark without the page image.

**Theorem 2, pp. 69–70, first example and (2.1).** Levizov takes the pairs $2^j,2^j+1$, all with XOR 1. The sum over complete pairs factors through $1+r_1$ and vanishes on half the interval. This is the same cancellation as in the candidate. For any common nonzero XOR $u$, the pairs are disjoint and the factor is $1+w_u$. For a unit sum made entirely of such equally weighted pairs, Cauchy–Schwarz gives $\mathbb E|X|\le1/\sqrt2$. The last inequality is our deduction. The paper still needs to locate many pairs in a uniform sample and to handle the prescribed support $s$, including sizes larger than the paired part.

**Why the block hypothesis fails in the candidate.** In the Walsh model exactly $N/2$ labels lie in the highest dyadic block. Its sample count $Y$ is hypergeometric with mean $k/2$ and variance at most $k/4$. Thus $Y/k\to1/2$ in probability, whereas Levizov requires $b/\sqrt M\to0$. At the sample endpoint $M=k$ up to the possible constant label, and $b\ge Y$. Even the first condition fails with high probability. Moreover, when $k/\log N\to\infty$, the failure persists under every invertible binary linear change of coordinates. Each possible top bit is one of $N-1$ nonzero linear functionals. The probability of fewer than $k/4$ ones for any such functional is at most $(N-1)e^{-k/8}$ by sampling without replacement and a union bound. This includes $k\sim\sqrt N$. The argument addresses this particular sufficient criterion. It does not exclude other martingale methods.

### How much uniformity can already be recovered?

The following is a local deduction to test priority, outside the audited paper. It avoids relying on the damaged weighted remark. Take any sequence of finite sets of nonconstant Walsh labels. Write $b$ for maximum block size and $R$ for maximum same-block XOR multiplicity counting unordered pairs. For a unit vector with cap $1/\sqrt{s}$ let $Y_j$ be its sum on block $j$. With the filtration of binary digits these are martingale differences. We have
$$
\max_j |Y_j|\le b/\sqrt{s},\qquad
\mathbb E\left(\sum_jY_j^2-1\right)^2
=4\sum_{u\ne0}\left(\sum_{\substack{i<l,\ i\oplus l=u\\i,l\ {\rm in\ one\ block}}}a_i a_l\right)^2
\le 2Rb/s.
$$
Indeed, apply Cauchy–Schwarz inside each XOR and bound the sum of squared block energies by the largest block energy, at most $b/s$. Each $Y_j^2$ is measurable before digit $j$ is revealed, so this is also the predictable quadratic variation estimate. If $b/\sqrt s\to0$ and $Rb/s\to0$, the standard martingale CLT applies by the deterministic increment bound and variance convergence. Choosing a violating vector at each stage would contradict that CLT. Matching second moments yields uniform $W_2$ convergence. Thus an elementary adaptation of the older method already accommodates arbitrary signed, sample-dependent vectors on block-sparse systems. The top-block calculation shows why this does not give the candidate’s Walsh result even with $s=k$.

## 2. Other lines checked

| Source and access | Comparison with the candidate |
|---|---|
| V. F. Gaposhkin, [1966, Theorem 2.2.13](https://www.mathnet.ru/rus/rm5939) and [1969, Theorem 6, p. 192](https://www.mathnet.ru/rus/rm5528), Russian statement checked | The first gives the weighted Walsh criterion within finite unions of Hadamard-gap sequences. The 1969 note extends a representation-count criterion to real parts of periodic multiplicative systems in this lacunary class. It includes a diagonal condition. The statement says CLT, so avoid silently upgrading it to the full weighted version. |
| A. Földes as reported in S. V. Levizov, [1984, §1](https://doi.org/10.1007/BF01141947) and [1985, Theorems A and B](https://doi.org/10.1007/BF01156245), Russian statements checked | For deterministic ratios above $1+cj^{-\alpha}$, the 1985 paper recalls the small-coefficient condition $a_j=o(A_j j^{-\alpha})$, $A_j^2=\sum_{i\le j}a_i^2$, for nonnegative weights, then constructs failure at the big-O boundary. The 1984 paper gives an equal-weight boundary counterexample at $\alpha=1/2$. The parameter is deterministic spacing and the coefficients belong to one sequence. The indexed 1985 original distinguishes little-o from big-O more clearly than the database review. |
| K. Ôhashi, [1978, (1.1)–(1.3) and theorem](https://scirep.w3.kanazawa-u.ac.jp/articles/23-02-001.pdf), statement checked | Functional CLT with real coefficients under weak lacunarity and a coefficient restriction. Another reason to avoid treating a relation between spacing and coefficient size as new. |
| E. Dudley and P. Hall, [1979, Definitions 1.1–1.2 and Theorem 5.6](https://doi.org/10.1017/S1446788700016669), selected passages | A Gaussian theorem for compatible partial sums on a fixed Rider set of characters with a coset restriction. Compatibility controls block sizes and normalized coefficients. No random selection law or matching sample-size obstruction in this result. |
| S. V. Levizov, [1991, Part I, Theorem A](https://acta.bibl.u-szeged.hu/38643/1/math_055_fasc_003_004.pdf#page=107) and [1992, Part II, Theorems C–D](https://acta.bibl.u-szeged.hu/15357/1/math_056_fasc_003_004_329-334.pdf), statements checked with imperfect OCR | Generalized Walsh systems. Part I uses weak lacunarity, coefficient control and additional arithmetic conditions. Part II treats unbounded generating bases. These are limit laws along selected sequences. Exact formulas in Part II need page verification. |
| F. Delbaen and E. Hovhannisyan, [Theorems 2.5–2.9](https://arxiv.org/pdf/1805.04148#page=6), statements checked | Triangular weights and quantitative results for Walsh sums under a fixed Hadamard gap and extra size conditions. Stronger modes of approximation in that setting. |
| L. Fruehwirth and M. Hauke-Treuer, [Assumptions 1–4 and Theorems 1–2](https://arxiv.org/pdf/2501.12763#page=4), statements checked | Closest modern parallel in the trigonometric literature. For dilates of a periodic function they bound weighted counts of $jn_i-j'n_l=c$ relative to coefficient energy. A cap turns an unweighted count into a weighted bound by multiplying by the squared cap. The setting retains Hadamard gaps and ordinary integer equations. Its hypotheses do not give a CLT for arbitrary Walsh supports. |

### Random selection and other formulations

- The random-gap results of [Raseta (2014)](https://doi.org/10.1007/s10474-014-0430-4) and [Bazarova, Berkes and Raseta (2017)](https://doi.org/10.1007/s00605-017-1059-5) concern sums of dilates of periodic functions along random sequences. I screened the abstracts. Neither announces control over postselected weights on fixed-size subsets.
- For Walsh labels $v_1,\ldots,v_k$, the column sign vector is the binary linear codeword $(v_i\cdot x)_i$ written in signs. Changing the row signs selects a coset. Thus uniform control of the distribution of signed whole-sample sums would control **every** coset’s normalized weight distribution. [Bazzi (2015)](https://scholarworks.aub.edu.lb/server/api/core/bitstreams/786db0f0-0d32-42e1-aa91-e809f6e82644/content) bounds average error over cosets under a dual-distance assumption. The average leaves room for exceptional signings.
- [Gaposhkin (2009), Theorem 2′](https://doi.org/10.1134/S0001434609030043) characterizes finite-order independence via short XOR relations. [Diakonikolas et al., Theorem 1.2](https://www.cs.columbia.edu/~rocco/Public/bifh-final.pdf) gives simultaneous halfspace approximation from sufficiently high independence. These statements imply an easy part of the Walsh case, as detailed below.

**A check on what is already elementary.** Suppose $k=N^{o(1)}$ and $k\to\infty$. For each fixed $d$, the chance that a uniform Walsh sample has a nonempty zero-XOR subset of size at most $d$ is at most $\sum_{j=1}^d\binom{k}{j}/(N-j+1)=o(1)$. Expose all but the last label in each proposed relation. At most one remaining label completes it. Thus, for any fixed error tolerance, with high probability the signs on a uniform column have enough independence to approximate **all** halfspaces to that tolerance. Independent sign sums have Gaussian limits uniformly for unit vectors with maximum entry tending to zero, by Berry–Esseen. Matching second moments gives the $W_2$ conclusion by the same contradiction argument as before. So for Walsh and subpolynomial $k$, every diverging $s$ is already accessible. For $k=N^\alpha$ with fixed $\alpha>0$, arbitrarily high independence is impossible. All XORs of $r$-subsets would need to be distinct under $2r$-wise independence, whereas $\binom{k}{r}>N$ once $r>1/\alpha$ and $N$ is large. This is a deduction here, not a random-subset theorem attributed to either source.

## 3. Recommended copy and outstanding reads

**Suggested insertion for §6.1 at `dd18c81`.** Keep the existing Gaposhkin sentence. Replace the next sentence beginning “Here we bound” with the text below. The bibliography key Lev92 is proposed.

```tex
Levizov~\cite[Theorems~1--2]{Lev92}
allowed growing within-block multiplicities under a sparsity condition
on dyadic blocks and exhibited cancellation on half the interval
using the pairs $2^j,2^j+1$. In our random sample the highest dyadic
block alone typically contains about half the rows. We give a lower
bound on $\max_{u\ne0}L_u$ for the random finite set.
```

```tex
\bibitem{Lev92} S.~V. Levizov, Lacunary Walsh series,
\emph{Math. Notes} \textbf{51} (1992), 265--273.
\href{https://doi.org/10.1007/BF01206390}{doi:10.1007/BF01206390}.
```

**Two follow-ups with the greatest bearing on priority**

1. K. Ôhashi, [*Central limit theorems for Walsh series with general gaps*](https://doi.org/10.1007/BF01908915), Analysis Mathematica **20** (1994), 11–25. The publisher’s Russian abstract mentions a criterion and quasi-Gaussian limits in Theorem 3. The [zbMATH review](https://zbmath.org/558384) describes sufficient conditions. I could not inspect the hypotheses. Check whether block sizes must be small, whether arrays of coefficients can change with the support, and whether a bound on all XOR multiplicities alone implies a finite-array estimate. I also verified Fukushima repository records for [1979](https://hdl.handle.net/10270/1997) and the [1999 functional sequel](https://hdl.handle.net/10270/904). Their PDF links returned HTTP 403. The 1978 theorem above was accessible separately.
2. V. F. Gaposhkin, Siberian Math. J. **12** (1971), [Part I](https://doi.org/10.1007/BF00969140), 47–59, and especially [Part II](https://doi.org/10.1007/BF00969042), 208–223. Bibliography and publication records only. Levizov (1992), Remark 2 points to Part II as precedent for bounded counts. Check for a weighted variant, its block or lacunarity hypotheses, and any common-product example before assigning first discovery to Levizov. “Levizov exhibited” is supported.

## 4. Search record for P1

Targeted search on 16 December 2026. Counts below are returned records for individual queries. They overlap, some metadata are incomplete, and they are not counts of papers read. The comparisons above identify primary-text reads, secondary reports and metadata. No third-party paper is attached.

- [OpenAlex](https://api.openalex.org/works?filter=cites:W2044409368&per_page=200&select=id,display_name,publication_year,doi) returned 137 records citing the 1966 survey. The separate work record showed 143 citations. I used the returned set, which may miss citations. The 1971 Part II query returned only Levizov (1992). The union of twelve related citation searches returned 25 records, and a second group returned 9. Walsh title filters and a search for lacunary Walsh series returned 60 and 61 respectively. I screened titles and followed relevant leads. Exact filters follow below.
- [zbMATH Open API](https://api.zbmath.org/v1/document/_search?search_string=ti%3AWalsh%20%26%20ti%3Alimit&results_per_page=100) was available in this pass. Selected summaries were inspected, including records 484262, 558384, 3960225, 95292 and 492833. Some records lack reviews or have licensing restrictions. If incorporating these results, amend any blanket statement that zbMATH was never queried to record this **limited Walsh follow-up**. Preserve the earlier search history.
- English and Russian web searches, Math-Net author and journal pages, Springer previews, the Szeged and Kanazawa archives, arXiv and full-text literature search covered Walsh CLTs, periodic multiplicative systems, representation counts, triangular weights, random subsystems, random gaps, Sidon sets, halfspaces and code cosets. Search phrases below are representative. I found no source here establishing priority for the random pair-load lemma by itself. I would avoid a separate first-discovery claim for that combinatorial estimate.
- MathSciNet and Google Scholar were not searched. This note does not close the outstanding book or journal checks in the release record. No release file, audit status or full-read count was changed.

```text
OpenAlex /works (per_page=200)
filter=cites:W2044409368  [137]
filter=cites:W2046263644  [1]
filter=cites:W4233527832|W2057508204|W2021493917|W2086590271|W2084913338|W2119214883|W434578192|W379174361|W7248952607|W1975025326|W1982708831|W349133862  [25]
filter=cites:W1843431943|W2734324824|W4413350757|W2801654165  [9]
filter=title.search:walsh AND (limit OR gaussian OR lacunary)  [60]
search=lacunary Walsh series&filter=title.search:walsh  [61]

zbMATH Open /v1/document/_search (results_per_page=100)
ti:Walsh & ti:limit  [13]
ti:Walsh & ti:lacunary  [25]
walsh & "central limit theorem"  [42]
ti:random & ti:Walsh  [17]
ti:central & ti:limit & ti:multiplicative  [19]
ti:multiplicative & ti:lacunary  [4]
an:0416.60025  [1]

Selected searches
Левизов "центральная предельная теорема" системы Уолша Гапошкин подсистем лакунарных рядов уолша
"central limit theorem" Sidon sets characters compact abelian groups independence lacunary dissociated sets Gaussian series harmonic analysis conditions
"систем" "Уолша" Гапошкин "центральная предельная теорема" "число решений" лакунарных Виленкина подсистем λ
"central limit theorem for weakly lacunary Walsh series" Foldes probability rate Walsh sums lacunary coefficients
"Central Limit Theorems for Lacunary Walsh Series and an Application" general gaps PDF
lacunary weighted sums central limit theorem arbitrary triangular weights Diophantine conditions
"Walsh" "random subsets" "central limit theorem" Walsh characters uniform over coefficients Hadamard sparse subsets random weights lacunary samples
"random subsets" threshold "Sidon" "elementary abelian" common sums random subsets finite abelian groups generalized Sidon B2[g] sum collisions F2
random linear subspace of boolean cube regular halfspaces pseudorandom generator linear seed optimal all halfspaces F2 PRG "linear"
```
