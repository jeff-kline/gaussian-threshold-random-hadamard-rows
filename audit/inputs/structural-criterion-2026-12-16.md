# A pair-product criterion for uniform Gaussian approximation, and its limit

Private research note, 16 December 2026. One bounded Codex attempt. Candidate proof, no independent audit or priority claim. Separate from the manuscript, Lean and release. No changes to those trees.

## Result in brief

For polynomially sparse samples, a necessary and sufficient condition can be stated using only inner products of products of pairs of rows. It allows an arbitrary coefficient cap and requires no Walsh structure or Paley hypothesis. The necessity direction extends to every sparse sampling density. For nearly linear samples the converse to that necessity fails even for *exactly orthogonal* distinct unordered pair products. In fact two arrays with identical moments through degree four give opposite answers.

This answers the general-array question in the observed draft's “Nearly linear samples” paragraph negatively, if checked. The counterexample is rectangular. It says nothing negative about the Paley I family or the square case.

**Dependencies.** [Gaussian manuscript](../../gaussian-threshold-random-hadamard-rows_release/paper/main.tex), observed SHA-256 be441b9ac67d55569e52ad30613dc097e310b1a661ccb0aee1fe306291456411. Use the global ordered-pair estimate in §3, the proof of the block lemma in §§4 and 7 and the gluing argument in §§5 and 7. The counterexample is self-contained. The argument from padding through Gaussian coefficients below is also independent of the manuscript. The paper's random-sample operator estimate is used to ensure that a potential witness to necessity occupies $o(k)$ labels.

## 1. Statement

Take any sequence of $N$ orthogonal sign rows of length $n$, normalized by uniform column average $\mathbb E_y$. No centering assumption. Take a uniform $k$-subset $S$, $k\to\infty$, $k=o(N)$, and an integer $1\le s\le k$. For $T\subseteq S$ put
$$
 M_T=\sum_{i\ne j\in T}(h_i h_j)\otimes(h_i h_j),\qquad
 R_s(S)=\max_{T\subseteq S,\ |T|\ge s}\frac{\|M_T\|_{\rm op}}{|T|}.
$$
Pairs are ordered. Equivalently the norm is the top eigenvalue of the Gram matrix on ordered pairs with entries $\mathbb E_y h_i h_j h_a h_b$. A purely combinatorial and spectral test is therefore possible, although it can be expensive. It still refers to a typical sample.

Let $G_s(S)$ be the supremum of $W_2(\mathcal L_y(\sum a_i h_i),\mathcal N(0,1))$ over real unit coefficient vectors supported on $S$ with $\max|a_i|\le1/\sqrt s$. The column distribution function version is equivalent by second moments and continuity.

**Candidate theorem.** If $\log(N/s)=O(\log(N/k))$, then
$$
 G_s(S)\xrightarrow{\Pr}0
 \quad\Longleftrightarrow\quad
 R_s(S)\xrightarrow{\Pr}0.
$$
In particular this holds for every $s$ when $k\le N^{1-\delta}$ for any fixed $\delta>0$. The forward implication requires only $k=o(N)$. The logarithmic hypothesis is a sufficient range for the reverse implication, not a claimed sharp boundary for every $s$.

There is no missing $s\to\infty$ assumption. Bounded $s$ fails on the left by the at-most-$s+1$ atoms of an equal-weight sum. It fails on the right by taking $\max(2,s)$ labels, since the two orientations of a single pair already give norm at least two.

## 2. Sufficiency by the existing proof

Pass to good samples where $R_s=o(1)$ along with the usual list, boundary and mean conditions. For $s\le m\le k$ and $|T|\le C_0m$, enlarge a smaller $T$ to size $s$ within $S$ if necessary. Positivity gives
$$
 \|M_T\|\le R_s\max(s,|T|)=o(m)
$$
uniformly for fixed $C_0$. This is exactly the estimate used in §7, equation (Mo), at the needed scales. For $|v|\le1$ the two projected sums in §7(c) are bounded by $\|M_T\|$ and $|T|\|M_T\|$ respectively, hence are $o(m)$ and $o(m^2)$. The four-row coherence assumption served only to establish the local estimate and may be removed here.

Write $\ell=\log(N/k)$ and assume $\log(N/s)\le C\ell$. For all scales used, $\log(N/m)\le C\ell$, giving the same predictor counts and list bounds as §7(a,b) with $C$ in place of $1/\delta$. In §5 start at $d=s$, as in §7. The initial squared block weight is at most one, all squared block weights sum to at most three, and the number of blocks is $O(1+\log(k/s))=O_C(1+\ell)$. The boundary nets still cost $O_C(m_i\ell)$ per scale in log cardinality. Every normalized run starts at scale $\min(m_j,k)\ge s\to\infty$. Thus the block proof, summation of remainders, boundary averaging and diagonal selection apply verbatim with these replacements. No union bound over new spectral tests is needed, since $R_s$ is the hypothesis.

## 3. Necessity on small sublists, a deterministic argument

Suppose along deterministic samples $G_s(S)\to0$, $s\to\infty$, and consider *any* sequence $T\subset S$ with $s\le m=|T|=o(k)$. Write $h=h(y)$ for the $m$-vector of rows in $T$. Then $\mathbb E_y hh^\top=I$ and $\|h\|^2=m$. We prove $\|M_T\|/m\to0$.

### 3.1. Padding removes the cap up to any fixed factor

For each fixed $L\ge1$, uniformly over $b\in\mathbb R^m$ with $\|b\|_\infty\le L/\sqrt m$,
$$
 d(b):=W_2(\mathcal L_y(b^\top h),\mathcal N(0,\|b\|^2))=o(1).
$$
Indeed divide $b$ by $L$ and fill the remaining $k-m$ labels with coefficients of magnitude $\sqrt{1-\|b\|^2/L^2}/\sqrt{k-m}$ with independent signs. Every realization is admissible eventually since $k-m\ge s$. Averaging over signs, the added term has the law of a scaled normalized Rademacher sum independent of the column, because the conditional law is constant in $y$.

Along any sequence with $\|b\|^2/L^2\to r$, its characteristic function tends to $\exp(-(1-r)t^2/2)$ by the cosine product. The characteristic function of the total tends to $\exp(-t^2/2)$ by the uniform hypothesis. Division is legitimate in the limit, including $r=0,1$. Thus $b^\top h/L$ converges weakly to $\mathcal N(0,r)$. Its second moments converge to $r$ by orthogonality. Matching second moments and subsequence selection give the assertion, including uniformity.

### 3.2. Random Gaussian coefficients with bounded coordinate variances

For any deterministic positive semidefinite $K$ with $K_{ii}\le1$ take $b\sim\mathcal N(0,K/m)$ independently of the column. Then
$$
 \mathbb E_b d(b)^2=o(1).
$$
Clip each coordinate at $\pm L/\sqrt m$ to obtain $b'$. The expected squared clipping error is at most $\mathbb E[Z^2\,1_{\{|Z|>L\}}]$ for $Z$ standard normal, regardless of correlations. Using the same column and the same standard normal in the two comparisons gives $d(b)\le d(b')+2\|b-b'\|$. Apply §3.1 for fixed $L$, then let $L\to\infty$.

Define the conditional variance
$$
 V_K(y)=h^\top K h/m,\qquad \mathbb E_y V_K=\operatorname{tr}K/m.
$$
Two consequences will be used. Different choices of $K$ are intentional.

1. **No escape of mass.** Whenever column sets $E$ have probability tending to zero, $\mathbb E_y 1_E V_K\to0$, even with unbounded $\|K\|_{\rm op}$. To see this, $(|x|-A)_+$ is 1-Lipschitz. Its $L^2$ norm under the law of $b^\top h$ is at most $d(b)$ plus its norm under the matching Gaussian. After squaring and averaging over $b$ this costs at most $2\mathbb E_b d(b)^2+6\mathbb E_b\|b\|^4/A^2$. Here $\mathbb E_b\|b\|^4=((\operatorname{tr}K)^2+2\operatorname{tr}K^2)/m^2\le3$. Since $x^2\le 2A^2+2(|x|-A)_+^2$ and $\mathbb E_b(b^\top h)^2=V_K$, the assertion follows by first fixing $A$, then increasing it.
2. **Concentration for bounded operators.** If $\|K\|_{\rm op}=O(1)$ then $\operatorname{Var}_y V_K=o(1)$. The cosine test at frequency one gives
   $$
   \mathbb E_y e^{-V_K/2}=\mathbb E_b e^{-\|b\|^2/2}+o(1)
   =e^{-\operatorname{tr}K/(2m)}+o(1).
   $$
   The first step uses §3.2 and the conditional Gaussian law given $y$. The second uses $\operatorname{Var}_b\|b\|^2=2\operatorname{tr}K^2/m^2=O(1/m)$. Since $0\le V_K\le\|K\|_{\rm op}$, the second derivative of $x\mapsto e^{-x/2}$ is bounded below by a positive constant on the relevant interval. The vanishing Jensen gap proves concentration.

### 3.3. Recovering the full operator, including unbounded test vectors

For a real column function $v$ put
$$
 B_v=\mathbb E_y[v(hh^\top-I)],\qquad Q_v(y)=h^\top B_v h/m .
$$
The diagonal of $B_v$ vanishes. For $\mathbb E v^2\le1$ each row has squared norm at most one by Bessel applied to $(h_i h_j)_{j\ne i}$ for fixed $i$. In particular $\operatorname{tr}B_v^2\le m$. We have
$$
 \mathbb E_y v Q_v=\|B_v\|_F^2/m,\qquad
 \sup_{\mathbb E v^2\le1}\|B_v\|_F^2=\|M_T\|.
$$
The second identity is the ordered-pair quadratic form, and real tests suffice.

First suppose $|w|\le1$. Then $-I\preceq\mathbb E w hh^\top\preceq I$ and $\|B_w\|_{\rm op}\le2$. Use $K=I+B_w/2$. It has unit diagonal, spectrum in $[0,2]$ and $V_K=1+Q_w/2$ with mean one. Concentration in §3.2 shows $\mathbb E Q_w^2=o(1)$ and hence $\|B_w\|_F^2/m=o(1)$ for any such sequence $w$.

Now take arbitrary $\mathbb E v^2\le1$. With $w=\operatorname{sign}Q_v$,
$$
 \mathbb E|Q_v|=\operatorname{tr}(B_w B_v)/m
 \le(\|B_w\|_F/\sqrt m)(\|B_v\|_F/\sqrt m)=o(1).
$$
Thus $Q_v\to0$ in probability. To pass to the second moment, use the **other** covariance $K=B_v^2$. It has diagonal at most one by the row bound. Cauchy–Schwarz and $\|h\|^2=m$ give $Q_v^2\le V_{B_v^2}$. Apply the no-escape assertion to $E=\{|Q_v|>\eta\}$ for each fixed $\eta>0$. This yields $\limsup\mathbb E Q_v^2\le\eta^2$, hence $\mathbb E Q_v^2=o(1)$. Finally $\|B_v\|_F^2/m=\mathbb E vQ_v=o(1)$. Choosing a maximizing $v$ proves the deterministic conclusion.

### 3.4. Back to random samples

The Gaussian paper's global estimate gives $\|M_S\|\le32D=o(k)$ with high probability for every $k=o(N)$, uniformly in the input. If $G_s\to0$ in probability but $R_s$ stays above a fixed $\eta>0$ with probability bounded below along a subsequence, choose realizations satisfying that violation, the global bound, and $G_s=o(1)$. A witnessing $T$ has $s\le m\le32D/\eta=o(k)$ by positivity. This contradicts §3.3. This step is why the padding argument never has to fill an already full sample.

## 4. Sharp limitation of any criterion based on four-row data

Let $k\to\infty$, $k=o(N)$ and $\ell=\log(N/k)=o(\log N)$. Choose an even integer $t\ge4$ not divisible by three, with
$$
 r=(t^2+2)/3\to\infty,\qquad r\le\log N/(3\log(2N/k)).
$$
For example choose the largest allowed $t$ under the bound. Then $r$ is even and $t\le r$. Construct a block of $r$ signs by giving their sum $J$ the law below.
$$
 \Pr(J=t)=\Pr(J=-t)=\frac{r}{2t^2},\qquad
 \Pr(J=0)=1-\frac r{t^2}.
$$
Given $J$, use the uniform distribution on the corresponding slice. These are rational probabilities. Take $\lfloor N/r\rfloor$ independent blocks and independent fair signs for leftover labels. Realize the joint law by a uniform list of columns with repetitions using a common denominator. The length may be very large, which the array hypotheses permit.

**All joint moments through order four match independent signs.** Symmetry kills odd moments. Exchangeability and $\mathbb E J^2=r$ give zero two-row correlations. Now $\mathbb E J^4=rt^2=3r^2-2r$, exactly the contribution of even multiplicities in the fourth power. Terms with two odd indices vanish by the two-row calculation. All remaining terms have the same four-distinct-index expectation, so it is zero. Independence across blocks finishes the check. Thus the rows are orthogonal and the distinct unordered pair products are orthonormal. In particular (H) holds with zero correlation and $\|M_T\|=2$ whenever $|T|\ge2$.

**The sample typically contains a whole block.** For any fixed block the inclusion probability is $(k)_r/(N)_r\ge(k/(2N))^r\ge N^{-1/3}$, since $r=o(k)$. The expected number of complete blocks is at least $\lfloor N/r\rfloor N^{-1/3}\to\infty$. Distinct blocks have nonpositive inclusion covariance by the falling-factorial formula. Variance is at most the mean, so with high probability some complete block occurs.

**Failure at $s=r$.** Then $R_s=2/r\to0$ deterministically. Yet equal coefficients $1/\sqrt r$ on a complete block give $J/\sqrt r$ with an atom at zero of mass tending to $2/3$, and consequently Kolmogorov distance at least $1/3-o(1)$ from normal. For comparison, take independent fair signs on all $N$ labels and replicate the two column spaces to a common length. The entire four-row data, even the ordered pair Gram matrix for every sublist, agree. The independent array has uniform normality by the ordinary triangular-array CLT since $s\to\infty$ (or directly by the product of cosines and unit second moment). Thus no criterion determined by moments through order four, $N,n,k,s$ and the sampled labels can distinguish these two arrays.

The short numerical check used the integer recurrence for sums of products over ordered distinct indices on a fixed slice, $P_0=1$, $P_1=J$, $P_{j+1}=JP_j-j(r-j+1)P_{j-1}$. For $t=4,8,10,14,16,20,22,26,28,32$, the weighted numerators $(t^2-r)P_j(0)+rP_j(t)$ vanished at $j=2,4$. The proof above does not rely on these checks.

## 5. Interpretation and limits

- **Walsh.** If $L$ is maximum common-shift multiplicity on $S$, then $R_s=\min(1,2L/s)$ for $k\ge2$. Take endpoints of the maximal matching and pad if needed. The upper bound follows from the Walsh eigenvalue formula and the matching bound. The paper's load estimates recover its threshold.
- **Paley I.** The local operator estimate in §7 gives $R_s\to0$ as soon as $s\to\infty$ for any $k=o(N)$. The present equivalence then applies in the stated log range. The nearly linear small-$s$ Paley I question is still open here. The block example concerns general arrays only.
- **Paley II.** For $l$ complete matched pairs the $l$ product vectors have mutual correlation $1-8/N$. Testing their Gram matrix against the all-ones vector and counting both orientations gives $\|M_T\|\ge2[1+(l-1)(1-8/N)]$ on the $2l$ endpoints, as expected.
- **What remains.** This is a characterization of a typical random sample by a hereditary spectral quantity. It is not an efficiently computable formula from the unsampled array. The example shows a real loss of information beyond the range of the proof. It does not settle every intermediate parameter window, nor a general criterion using higher-order structure.
- **Priority status.** No originality claim. The classical Walsh comparison and its qualifications are in [the earlier search](gaposhkin-walsh-extensions-2026-12-16.md). Finite-order independence failing to imply a CLT is classical, for instance [Bradley and Pruss](https://arxiv.org/abs/0810.1707). The issue here is a complete exceptional block inside a typical sample. A brief search for orthonormal systems, weighted Gaussian limits and quadratic tests is insufficient to settle priority. The two parts needing independent attack are the Gaussian-coefficient implication in §3 and the exact range in which the §7 proof transfers in §2.

**Stop.** No further attempt at a higher-order criterion or at the square case in this pass.
