# Statement packet: pair-product criterion (Stage 1, statements only)

Setting. $h_1,\dots,h_N$ are mutually orthogonal $\pm1$ vectors of length $n$ (any $n\ge N$; rectangular allowed), viewed as functions of a uniform column $y$; $\mathbb E_y h_ih_j=\delta_{ij}$. No centering assumption. $S$ is a uniform random $k$-subset of $\{1,\dots,N\}$, $k\to\infty$, $k=o(N)$; $1\le s\le k$ an integer (may depend on $N$).

For $T\subseteq S$:
$$M_T=\sum_{i\ne j\in T}(h_ih_j)\otimes(h_ih_j)\quad\text{(ordered pairs)},\qquad R_s(S)=\max_{T\subseteq S,\ |T|\ge s}\frac{\|M_T\|_{\rm op}}{|T|}.$$
Equivalently $\|M_T\|$ is the top eigenvalue of the Gram matrix on ordered pairs with entries $\mathbb E_y h_ih_jh_ah_b$.

$G_s(S)=\sup\{W_2(\mathcal L_y(\sum_i a_ih_i),\mathcal N(0,1)):\ a\ \text{real},\ \textstyle\sum a_i^2=1,\ \operatorname{supp}a\subseteq S,\ \max|a_i|\le s^{-1/2}\}$.

**Claim A (equivalence).** If $\log(N/s)=O(\log(N/k))$, then $G_s(S)\to0$ in probability iff $R_s(S)\to0$ in probability. In particular for every $s$ when $k\le N^{1-\delta}$, $\delta>0$ fixed.

**Claim B (necessity everywhere).** For every $k=o(N)$ (no logarithmic hypothesis): $G_s(S)\to0$ in probability implies $R_s(S)\to0$ in probability.

**Claim C (deterministic core of B).** For deterministic $S$ with $G_s(S)\to0$ and $s\to\infty$, every $T\subseteq S$ with $s\le|T|=o(k)$ has $\|M_T\|/|T|\to0$.

**Claim D (limit of four-row data).** Let $k\to\infty$, $k=o(N)$, $\log(N/k)=o(\log N)$. There are orthogonal sign arrays (rectangular, $n$ possibly huge) whose joint moments of all orders $\le4$ coincide with those of independent fair signs — so distinct unordered pair products are orthonormal and $\|M_T\|=2$ for all $|T|\ge2$ — yet for some $s=r\to\infty$ with $r\le\log N/(3\log(2N/k))$, $G_s(S)\not\to0$: with high probability $S$ contains a complete block of $r$ labels on which equal weights $r^{-1/2}$ give a law with an atom at $0$ of mass $\to2/3$ (Kolmogorov distance $\ge1/3-o(1)$ from normal), while the independent-sign array (same four-row data) satisfies $G_s\to0$.

**Claim E (consequences).** (Walsh) with $L$ the maximal common-shift multiplicity on $S$, $R_s=\min(1,2L/s)$ for $k\ge2$. (Paley first kind) $R_s\to0$ whenever $s\to\infty$, any $k=o(N)$. (Paley second kind) $l$ complete matched pairs give $\|M_T\|\ge2[1+(l-1)(1-8/N)]$ on the $2l$ endpoints.

Also: bounded $s$ fails on both sides (equal weights have $\le s+1$ atoms; a single pair gives $\|M_T\|\ge2$ on $\max(2,s)$ labels).
