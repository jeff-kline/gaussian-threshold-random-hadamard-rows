# Gaussian approximation on random Paley rows

Private scoping note · 16 December 2026 · Codex assessment, no independent audit

**Verdict for the indicated quadratic-shift model (Paley I).** I get a candidate sufficient condition of $s\to\infty$ for **every fixed** $\delta>0$ and $k\le N^{1-\delta}$. This includes polynomial samples above the square-root scale, where the universal threshold can be much larger. The mechanism combines the four-shift Weil bound, a short description of a large eigenvalue, and the existing Gaussian proof. Weil moment comparison by itself gives only subpolynomial supports. I do **not** get all $k=o(N)$. The barrier left by this argument is the cost of describing small supports in a nearly linear sample.

**Verdict for the name “Paley matrices” without qualification.** There is an obstruction. The doubled Paley II construction has a fixed matching of almost identical row products. When $k/\sqrt N\to\infty$, $k=o(N)$, a typical sample contains a diverging number of complete pairs and the resulting sums vanish on nearly half the columns. Thus $s\to\infty$ alone cannot suffice for both constructions.

This assessment is outside the parked release. It uses [the local Gaussian paper](../../gaussian-threshold-random-hadamard-rows_release/paper/main.tex) at `3f7dc19a3dfc60579df3cd6785a1be08a865e035`, chiefly §§2–5. Source line numbers below use that snapshot. No claim of originality or independent verification. This is a single Codex pass. The proposed Opus and Sonnet models were unavailable.

## 1. Short priority check before the calculation

- Davenport and Erdős treated quadratic character sums on a short interval with the origin chosen uniformly. See [Harper, introduction and Theorem 1](https://arxiv.org/pdf/2203.09448#page=4). The classical range is $H\to\infty$, $\log H=o(\log q)$. Harper also proves **failure** of a general Gaussian limit for the Legendre symbol at $H=q/(\log q)^A$, for fixed $A>0$, along the family of primes. This precludes casually claiming a result for all deterministic sets of shifts. It does not give a bad sublist inside most random samples, or by itself a counterexample in the required congruence class.
- [Perret-Gentil, Theorem 2.14 and Remark 2.15(1)](https://arxiv.org/pdf/1609.09334#page=8) explicitly allows small noninterval shift sets for suitable families of trace functions. The core distinction here is simultaneous arbitrary real coefficients chosen on a random sample, whose available support can grow as a fixed power. The weighted moment calculation below should be treated as routine. [On the distribution of very short character sums](https://arxiv.org/abs/2512.02915) varies the range of starting points, another quantifier.
- [Mauduit and Sárközy, Acta Arith. 82 (1997)](https://doi.org/10.4064/aa-82-4-365-377) is the classical pseudorandom-sequence lead for the Legendre symbol. Its correlation-measure viewpoint motivates testing products of shifts. Here one needs only complete sums. The [multiplicative-character form of Weil’s bound, Theorem 3.7](https://people.cs.uchicago.edu/~laci/papers/span1.pdf#page=14) gives the estimate directly.
- [The standard constructions and Definition 1.23](https://catalogimages.wiley.com/images/db/pdf/9781119520245.excerpt.pdf#page=21) distinguish types I and II. The simple shifted-character description applies to the former, up to a border and diagonal. The doubling in the latter changes the answer.
- Internal comparison matters. [The earlier compression argument, §1](compression.md) uses a small set to predict labels in a bad set via weighted degrees. That argument controls a trace of a square, which can tolerate one eigenvalue of order the set size. The Gaussian argument needs to exclude such a single eigenvalue. The first description in §4 below captures its direction. The second is a weighted-degree description in the spirit of that earlier argument.

Searches included English web and arXiv text searches for Legendre shifts, weighted short character sums, moving origins, arbitrary subsets of shifts, Paley Hadamard row CLTs, Mauduit–Sárközy correlation measures and Paley pair products. I found no statement of the fixed-power random-support conclusion in this short check. The priority of the abstract spectral estimate below is unexamined. No comprehensive citation-index search or full audit of the cited papers was made.

## 2. Normalization and easy ranges

For $q\equiv3\bmod4$ an odd prime power, take $N=q+1$, the standard type I matrix with row and column labels $\mathbb F_q\cup\{\infty\}$. Scalar products are averages over columns. In a standard orientation a finite row agrees with $\chi(x-u)$ up to conventions at the diagonal and border and a possible row sign. The border row is constant up to sign. A joint product of four different rows has at least three distinct finite shifts, so the polynomial in the complete sum is squarefree. Accounting for at most four diagonal entries and the border gives
$$
 |\mathbb E h_i h_j h_l h_r|\le(3\sqrt q+5)/(q+1)\le C/\sqrt N
 \quad\text{for distinct } i,j,l,r.
$$
This estimate survives row and column sign changes and permutations. When two unordered pairs share exactly one index, their products are orthogonal. Below, the **only extra hypothesis** on an orthogonal sign system is that different unordered pair products have absolute inner product at most $C/\sqrt N$. The column count need not equal $N$.

For the original shift model, omit the border row, sampled with probability $k/N=o(1)$. In a fixed $d$th moment of a unit sum on at most $m$ shifts, terms with all multiplicities even agree with independent signs. Others have a nonempty product of distinct shifts after cancellations and contribute at most
$$
 O_d(q^{-1/2})\left(\sum |a_i|\right)^d\le O_d(m^{d/2}/\sqrt q)
$$
in total absolute error. This proves the expected comparison for $m=q^{o(1)}$ and $\max|a_i|\to0$ by the method of moments. For $m=q^\beta$ the bound stops vanishing when $d\beta\ge1$. The failure is in summing absolute errors. It is not a counterexample.

For a first check independent of the argument below, define the **unordered** operator
$$
 A_T=\sum_{\{i,j\}\subset T} g_{ij}\otimes g_{ij},\qquad
 g_{ij}=h_i h_j,\qquad m=|T|.
$$
Here $(g\otimes g)v=\langle v,g\rangle g$ and $M_T=2A_T$ in the paper. The Gram row-sum estimate gives $\|A_T\|\le 1+C m^2/\sqrt N$. The paper’s global event also gives $\|A_T\|\lesssim D$ for every $T\subset S$, by positivity. Consequently
$$
 \|A_T\|/m\lesssim 1/m+\min(m/\sqrt N,D/m)
 \le 1/m+\sqrt{D/\sqrt N}.
$$
Thus the product estimates already suffice for diverging $m$ when $k=o(N^{3/4})$, since then $D=o(\sqrt N)$. The change needed in the paper’s support counts is described in §5. This is a fallback if the stronger step fails review.

## 3. Test that bridges the remaining polynomial range

**Candidate local operator estimate.** For every fixed $\tau>0$ there exists $m_0=m_0(\tau,C)$ such that for a uniform $k$-subset $S$ with $k=o(N)$, with probability tending to one,
$$
 \|A_T\|\le\tau |T|\qquad\text{for every }T\subseteq S,\quad |T|\ge m_0.
$$
This estimate itself permits all sparse sampling densities. Its Gaussian application below has an additional restriction. The intuition is that a violating direction can be recovered to constant accuracy from few labels, and in that direction a small set of vertices predicts many of the remaining labels. The estimate is for a single operator norm, not just an averaged trace.

## 4. Accounting for the two descriptions

Fix $0<\tau<1/4$. If $\lambda=\|A_T\|\ge\tau m$ with $m\ge2/\tau$, the Gram estimate forces $m\ge c_{\tau,C}\sqrt N$. We may restrict to that range and $m\le k=o(N)$. For any unit real vector $v$ in column space, Bessel on the orthonormal family $(h_i h_j)_{j\ne i}$ gives
$$
 \sum_{j\ne i}|\langle v,g_{ij}\rangle|^2\le1,\qquad \|A_T\|\le m/2.
$$
Real vectors suffice since all the operators are real symmetric.

**First description.** Take a unit top eigenvector $v$ of $A_T$, choose a uniform $r$-subset $B$ of $T$ with $r=\lceil m^{3/4}\rceil$, and put $\pi_j=(r)_j/(m)_j$. Then
$$
 \mathbb E A_Bv=\pi_2\lambda v,\qquad
 \mathbb E\|A_Bv\|^2=\pi_2\lambda+\pi_4(\lambda^2-\lambda).
$$
Indeed the diagonal terms contribute $\lambda$, the terms sharing one endpoint vanish by orthogonality, and all remaining terms appear with probability $\pi_4$. Since $\pi_4\le\pi_2^2$ and $\lambda\ge1$, some choice of $B$ satisfies
$$
 \left\|A_Bv/(\pi_2\lambda)-v\right\|\le(\pi_2\lambda)^{-1/2}=o(1).
$$
This statement alone would still use the unknown $v$. Instead take the spectral subspace of $A_B$ for eigenvalues at least $\pi_2\tau m/2$. On its orthogonal complement $I-A_B/(\pi_2\lambda)$ has eigenvalues at least $1/2$, so $v$ lies within $o(1)$ of this predetermined subspace. Its dimension is bounded by
$$
 \frac{4\operatorname{tr}A_B^2}{(\pi_2\tau m)^2}
 \lesssim_{\tau,C}\frac{r^2+r^4/N}{(r^2/m)^2}
 =O_{\tau,C}(m^2/r^2+m^2/N)=o(m).
$$
The trace bound follows by squaring pairwise inner products. The last estimate is uniform since $m/N\le k/N$. Cover each unit sphere by a fixed $\tau/8$-net. For large $N$ some net point $w$ has $\|v-w\|\le\tau/4$, hence $\langle w,A_Tw\rangle\ge\tau m/2$ using $\|A_T\|\le m/2$. The total log count for $B$ and the net is $O_{\tau,C}(r\log N+m^2/r^2+m^2/N)=o(m)$. The unknown $T$ was not encoded.

**Second description.** For such a predetermined $w$, put $a_{ij}=|\langle w,g_{ij}\rangle|^2$ for distinct labels and $a_{ii}=0$. Its symmetric row and column sums are at most one. Delete entries above $b=N^{-1/4}$ to obtain weights $a'$. For any family of $L$ different unordered edges, the sum of the original weights is at most $1+C(L-1)/\sqrt N$ by the Gram bound. Applying this to the heavy edges gives $Lb\le1+CL/\sqrt N$, hence $L\le2/b$ and the deleted unordered weight is $O(1)$ **globally**.

The remaining ordered weight on $T^2$ is at least $\tau m/2$ for large $m$. Thus at least $\tau m/4$ vertices $j$ in $T$ have $\sum_{i\in T}a'_{ij}\ge\tau/4$. Select an auxiliary $U\subset T$ with independent retention probability $\theta=N^{-1/8}$. For each such $j$ the score $\sum_{i\in U}a'_{ij}$ has mean at least $\theta\tau/4$ and variance at most $\theta b$. The chance it falls below $\theta\tau/8$ is $O_\tau(b/\theta)=o(1)$. By expectation and Markov, some choice with $|U|\le2\theta m$ predicts at least $\tau m/8$ vertices of $T$. Here one can use concentration of $|U|$ since $\theta m\to\infty$. No independence among the different scores is needed.

The predetermined list of **all** labels meeting this score threshold has size at most $16m/\tau$ by the row sums. The extra log count for $U$ is $O(\theta m\log N+\log m)=o(m)$. For each fixed list the chance of at least $\tau m/8$ sampled labels is at most
$$
 2^{16m/\tau}(k/N)^{\tau m/8}.
$$
This unconditional union bound includes even lists whose descriptions happen to use sampled labels. Counting all descriptions and summing over $c_{\tau,C}\sqrt N\le m\le k$ gives $o(1)$ since $\log(N/k)\to\infty$. Together with the deterministic small-$m$ bound this gives the candidate local operator estimate.

## 5. What this would give for the Gaussian problem

Let $S$ be uniform of size $k\to\infty$, where $k\le N^{1-\delta}$ for fixed $0<\delta<1$. Let $1\le s\le k$ be integers. Write $X_a=\sum_{i\in S} a_i h_i$ on the uniform columns. The proposed conclusion for type I, and more generally for the pair correlation hypothesis in §2, is
$$
 \sup_{\|a\|_2=1,\ \|a\|_\infty\le1/\sqrt{s}}\
 \sup_{x\in\mathbb R}|\Pr_{\rm col}(X_a\le x)-\Phi(x)|
 \ \xrightarrow{\Pr_S}\ 0
 \quad\Longleftrightarrow\quad s\to\infty.
$$
The coefficients are real and supported on $S$. If $s$ stays bounded on a subsequence, take $s$ equal nonzero coefficients. There are at most $s+1$ distinct values, so the distance from a continuous distribution function is at least $1/(2(s+1))$.

For sufficiency the following are the changes to the Gaussian paper. They matter because replacing the product bound alone would leave two uses of $D$ unaccounted for.

1. **Products, lines 307–310 and 387–396.** On good samples, for any $m\to\infty$ and $|T|\le C_0m$ inside $S$, §3 gives $\|M_T\|=o(m)$. Use a diagonal choice of fixed rational tolerances and the trivial $\|M_T\|\le|T|$ for small sets. For $|v|\le1$ the two estimates become
   $$
   \sum_{i\ne j\in T}|\langle vh_i,h_j\rangle|^2\le\|M_T\|=o(m),
   \qquad
   \sum_{i\ne j\in T}\|\Pi_T(vh_ih_j)\|_2^2
      \le |T|\|M_T\|=o(m^2).
   $$
   Test against $v$ and then against $v h_l$ for each $l\in T$. This works for complex multipliers as well. The second estimate feeds the projected expansion at lines 234–264. The first removes the off-diagonal term at fixed retention probability $p$, since the squared coefficients outside the exceptional prefix cost $O_{p,t,u,C_0}(1/m)$.

2. **Predicting one block, lines 352–406.** Set $\ell=\log(N/k)\ge\delta\log N$. Now $\log(N/m)\le\ell/\delta$ for every $1\le m\le k$. The log count for the predictor net is at most
   $$
   C_{\delta,C_0}p m\ell+C_{p,t,u,C_0,\rho,\delta}m.
   $$
   Indeed at most $(2C_0+1)pm$ labels are encoded, and the flags and coefficient nets cost the second term for fixed parameters. The first constant is independent of $p$, accuracy $\rho$ and list multiplier $A$. The paper’s list lemma (i) therefore gives $O_{\delta,C_0}(pm)$ exceptional labels, summing the failure bound from $m=1$ instead of $\lceil D\rceil$. The omitted contribution from those labels is $O_{\delta,C_0}((1+|t|)\sqrt p)$. Take limits in the paper’s order, with $p\downarrow0$ last. This gives the block and prefix conclusion for every diverging $m\le k$, including uniform integrability of the normalized block squares in the sense of that lemma.

3. **Combining scales, lines 441–480.** Start the dyadic blocks at $d=s$. Then $w_0^2\le1$ and $\sum w_j^2\le3$ by the preceding-block inequality. There are $O(1+\log(k/s))=O_\delta(1+\ell)$ blocks. For the boundary approximants at line 448, fewer than $2m_i$ labels and a coefficient net of accuracy $e^{-2\ell}$ still cost $O_\delta(m_i\ell)$ in log cardinality. Thus the weighted-list and boundary estimates apply. The constant part still tends to zero by Bessel and $k/N\to0$.

   Every run now starts with $\min(m_j,k)\ge s\to\infty$. For fixed width $W$ the combined prefix and run have size at most $(2^W+1)\min(m_j,k)$. The run divided by $b=(\sum_{\rm run} w_j^2)^{1/2}$ has norm at most one and maximum coefficient at most $1/\sqrt{m_j}$, omitting zero runs. Step 2 therefore covers even the **first** run. The two cases for $b$ in lines 462–470 give an error $o(b^2)$ uniformly over runs by the same subsequence argument. Sum using $\sum b^2\le3$. No initial blocks have to be thrown away. The telescoping and offset average at lines 474–480 give the Gaussian limit as $W\to\infty$. Second moments are one, so the argument also yields the paper’s $W_2$ formulation. Continuity of $\Phi$ gives the displayed distribution-function version.

**Size of the potential gain.** For $k=\lfloor N^{4/5}\rfloor$ the universal scale $D$ is asymptotic to $N^{3/5}$. The candidate type I result permits $s=\lceil\log N\rceil$. This is a comparison of families along their respective orders. It does not assume infinitely many common Walsh and type I orders.

**Where this argument stops.** Take $k=\lfloor N/\log N\rfloor$ and $m=\lfloor\sqrt N\rfloor$. Then $\ell\sim\log\log N$ while $\log(N/m)\sim(\log N)/2$. Describing $pm$ arbitrary labels costs about $pm\log(N/m)$ for fixed $p$. The probability bound for a fixed list buys only order $pm\ell$ in the exponent for $O(pm)$ hits. Allowing $p$ to shrink would require new estimates for the predictor, whose current sup norm bound grows like $\exp(O_{t,u}(1/p^2))$, and for the resulting nets. The boundary argument also loses its $O(1+\ell)$ block count for small $s$. The candidate local operator estimate survives this example. The Gaussian conclusion remains open here.

## 6. A separate obstruction for type II

For $q\equiv1\bmod4$ take a symmetric Paley conference matrix $C$ of order $q+1$, with zero diagonal and off-diagonal signs. Put $N=2(q+1)$. In the standard doubled form
$$
 H=\begin{pmatrix} C+I & C-I\\ C-I & -C-I \end{pmatrix}
$$
the top and bottom rows with label $j$ sum to $(2C_j,-2e_j)$. On the second half of the columns they cancel everywhere except position $j$.

Let $L$ count complete pairs in $S$ from this fixed matching. Then
$$
 \mathbb E L=\frac{k(k-1)}{2(N-1)},\qquad
 \operatorname{Var} L\le \mathbb E L,
$$
since two disjoint pairs have nonpositive inclusion covariance under sampling without replacement. If $\sqrt N\ll k$ in the sense $k/\sqrt N\to\infty$ and $k=o(N)$, then with high probability there are at least $l=\lfloor k^2/(4N)\rfloor$ complete pairs. Take $s=2l$ and equal coefficients $1/\sqrt s$ on any $l$ such pairs. This sum has an atom at zero of mass at least $1/2-l/N$, so its distance in distribution function from the standard normal is at least $1/4-l/(2N)$. Here $s\to\infty$. Row signs can be absorbed in the coefficients, and column signs preserve zeros. The example disproves the unrestricted Paley conjecture. It does not determine the full type II threshold.

## 7. Small checks and recommendation

I checked orthogonality and the following integer counts directly on small prime orders. With the border indexed by $\infty$, use $C_{ij}=\chi(i-j)$ on finite indices, $C_{\infty,j}=1$, $C_{i,\infty}=\chi(-1)$ and $C_{\infty,\infty}=0$. Use $C+I$ in type I and the doubled form above in type II.

| Construction | $q$ in order | Statistic in the same order |
|---|---|---|
| I | 7, 11, 19, 31, 59 | Maximum absolute unnormalized four-distinct-row sum, including the border as an available row, was 8, 4, 12, 8, 12. |
| II | 13, 17, 29, 41, 61 | Four fixed matched pairs each canceled simultaneously on 10, 14, 26, 38, 58 columns, exactly $q+1-4$. |

These are checks on the formulas only. **Go for an independent attack on §§3–5**, starting with the net for a single large eigenvalue and the change of initial block size. Keep the all-$o(N)$ type I conjecture separate. Hold the release unchanged.
