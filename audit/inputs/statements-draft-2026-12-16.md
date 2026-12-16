# Statement-only packet for a fresh examiner

Private · 16 December 2026 · manuscript source SHA-256 0faad0e77b548964482cea6d1baf7620fe56757e598982ee9fb6b6c8d94e6d93

This file contains the claims without the manuscript's proofs or prior review findings. For an isolated attack, use only this file until recording the initial assessment. All probabilities described as high tend to one. Expectations without a sample subscript concern the underlying space after the choice of sample. All supports, coefficients, phases, signs and signals under simultaneous quantifiers may depend on the realized sample. No convergence rate is claimed.

## A. Uniform normality

Let $N\to\infty$, $k\to\infty$, $k=o(N)$, $1\le s\le k$ integers. Choose a uniform $k$-subset $S$ of $N$ pairwise orthogonal rows $h_i\in\{\pm1\}^n$, with arbitrary $n$ and arbitrary row means. Let
$$
 D=1+k^2/N+\log N/\log(2+N\log N/k^2).
$$
For real weights supported in $S$ with $\sum a_i^2=1$ and $\max|a_i|\le1/\sqrt s$, form $X_a=\sum a_i h_i$ on a uniform column. When $s/D\to\infty$ the supremum of $W_2(\mathcal L(X_a),N(0,1))$ over these weights tends to zero in probability uniformly over all such arrays. Conversely for Sylvester–Walsh $n=N=2^m$ and $s\le CD$, with high probability this supremum is at least $c(C)>0$, witnessed by equal magnitudes on exactly $s$ rows.

## B. Switching

For a set $T$ of $s$ sampled rows let $G(T,\epsilon)=\max_{\eta_j=\pm1}\sum_{i\in T,j\le n}\epsilon_i h_i(j)\eta_j$. Under A, if $s/D\to\infty$ then $G(T,\epsilon)/(n\sqrt s)$ tends to $\sqrt{2/\pi}$ in probability uniformly over $T$ and all row signs. This includes both extremes for $s=k$. If $s\to\infty$ but $s\le CD$ on Walsh orders $2^m$, with high probability some choice has normalized value at most $\sqrt{2/\pi}-c_1(C)$ with $c_1(C)>0$. Separately on Walsh orders $4^m$ at $k/N\to\lambda\in(0,1]$ there is a row signing of all $k$ sampled rows whose normalized value converges in probability to $\mathbb E|\sqrt\lambda+\sqrt{1-\lambda}Z|>\sqrt{2/\pi}$ for a standard normal $Z$.

## C. Cyclic Fourier approximation

Fix $0<\gamma<1$. In $\mathbb Z/n$ sample $\lfloor n^{1-\gamma}\rfloor$ distinct nonzero frequencies uniformly, calling the set $S$. Use uniform probability on the group and $\widehat f(j)=\mathbb E_x f(x)\exp(-2\pi\mathrm i jx/n)$. Through all orders, with high probability
$$
 10^{-23}\gamma\le\min_{f:\mathbb Z/n\to\{\pm1\},\ \operatorname{Var}f>0}
 \frac{\sum_{j\notin S\cup\{0\}}|\widehat f(j)|^2}{\operatorname{Var} f}\le32\gamma .
$$
The lower bound is also asserted with $S$ enlarged to $S\cup(-S)$.

## D. Two conditional assertions of independent interest

For a real orthonormal system of $N$ functions bounded by fixed $K$ on a probability space, sample as in A. For real unit coefficient vectors on $S$ with maximum magnitude at most $B_0/\sqrt k$ ($B_0$ fixed), put $X=\sum a_i h_i$ and $V=\sum a_i^2h_i^2$. Take $A$ to be a real sum on at most $r_N=o(k)$ population labels with bounded coefficient norm and optional bounded constant. Overlap with $S$ is allowed. For every fixed real triple the supremum of $|\mathbb E[(X-\mathrm i tV)\exp(\mathrm i(tX+uA+zV))]|$ tends to zero in probability.

For C, represent the sampled opposite pairs by $1\le i<n/2$, using each pair that meets $S$ and ignoring the order-two exception. On events of probability tending to one the following holds for any sequence of choices. Pick $m\to\infty$ represented pairs and form $X$ using one $\sqrt2\cos(2\pi ix/n+\phi_i)$ per label, with real coefficients of magnitude at most $K/\sqrt m$ for fixed $K$. Let $A$ be a bounded-$L^2$ sum on $o(m)$ other represented pairs with optional bounded constant. When $\|X\|_2^2\to\sigma^2$, one can extract a subsequence with $(A,X)\Rightarrow(A_*,\sqrt V Z)$ where $0\le V\le2\lceil2/\gamma\rceil\sigma^2$, $\mathbb E V=\sigma^2$, $Z$ is standard normal independent of $(A_*,V)$, and $V$ may depend on $A_*$.

