# Random rows of orthogonal sign matrices and the switching game

Private candidate proof, 16 December 2026. INTERNAL-NONINDEPENDENT. New work outside the sharp-gap audit. Priority unresolved.

## The claim

Take **any** $N$ mutually orthogonal sign rows of length $n$, with $N\to\infty$. Choose a uniform $k$-subset $S$ of the rows, $k\to\infty$, $k=o(N)$. With probability tending to one, **simultaneously for all** $2^k$ row signings $\epsilon$, the empirical law over columns of
$$
                 k^{-1/2}\sum_{i\in S}\epsilon_i H_{ij}
$$
approaches the standard normal law. More precisely the maximum over signings of the Wasserstein-2 distance tends to zero in probability. This implies
$$
 \max_{\epsilon_i,\eta_j\in\{\pm1\}}
       \sum_{i\in S,j\le n}\epsilon_i H_{ij}\eta_j
                  =(\sqrt{2/\pi}+o_{\mathbb P}(1))\,n\sqrt k .           \tag{1}
$$
In fact the **minimum** over row signings followed by the maximum over column signings has the same asymptotic. For a fixed row signing, optimize each column by its sum's sign and integrate the absolute value. Random row signs on any sign rectangle already achieve this constant in expectation by the ordinary central limit theorem. The assertion here is the uniform matching upper bound from random row selection, even against an adversary who sees the rows. See [Alon and Spencer, §2.5](https://mathematicaster.org/teaching/lcs22/alon_probcomb.pdf#page=43) for the classical switching benchmark. This addresses a rectangular regime of the Gale–Berlekamp game. The square extremal problem is separate.

Section 5 gives failure of the universal conclusion at every fixed positive sampling density. The proof below is independent of the [sharp-gap draft](sharp-gap.md), though it uses the same idea of recovering a characteristic-function identity by predicting from a small subsample.

## 1. A more general assertion

Let $h_1,\ldots,h_N$ be any real orthonormal system on a probability space with $|h_i|\le K$ for fixed $K$. Both system and space may vary. Take $S$ as above, and let
$$
 X=\sum_{i\in S} a_i h_i,\quad \sum_i a_i^2=1,\qquad
 \max_i|a_i|\le B/\sqrt k,\qquad V=\sum_{i\in S}a_i^2 h_i^2
$$
for fixed $B$. Allow $A$ to be a bounded-$L^2$ sum on at most $r_N=o(k)$ population labels, with coefficients of bounded Euclidean norm and optional bounded constant. It can overlap $S$. With high probability the following conclusion holds uniformly over the choices, including those made after seeing $S$. For every fixed real $t,u,z$,
$$
        \mathbb E[(X-itV)\exp(itX+iuA+izV)]=o(1).                     \tag{2}
$$
The expectation here is on the original space. Equivalently as a consequence, in every joint subsequential limit along good samples,
$$
             (A,V,X)\ \Rightarrow\ (A_*,V_*,\sqrt{V_*}Z),
             \qquad Z\sim N(0,1)\text{ independent of }(A_*,V_*).
$$
Indeed extract a weak limit by bounded second moments. Use (2) first on countably many rational triples and then by continuity, passing the linear term by uniform integrability. Fourier uniqueness in the first two coordinates yields $\varphi'(t)=-t V_*\varphi(t)$ for the conditional characteristic function. This holds simultaneously on rational $t$, hence all $t$ by the finite conditional first moment. Its unique solution is the displayed conditional normal law. Also $0\le V\le K^2$, $\mathbb E V=1$, so there is no loss of second moment. For sign rows $V=1$ exactly. Weak convergence with convergence of second moments gives Wasserstein-2 convergence. A violating sequence of samples of probability bounded below could be intersected with successively more finite lists of good events and yield a contrary subsequence. This is the uniform interpretation throughout.

## 2. All off-diagonal products have small operator norm together

For $g$ write $g\otimes g^*$ for the rank-one positive operator it defines. We claim
$$
 M_S=\sum_{i,j\in S,\ i\ne j} (h_i h_j)\otimes(h_i h_j)^*,
                       \qquad \mathbb E_S\|M_S\|_{\rm op}=o(k).         \tag{3}
$$
Split the sample into two random parts $I,J$ of sizes $\lfloor k/2\rfloor,\lceil k/2\rceil$. Conditional on $I$, define $B_j=K^{-2}\sum_{i\in I}(h_i h_j)\otimes(h_i h_j)^*$ for labels outside $I$. These satisfy
$$
      0\le B_j\le I_{\rm op},\qquad \operatorname{tr} B_j\le k,
      \qquad \sum_{j\notin I} B_j\le k I_{\rm op}.
$$
The first and third follow from Bessel with multiplication by $h_j$ and $h_i$ respectively. Expose $J$ successively without replacement. At each draw the conditional mean of the next $B$ is bounded by $k/(N-k)$ times the identity.

Here is a dimension-free trace calculation on the finite span of the products. For positive $D$ and $0\le B\le I_{\rm op}$,
$$
       \operatorname{tr}(e^{D+B}-e^D)\le(e-1)\operatorname{tr}(B e^D).
$$
For $f(t)=\operatorname{tr} e^{D+tB}$, differentiation gives $f'(t)=\operatorname{tr}(B e^{D+tB})$. In an eigenbasis of $D+tB$ the second derivative is $\sum_{i,j}|B_{ij}|^2\int_0^1 e^{s\lambda_i+(1-s)\lambda_j}\,ds$, by the power series derivative. Convexity bounds it by $\operatorname{tr}(B^2 e^{D+tB})\le f'(t)$. Integrate.

For $D$ the running sum, the conditional expected next value of $\operatorname{tr}(e^D-I_{\rm op})$ is therefore at most its current value times $1+(e-1)k/(N-k)$ plus $(e-1)k$. Starting at zero, after $|J|$ draws the expected trace is $O(k^2)\exp(O(k^2/(N-k)))$. Taking $\log(1+\text{trace})$ and Jensen bounds the expected norm by $O(\log(2k)+k^2/(N-k))=o(k)$. Conditional on $S$ the average cross sum over the split is $|I||J|/(k(k-1))$ times the ordered sum in (3), up to the factor $K^{-2}$. Convexity proves (3).

In particular on good samples for every complex multiplier $|v|\le1$,
$$
 \sum_{i\ne j\in S}|\langle v h_i,h_j\rangle|^2=o(k),\qquad
 \sum_{i\ne j\in S}\|P_S(v h_i h_j)\|_2^2=o(k^2),                      \tag{4}
$$
where $P_S$ projects on the selected functions. The first inequality is (3) as a quadratic form, and the second follows by applying it to $v h_l$ for each $l\in S$. This stronger operator estimate is for the whole sample.

## 3. The description bound at all vanishing sampling densities

Fix small $p>0$. For any predetermined family of at most
$$
           \exp((2p+o(1))k\log(N/k)+O_p(k))
$$
lists of length at most $Dk$ with $D$ fixed, with high probability each list meets $S$ in at most $4pk$ labels. Indeed the probability for each is at most $2^{Dk}(k/N)^{\lceil4pk\rceil}$ and $\log(N/k)\to\infty$. The $O_p(k)$ notation here denotes deterministic dependence on $p$.

For a fixed $X,A,V$ put $v=\exp(itX+iuA+izV)$. Independently of the original space take independent Bernoulli indicators $I_i$ of mean $p$ on $S$. Use the predictor
$$
 Y=e^{iuA+izV}\prod_{i\in S}\left[1+I_i(e^{it a_i h_i}-1)/p\right].
$$
Its sup norm and all partial product norms are bounded by $C_{p,t,K}$ by $1-\cos x\le x^2/2$ and $\sum a_i^2=1$.

With auxiliary probability $1-o(1)$ at most $2pk$ labels are retained. On this event the possible predictors have a predetermined $L^2$ net of any fixed accuracy $\rho>0$ within the list budget above (the linear-in-$k$ cost can also depend on all fixed parameters and $\rho$).
* Encode the retained **unordered** subset at cost $\log\sum_{j\le2pk}\binom Nj\le 2pk\log(N/k)+O_p(k)$. Encode its coefficient vector by a fixed-accuracy Euclidean net on the unit ball, at cost $O_{p,t,K,\rho}(k)$. For clarity, the product is Lipschitz from the coefficient ball into $L^2$ with constant independent of $k$. For sufficiently large $k$ all factors have argument $|t a_i h_i|=o(1)$. The local logarithm $\log(1+(e^{ix}-1)/p)=ix/p+R(x)$ has $|R'(x)|\le C_p|x|$. The linear part uses orthonormality and the remainder uses pointwise Cauchy–Schwarz. Take a net **inside** the allowed coefficient set, then exponentiate using the bounded real parts.
* Encode $A$ by its unordered support and a Euclidean net, with cost $o(k\log(N/k))+O_\rho(k)$ since $r_N=o(k)$. Approximate $V$ by the average of $m=O_{K,z,\rho}(1)$ squares $h_i^2$. Draw indices independently with probabilities $a_i^2$ to see that expected squared error is at most $K^4/m$. The $m\log N$ cost is $o(k\log(N/k))$. Rounding these two quantities suffices because the exponential of an imaginary argument is Lipschitz.

For each net element list the $Dk$ largest absolute population correlations, or all labels if fewer. Bessel and the fixed norm bound show that outside the list the selected coefficient norm is at most $C_{p,t,K}/\sqrt D$ for that element. Therefore, on good samples, outside some $J_0\subset S$ of size at most $4pk$, the selected coefficient norm of $Y$ is at most $\rho+C_{p,t,K}/\sqrt D$. This holds for every allowed predictor with at most $2pk$ retained labels. The exceptional set can depend on the coins.


## 4. Recovering the identity

Take the inner product linear in the first variable. Write $r_i=1-e^{-it a_i h_i}$ and $\xi_i=I_i/p-1$. Then $Y=v\prod(1+\xi_i r_i)$. In auxiliary mean square,
$$
 \left(\langle Y,h_j\rangle\right)_{j\in S}
   =\left(\langle v,h_j\rangle+it\xi_j a_j\,\mathbb E[v h_j^2]\right)_{j\in S}
          +o_{\ell^2}(1).                                              \tag{5}
$$
Indeed distinct subsets in the expansion are orthogonal in the coin variables. In degree one replacing $r_i$ by $it a_i h_i$ costs $O_p(\sum a_i^4)=o(1)$ in mean square. The off-diagonal part then has mean-square cost at most a constant times $(B^2/k)$ times the first sum of (4). For each fixed degree at least two, fix the other factors, divide by their sup bounds and absorb them into the multiplier. In the two remaining factors replacing their product by $(it)^2a_i a_j h_i h_j$ costs $O(k^{-3/2})$ in norm per pair, hence $o(1)$ when squared and summed. The projected main terms cost at most a constant times $B^4/k^2$ times the second sum of (4). Summing over the fixed factors retains these bounds up to constants since $\sum_i\|r_i\|_\infty^2\le t^2K^2$. The mean-square tail after degree $l$ is at most $\sum_{d>l}(t^2 K^2/p)^d/d!$ even before projection. This proves (5).

For omitted indices $\xi_j=-1$. Put $b_j=\langle v,h_j\rangle-it a_j\mathbb E[v h_j^2]$. Its vector norm is at most $1+|t|K^2$. Thus
$$
 (1-p)\left|\sum_{j\in S}a_j b_j\right|
 \le 2 B\sqrt p\,(1+|t|K^2)+\rho+C_{p,t,K}/\sqrt D+o(1).
$$
Indeed take the expectation of the sum on omitted labels. On $J_0$ use $\sum_{J_0}a_j^2\le4B^2p$. Outside $J_0$ use (5) and the predictor bound. On too many retentions use the fixed bound on $b$. For fixed $p$ send the sample size to infinity, then the net error to zero and $D$ to infinity. Finally send $p$ to zero. The sum is exactly the left side of (2), completing the argument.

## 5. Positive density fails for Walsh matrices

Take $N=n=4^m$ and the Walsh matrix indexed by pairs of $m$-bit strings. Sign the rows $(x,y)$ by $(-1)^{x\cdot y}$. The sum at column $(u,v)$ is $\sqrt n\,(-1)^{u\cdot v}$ by summing first over $y$. Suppose $k/n\to\lambda\in(0,1]$ and restrict this same signing to the selected rows. Then the average absolute normalized column sum tends in probability to
$$
             F(\sqrt\lambda)=\mathbb E|\sqrt\lambda+\sqrt{1-\lambda}\,Z|,
              \qquad Z\sim N(0,1).
$$
For proof first use independent selectors of probability $k/n$. Flip columns by their full sum signs. Each column has normalized mean $\sqrt{k/n}$ and variance $1-k/n$. Any two distinct columns have zero covariance by orthogonality. Each centered summand is $O(k^{-1/2})$. The ordinary bounded triangular-array central limit theorem applies to every fixed linear combination of the two columns for $\lambda<1$, uniformly over pairs by taking arbitrary sequences of pairs. The case $\lambda=1$ follows by the variance bound. Fourth moments are uniformly bounded by expanding the independent centered sums. Thus the absolute means converge and distinct absolute column sums have covariance tending uniformly to zero. This proves convergence in probability of their average. Couple to the uniform $k$-subset by a common random ordering and a binomial count $K'$. By orthogonality the mean square change over columns is $|K'-k|/k=o_{\mathbb P}(1)$.

Writing $\phi,\Phi$ for the standard normal density and distribution, $F'(a)=2\Phi(t)-1-2t\phi(t)>0$ at $t=a/\sqrt{1-a^2}$ for $0<a<1$ by monotonicity of the density on the positive half-line. Thus the optimized switching value has normalized liminf in probability at least $F(\sqrt\lambda)>\sqrt{2/\pi}$ at every positive density. This proves sharpness of the vanishing-density regime for a statement uniform over all input matrices. It gives a lower bound at positive density, not the optimal value there.

## Audit targets

Check the trace argument and without-replacement conditioning in (3), the logarithmic net in Section 3, and the uniform quantifiers in (5). An isolated test of the main claim can focus on sign matrices, for which $V=1$ and no variance description is needed. The extension to bounded real systems removes all character and group hypotheses for the mixture conclusion at the scale of the sample. This proof by itself does not treat arbitrary tiny subsamples of the selected rows. For those see the [separate extension](mixture-extension.md).

