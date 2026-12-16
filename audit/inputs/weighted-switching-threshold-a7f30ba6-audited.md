# A sharp threshold for Gaussian column sums after adversarial row selection

Private candidate theorem, 16 December 2026. INTERNAL-NONINDEPENDENT. Not part of either frozen audit. This proof uses the trace and characteristic-function arguments of [random-row-switching.md](random-row-switching.md) together with the dyadic grouping idea of [sharp-gap.md](sharp-gap.md). It does not assume the more general [mixture extension](mixture-extension.md).

## 1. What an adversary may do

Take any $N$ mutually orthogonal sign rows $h_i$ on uniformly weighted columns. Choose a uniform set $S$ of $k$ rows where $k\to\infty$ and $k=o(N)$. Put
$$
    \mu=k^2/N,\quad H=\log N,\qquad
    D=1+\mu+\frac{H}{\log(2+H/\mu)}.                                  \tag{1}
$$
For any integers $1\le s\le k$, consider the maximum Wasserstein-2 distance to the standard normal over the column distributions of
$$
                  \sum_{i\in S} a_i h_i,\qquad
       \sum a_i^2=1,\qquad \max |a_i|\le1/\sqrt{s}.
$$
**Claim.** If $s/D\to\infty$, this maximum goes to zero in probability, uniformly in the input array. Conversely, along Walsh orders if $s=O(D)$ the maximum stays bounded away from zero with high probability. The converse already holds for equal-magnitude signings on exactly $s$ adaptively selected rows. Thus $s/D\to\infty$ is necessary and sufficient for a universal guarantee along powers of two, by passage to subsequences.

In particular after seeing the random sample, choose any $s$ of its rows, sign them any way, and optimize the column signs. Above the threshold the resulting score divided by the number of columns and by $\sqrt{s}$ always tends to $\sqrt{2/\pi}$. Below the threshold there are choices giving a strictly smaller score if $s\to\infty$. This last statement concerns **all** signings. It is not a claim about failure of the maximum over both sets of signs.

| Sample size | Required spread of the weights |
|---|---|
| $k\le N^{1/2-c}$, $c>0$ fixed | Just $\max |a_i|\to0$ |
| $k\sim\sqrt N$ | $s\gg\log N/\log\log N$ in the sense of diverging ratio |
| $k\ge\sqrt{N\log N}$, $k=o(N)$ | $s/(k^2/N)\to\infty$ |

The full-sample theorem follows since $D=o(k)$. To see the latter, for $k\le N^{1/3}$ the logarithmic term is bounded, while otherwise it is $O(\log N)=o(k)$.

## 2. A stronger product estimate

Use the notation of Section 2 of the switching note. With probability tending to one,
$$
  \|M_S\|_{\mathrm{op}}\le C D,\qquad
  M_S=\sum_{i\ne j\in S}(h_i h_j)\otimes(h_i h_j)^*.                   \tag{2}
$$
Indeed split $S=I\cup J$ uniformly in balanced halves and let $B_j$ be the sum over $i\in I$ for a fixed $j\in J$. It is a projection, of trace at most $k$, and its conditional mean at each draw is bounded by $k/(N-k)$ times the identity by Bessel. With $Q$ the running cross sum and $\theta>0$, the trace argument in that note gives
$$
 \operatorname{tr}(e^{\theta(Q+B_j)}-e^{\theta Q})
     \le(e^\theta-1)\operatorname{tr}(B_j e^{\theta Q}).
$$
This follows also by applying the same second derivative calculation to $\operatorname{tr}\exp(\theta Q+tB_j)$ for $0\le t\le\theta$. Subtract the identity within the trace to remove the ambient dimension. Taking conditional expectations and iterating proves
$$
 \mathbb E e^{\theta\|Q_{\rm final}\|}
    \le 1+k^2(e^\theta-1)\exp(2\mu(e^\theta-1)).
$$
Given $S$, the average cross sum is $|I||J|M_S/(k(k-1))\ge M_S/4$. Jensen transfers the same exponential bound to $\|M_S\|/4$. Take $\theta=\log(1+H/\mu)$. The log of the right side is $O(H)$ since $k^2 H/\mu=NH$. Exponential Markov proves (2), using $H/\theta=O(D)$.

For every $|v|\le1$ and any $T\subset S$ of size at most $C_0 m$, (2) implies
$$
 \sum_{i\ne j\in T}|\langle v h_i,h_j\rangle|^2=O(D),\qquad
 \sum_{i\ne j\in T}\|P_T(v h_i h_j)\|_2^2=O_{C_0}(mD),                \tag{3}
$$
where $P_T$ is projection on the rows of $T$. The first uses the operator as a quadratic form, the second sums this estimate after multiplying $v$ by each test row.

## 3. Normality of one block, independent of its preceding sum

For later use take $m/D\to\infty$, $m\le k$. Suppose $B$ has coefficient norm at most one, at most $C_0m$ terms and largest coefficient $\le C_0/\sqrt m$. Suppose $P$ is another real sum on **disjoint** sampled labels, with norm at most one and at most $C_0m$ terms, with unrestricted individual coefficients. We claim that on good samples along any subsequence with $\|B\|_2^2\to b^2$ and $P\Rightarrow P_*$,
$$
                         (P,B)\Rightarrow(P_*, bZ)                    \tag{4}
$$
where $Z$ is standard normal independent of $P_*$. In particular the squares of $B$ are uniformly integrable. We spell out the changes to the predictor proof to account for the sizes and the conditioning.

For fixed real $t,u$ put $v=\exp(itB+iuP)$. On the combined support $T$ write $tB+uP=\sum x_i h_i$. For small fixed $\delta>0$ encode exactly in the ideal predictor the largest $\lfloor\delta m\rfloor$ coefficients of $P$ (or all of them if fewer). Call these labels $F$. All other $x_i$ have size $O_{\delta,t,u,C_0}(1/\sqrt m)$. Retain each of the latter independently with probability $\delta$, using indicators $I_i$. Define
$$
 Y=\exp(i\sum_{F}x_i h_i)\prod_{i\in T\setminus F}
                       [1+I_i(e^{i x_i h_i}-1)/\delta].
$$
The sup norm is bounded by a fixed constant depending on $\delta,t,u$ by summing the squares of the arguments. With probability $1-o(1)$ there are at most $(2C_0+2)\delta m$ labels to describe, increasing $C_0$ to cover the combined support as needed.

Write $\ell=\log(N/k)\to\infty$. Since $m\ge D\ge k^2/N$, we have $\log(N/m)\le2\ell$. Encoding the unordered retained set, flags for $F$, and any fixed-accuracy Euclidean net of the retained coefficients costs at most
$$
        C_{C_0}\delta m\ell+O_{\delta,t,u,C_0,\rho}(m)
$$
in log cardinality for $L^2$ accuracy $\rho>0$. Here and below constants multiplying $\delta m\ell$ are independent of $\delta$. The fixed-accuracy net works by the logarithm estimate of Section 3 of the switching note on the small coefficients. On $F$ use the ordinary Lipschitz bound for an imaginary exponential. Net elements must satisfy the same coefficient bounds. This is a predetermined finite family, not chosen using $S$.

For each net element take its largest $A m$ absolute population correlations (or all labels if fewer), $A$ fixed. With high probability all such lists contain at most $C'_{C_0}\delta m$ sampled labels. Indeed for a fixed list the cost is at most $2^{Am}\exp(-C'_{C_0}\delta m\ell)$, and $C'$ can dominate the description exponent. Sum over $m\ge\lceil D\rceil$ by geometric series. Outside the resulting exceptional list in $T$ the projected coefficient norm of $Y$ is at most $\rho+O_{\delta,t,u}(A^{-1/2})$. This is uniform over all the predictors, including adaptively chosen supports.

With $\xi_i=I_i/\delta-1$ outside $F$ and zero on $F$, the centered product expansion gives
$$
       \big(\langle Y,h_j\rangle\big)_{j\in T}
        =\big(\langle v,h_j\rangle+i\xi_j x_j \mathbb E v\big)_{j\in T}
                      +o_{\ell^2}(1)                                  \tag{5}
$$
in auxiliary mean square. To verify, use Section 4 of the switching note with (3). Degree one off the diagonal costs $O_\delta(D/m)$ in mean square, since the active coefficients have square $O_\delta(1/m)$. In each higher fixed degree fixing all but two factors gives projected pair cost $O_\delta(mD/m^2)$, and the Taylor replacement errors are $O_\delta(1/m)$ in squared sum. The factorial tail is bounded as there using $\sum x_i^2=O_{t,u}(1)$. Constants here may depend on the fixed degree, $t,u,C_0$.

For omitted labels of $B$ multiply (5) by the corresponding coefficients of $B$ and sum. The norm of the vector $\langle v,h_j\rangle-i x_j\mathbb E v$ is at most $1+|t|+|u|$. Its contribution on the exceptional list costs $O_{C_0,t,u}(\sqrt{\delta})$ by flatness of $B$. The too-many-retentions event costs $o(1)$ by that same norm bound. Taking the auxiliary expectation, sending $N\to\infty$, then $\rho\to0$, $A\to\infty$, and $\delta\to0$ gives
$$
             \mathbb E[B v]-it\|B\|_2^2\mathbb E v=o(1).
$$
Here no label of $B$ was in $F$. The characteristic-function equation proves (4), as in Section 1 of the switching note. The second moments converge to the second moment of the limit, proving uniform integrability. All high-probability events can be intersected for successively longer finite lists of fixed rational parameters in subsequence arguments.


## 4. No restriction to one coefficient scale

Write $d=\lceil D\rceil$. Sort the coefficients in decreasing absolute value, padding with zeros up to $k$. Make successive blocks $X_j$ of lengths $m_j=2^j d$, with the last shortened. Put $P_j=\sum_{i<j}X_i$ and $w_j=\sqrt{m_j}\max_{\mathrm{block}\ j}|a_i|$. We have
$$
         w_0^2\le d/s=o(1),\qquad \sum_j w_j^2\le 2+o(1)
$$
by comparison with the preceding block. Every bounded number of initial blocks has vanishing norm. The total number of blocks is $O(1+\ell)$ since $k/d\le N/k$. A shortened final block may have nominal length up to $2k$, harmless by replacing $m$ in Section 3 by $\min(m,k)$ and increasing $C_0$.

### 4.1 Linear terms across block boundaries

Fix real $t$ and $F(x)=e^{itx}$. Put $\Delta_i=F'(P_i+X_i)-F'(P_i)$. Uniformly on good samples for $i<j$ we have
$$
 |\mathbb E[X_j\Delta_i]|
 \le C_t w_i w_j(2^{-(j-i)/4}+e^{-\ell/4})+O_t(e^{-2\ell}).           \tag{6}
$$
Here is the list argument, including the case of slowly vanishing sampling density. For each $m=m_i$ encode the support of $P_i+X_i$ of size at most $2m$, the block flags, and a Euclidean net of the coefficients with accuracy $e^{-2\ell}$. This gives at most $\exp(C m\ell)$ descriptions since $\log(N/m)\le2\ell$. By Lipschitz continuity this approximates $\Delta_i$ to $O_t(e^{-2\ell})$ in $L^2$. Its norm before rounding is $O_t(w_i)$.

For any such net element take squared population correlations as weights. Beyond the largest $M$ entries, the sampled weight is at most
$$
             C'(m/M+e^{-\ell/2})\times\text{total weight}              \tag{7}
$$
simultaneously for $M=\lceil\sqrt{m_i m_j}\rceil$. Normalize the total to one, zero out the top $M$, and call the residual weights $b_l\le1/M$. The exponential moment at parameter $M\ell/2$ of their sampled mass is bounded by
$$
  \prod_l[1+e^{-\ell}(e^{M\ell b_l/2}-1)]
                 \le \exp(M e^{-\ell/2})
$$
by inclusion probabilities and convexity. Markov at the threshold in (7) beats the description count for large $C'$. There are $O((1+\ell)^2)$ scale pairs. On the top $M$ entries use $\sqrt{M/m_j}\,w_j$ for the pairing coefficient norm, and on the rest use (7) and Bessel. This gives (6).

Group adjacent blocks into runs of $W$ blocks with an initial possibly shorter run. Average over the $W$ offsets. Write $B$ for a run and $P$ for the sum preceding it. Then
$$
 \operatorname{average}_{\rm offsets}
     \sum_{\rm runs} |\mathbb E[B F'(P)]|
                  \le C_t/W+o(1).                                    \tag{8}
$$
Indeed telescope the derivative from $F'(0)$, then use (6) on pairs in distinct runs. Their separation probability is at most $(j-i)/W$, and $\sum_i w_i w_{i+r}\le 2+o(1)$. The terms with factors $e^{-\ell/4}, e^{-2\ell}$ are negligible by the block count. The $F'(0)$ term costs at most $|t|(\sum_{i\in S}|\mathbb E h_i|^2)^{1/2}$ by Cauchy–Schwarz across runs. This tends to zero in probability since the expected sum inside the root is at most $k/N$ by Bessel.

### 4.2 Replacement by normal increments

For fixed $W$ and any run put $b^2=\sum_{\mathrm{run}}w_j^2$, omitting zero runs. We claim
$$
 \mathbb E F(P+B)-e^{-t^2\|B\|_2^2/2}\mathbb E F(P)
               =\mathbb E[B F'(P)]+o(1)b^2                            \tag{9}
$$
uniformly over runs whose starting block index goes to infinity. In fact $Y=B/b$ has norm at most one, with largest coefficient at most $1/\sqrt{m_{\rm start}}$, and $P$ uses at most $m_{\rm start}$ labels disjoint from the run. The run uses at most $2^W m_{\rm start}$ labels. Apply (4) after taking a subsequence with limiting norms, limiting $b$, and weak limit of $P$. If $b$ stays positive, independence and centered normality give (9) directly, with convergence of the linear term by bounded second moments. If $b\to0$, Taylor expand the left side through degree two. The remainder is $o(b^2)$ since $Y^2$ is uniformly integrable and $F''$ is bounded uniformly continuous. The quadratic term cancels by
$$
  \mathbb E[Y^2 F(P)]-\|Y\|_2^2\mathbb E F(P)\longrightarrow0
$$
from (4) and uniform integrability. This proves (9) by the subsequence criterion. Runs starting at bounded indices have $b\to0$ and error $O_t(b^2)$ by the crude Taylor bound. Equivalently, to sum errors, discard a fixed initial segment, use the uniform limit with the starting index tending to infinity, and use $\sum b^2\le2+o(1)$.

Iterate (9) along the runs. All scalar propagation factors have modulus at most one and their product is $e^{-t^2/2}$ by orthogonality. Average the absolute error estimate over offsets and apply (8). The limiting discrepancy at fixed $t$ is at most $C_t/W$. Now take $W\to\infty$. The second moment is identically one, so this convergence of characteristic functions gives convergence in Wasserstein-2. Uniformity follows by contradiction, choosing any violating coefficient sequence along good samples. Rational $t$ suffice by the first-moment bound.

## 5. Walsh obstruction at the same scale

In the binary group of size $N$, each nonzero shift gives a perfect matching of row labels. With high probability some matching contains at least $cD$ sampled edges when $D\to\infty$. For $\mu\ge H$ this follows even by averaging $\binom{k}{2}$ pairs over $N-1$ shifts. For $\mu<H$ put $R=H/\log(2+H/\mu)$, so $\mu\le C R$. It suffices to treat $R\to\infty$, which implies $\mu\ge N^{-o(1)}$.

Sample independently with probability $q=k/(2N)$ and put $r=\lfloor c_0 R\rfloor$ with a small absolute $c_0$. Count fully sampled configurations of $r$ distinct edges from one shift. If $Z$ is the count then
$$
   \frac{\mathbb E Z^2}{(\mathbb E Z)^2}
          =\mathbb E_{E,E'} q^{-|V(E)\cap V(E')|},
$$
where $E,E'$ are independent uniform configurations and $V$ denotes their endpoints. Put $M=N/2$. When the shifts coincide, with probability $1/(N-1)$, the conditional expectation is at most
$$
             (1+(r/M)q^{-2})^r=(1+8r/\mu)^r
$$
by expanding across the first $r$ edges and using inclusion probabilities. Its logarithm is at most $H/2$ for small enough $c_0$, since $\log(1+8r/\mu)\le C\log(2+H/\mu)$.

When the shifts differ, their union splits into four-cycles. Let $U$ be the number of cycles in which both first-matching edges were chosen. Then the second matching has $2U$ edges with both endpoints touched and at most $2r$ with one endpoint touched. Conditional on the first configuration the expectation is bounded by
$$
   \exp(2r^2/(M q))\,(1+r/(M q^2))^{2U}.
$$
For any $z\ge1$, $\mathbb E z^U\le \exp((N/4)(r/M)^2(z-1))$ by expanding over disjoint cycles. Here $z=(1+8r/\mu)^2=N^{o(1)}$, $r=O(H)$ and $k=N^{1/2+o(1)}$. Both exponential bounds therefore tend to one. The second moment proves existence with high probability. A common random ordering pads the Bernoulli sample to the desired size with probability $1-o(1)$.

If $s\to\infty$ with $s=O(D)$, pick $l$ sampled pairs with $l\le s/2$ and $l/s$ bounded below. Complete to exactly $s$ rows arbitrarily. Use independent random signs per pair (the same on its two rows), and independent signs on the remaining singletons. On half the columns the pair terms vanish, and on the other half they double. After passing to a limit $l/s\to\alpha>0$, the expected absolute normalized score averaged over columns tends to
$$
               \sqrt{2/\pi}\,
             \frac{\sqrt{1-2\alpha}+\sqrt{1+2\alpha}}2
                         <\sqrt{2/\pi}
$$
by the independent bounded-summand central limit theorem, with the zero-variance case by second moments. Some signing is at most this average, separating its column law from a standard normal by the absolute-value test. If $s$ remains bounded, any equal signing has a distribution on a bounded number of values, also separated in Wasserstein distance. This completes the proposed converse.

## 6. Where to check

The proof rests most heavily on (4) with the *disjoint* unrestricted prefix, the description count for slowly vanishing sample density, and the two uses of uniform integrability in (9). The Walsh lower bound has a separate combinatorial proof. The upper bound is independent of character structure and of the entropy argument in [the measurement-loss note](erasure-threshold.md).

