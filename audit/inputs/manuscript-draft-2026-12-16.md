# A sharp Gaussian threshold for random sets of orthogonal sign rows

Jeffery Kline

Private first draft · 16 December 2026

## Abstract

Choose $k$ of $N$ orthogonal sign rows uniformly at random. After seeing the rows, an adversary assigns real weights of squared sum one, each of magnitude at most $1/\sqrt{s}$. We determine how large $s$ must be to guarantee an asymptotically standard normal distribution over the columns for every such sum. For $k\to\infty$ and $k=o(N)$ the sufficient condition is $s/D\to\infty$, where
$$
D=1+\frac{k^2}{N}+\frac{\log N}{\log(2+N\log N/k^2)}.
$$
Convergence holds in quadratic Wasserstein distance, uniformly over input arrays. Walsh matrices show necessity along powers of two, even for signed sums of exactly $s$ selected rows. At $k\sim\sqrt N$ the decisive scale is $\log N/\log\log N$.

In the switching game on the $k$ sampled rows of length $n$, both the best and the worst row signings give leading score $\sqrt{2/\pi}\,n\sqrt{k}$ after the columns are optimized. We also determine how well random Fourier modes can approximate binary signals on a cyclic group of order $n$. Fix $0<\gamma<1$ and sample $\lfloor n^{1-\gamma}\rfloor$ distinct nonzero frequencies uniformly. With high probability the smallest fraction of nonconstant energy missed, over all nonconstant sign signals, lies between $c\gamma$ and $C\gamma$ for absolute positive constants. Both arguments recover a Gaussian identity from a small random part of a sum. In the cyclic problem the variance can depend on the point of evaluation.

## 1. What can be chosen after sampling?

A column of an orthogonal sign matrix can have many dependent entries. For example, in a Walsh matrix the product of any two rows is another row. If we find many pairs with the same product and give the two members of each pair equal weights, all the pairs cancel on the same half of the columns. The sum can have second moment one and still vanish half the time.

How many rows must a weighted sum use before a random choice of available rows rules out this behavior? Counting nonzero coefficients alone cannot suffice, since one coefficient could carry nearly all the energy. We bound the largest coefficient instead. The bound lets the person choosing the sum discard rows, select signs and distribute weight across many different scales.

### 1.1. The Gaussian threshold

Let $h_1,\ldots,h_N$ be mutually orthogonal rows in $\{-1,1\}^n$. Regard them as random variables on a uniform column. Write $\mathbb E$ for expectation on this space and $\mathcal L$ for law there. Thus $\mathbb E h_i h_j=\mathbf 1_{\{i=j\}}$. We impose no condition on the row means. Independently choose a uniform $k$-subset $S$ of $[N]$. Throughout the sparse regime,
$$
 k\to\infty,\quad k=o(N),\quad
 \mu=k^2/N,\quad H=\log N,\quad \ell=\log(N/k),\quad
 D=1+\mu+\frac{H}{\log(2+H/\mu)}. \tag{1}
$$
Logs are natural. Write $Z$ for a standard normal variable, $\mathcal N$ for its law and $\kappa=\mathbb E|Z|=\sqrt{2/\pi}$. The distance $W_2$ is the infimum of the root mean square difference over couplings of two laws.

**Theorem 1 (weights chosen after sampling).** For integers $1\le s\le k$ put
$$
 \mathcal A_s(S)=\{a\in\mathbb R^N:\ \operatorname{supp}a\subseteq S,\
 \|a\|_2=1,\ \|a\|_\infty\le s^{-1/2}\},\qquad X_a=\sum_i a_i h_i .
$$
If $s/D\to\infty$, then
$$
 \sup_{a\in\mathcal A_s(S)} W_2(\mathcal L(X_a),\mathcal N)
 \ \xrightarrow{\mathbb P}\ 0. \tag{2}
$$
For each error tolerance the failure probability tends to zero uniformly in $n$ and the array. Conversely, for the Sylvester–Walsh matrices of orders $n=N=2^m$, if $s\le CD$ for fixed $C>0$, then with probability tending to one the supremum is at least $c(C)>0$. One may take exactly $s$ nonzero entries, each $\pm1/\sqrt s$.

Thus the condition is necessary for a universal guarantee along these orders, by passage to a subsequence of bounded $s/D$ if the ratio fails to diverge. The theorem gives a scale. It gives neither a limiting value at a fixed ratio nor a rate of convergence.

Three regimes illustrate the result. For $k\le N^{1/2-c}$ with $c>0$ fixed, $D$ is bounded in terms of $c$, so any diverging $s$ works. For $k\sim\sqrt N$, $D\sim H/\log H$. For $k\ge\sqrt{N\log N}$, $D$ is comparable to $\mu$. In particular at the square-root scale, one may choose just $\lceil\log N\rceil$ rows from the sample and sign them arbitrarily. On Walsh matrices a choice of $\lceil\log N/\log\log N\rceil$ rows can keep the column law a fixed distance from the normal law.

### 1.2. Switching and approximation by signs

In the Gale–Berlekamp game on a sign rectangle, switching a row or column changes the sign of every entry on that line. For $T\subseteq S$ of size $s$ and given row signs $\epsilon$, the best total after column switches is
$$
 G(T,\epsilon)=\max_{\eta\in\{\pm1\}^n}\sum_{i\in T,j\le n}\epsilon_i h_i(j)\eta_j
 = n\sqrt s\,\mathbb E|X|,\qquad
 X=s^{-1/2}\sum_{i\in T}\epsilon_i h_i . \tag{3}
$$
Indeed each column can take the sign of its sum. Equivalently,
$$
 \min_{f:\,[n]\to\{\pm1\}}\mathbb E(X-f)^2=2-2\mathbb E|X|. \tag{4}
$$
Thus a switching score measures how closely a linear combination can approximate a binary signal. The normal limit fixes that distance for every sufficiently spread combination.

**Theorem 2 (switching).** Under (1), in probability,
$$
 \frac{\min_\epsilon G(S,\epsilon)}{n\sqrt k}\longrightarrow\kappa,
 \qquad
 \frac{\max_\epsilon G(S,\epsilon)}{n\sqrt k}\longrightarrow\kappa.
$$
More generally $G(T,\epsilon)/(n\sqrt s)\to\kappa$ uniformly over all $T,\epsilon$ as above when $s/D\to\infty$. On Walsh matrices of order $2^m$, if $s\to\infty$ and $s\le CD$, some choice has normalized score at most $\kappa-c_1(C)$ with high probability, for $c_1(C)>0$. At positive density, for Walsh orders $4^m$ and $k/N\to\lambda\in(0,1]$, a signing of the entire sample has normalized score converging in probability to
$$
 \mathbb E|\sqrt\lambda+\sqrt{1-\lambda}\,Z|>\kappa .
$$

The sparse upper and lower limits follow together from (2), since the absolute first moment changes by at most $W_2$ and $D=o(k)$. Indeed $\mu=o(k)$, and the fraction in (1) is bounded for $k\le N^{1/3}$ and otherwise $O(\log N)=o(k)$. Section 6 proves both Walsh assertions. Independent random row signs give mean normalized score $\kappa+o(1)$ on any rectangle as $s\to\infty$, by the ordinary central limit theorem and bounded second moments. This gives a lower bound on the maximum. The uniform conclusion supplies its upper bound and the lower bound on the minimum. The full-sample maximum does not involve $s$. The bad signing on a smaller sublist gives no upper bound on the best signing of that sublist. An absolute first moment alone cannot imply a Gaussian law.

For comparison, suppose all $kn$ entries were independent fair signs. For any given row signing, changing one entry changes the normalized score by at most $2/(n\sqrt k)$. The bounded differences inequality [Mc] and a union bound put the probability of any deviation above $\varepsilon$ from the common mean at most $2^{k+1}e^{-n\varepsilon^2/2}$. This vanishes for $k=o(n)$. Theorem 2 obtains the same leading scores by sampling rows of an arbitrary fixed orthogonal array, where this independence argument is unavailable.

### 1.3. A cyclic Fourier question

Now allow *all* coefficients, including one large coefficient. Take $f$ on $\mathbb Z/n$ with values in $\{-1,1\}$ and fit it by a constant and a sum of characters at sampled frequencies. A constant alone leaves squared error $\operatorname{Var}f$. What fraction of this error must remain even for the signal best suited to the sample?

Use uniform measure, $e_j(x)=\exp(2\pi\mathrm i jx/n)$ and $\widehat f(j)=\mathbb E f\overline{e_j}$. For a set $S$ of nonzero frequencies define
$$
 \Delta(S)=\min_{\operatorname{Var}f>0,\ f:\mathbb Z/n\to\{\pm1\}}
 \frac{\sum_{j\notin S\cup\{0\}}|\widehat f(j)|^2}{\operatorname{Var} f}.
$$
Parseval identifies the numerator with the least squared error of the fit, allowing complex coefficients. Both signs of a frequency count separately.

**Theorem 3 (cyclic energy gap).** Fix $0<\gamma<1$. For a uniform set $S$ of $\lfloor n^{1-\gamma}\rfloor$ distinct nonzero frequencies on $\mathbb Z/n$,
$$
 \mathbb P\{10^{-23}\gamma\le\Delta(S)\le32\gamma\}\longrightarrow1. \tag{5}
$$
This holds through all cyclic orders. The constants are absolute, with the limit taken for each fixed $\gamma$. The order in $\gamma$ is sharp. The leading constant is open.

Here is the link to switching. Put $S^\pm=S\cup(-S)$ and let $E$ be the real span of the sines and cosines at these frequencies. For a nonconstant sign $f$ write $f^\circ=(f-\mathbb E f)/\sqrt{\operatorname{Var} f}$. Then
$$
 1-\Delta(S^\pm)=
 \max_{X\in E,\ \|X\|_2=1}\ \max_{f\ \mathrm{nonconstant\ sign}}
 |\mathbb E[X f^\circ]|^2 .
$$
For fixed $f$ the maximum over $X$ is the squared norm of the projection of $f^\circ$ onto $E$, so the identity follows by Parseval. In (3) the inner optimization is over uncentered signs, and $X$ has prescribed coefficient magnitudes. Here all unit vectors in the span compete, and centering gives nearly constant signals the same standing as balanced ones. We prove the lower bound in (5) even for $S^\pm$. For the upper bound a square wave has its first several odd harmonics with both signs in the original sample.

### 1.4. How the proofs fit together

Two arguments do most of the work in both problems. To study a long sum on one coefficient scale, randomly retain a small part and form an unbiased estimate of its complex exponential. The estimate has a short description. Few sampled labels can have large correlations with anything so described. On the omitted labels its linear expansion then gives the differential equation of a Gaussian characteristic function. To handle many scales, sort the coefficients, put successive blocks into groups and average over the positions of the group boundaries. This makes the total error from linear terms small even when the number of scales diverges.

Section 2 gives the common sampling, expansion and boundary estimates. Sections 3–5 use a bound on the operator formed from products of distinct rows to prove (2). Section 4 also gives a conditional normal mixture for bounded orthonormal systems at the scale of the whole sample. Section 6 constructs the two Walsh examples. Sections 7–10 prove (5) independently of Theorems 1 and 2. Section 8 groups frequencies before applying the expansion. Section 9 treats bounded lists by heat flow on a torus and combines both estimates into a tail bound. Section 10 locates the coefficient scales on which an accurate binary approximation would have to fail.

### 1.5. Prior work

**Choosing a subsystem.** Bobkov and Götze [BG, Theorem 1.1] give conditions under which an orthogonal sequence contains a subsequence with asymptotically normal normalized sums. Bobkov [Bo, Theorems 1.1–1.2] proves concentration for sums on uniform subsets of orthogonal variables and, under centering, a third moment bound and a law of large numbers for the squares, a central limit theorem for most subsets. The normalized sum in [Bo] gives each selected index the same positive weight. Applying such a result after a prescribed change of signs treats one signing rule at a time. In a different direction, the subsequence theory of Morgenthaler [Mo] and Gaposhkin already allows whole arrays of weights on a suitably extracted subsystem [Ga, §1.5]. Here the size of the random subsystem is prescribed. Theorem 1 quantifies how much freedom remains to choose coefficients on the sampled subsystem.

**Choosing a direction.** Bobkov, Chistyakov and Götze [BCG1, BCG2, Theorem 1.1 in each] bound the average error of normal approximation for directions on a sphere. Their second-order correlation parameter is particularly relevant. For sign rows the diagonal products are constant and the off-diagonal products have mean zero. The Gram matrix of the off-diagonal products is precisely the nontrivial block of the covariance matrix in [BCG2, (1.3)]. It has the same nonzero eigenvalues as the operator in Section 3. We estimate this operator after sampling and use it to control the worst admissible direction.

**Switching.** Brown and Spencer [BS] studied sign matrices under line switches. Fishburn and Sloane [FS] solved the original ten-by-ten game. The random-sign benchmark following (3) uses the unbalancing argument in [AS]. Banica [Ba, Definition 1.2 and Theorem 1.6] studies the scalar bilinear form of a square Hadamard matrix with two random sign vectors. Theorem 2 instead samples rows from a fixed orthogonal array. The empirical distribution runs over columns and the column switches are optimized. The extremal square-board problem is separate. These line switches also differ from Orrick's closed-quadruple operations [Or], which change selected entries to construct Hadamard matrices.

**Selection and Fourier sums.** Bourgain [Bou, Theorem 1] selects a subsystem of size on the scale $n^{2/p}$ with an $L^p$ estimate for $p>2$. Burstein, Iosevich and Krause [BIK1] give polynomial failure bounds for uniform sampling at this scale and allow all coefficients in the norm inequality. Talagrand [Ta], Guédon, Mendelson, Pajor and Tomczak-Jaegermann [GMPT], and Burstein, Iosevich and Krause [BIK3] compare $L^1$ and $L^2$ on large selected spans. Our switching limit gives a specific ratio on a restricted set of coefficients. A single sign row already has ratio one. For the cyclic problem, an $L^p$ bound $C_p$ on norm-one sums would bound the energy above $M$ by $C_p^p M^{2-p}$. At $p=2/(1-\gamma)$ this exponent tends to zero with $\gamma$. Section 9 obtains decay proportional to $1/M$ in the limit, with an explicit dependence on $\gamma$.

The Walsh construction in [GMPT, Appendix, Lemma 4] finds a subgroup translate in a dense set. Their appendix credits Bourgain and Rodríguez-Piazza. Section 6 needs only many disjoint pairs with one common shift, which can occur in a much sparser set. The restricted isometry results of [BIK2] concern preservation of norms under sampling. Here the full second moment is already fixed by orthogonality. The issue is the distribution of that energy over columns.

Mixed Gaussian limits for random frequencies have a substantial history. In particular Bazarova, Berkes and Raseta [BBR, Theorem 1] choose one independent uniform integer from each of disjoint blocks of a fixed length. For centered sine sums they give an almost sure mixed normal limit over the continuous spatial variable, with explicit mixing variance. Section 8 allows a sublist, phases, coefficients and a shorter accompanying sum to be chosen from a single random set in a finite cyclic group. Its conditional conclusion is what lets us compare the sum with two prescribed values.

**Partial Hadamard matrices.** The author's earlier work [K1, K2, K3] concerns constructing large orthogonal sign arrays and determining when they can be maximal. Removing rows leaves their span available for possible replacements. The question of which signs lie close to that span led to the use of short descriptions to predict coefficients on omitted labels. We give the argument here in full. The present theorems concern distributions and approximation errors and impose no maximality hypothesis.

## 2. Three tools for choices made after sampling

Use $\langle f,g\rangle=\mathbb E f\overline g$, linear in the first argument. The symbol $\mathbb E$ always integrates on the underlying space, such as columns or a cyclic group. A subscript distinguishes randomness in the sample or auxiliary coins. The letter $C$ in estimates denotes a finite constant which may change between occurrences. Dependence on fixed parameters is allowed where indicated.

### 2.1. Predetermined lists

**Lemma 2.1 (diagonal selection).** Suppose each of countably many sample requirements holds with probability tending to one. There are events of probability tending to one such that every sequence of samples in those events meets each fixed requirement eventually. If a uniform conclusion fails with probability bounded below on a subsequence, we may choose deterministic samples satisfying these eventual requirements and a violating object on each.

**Proof.** For each $r$, choose increasing thresholds beyond which the first $r$ requirements hold together with probability at least $1-1/r$. Use this intersection up to the next threshold. It intersects any failure event of probability bounded away from zero for all large indices of the subsequence. $\square$

We call such sequences good samples. The requirements below use integer sizes, rational test parameters and tolerances, and fixed grids. Bounds on supports, coefficients or Lipschitz constants can be rounded up. A rule that constructs a list from a description must be fixed before sampling. The description used by a particular sum may depend on the entire sample. This distinction lets us use a union bound without conditioning on the chosen sum.

**Lemma 2.2 (lists and weights).** Suppose a random set $R$ satisfies
$$
 \mathbb P(E\subseteq R)\le (a_0 e^{-\ell})^{|E|}
$$
for every fixed set $E$, with fixed $a_0\ge1$ and $\ell\to\infty$.

(i) At size $m\ge1$, consider at most $\exp(bm\ell+Km)$ lists, each of at most $Am$ population labels. For fixed $b'>b>0$, with high probability all the lists at every size contain at most $b'm$ sampled labels.

(ii) For at most $\exp(Bm\ell)$ predetermined nonnegative weight vectors at each size $m$, rank the entries of each vector $w$ in decreasing order, breaking ties deterministically. For a cutoff $M\ge1$,
$$
 \sum_{i\in R,\ \operatorname{rank}(i)>M} w_i
 \le C_B(m/M+e^{-\ell/2})\sum_i w_i . \tag{6}
$$
This holds with high probability simultaneously over those families and any prescribed collection of at most $\exp(B_0\ell)$ pairs $(m,M)$, with the constant also depending on $B_0,a_0$.

**Proof.** For (i), take a union over subsets of a list. For large $\ell$ the total failure probability is at most
$$
 \sum_{m\ge1}\exp\{-m[(b'-b)\ell-K-A\log 2-b'\log a_0]\}=o(1).
$$
For (ii), normalize nonzero total weight to one and set the first $M$ entries to zero, leaving $0\le u_i\le1/M$. Expand the exponential as a product with nonnegative coefficients. The inclusion bound and convexity give
$$
 \mathbb E_R\exp\left(\frac{M\ell}{2}\sum_{i\in R}u_i\right)
 \le\prod_i[1+a_0e^{-\ell}(e^{M\ell u_i/2}-1)]
 \le\exp(a_0 M e^{-\ell/2}).
$$
Indeed $e^{M\ell u/2}-1\le Mu(e^{\ell/2}-1)$. Exponential Markov bounds the failure probability for one vector by
$$
 \exp\{-C_Bm\ell/2-(C_B\ell/2-a_0)M e^{-\ell/2}\}.
$$
Take $C_B>2(B+B_0+1)$. This directly handles sampling without replacement, a setting also treated by Hoeffding [Ho]. $\square$

For $S$ in (1), take $a_0=1$ since the probability of including $r$ specified labels is $(k)_r/(N)_r\le(k/N)^r$, using falling factorials. For the cyclic application Section 7 gives a slightly different inclusion bound.

### 2.2. Estimating an exponential from a few terms

Let $T$ index real orthonormal functions $h_i$ bounded by a constant. Write $\Pi_T$ for orthogonal projection on their complex span. Suppose $|T|=O(m)$, $m\to\infty$, and uniformly for complex $|w|\le1$,
$$
 \sum_{i\ne j\in T}\|\Pi_T(w h_i h_j)\|_2^2=o(m^2). \tag{7}
$$
Partition some or all labels in $T$ into disjoint sets $C$ of bounded size. Set $U_C=\sum_{i\in C}x_i h_i$ with real $|x_i|\le K_0/\sqrt m$. Let $U$ be any fixed function of modulus one and $v=U\exp(\mathrm i\sum_C U_C)$. For independent indicators $I_C$ of fixed mean $p\in(0,1)$ put
$$
 Y=U\prod_C[1+I_C(e^{\mathrm i U_C}-1)/p],\qquad \xi_C=I_C/p-1 .
$$
This is a predictor of $v$ in the precise sense $\mathbb E_I Y=v$. Its value uses only $U$ and the retained sets.

**Lemma 2.3 (projected expansion).** Under (7),
$$
 \mathbb E_I\left\|\Pi_T\left(Y-v-\mathrm i v\sum_C\xi_C U_C\right)\right\|_2^2=o(1). \tag{8}
$$
All partial products are bounded in sup norm by a constant independent of $m$.

**Proof.** Put $r_C=1-e^{-\mathrm i U_C}$. Then $Y=v\prod_C(1+\xi_C r_C)$. The squared modulus of a retained factor in the original formula is
$$
 1+2(p^{-2}-p^{-1})(1-\cos U_C)\le \exp(U_C^2/p^2).
$$
Here $\max_C\|U_C\|_\infty=O(m^{-1/2})$ and $\sum_C\|U_C\|_\infty^2\le K_1$ for a fixed $K_1$. Products of the centered coins indexed by distinct subsets are orthogonal in coin space. A degree $d$ subset has squared norm $((1-p)/p)^d$. In degree one, replacing $r_C$ by $\mathrm i U_C$ costs at most $O(p^{-1}\sum_C\|U_C\|_\infty^4)=o(1)$ in mean square.

At fixed degree $d\ge2$, single out two sets in each monomial. Summing over all such choices overcounts by $\binom d2$. Divide the other factors by their sup norms and absorb them into $v$, omitting zero terms. The resulting multiplier $w$ has modulus at most one. Replacing $r_C r_{C'}$ by $-U_C U_{C'}$ costs $O(m^{-3/2})$ in norm per pair and $O(m^{-1})$ in summed squares. By Cauchy–Schwarz within each pair of sets, the main projected sum of squares is at most a constant times
$$
 m^{-2}\sum_{i\ne j\in T}\|\Pi_T(w h_i h_j)\|_2^2=o(1).
$$
The remaining squared sup norms sum over subsets to at most $K_1^{d-2}/(d-2)!$. Finally the tail beyond degree $d_0$, even before projection, costs at most $\sum_{d>d_0}(K_1/p)^d/d!$. Let $d_0$ tend to infinity after $m$. $\square$

We will recognize the limit by the following Gaussian identity, in the spirit of Stein and Tikhomirov [St, Ti]. Suppose $X,A,V$ are real, $X$ integrable and $V$ bounded and nonnegative. If
$$
 \mathbb E[(X-\mathrm i tV)e^{\mathrm i(tX+uA+zV)}]=0 \tag{9}
$$
for all rational triples, then $(A,V,X)$ has the law of $(A,V,\sqrt V Z)$ with $Z$ independent of $(A,V)$. Indeed continuity extends the identity to all real parameters. Fourier uniqueness in $(A,V)$ gives the conditional identity for each rational $t$, simultaneously outside one null set. The conditional first moment of $|X|$ is finite there, so the conditional characteristic function satisfies $\varphi'(t)=-tV\varphi(t)$ for all real $t$ and $\varphi(0)=1$. Solve this equation. In applications bounded second moments allow passage of the linear term to weak limits. If the second moments converge to that of the limit, the squares are uniformly integrable, by truncation.

### 2.3. Averaging the boundaries between coefficient scales

Sort coefficients of a norm-one sum in decreasing absolute value. Use successive blocks $X_j$ of nominal sizes $m_j=2^j d$ starting at $j=0$, shortening only the last. Write $P_j=\sum_{i<j}X_i$ and $w_j=\sqrt{m_j}\max_{X_j}|a|$. Then
$$
 \|X_j\|_2\le w_j,\qquad w_j^2\le2\|X_{j-1}\|_2^2\quad(j\ge1).
$$
For a Lipschitz function $g$, set $D_i=g(P_i+X_i)-g(P_i)$. Suppose that for each $i$ we have predetermined approximants to $D_i$ of $L^2$ error at most $\varepsilon$, numbering at most $\exp(B m_i\ell)$. Assume the labels correspond to mutually orthogonal subspaces, one unit vector chosen in each, and use as weights the squared projection norms of an approximant on these population subspaces.

**Lemma 2.4 (boundary estimate).** Suppose (6) holds for these weights at $m=m_i$, $M=\lceil\sqrt{m_i m_j}\rceil$, $i<j$. If there are $O(1+\ell)$ blocks, $\sum_j w_j^2\le3$ and $\varepsilon(1+\ell)^2=o(1)$, then
$$
 |\mathbb E[X_j D_i]|
 \le C w_iw_j(2^{-(j-i)/4}+e^{-\ell/4})+O(\varepsilon). \tag{10}
$$
Cut into runs of $W$ consecutive blocks by putting boundaries in one residue class modulo $W$, allowing shorter end runs. For each run write $B'$ for its sum and $P$ for everything preceding it. Averaging uniformly over boundary positions gives
$$
 \operatorname{avg}\sum_{\rm runs}|\mathbb E[B'(g(P)-g(0))]|
 \le C'/W+o(1). \tag{11}
$$
The constants may depend on the description and Lipschitz bounds but are independent of $W$.

**Proof.** The approximant has norm at most $\operatorname{Lip}(g)w_i+\varepsilon$. On the top $M$ labels the coefficient norm of $X_j$ is at most $w_j\sqrt{M/m_j}$. On the others use (6), Bessel and Cauchy–Schwarz. Both $\sqrt{M/m_j}$ and $\sqrt{m_i/M}$ are $O(2^{-(j-i)/4})$. This proves (10), including the approximation error. Telescope $g(P)-g(0)$ over earlier blocks. Blocks $i,j$ occur in different runs for a proportion at most $(j-i)/W$ of offsets. Since $\sum_i w_i w_{i+r}\le3$ and $\sum_{r\ge1}r2^{-r/4}<\infty$, the geometric terms give $O(1/W)$. The other errors sum to $O((1+\ell)e^{-\ell/4}+(1+\ell)^2\varepsilon)$. $\square$

## 3. How often can products repeat?

For a real orthonormal system $h_1,\ldots,h_N$ on any probability space with $|h_i|\le K$, define the positive operator
$$
 M_S=\sum_{i\ne j\in S}(h_i h_j)\otimes(h_i h_j)^*,\qquad
 (g\otimes g^*)w=\langle w,g\rangle g .
$$
The pairs are ordered. In a Walsh system this is diagonal in the character basis. Each diagonal entry counts the ordered pairs giving that character. For arbitrary rows the operator also accounts for products that correlate without being equal.

**Lemma 3.1.** Under (1), with high probability $\|M_S\|_{\rm op}\le32K^2D$. On that event, for every $T\subseteq S$ and $|v|\le1$ simultaneously,
$$
 \sum_{i\ne j\in T}|\langle v h_i,h_j\rangle|^2\le32K^2D,\qquad
 \sum_{i\ne j\in T}\|\Pi_T(v h_i h_j)\|_2^2\le32K^2|T|D. \tag{12}
$$

**Proof.** We use a matrix Chernoff argument [AW, Tr], exposing the sample without replacement directly [GN]. All traces below are on the finite span of population products. Split $S$ uniformly into balanced parts $I,J$ of sizes $\lfloor k/2\rfloor,\lceil k/2\rceil$. Given $I$, put
$$
 B_j=K^{-2}\sum_{i\in I}(h_i h_j)\otimes(h_i h_j)^*\quad(j\notin I).
$$
Bessel applied to $w h_j$ gives $0\le B_j\le\mathrm{Id}$, and $\operatorname{tr} B_j\le |I|$. For signs and $K=1$ this is a projection since $h_j^2=1$. Applying Bessel to $w h_i$ and summing over $i\in I$ gives $\sum_{j\notin I}B_j\le |I|\mathrm{Id}$. Draw $J$ successively. At least $N-k$ labels remain before each draw, so the next conditional mean is bounded by $k\mathrm{Id}/(N-k)$.

For Hermitian $A$ and $0\le B\le\mathrm{Id}$ let $f(t)=\operatorname{tr}e^{A+tB}$. Differentiating the power series gives $f'(t)=\operatorname{tr}(B e^{A+tB})$ and, in an eigenbasis with eigenvalues $\lambda_i$ of $A+tB$, the divided-difference formula [Bh, §V.3]
$$
 f''(t)=\sum_{i,j}|B_{ij}|^2\int_0^1 e^{u\lambda_i+(1-u)\lambda_j}\,du
 \le\operatorname{tr}(B^2e^{A+tB})\le f'(t).
$$
Convexity bounds each integral by the average at the two endpoints. Hence $f(\theta)-f(0)\le (e^\theta-1)f'(0)$ for $\theta>0$.

Let $Q$ be the running sum and $T_Q=\operatorname{tr}(e^{\theta Q}-\mathrm{Id})$. Set $y=e^\theta-1$. In $\operatorname{tr}(B e^{\theta Q})$ bound $\operatorname{tr}B$ by $k$ and average only $\operatorname{tr}(B(e^{\theta Q}-\mathrm{Id}))$. Positivity of $Q$ gives
$$
 \mathbb E[T_{Q+B}\mid\text{past}]\le(1+yk/(N-k))T_Q+yk .
$$
Starting from zero, iteration over at most $k$ draws gives, for large $N$,
$$
 \mathbb E e^{\theta\|Q_{\rm final}\|}\le1+\mathbb E T_{Q_{\rm final}}
 \le1+yk^2\exp(2\mu y).
$$
The first inequality keeps only the largest eigenvalue in the nonnegative trace. Subtracting the identity has removed the ambient dimension.

Given $S$, the split average of $Q_{\rm final}$ is $|I||J| M_S/(K^2k(k-1))\ge M_S/(4K^2)$. Jensen transfers the same exponential estimate to $\|M_S\|/(4K^2)$. Take $\theta=\log(1+H/\mu)$. Then
$$
 \mathbb P\{\|M_S\|>20K^2H/\theta\}\le e^{-5H}(1+N^3 H)=o(1).
$$
We have $H/\theta\le1.6D$. For $x=H/\mu\le1$ use $\log(1+x)\ge x\log2$, and for $x\ge1$ use $\log(2+x)/\log(1+x)\le\log3/\log2$ by monotonicity. This proves the norm bound. The first inequality in (12) follows by testing $M_S$ on $v$, and the second by testing on $v h_l$ for each $l\in T$, each of norm at most one. $\square$

For sign rows and $\sum a_i^2=1$ the estimate gives $\|X_a^2-1\|_2^2\le\|M_S\|$, by applying the synthesis operator of the products to $(a_i a_j)_{i\ne j}$. Thus a bounded $D$ gives an $L^4$ bound. When $D$ grows we will use (12) divided by a block size. The resulting normal approximation does not require a bounded fourth moment of the finite sums.

## 4. Gaussian limits on one coefficient scale

The next lemma permits an arbitrary preceding sum on a comparable number of sampled labels. This is needed when many small blocks contribute to a single weighted sum.

### 4.1. The effect of a preceding sum

**Lemma 4.1 (a block and its prefix).** In the sign setting of (1), take $D=o(m)$, $m\le k$. Let $B=\sum b_i h_i$ and $P$ be real sums with disjoint supports in $S$, combined size at most $C_0m$ and norms at most one. Assume $\max|b_i|\le C_0/\sqrt m$. On good samples, whenever $\|B\|_2^2\to\sigma^2$ and $P\Rightarrow P_*$,
$$
 (P,B)\Rightarrow(P_*,\sigma Z),\qquad Z\ \text{independent of }P_* . \tag{13}
$$
In particular the sequence of squares $B^2$ is uniformly integrable. The coefficients of $P$ need no individual upper bound beyond its norm.

**Proof.** Fix rational $t,u$ and write $v=e^{\mathrm i(tB+uP)}$, $tB+uP=\sum_{i\in T}x_i h_i$ on the combined support. Fix a small rational $p>0$. Keep the $\lfloor pm\rfloor$ largest coefficients in absolute value of $P$ separately, or all if fewer. Call their labels $F$. Then $|x_i|=O_{p,t,u,C_0}(m^{-1/2})$ off $F$, and $\sum x_i^2\le t^2+u^2$. Form $Y$ of Section 2.2 using the exact exponential on $F$ for $U$, and singletons elsewhere. In particular no label of $B$ belongs to $F$.

**How much information does the predictor use?** Except on a coin event of probability $o(1)$, at most $(2C_0+1)pm$ labels need describing, including $F$. This follows from the variance bound $C_0pm$ for the number retained outside $F$. For any fixed $\rho>0$ the corresponding predictors have a predetermined $L^2$ net of accuracy $\rho$ whose log size is at most
$$
 C_2 p m\ell + C_{p,t,u,C_0,\rho}m,\qquad C_2=C_2(C_0).
$$
Indeed for $m\ge D\ge\mu$, $\log(N/m)\le2\ell$. An unordered set of size $j$ costs at most $j\log(eN/j)$ in log cardinality. Sum over sizes up to the bound above and add one flag per label for membership in $F$. A Euclidean net at fixed accuracy in a ball of fixed radius in dimension $j$ costs $O(j)$ in log cardinality by packing disjoint balls of half that accuracy. Take the centers inside the allowed set.

For the exact exponential on $F$, orthogonality and $|e^{\mathrm i x}-e^{\mathrm i y}|\le |x-y|$ suffice. For the retained small coefficients use the local logarithm at zero
$$
 \log(1+(e^{\mathrm i x}-1)/p)=\mathrm i x/p+R_p(x),\qquad
 |R_p'(x)|\le C_p |x|.
$$
All arguments lie in this neighborhood for large $m$. For two coefficient vectors $x,x'$ the difference of linear parts in the summed logs has norm at most $\|x-x'\|_2/p$. The difference of remainders is bounded pointwise by $C_p\sum_i(|x_i|+|x'_i|)|x_i-x'_i|$, hence by a fixed multiple of $\|x-x'\|_2$. Exponentiate along the segment between the two logs. Their real parts are bounded above by the partial product estimate. This proves the required Lipschitz bound independent of $m$. For each fixed parameter tuple we need only $m$ above a fixed threshold.

For each net point list the $\lceil Am\rceil$ largest absolute population correlations, or the whole population if smaller. Lemma 2.2(i) bounds the intersection $J_0$ with $S$ by $C_3pm$, for any fixed $C_3>C_2$. In particular $C_3$ is independent of $p,A,\rho$. One event covers all relevant $m\ge\lceil D\rceil$ since the failure sum is bounded by
$$
 \sum_{m\ge\lceil D\rceil}\exp\{-m[(C_3-C_2)p\ell-C_{p,t,u,C_0,\rho,A}]\}=o(1).
$$
By Bessel each correlation outside the list is at most $\|Y_{\rm net}\|_2/\sqrt{Am}$. On the good coin event we have
$$
 \|(\langle Y,h_j\rangle)_{j\in T\setminus J_0}\|_2
 \le\rho+C_{p,t,u,C_0}/\sqrt A. \tag{14}
$$
Here and below take $\rho\le1$. The exceptional labels may depend on the coins.

**What do omitted coefficients recover?** By (12), condition (7) holds. In (8) the off-diagonal part of the linear term has mean square at most
$$
 \frac{1-p}{p}\max_{i\notin F}|x_i|^2
 \sum_{i\ne j\in T}|\langle v h_i,h_j\rangle|^2=O_{p,t,u,C_0}(D/m)=o(1).
$$
Here $x$ is zero off $T$. The diagonal uses $\mathbb E[v h_j^2]=\mathbb E v$. Thus on omitted labels of $B$,
$$
 \langle Y,h_j\rangle=c_j+e_j,\qquad
 c_j=\langle v,h_j\rangle-\mathrm i t b_j\mathbb E v,\qquad
 \mathbb E_I\|e\|_2^2=o(1).
$$
On the support of $B$, $\|c\|_2\le1+|t|$ and $\sum_j b_j c_j=\mathbb E[Bv]-\mathrm i t\|B\|_2^2\mathbb E v$. Taking expectation of the omitted sum of $b_j c_j$ multiplies it by $1-p$. On good coins use Cauchy–Schwarz on $J_0$ and (14) off $J_0$. On bad coins bound the entire sum by $\|c\|_2$. Hence
$$
 \begin{aligned}
 (1-p)\left|\sum_j b_j c_j\right|
 &\le C_0\sqrt{C_3p}\,(1+|t|)+\rho+C_{p,t,u,C_0}/\sqrt A\\
 &\quad+\mathbb E_I\|e\|_2+(1+|t|)\mathbb P_I(\text{bad coins}).
 \end{aligned} \tag{15}
$$
Take $N\to\infty$, then $\rho\downarrow0$, $A\to\infty$, and finally $p\downarrow0$. Lemma 2.1 covers the rational tests, list parameters and integer $C_0$ at once. Tightness and (9) with $V=\sigma^2$ give (13) in each joint limit. Matching second moments give the assertion about squares. $\square$

### 4.2. What survives without the sign assumption?

**Proposition 4.2.** For the real system of Section 3 take $\sum_{i\in S}a_i^2=1$, $\max|a_i|\le B_0/\sqrt{k}$ with fixed $B_0$, and set $X=\sum a_i h_i$, $V=\sum a_i^2 h_i^2$. Let $A$ be a real sum on at most $r_N=o(k)$ population labels, with bounded coefficient norm and an optional bounded constant. The labels may overlap $S$. For each fixed real triple, uniformly over these choices,
$$
 \mathbb E[(X-\mathrm i t V)e^{\mathrm i(tX+uA+zV)}]=o_{\mathbb P}(1).
$$
As a consequence, every joint limit along good samples has the form $(A_*,V_*,\sqrt{V_*}Z)$ in the order $(A,V,X)$, with $Z$ independent of $(A_*,V_*)$ and $\mathbb E V_*=1$.

**Proof.** Use $T=S$, $m=k$, $U=e^{\mathrm i(uA+zV)}$ and singleton arguments $t a_i h_i$ for all of $S$. We give the changes to (14)–(15). The partial products are bounded by $\exp(t^2K^2/(2p^2))$. With probability $1-o(1)$ at most $2pk$ labels are retained. Their unordered support costs at most $2pk\ell+C_p k$ and the same coefficient net works, with $K^2$ in the remainder estimate. For $r=r_N>0$ the additional support costs at most
$$
 r\log(eN/r)+O(\log(r+1))=r\ell+r\log(ek/r)+O(\log(r+1))=o(k\ell).
$$
Use a fixed-accuracy net for those coefficients and the constant. Approximate $V$ by the average of $h_i^2$ over $l$ independent choices of index with probabilities $a_i^2$. Its expected squared $L^2$ error is at most $K^4/l$, so some fixed-size list suffices at any fixed accuracy. This costs $l\log N=o(k\ell)$. No relation between $\ell$ and $\log k$ is needed beyond $\ell\to\infty$. Choose accuracies so the total error is $\rho$.

The log count is at most $(2p+o(1))k\ell+C_{p,t,u,z,K,B_0,\rho,\mathrm{bounds}}k$, where the last bounds are those on $A$. Thus lists of length $\lceil A_0 k\rceil$ for fixed $A_0$ meet $S$ in at most $4pk$ labels by Lemma 2.2(i). By (12) and $D=o(k)$ the same off-diagonal estimate holds, and (8) gives on omitted labels
$$
 \langle Y,h_j\rangle=c_j+e_j,\qquad c_j=\langle v,h_j\rangle-\mathrm i t a_j\mathbb E[vh_j^2],
 \qquad v=e^{\mathrm i(tX+uA+zV)} .
$$
Now $\|c\|_2\le1+|t|K^2$. The three contributions in (15) give
$$
 (1-p)|\mathbb E[(X-\mathrm i tV)v]|
 \le 2B_0\sqrt p(1+|t|K^2)+\rho+C_{p,t,K}/\sqrt{A_0}+o(1).
$$
The last term includes the mean norm of the error and the probability of more than $2pk$ retentions times $1+|t|K^2$. Use the same order of limits as in (15). Apply (9), using $0\le V\le K^2$ and $\mathbb E V=1$. $\square$

## 5. From one scale to arbitrary weights

We prove the sufficient part of Theorem 1. A bound of order $1/\sqrt s$ can be much larger than $1/\sqrt k$. Many scales of coefficients may carry appreciable total energy even when no one scale does. We use (11) to pay for interactions between scales and (13) to replace a group of adjacent scales at once.

Use Section 2.3 with $d=\lceil D\rceil$, padding with zeros up to $k$ entries. Then
$$
 w_0^2\le d/s\le2D/s=o(1),\qquad
 \sum_jw_j^2\le2+o(1),\qquad k/d\le N/k .
$$
There are $O(1+\ell)$ blocks and any fixed initial number have total squared weights tending to zero, since $w_j^2\le2^jd/s$.

Fix rational $t$ and set $F(x)=e^{\mathrm i tx}$, $g=F'$. To encode $D_i$ of Section 2.3 choose fewer than $2m_i$ labels, flag those in block $i$ and take a Euclidean net of accuracy $e^{-2\ell}$ for the coefficients. The support and net together cost $O(m_i\ell)$ since $m_i\ge\mu$ and $\log(N/m_i)\le2\ell$. Lipschitz continuity gives error $O_t(e^{-2\ell})$ in $L^2$. Apply (6) to the squared population correlations for the $O((1+\ell)^2)$ pairs of block sizes. Lemma 2.4 applies. For the constant part of $g$, Cauchy–Schwarz over labels gives for every offset
$$
 \sum_{\rm runs}|\mathbb E[B' g(0)]|
 \le |t|\left(\sum_{l\in S}|\mathbb E h_l|^2\right)^{1/2}=o(1)
$$
on good samples, since the sample expectation of the sum inside is at most $k/N$ by Bessel. Thus the average of $\sum|\mathbb E[B'F'(P)]|$ is at most $C_t/W+o(1)$.

For a run with sum $B'$ put $b^2=\sum_{\rm run}w_j^2$ and omit zero runs. We claim
$$
 \mathbb E F(P+B')-e^{-t^2\|B'\|_2^2/2}\mathbb E F(P)
 =\mathbb E[B'F'(P)]+o(1)b^2 \tag{16}
$$
along any sequence of runs whose starting indices tend to infinity, for fixed $W$. Indeed $Y=B'/b$ has norm at most one and maximum coefficient at most $1/\sqrt{m_j}$ if $j$ starts the run. The prefix has fewer than $m_j$ labels and the run at most $2^W m_j$. Use Lemma 4.1 with $m=\min(m_j,k)$, so $m/D\to\infty$ and the combined size is at most $(2^W+1)m$. This also covers a shortened last block. Extract limits of $b,\|Y\|_2$ and a weak limit of $P$.

If $b$ has positive limit, (13) gives (16) by independence and centering, with the linear term converging by bounded second moments. If $b\to0$, Taylor expansion through degree two costs at most
$$
 C_t b^2\mathbb E[Y^2\min(1,b|Y|)]=o(b^2)
$$
in remainder, by uniform integrability of $Y^2$. Since $F''=-t^2F$, expansion of the scalar exponential leaves the quadratic difference
$$
 -\frac{t^2 b^2}{2}\big(\mathbb E[Y^2F(P)]-\|Y\|_2^2\mathbb E F(P)\big)=o(b^2),
$$
again by (13) and uniform integrability. This proves (16) by the subsequence criterion.

The sum of absolute remainder errors is $o(1)$. Indeed the errors divided by $b^2$ are bounded by $C_t$ by a second-order bound. Given a tolerance, for all sufficiently large starting indices and sufficiently large sample sizes these ratios are below it, or one could contradict (16) along a sequence. The remaining bounded starting indices have total $b^2=o(1)$.

For run $r$ let $q_r=e^{-t^2\|B'_r\|_2^2/2}$. Orthogonality gives $\prod_r q_r=e^{-t^2/2}$. The telescoping argument, in the spirit of Lindeberg's replacement method [Li], takes the form
$$
 \mathbb E F(X_a)-e^{-t^2/2}
 =\sum_r\big(\mathbb E F(P_r+B'_r)-q_r\mathbb E F(P_r)\big)
 \prod_{l>r}q_l ,
$$
where $P_r$ here denotes the prefix of run $r$. Take absolute values and average offsets. By (16) and (11) the limsup is at most $C_t/W$. Now send $W$ to infinity. The characteristic functions are uniformly Lipschitz since $\mathbb E X_a^2=1$, so rational tests suffice. Weak convergence and equality of second moments give $W_2$ convergence. Lemma 2.1 rules out a violating sequence of arrays, samples and weights. This proves (2). $\square$

## 6. Two ways the Walsh system can defeat normality

For $N=2^m$ index rows and columns by $\mathbb F_2^m$ and put $h_x(y)=(-1)^{x\cdot y}$. The first example selects pairs from a sparse sample. The second uses the entire sample at positive density.

### 6.1. A frequent product

Every nonzero shift $u$ partitions the labels into pairs $\{x,x+u\}$. Let $L_u$ count the pairs contained in $S$. Then $\|M_S\|=2\max_{u\ne0} L_u$. The expression $D$ resembles the maximum occupancy scale in independent allocation [Go, RS]. Here the $\binom{k}{2}$ pair sums are dependent, so we prove a lower bound directly.

**Lemma 6.1.** In the regime (1), with high probability $\max L_u\ge D/128$.

**Proof.** If $\mu\ge H$, average over the $N-1$ shifts to get $\binom{k}{2}/(N-1)\sim\mu/2$, while $D\le3\mu$ for large $N$. Otherwise put $R=H/\log(2+H/\mu)$. For $x=H/\mu>1$, $\log(2+x)/x\le\log3$, so $\mu\le R\log3$ and $D\le1+2.1R$. When $R<32$ any pair suffices. We keep the remaining argument uniform down to $R=32$.

Select labels independently with probability $q=k/(2N)$, and put $r=\lfloor R/16\rfloor\ge R/32$. A configuration consists of $r$ edges from one matching. If $U$ counts fully selected configurations, comparison of the probabilities for one and two configurations gives
$$
 \frac{\mathbb E U^2}{(\mathbb E U)^2}
 =\mathbb E_{E,E'} q^{-|V(E)\cap V(E')|},
$$
where $E,E'$ are independent uniform configurations and $V$ denotes their endpoints. Write $M_0=N/2$.

The shifts agree with probability $1/(N-1)$. Then $|V(E)\cap V(E')|=2|E\cap E'|$. Expanding over subsets of the first $r$ edges and bounding inclusion of $j$ specified edges by $(r/M_0)^j$ gives conditional expectation at most
$$
 (1+(r/M_0)q^{-2})^r=(1+8r/\mu)^r\le e^{H/2}.
$$
Indeed $\log(1+8r/\mu)\le4\log(2+H/\mu)$. The same-shift contribution tends to zero.

Two distinct shifts give disjoint four-cycles, the cosets of the plane they generate. Let $U_2$ count cycles with both first-matching edges in $E$. In the second matching $2U_2$ edges have both endpoints touched by $E$ and at most $2r$ have one endpoint touched. The same expansion over specified edges bounds the conditional expectation given $E$ and the shifts by
$$
 \exp(2r^2/(M_0q))\,(1+8r/\mu)^{2U_2}.
$$
Expanding over disjoint cycles yields for $z\ge1$
$$
 \mathbb E z^{U_2}\le\exp\left(\frac N4(r/M_0)^2(z-1)\right)
 =\exp((r^2/N)(z-1)).
$$
Here $M_0 q=k/4$. Since $R\ge32$, $H/\mu\le N^{1/32}$, so $k\ge\sqrt{NH}\,N^{-1/64}$ and $z=(1+8r/\mu)^2=O(N^{1/16})$. With $r=O(H)$ both exponential bounds tend to one. The second moment ratio is therefore $1+o(1)$, and $U>0$ with high probability.

Realize the independent sample as the first binomially many labels of a uniform ordering. Its size has mean $k/2$ and variance at most $k/2$, so it lies inside the first $k$ labels with high probability. Since $r\ge D/128$ in this range the lemma follows. $\square$

### 6.2. A signing with small absolute mean

On the event of Lemma 6.1 take $l=\min(\lfloor s/2\rfloor,\max L_u)$ pairs of one shift and complete arbitrarily to $s$ selected labels. Give each pair one independent random sign, the same for both members, and use independent signs on the remaining labels. In column $y$ the pair contribution before normalization is $\pm h_x(y)(1+h_u(y))$. There are exactly two column laws over these signs, regardless of how the singletons were chosen. Half the columns see no pairs and half see doubled pairs.

If $s\le CD$ and $s\to\infty$, along any subsequence with $l/s\to\alpha$ we have $\alpha\ge\min(1/2,1/(128C))>0$. The independent summands after normalization are bounded by $2/\sqrt s$. The triangular-array central limit theorem and bounded second moments give
$$
 \mathbb E_\epsilon\mathbb E|X|\longrightarrow
 \kappa\,\frac{\sqrt{1-2\alpha}+\sqrt{1+2\alpha}}2<\kappa. \tag{17}
$$
A zero limiting variance contributes zero by Cauchy–Schwarz. The strict gap is uniform on this compact range of $\alpha$ by strict concavity. Some signing does at least this poorly, proving the small-score assertion in Theorem 2. The absolute value test also separates the law in $W_2$.

For clarity about constants, the compactness argument gives a fixed positive gap depending only on $C$ for all $s$ above some $s_0(C)$ on the matching event. Otherwise a diverging sequence of sizes and a converging subsequence of pair fractions contradict (17). For smaller $s$ any equal-magnitude signing has at most $s_0(C)+1$ possible values. Intervals of sufficiently small common radius about that many points have total normal mass at most $1/2$ by the density bound. In every coupling at least half the mass travels at least that radius. This proves the remaining assertion of Theorem 1. $\square$

### 6.3. A large score at positive density

Let $n=N=4^m$. Give row $(x,y)$ of the Walsh matrix the sign $(-1)^{x\cdot y}$, for $x,y\in\mathbb F_2^m$. This is a bent function [Ro]. Summing first over $y$ gives
$$
 \sum_{x,y}(-1)^{x\cdot y+x\cdot u+y\cdot v}=\sqrt n\,(-1)^{u\cdot v}.
$$
Restrict the signing to the sample. First use independent selectors of probability $k/n$, normalize by $\sqrt k$, and flip each column by its full sum sign. Every column now has mean $\sqrt{k/n}$ and variance $1-k/n$. Distinct columns have zero covariance by column orthogonality of this square matrix.

If $k/n\to\lambda<1$ with $\lambda>0$, every fixed linear combination of a pair of centered columns is a sum of independent terms bounded by $O(k^{-1/2})$. Thus each pair converges jointly to independent normals with the indicated limiting means and variances. The argument holds for any sequence of distinct pairs. At $\lambda=1$ convergence to constants follows from the variance. Fourth moments are uniformly bounded, since for the centered sums the sum of fourth moments is $O(1/k)$ and the paired terms are bounded by three times the squared variance. Hence covariances of distinct absolute values tend uniformly to zero. The average absolute value converges in probability to $F(\sqrt\lambda)$ where
$$
 F(a)=\mathbb E|a+\sqrt{1-a^2}\,Z|.
$$
Couple by a common ordering and a binomial count $K'$. Row orthogonality makes the squared $L^2$ change over columns exactly $|K'-k|/k=o_{\mathbb P}(1)$.

With $\phi,\Phi$ the normal density and distribution function and $t=a/\sqrt{1-a^2}$, differentiation gives $F'(a)=2\Phi(t)-1-2t\phi(t)>0$ for $0<a<1$, since $\int_0^t\phi(x)\,dx>t\phi(t)$. Continuity and $F(0)=\kappa$ prove Theorem 2. The construction gives a lower bound on the optimized value at positive density. $\square$

## 7. Random cyclic frequencies

Return to Theorem 3 and fix $\gamma$ for the remainder of the proof. A square wave proves the upper bound. For the lower bound we need three properties of a typical sample, concerning linear relations on bounded lists, clusters formed by a few shifts, and products on long lists.

### 7.1. Capturing a square wave

For $\gamma\le1/8$ put $b_0=\lfloor1/(4\gamma)\rfloor$. For each $a$ of order $q>4b_0$ request the $2b_0$ distinct frequencies $\pm(2j-1)a$, $1\le j\le b_0$. There are $n-O_{b_0}(1)$ eligible $a$, since $la=0$ has at most $l$ solutions for $l\ge1$. Each request intersects only $O_{b_0}(1)$ others by the same count for inhomogeneous equations. A greedy choice leaves at least $c_{b_0}n$ disjoint requests. Each occurs in $S$ with probability asymptotic to $n^{-2b_0\gamma}$. Conditioning on one complete request lowers the inclusion probability of each disjoint request by the falling-factorial formula. The count has variance at most its mean, which grows at least as a constant times $\sqrt n$. With high probability one request succeeds.

On $\mathbb Z/q$ use $+1$ on $0,\ldots,\lfloor q/2\rfloor-1$ and $-1$ elsewhere. Pull this wave back via $e_a$, identifying $e^{2\pi\mathrm i j/q}$ with $j$. At harmonic $l$, $1\le |l|\le q/2$, the geometric sum gives magnitude
$$
 \frac{2|\sin(\pi l\lfloor q/2\rfloor/q)|}{q|\sin(\pi l/q)|}
 \le 1/|l|.
$$
For even $l$ it is zero for even $q$, and $1/(q|\cos(\pi l/(2q))|)\le\pi/(2q)$ for odd $q$. Thus the omitted energy is at most $2/(2b_0-1)+\pi^2/(4q)$ by summing the squared tail and the even terms. The variance is at least $1-1/q^2$, so the ratio is at most $4/b_0\le32\gamma$. For larger $\gamma$ use $\Delta(S)\le1$.

### 7.2. The real span and its small configurations

Enlarge the fitted frequencies to $S\cup(-S)$. This can only decrease the error. Discard the event of probability $o(1)$ that $n/2$ occurs when $n$ is even. Take one label $1\le i<n/2$ for each represented pair and denote the label set by $R$. By a union over choices of signs,
$$
 \mathbb P(E\subseteq R)\le(3n^{-\gamma})^{|E|}.
$$
Use Lemma 2.2 with $\ell=\gamma\log n$ and $a_0=3$. In particular (6) holds for $n^{O(m)}$ descriptions and all $1\le m,M\le n$. Use weights $|\widehat Y(i)|^2+|\widehat Y(-i)|^2$ for a function $Y$. These are the energies on mutually orthogonal two-dimensional complex subspaces. Any real sum on these pairs can be written using one real unit vector per pair,
$$
 h_i(x)=\sqrt2\cos(2\pi ix/n+\phi_i),\qquad X=\sum_{i\in T}a_i h_i,\quad T\subseteq R .
$$
Allow arbitrary phases. A bounded-norm sum on at most $m$ labels can be specified within $O(n^{-6})$ in sup norm by gridding the real sine and cosine coefficients at mesh $n^{-10}$. This takes $n^{O(m)}$ choices, including the support. The same holds for a fixed Lipschitz function of finitely many such sums and bounded constants. The Lipschitz function may be unbounded.

Set $L=\lceil2/\gamma\rceil$. The following two properties hold on good samples.

**Finite relations.** For any fixed homogeneous integer system on $v$ distinct labels, of rational rank $v-r$, there are $O(n^r)$ solutions. Fix the free variables and use a nonsingular minor of determinant $\Delta$. By Smith normal form its kernel modulo $n$ has size at most $|\Delta|$. When $r<\gamma v$ the inclusion bound therefore excludes such a system eventually. This applies to each fixed system, including those on sublists. In particular no label of bounded order survives.

**Clusters.** For any set $\mathcal D$ of at most $h$ shifts, join distinct labels in $T$ if some $\pm i\pm j$ belongs to $\mathcal D$. For fixed $h$, all components have bounded size and at most $O_{h,\gamma}(1)$ vertices belong to components of size greater than $L$. Indeed a connected list of size $l$ has $O_{h,l}(n^{h+1})$ descriptions by shifts, root and signed spanning tree. Take $l>(h+1)/\gamma$. For $r$ disjoint connected lists of size $L+1$ there are $O_{h,r,L}(n^{h+r})$ descriptions. Take $r$ large enough that $h+r<\gamma r(L+1)$. The inclusion bound excludes both configurations with high probability. The counts cover all choices of $\mathcal D$ and all induced subgraphs.

### 7.3. Products on long lists

**Lemma 7.1.** On good samples (7) holds for every sequence $T\subseteq R$ with $m=|T|\to\infty$, uniformly in the phases.

**Proof.** First the number of signed relations $\pm i\pm j\pm k\pm l=0$ on four distinct labels of $T$ is $o(m^3)$. Otherwise for some fixed $c>0$ at least $cm$ vertices each have at least $cm^2$ incident triples, since any vertex has $O(m^2)$ such triples. Form a seed by independently selecting vertices with small fixed probability $q_0$. For each such vertex the number of its incident triples inside the seed has expectation at least $q_0^3 cm^2$ and variance $O(m^3)$. Indeed a fixed triple overlaps only $O(m)$ other incident triples, by fixing a shared label and one further label. By Chebyshev and averaging, for small enough $q_0$ some seed of size at most $2q_0m$ predicts at least $cm/2$ vertices outside it, each with at least $q_0^3 cm^2/2$ triples. To see this, the expected number of heavy vertices failing the count is $O_{q_0,c}(1)$ and the seed size exceeds $2q_0m$ with probability $o(1)$.

Over the entire population the predicted list has size $O_{q_0,c}(m)$ since each seed triple yields boundedly many possibilities. The probability of such a seed and outside labels is bounded by
$$
 (m+1)n^{2q_0m}2^{O_{q_0,c}(m)}(3n^{-\gamma})^{cm/2}.
$$
Choose $2q_0<\gamma c/2$. The bound sums to $o(1)$ over large $m$. Use countably many positive rational thresholds $c$ in Lemma 2.1.

Form $M_T$ as in Section 3. Its squared Hilbert–Schmidt norm is the sum of $|\langle h_i h_j,h_k h_l\rangle|^2$ over ordered pairs of pairs. Expanding into characters restricts distinct labels to the relations just counted. Terms with at most two labels cost $O(m^2)$. With three distinct labels, fixing the repeated label and one other leaves boundedly many possibilities for the third. Consequently $\|M_T\|_{\rm HS}^2=o(m^3)$. For multiplication $M_w$ by $w$ with $|w|\le1$, the sum in (7) is $\operatorname{tr}(M_{\bar w}\Pi_T M_w M_T)$. The first three factors form a contraction of rank at most $m$, giving the bound $\sqrt m\,\|M_T\|_{\rm HS}=o(m^2)$. $\square$

## 8. A conditional normal mixture for cyclic sums

For even $n$, the waves with labels $i$ and $i+n/2$ differ by the factor $(-1)^x$ when written as characters. Adding the two cancels on odd points and doubles on even points. Such pairs, represented up to sign, can occur even though the order-two label itself is absent. Many pairs sharing a shift can leave a random variance. We keep their contributions together before tossing any coins.

**Proposition 8.1.** On good cyclic samples let $X=\sum_{i\in T}a_i h_i$ with $m=|T|\to\infty$ and $\max|a_i|\le K/\sqrt m$ for fixed $K$. Let $A$ be a bounded-$L^2$ real sum on $o(m)$ other sampled labels, with an optional bounded constant. Along a subsequence with $\|X\|_2^2\to\sigma^2$ one can extract a further subsequence with
$$
 (A,X)\Rightarrow(A_*,\sqrt V Z),\qquad
 0\le V\le2L\sigma^2,\qquad\mathbb E V=\sigma^2, \tag{18}
$$
where $Z$ is independent of $(A_*,V)$. The squares of $X$ are uniformly integrable on this subsequence and the fourth moment of the limit is at most $6L\sigma^4$.

The variance may depend on $A_*$. Independence of the standard normal is essential because we will use $A_*$ as a random center for a two-point approximation.

### 8.1. Finding the shifts that matter

For shifts $\mathcal D$ use the components of Section 7.2 on $T$, splitting every oversized component into singletons. Write
$$
 X_C=\sum_{i\in C}a_i h_i,\qquad V_{\mathcal D}=\sum_C X_C^2,\qquad
 B_{\mathcal D}=\sum_C\sum_{i,j\in C}|a_i a_j|.
$$
Then $\mathbb E V_{\mathcal D}=\|X\|_2^2$ and $0\le V_{\mathcal D}\le2 B_{\mathcal D}\le2L\|X\|_2^2$.

For fixed $h=|\mathcal D|$, $V_{\mathcal D}$ is within $O_{h,L,K}(m^{-1/2})$ in $L^2$ of a real sum of boundedly many characters. Indeed inside a component $j=\pm i+d$ with $d$ a signed sum of at most $L$ shifts, by following a path. One frequency pair of $h_i h_j$ belongs to a bounded list and the other has form $\pm2i+d'$ with $d'$ from a bounded list. This includes $i=j$. The latter contributions have bounded multiplicity because doubling has kernel of size at most two and there are at most $L$ choices of $j$ per $i$. There are $O_L(m)$ terms of size $O_K(1/m)$, giving squared error $O_{h,L,K}(1/m)$. The absolute Fourier coefficients retained sum to at most $2B_{\mathcal D}$.

Enumerate the rational triples $(t,u,z)$. Starting with $\mathcal D_1$ empty, enlarge $\mathcal D_r$ to $\mathcal D_{r+1}$ by adjoining all frequencies whose coefficient has modulus at least $1/r$ in
$$
 v_r=\exp(\mathrm i(tX+uA+zV_r)),\qquad V_r=V_{\mathcal D_r},
$$
for the first $r$ triples. Parseval adds at most $r^3$ shifts. For every fixed stage this construction is covered by Section 7.2 regardless of the data used to choose the shifts.

Pass to a common subsequence giving joint weak limits of $A,X,V_1,V_2,\ldots$ and numerical limits $\beta_r=\lim B_{\mathcal D_r}$. This is possible by tightness and diagonal selection. For fixed $l>r$, pairs together at $r$ stay together at $l$ unless the later component is oversized. The lost pairs carry total absolute coefficient weight $O_{l,\gamma,K}(1/m)$. Thus $\beta_r$ increases to a limit at most $L\sigma^2$ and
$$
 \limsup_n\|V_l-V_r\|_\infty\le2(\beta_l-\beta_r).
$$
The same inequalities hold almost surely in the joint limit, by closedness, simultaneously for all $l>r$. Hence the limiting $V_r^*$ converge in essential sup norm to a variable $V$ with the bounds and expectation in (18).

Fix one triple and take $r$ greater than its index. For this stage delete from $T$ all vertices in oversized components. Their number is $O_{r,\gamma}(1)$, so $X$ changes by $O_{r,\gamma,K}(m^{-1/2})$ in sup norm and $V_r$ by $O_{r,\gamma,K}(1/m)$. We keep the original lists of shifts and use the reduced $X,V_r,v_r$ in the rest of the stage. This deletion changes no limiting law. Labels now in different clusters had none of their four signed sums in $\mathcal D_r$. The corresponding Fourier coefficients of the original $v_{r-1}$ were smaller than $1/(r-1)$. Expanding $h_i h_j$ into four exponentials and comparing the two variances gives
$$
 \limsup_n\max_{C(i)\ne C(j)}|\langle v_r h_i,h_j\rangle|
 \le\tau_r=\frac{2}{r-1}+2|z|(\beta_r-\beta_{r-1})\longrightarrow0 . \tag{19}
$$
The threshold depends on the triple and the chosen subsequence. It is uniform over all remaining pairs at that stage.

### 8.2. Predicting by clusters

Fix rational $p\in(0,1)$ and a positive integer $A_0$. Use Lemma 2.3 with arguments $tX_C$ and prefactor $\exp(\mathrm i(uA+zV_r))$. The sup norms of the predictor $Y$ and its partial products are bounded by $C_{p,t,K,L}$. The number of retained labels has expectation at most $pm$ and variance at most $pLm$, so it exceeds $2pm$ with probability $o(1)$.

On the remaining coin outcomes $Y$ can be approximated in $L^2$ to $o(1)$ with at most $n^{bpm}$ predetermined descriptions for an absolute $b$. Encode the retained labels, gridded sine and cosine coefficients and one cluster identifier per label. Encode $A$ allowing at most $pm$ labels, enough eventually since its length is $o(m)$. Finally encode the bounded character approximation to $V_r$ and its gridded coefficients. The last cost is $n^{O_{r,L}(1)}$, absorbed for fixed $r,p$ as $m\to\infty$. Each gridded coefficient takes at most a fixed power of $n$ choices for large $n$. The mesh in Section 7.2 changes the product by $o(1)$ by telescoping, since partial products remain bounded also after rounding by the squared-argument bound of Lemma 2.3. The variance approximation changes the prefactor by $o(1)$ in $L^2$. Keep only descriptions with norm at most $C_{p,t,K,L}+1$. The exponent constant $b$ is independent of $p,r,A_0$.

List the top $A_0m$ population pairs by energy of each approximant. Lemma 2.2(i) with $b$ there replaced by $bp/\gamma$ shows that at most $2bpm/\gamma$ sampled labels lie on each list. Take $J$ to be those in $T$. Off $J$, each pair has approximant energy at most $(C_{p,t,K,L}+1)^2/(A_0m)$ by Parseval. Consequently
$$
 |J|\le2bpm/\gamma,\qquad
 \|(\langle Y,h_j\rangle)_{j\in T\setminus J}\|_2
 \le C'_{p,t,K,L}/\sqrt{A_0}+o(1). \tag{20}
$$
When the population is smaller, list it all. The rule is fixed even though $J$ depends on every coin.

### 8.3. Noise on the exceptional list

By Lemmas 7.1 and 2.3, writing $v=v_r$,
$$
 \Pi_T Y=\Pi_T\left(v+\mathrm i t v\sum_C\xi_C X_C\right)+e,\qquad
 \mathbb E_I\|e\|_2^2=o(1).
$$
For $j$ in an omitted cluster the coefficient before the error is $c_j+Z_j$ where
$$
 c_j=\langle v(1-\mathrm i tX_{C(j)}),h_j\rangle,\qquad
 Z_j=\mathrm i t\sum_{C\ne C(j)}\xi_C\langle v X_C,h_j\rangle .
$$
Now $\sum_j a_j c_j=\mathbb E[(X-\mathrm i tV_r)v]$ exactly. Bessel and $\sum_C |C|\|X_C\|_2^2\le LK^2$ bound $\|c\|_2$ independently of $p,r$. The noise has mean zero conditional on omission of $C(j)$. This alone gives no cancellation on the random list $J$.

For a fixed $j$, let $d_C=\mathrm i t\langle v X_C,h_j\rangle$ for $C\ne C(j)$. Equation (19) gives $\max|d_C|\le C_{t,K,L}(\tau_r+o(1))/\sqrt m$. Cauchy–Schwarz within each cluster and Bessel applied to $\bar v h_j$ give
$$
 \sum_C|d_C|^2
 \le t^2 LK^2 m^{-1}\sum_i|\langle v h_i,h_j\rangle|^2\le t^2 LK^2/m.
$$
In the fourth moment expansion only two pairs or a single repeated index survive. Using $\mathbb E_I\xi_C^2\le p^{-1}$ and $\mathbb E_I\xi_C^4\le p^{-3}$ gives
$$
 \mathbb E_I|Z_j|^4\le C_{t,K,L}m^{-2}
 \left(p^{-2}+(\tau_r+o(1))^2p^{-3}\right). \tag{21}
$$
Hölder on any list obeying (20), then expectation, bounds the absolute noise contribution on omitted labels of that list by
$$
 \frac K{\sqrt m}(2bpm/\gamma)^{3/4}
 \left(\sum_j\mathbb E_I|Z_j|^4\right)^{1/4}
 \le C_{\gamma,t,K,L}(p^{1/4}+\sqrt{\tau_r})+o(1).
$$
The deterministic part on $J$ costs at most $K\sqrt{2bp/\gamma}\|c\|_2$.

Take the coin expectation of the sum of $a_j\langle Y,h_j\rangle$ over all omitted labels. The expansion gives $(1-p)\sum_j a_j c_j+o(1)$ by conditional centering. To bound the same sum, use (20) off $J$, the estimates above on $J$, and $K\|Y\|_2$ on bad coins. The mean norm of $e$ tends to zero. Thus
$$
 \begin{aligned}
 (1-p)\limsup_n|\mathbb E[(X-\mathrm i tV_r)v_r]|
 &\le C_{p,t,K,L}''
 /\sqrt{A_0}\\
 &\quad +C_{\gamma,t,K,L}(\sqrt{p/\gamma}+p^{1/4}+\sqrt{\tau_r}).
 \end{aligned}
$$
To specify the limits, first choose the joint subsequence, then the triple, stage $r$, $p$ and $A_0$. Take $n\to\infty$ as displayed, then $A_0\to\infty$, $r\to\infty$ and finally $p\downarrow0$. The left side passes to the joint limit by bounded second moments of $X$ and essential uniform convergence of $V_r^*$. Equation (9) proves (18). Since $\mathbb E V=\sigma^2$, the squares are uniformly integrable, and $3\mathbb E V^2\le6L\sigma^4$ bounds the fourth moment of the limit. $\square$

## 9. Energy at large values

A fourth moment bound on all finite sums would be too much to ask. For example, align all phases at zero and give the $|R|$ waves equal coefficients $1/\sqrt{|R|}$. The point zero alone contributes $4|R|^2/n$ to the fourth moment, which diverges for $\gamma<1/2$, even though it contributes just $2|R|/n$ to the second moment. We use fourth moments only for limits of normalized groups of blocks. Proposition 8.1 covers growing groups. We next treat groups of bounded size.

### 9.1. A torus estimate for bounded lists

Fix the length $v$ of a list. Pass to a subsequence on which the phases and bounded coefficients converge and each fixed integer relation among the labels eventually holds or eventually fails. Let $\Lambda\subseteq\mathbb Z^v$ be the lattice of eventual relations. The vector of angles $(i x/n)_i$ modulo one converges in law to Haar measure on $G=\Lambda^\perp\subseteq(\mathbb R/\mathbb Z)^v$. Indeed integration of every character converges to the indicator of $\Lambda$.

By integer diagonalization the identity component $G_0$ is a torus and the coordinate characters on it have integer frequency vectors $u_i$. One can take as columns a lattice basis of the integer nullspace of a matrix of generators of $\Lambda$ and read the $u_i$ from its rows. On every sublist $J$,
$$
 \operatorname{rank}\{u_i:i\in J\}\ge\gamma |J|. \tag{22}
$$
Indeed the space of dependencies supported on $J$ is the intersection of the real span of $\Lambda$ with the coordinate space on $J$. It has a rational basis which after clearing denominators and multiplying by fixed integers lies in $\Lambda$. Section 7.2 applied to those fixed relations gives (22). In particular no $u_i$ vanishes. Distinct characters can coincide on $G_0$, as in the order-two example of Section 8. Orthogonality of the waves holds on all of $G$ by passage to the limit.

**Lemma 9.1.** For each limiting real sum $Y$ on this list, and also for a difference of two translates,
$$
 \mathbb E Y^4\le12L\|Y\|_2^4. \tag{23}
$$

**Proof.** We use a change of metric related to radial isotropic position [Br, Fo]. Minimize over real $t_i$ the function
$$
 \log\det\left(I+\sum_i e^{t_i}u_i u_i^\top\right)-L^{-1}\sum_i t_i .
$$
By Cauchy–Binet the log determinant is at least the maximum weight of an independent subset, since nonzero Gram determinants are positive integers. Greedily select independent vectors in decreasing order of positive weight. At each positive threshold those selected above it span all vectors above it. Integrating the rank bound (22) over thresholds gives weight at least $\gamma\sum t_i^+$. As $1/L\le\gamma/2$, the function tends to infinity with $\|t\|$.

At the minimum call the matrix inside the determinant $M$. Differentiating gives $e^{t_i}\|M^{-1/2}u_i\|^2=1/L$. For the unit directions $v_i$ of $M^{-1/2}u_i$,
$$
 \sum_i v_i v_i^\top=L(I-M^{-1})\le LI .
$$
Use the heat semigroup $P_t$ with gradient $M^{-1/2}\nabla$ in torus coordinates on each coset of $G_0$. Write this gradient as $\nabla_M$. It damps the $i$th wave by $e^{-\lambda_i t}$ with $\lambda_i=4\pi^2\|M^{-1/2}u_i\|^2$. Applying the direction bound to the sine factors in the gradient gives
$$
 \|\nabla_M P_tY\|_\infty^2\le2L\sum_i a_i^2\lambda_i e^{-2\lambda_i t}.
$$
Every wave decays because $u_i\ne0$. Differentiate $\mathbb E(P_tY)^4$, integrate by parts on each component and average. Since $\|P_tY\|_2\le\|Y\|_2$ on $G$,
$$
 \mathbb E Y^4=12\int_0^\infty\mathbb E[(P_tY)^2|\nabla_M P_tY|^2]\,dt
 \le12L\|Y\|_2^4 .
$$
Here $\int_0^\infty\lambda_i e^{-2\lambda_i t}dt=1/2$ and $\sum a_i^2=\|Y\|_2^2$. Differences of translates only change the amplitudes and phases on the original labels. $\square$

### 9.2. Summing the scales without a logarithmic loss

**Proposition 9.2.** For every norm-one real sum $Y$ on $R$ along good samples and every fixed $0<t\le1$,
$$
 \limsup_n\mathbb E[Y^2\mathbf 1_{\{|Y|>4/t\}}]
 \le12\sqrt{12}\,\sqrt L\,t<42\sqrt L\,t . \tag{24}
$$

**Proof.** Use the nonnegative function
$$
 F(x)=x^2/2+(\cos(tx)-1)/t^2,\qquad g=F',\qquad
 0\le F''(x)=1-\cos(tx)\le\min(2,t^2x^2/2).
$$
Then $F(x)\ge x^2/4$ for $|x|>4/t$, and $F''(x)^2\le t^2 x^2$. Use Section 2.3 with $d=1$, so $\sum w_j^2\le3$. The grid in Section 7.2 encodes each $D_i$ there to $O(n^{-6})$ with $n^{O(2^i)}$ descriptions. As $\ell=\gamma\log n$, Lemma 2.4 applies with constants depending on $\gamma$. We can take rational $t$ first and extend (24) by taking rational parameters decreasing to $t$ for $t<1$. Since $g(0)=0$, the average total absolute linear cost is at most $C_\gamma/W+o(1)$.

For a run $B'$ after prefix $P$ put $a^2=\sum_{\rm run}w_j^2$. For $a>0$ the normalized run $U=B'/a$ has norm at most one. If it starts at $j$ and contains $m$ labels, its maximum coefficient is at most $2^{-j/2}\le2^{W/2}/\sqrt m$. For fixed $W$, every sequence of runs has a subsequence on which $U$ has a limit of fourth moment at most $12L$ and $U^2$ is uniformly integrable. For growing $m$ use Proposition 8.1 with zero accompanying sum. For bounded $m$ use Lemma 9.1 and uniform boundedness.

The Taylor remainder of $\mathbb E F(P+B')$ after the linear term is bounded above by
$$
 a^2\int_0^1\mathbb E[U^2 F''(P+uB')]\,du .
$$
For any $0\le u\le1$, $\mathbb E F''(P+uB')^2\le t^2$ by orthogonality. Replace $U^2$ by $\min(U^2,M)$ and use Cauchy–Schwarz. Along the extracted subsequence the truncated fourth moment converges and is bounded in the limit by $12L$. The discarded term costs at most $2\mathbb E[U^2\mathbf 1_{\{U^2>M\}}]$. Let $M\to\infty$. This bounds the remainder by $(\sqrt{12L}\,t+o(1))a^2$ uniformly over runs and $u$, since a violating sequence would admit the same extraction.

Telescope from zero and average over offsets. Using $\sum_{\rm runs}a^2=\sum_j w_j^2\le3$ gives
$$
 \limsup_n\mathbb E F(Y)\le3\sqrt{12L}\,t+C_\gamma/W .
$$
Send $W$ to infinity after $n$. Multiplication by four gives (24). The sampling constants disappear in this order of limits. $\square$

## 10. Where a binary approximation must lose energy

We prove the lower bound of Theorem 3. Suppose on good samples that a nonconstant sign $f$ has mean $m_f$, variance $v>0$ and projection $m_f+Y$ on the constant and the enlarged sample. Write $e=f-m_f-Y$. We will rule out
$$
 \delta=\|e\|_2^2\le d_0 v/L . \tag{25}
$$
Use the absolute constants
$$
 v_0=10^{-10},\qquad a_0=10^{-12},\qquad b_1=10^{-16},\qquad
 \eta=10^{-3},\qquad d_0=10^{-22}.
$$
Pass to subsequences whenever needed. We have $\|Y\|_2^2=v-\delta$. The strategy is to cut off a tail with a small prescribed energy. If much of that energy lies far beyond the cut, the tail cannot correlate with a rounding of the prefix. If the energy stays near the cut, the conditional normal component forces error.

### 10.1. Neither a rare sign nor a bounded head suffices

First $v\ge v_0/L$ eventually. Otherwise the minority sign has mass at least $v/4$ since $v=4p(1-p)$ for minority mass $p$. There $|f-m_f|\ge1$. Outside a set of mass at most $4\delta$ we have $|e|\le1/2$, forcing $|Y|\ge1/2$ on at least $v/8$ of the space. Thus $Y/\|Y\|_2$ has at least $1/32$ of its energy at magnitudes at least $\sqrt{L/v_0}/2$. Equation (24) with $t=10\sqrt{v_0/L}$ bounds the limsup by $420\sqrt{v_0}<1/32$.

Put $r=b_1/L$ and sort the coefficients of $Y$ by decreasing magnitude. Suppose a bounded head $H_0$ leaves squared tail at most $r$. Then $\|H_0\|_2^2\ge v_0/(2L)$ and $\|f-m_f-H_0\|_2^2\le(d_0+b_1)/L$. Pass to the torus limit of Section 9.1, including a limit of the mean. Using the same symbols there,
$$
 \mathbb E\operatorname{dist}(m_f+H_0,\{-1,1\})^2\le(d_0+b_1)/L.
$$
As $y$ varies on the identity component, the squared norm of $D_y=H_0(\cdot+y)-H_0$ varies continuously from zero and has average $2\|H_0\|_2^2$, since every wave is nonconstant there. Connectedness gives a $y$ with $\|D_y\|_2^2=a_0/L$. Its squared distance from $\{0,\pm2\}$ has expectation at most $4(d_0+b_1)/L$ by subtracting two nearest signs. For $|D_y|\le1$ this distance equals $|D_y|$. For larger magnitudes bound the energy by the fourth moment in (23). We obtain
$$
 a_0\le4(d_0+b_1)+12a_0^2<a_0 ,
$$
a contradiction. This translation takes place only in the limiting group.

### 10.2. The cut and the distant tail

Let $k_*$ be the least rank after which the squared tail is at most $r$. By the preceding argument $k_*\to\infty$, and the tail tends to $r$ since the square at rank $k_*$ is at most $1/k_*$. Pad by zeros as needed. Extract all limits
$$
 q_j=\lim_n\sum_{l>\lfloor2^j k_*\rfloor}a_l^2\quad(j\in\mathbb Z),
 \qquad q=\lim_{j\to\infty}q_j .
$$
Thus $q_0=r$ and $0\le q\le r$.

Suppose $q\ge\eta r$. Choose integers $J_n\to\infty$ slowly enough that the tails at $s=2^{J_n}k_*$ and $s'=2^{2J_n}k_*$ both tend to $q$. For instance keep $J_n=j$ until convergence at the next pair of fixed indices is within $1/(j+1)$ thereafter. Split $m_f+Y=P+M+B$ at these cuts. Then $\|M\|_2\to0$, $\|B\|_2^2\to q$. Use the clipped function $g(x)=\max(-1,\min(1,2x))$.

We claim $\langle B,g(P)\rangle\to0$. Grid $P$ as in Section 7.2. Among the top $A_0s$ pair energies of the resulting approximation to $g(P)$, the coefficients of $B$ have squared sum at most $A_0s/s'$ by their ranks. Beyond these pairs (6) bounds the sampled energy of the approximation by $O_\gamma(1/A_0+n^{-\gamma/2})$. Use Cauchy–Schwarz and send $A_0$ to infinity after $n$. If the cutoff exceeds the population, use the entire list.

But $\langle B,f\rangle=\|B\|_2^2$ by projection. Also $g(P)=f$ when $|B|\le1/4$ and $|e+M|\le1/4$. It follows that
$$
 \|f-g(P)\|_2^2\le64\,\mathbb E[B^2\mathbf 1_{\{|B|>1/4\}}]+64\|e+M\|_2^2.
$$
Apply (24) to $B/\|B\|_2$ with $t=20\sqrt q$. This is admissible since $q\le r$, and $4\|B\|_2/t\to1/5<1/4$. The first expectation has limsup at most $20\cdot42\sqrt{Lq}\,q$. Cauchy–Schwarz gives $q\le\limsup\|f-g(P)\|_2^2$, so
$$
 q\le1280\cdot42\sqrt{b_1}\,q+64d_0/L .
$$
The coefficient of $q$ on the right is less than $1/2$, while $64d_0<\eta b_1/2$, a contradiction.

### 10.3. Energy near the cut

It remains that $q<\eta r$. Put $q_-=\lim_{j\to\infty}q_{-j}$. Choose $J_n\to\infty$ slowly enough that the tail at $\lfloor2^{-J_n}k_*\rfloor$ tends to $q_-$. Let $A$ consist of the mean and the prefix to that rank. For large fixed $J$ take $X$ on ranks $(2^{-J}k_*,2^J k_*]$. The gap between $A$ and $X$ has limiting energy $q_--q_{-J}$, and the tail after $X$ has limiting energy $q_J$. Consequently
$$
 \begin{aligned}
 \lim_n\|X\|_2^2&=q_{-J}-q_J\ge r-q_J,\\
 \limsup_n\mathbb E\operatorname{dist}(A+X,\{-1,1\})^2
 &\le d_0/L+q_--q_{-J}+q_J .
 \end{aligned} \tag{26}
$$
For the second line compare with $f$ and use orthogonality. The block has at most $2^J k_*$ labels, each coefficient $O_J(k_*^{-1/2})$, and positive limiting energy for large $J$. Thus it has at least $c_J k_*$ nonzero terms for some $c_J>0$. The prefix uses $o(k_*)$ labels. Proposition 8.1 applies at this fixed $J$.

For any center and any standard deviation $\sigma>0$, a normal variable lies within $\sigma/8$ of either sign with probability at most $1/(2\sqrt{2\pi})$, by total interval length and the maximum density. Its expected squared distance to the two signs is therefore at least $\sigma^2/100$, valid also at $\sigma=0$. Condition on $(A_*,V)$ in (18). Lower semicontinuity gives a lower bound $\mathbb E V/100$ on the limiting inferior error along the extracted sequence. By (26), sending $J\to\infty$ gives
$$
 (r-q)/100\le d_0/L+q .
$$
This contradicts $(1-\eta)b_1/100>d_0+\eta b_1$. Thus (25) is impossible. Lemma 2.1 gives the high-probability conclusion, and $L\le3/\gamma$ yields $d_0/L\ge10^{-23}\gamma$. Since the original sample has no smaller error than the enlarged one, Theorem 3 follows. $\square$

### 10.4. Why the group matters

On $\mathbb F_3^m$ of order $n$, for $\gamma<1/2$ the expected number of fully sampled opposite pairs is asymptotic to $n^{1-2\gamma}/2$. Disjoint requests have nonpositive covariance as in Section 7.1. With high probability one pair occurs, and a nonconstant sign function of the corresponding three-valued character uses only that pair and the constant. The gap is zero. For $\gamma>1/2$, with high probability there is no complete pair, so conjugate symmetry forces loss at least $1/2$. A sign function of any sampled character attains equality. Thus the cyclic hypothesis in Theorem 3 has consequences even for the order of the gap.

## 11. Questions left by the proofs

The threshold in Theorem 1 is necessary for Walsh matrices. Which arrays allow a smaller spread parameter? A large product operator detects correlation among products. The Walsh construction also uses exact equalities between them. It would be useful to distinguish these effects, for instance in Paley matrices.

Theorem 2 gives no rate at vanishing density. How quickly do the best and worst row signings approach the same score? At fixed positive density the bent signing gives only a lower bound on the maximum.

In Theorem 3 the square wave supplies the upper bound. Is it asymptotically optimal as $\gamma$ decreases after the large-order limit? The proof of the lower bound loses constants in the tail estimate and in the final choice of cut. Even existence of a limiting minimum for each fixed $\gamma$ is a separate question.

## Role of AI

AI assisted the derivations, literature search and exposition under the author's direction. Separate AI reviews examined earlier versions of the proofs. This assembled draft awaits review. The earlier checks do not constitute independent expert peer review.


## References

[AS] N. Alon and J. H. Spencer. The Probabilistic Method, 4th ed., Wiley, 2016. See §2.5, Unbalancing Lights.

[AW] R. Ahlswede and A. Winter. Strong converse for identification via quantum channels. IEEE Transactions on Information Theory 48 (2002), 569–579.

[Ba] T. Banica. The glow of Fourier matrices: universality and fluctuations. [arXiv:1403.2108v3](https://arxiv.org/abs/1403.2108v3), 2014.

[BBR] A. Bazarova, I. Berkes and M. Raseta. On trigonometric sums with random frequencies. Studia Scientiarum Mathematicarum Hungarica 55 (2018), 141–152. [Journal article](https://doi.org/10.1556/012.2018.55.1.1389).

[BCG1] S. G. Bobkov, G. P. Chistyakov and F. Götze. Berry–Esseen bounds for typical weighted sums. [arXiv:1709.06848v1](https://arxiv.org/abs/1709.06848v1), 2017.

[BCG2] S. G. Bobkov, G. P. Chistyakov and F. Götze. Normal approximation for weighted sums under a second order correlation condition. [arXiv:1906.09063v1](https://arxiv.org/abs/1906.09063v1), 2019.

[BG] S. G. Bobkov and F. Götze. On the central limit theorem along subsequences of noncorrelated observations. Theory of Probability and Its Applications 48 (2004), 604–621. [Journal article](https://doi.org/10.1137/S0040585X97980737).

[Bh] R. Bhatia. Matrix Analysis. Graduate Texts in Mathematics 169, Springer, 1997.

[BIK1] W. Burstein, A. Iosevich and B. Krause. Bourgain's $\Lambda(p)$ selection theorem: a greedy proof with polynomial failure bounds. [arXiv:2609.12566](https://arxiv.org/abs/2609.12566), 2026.

[BIK2] W. Burstein, A. Iosevich and B. Krause. Fourier ratio and restricted isometry via entropic descent. [arXiv:2609.22568v3](https://arxiv.org/abs/2609.22568v3), 2026.

[BIK3] W. Burstein, A. Iosevich and B. Krause. A hierarchical online-compression approach to proportional subsets of bounded orthonormal systems. [arXiv:2610.39025v1](https://arxiv.org/abs/2610.39025v1), 2026.

[Bo] S. G. Bobkov. Concentration of normalized sums and a central limit theorem for noncorrelated random variables. Annals of Probability 32 (2004), 2884–2907. [Journal article](https://doi.org/10.1214/009117904000000720).

[Bou] J. Bourgain. Bounded orthogonal systems and the $\Lambda(p)$-set problem. Acta Mathematica 162 (1989), 227–245. [Journal article](https://doi.org/10.1007/BF02392838).

[Br] F. Barthe. On a reverse form of the Brascamp–Lieb inequality. Inventiones Mathematicae 134 (1998), 335–361. [Preprint](https://arxiv.org/abs/math/9705210).

[BS] T. A. Brown and J. H. Spencer. Minimization of $\pm1$ matrices under line shifts. Colloquium Mathematicum 23 (1971), 165–171. [Journal article](https://doi.org/10.4064/cm-23-1-165-171).

[Fo] J. Forster. A linear lower bound on the unbounded error probabilistic communication complexity. Journal of Computer and System Sciences 65 (2002), 612–625. [Journal article](https://www.sciencedirect.com/science/article/pii/S0022000002000193).

[FS] P. C. Fishburn and N. J. A. Sloane. The solution to Berlekamp's switching game. Discrete Mathematics 74 (1989), 263–290. [Journal article](https://doi.org/10.1016/0012-365X(89)90141-6).

[Ga] V. F. Gaposhkin. Lacunary series and independent functions. Russian Mathematical Surveys 21, no. 6 (1966), 1–82. [Journal article](https://doi.org/10.1070/RM1966v021n06ABEH001196).

[GMPT] O. Guédon, S. Mendelson, A. Pajor and N. Tomczak-Jaegermann. Majorizing measures and proportional subsets of bounded orthonormal systems. Revista Matemática Iberoamericana 24 (2008), 1075–1095. [Journal text](https://ems.press/content/serial-article-files/38266?nt=1).

[GN] D. Gross and V. Nesme. Note on sampling without replacing from a finite collection of matrices. [arXiv:1001.2738v2](https://arxiv.org/abs/1001.2738v2), 2010.

[Go] G. H. Gonnet. Expected length of the longest probe sequence in hash code searching. Journal of the ACM 28 (1981), 289–304. [Journal article](https://doi.org/10.1145/322248.322254).

[Ho] W. Hoeffding. Probability inequalities for sums of bounded random variables. Journal of the American Statistical Association 58 (1963), 13–30.

[K1] J. Kline. Partial Hadamard matrices with deficit near $n^{2/3}$. [Zenodo](https://doi.org/10.5281/zenodo.25221567), 2026.

[K2] J. Kline. Which deficits occur for maximal partial Hadamard matrices? [Zenodo](https://doi.org/10.5281/zenodo.25263931), 2026.

[K3] J. Kline. Prescribing the size of maximal partial Hadamard matrices. [Zenodo](https://doi.org/10.5281/zenodo.25257488), 2026.

[Li] J. W. Lindeberg. Eine neue Herleitung des Exponentialgesetzes in der Wahrscheinlichkeitsrechnung. Mathematische Zeitschrift 15 (1922), 211–225.

[Mc] C. McDiarmid. On the method of bounded differences. Surveys in Combinatorics, 1989, 148–188.

[Mo] G. W. Morgenthaler. A central limit theorem for uniformly bounded orthonormal systems. Transactions of the American Mathematical Society 79 (1955), 281–311.

[Or] W. P. Orrick. Switching operations for Hadamard matrices. SIAM Journal on Discrete Mathematics 22 (2008), 31–50. [Journal article](https://doi.org/10.1137/050641727).

[Ro] O. S. Rothaus. On “bent” functions. Journal of Combinatorial Theory, Series A 20 (1976), 300–305. [Journal article](https://doi.org/10.1016/0097-3165(76)90024-8).

[RS] M. Raab and A. Steger. “Balls into bins” — a simple and tight analysis. RANDOM 1998, Lecture Notes in Computer Science 1518, 159–170.

[St] C. Stein. A bound for the error in the normal approximation to the distribution of a sum of dependent random variables. Proceedings of the Sixth Berkeley Symposium on Mathematical Statistics and Probability, vol. 2 (1972), 583–602.

[Ta] M. Talagrand. Selecting a proportion of characters. Israel Journal of Mathematics 108 (1998), 173–191.

[Ti] A. N. Tikhomirov. On the rate of convergence in the central limit theorem for weakly dependent random variables. Theory of Probability and Its Applications 25 (1981), 790–809. [Journal record](https://www.mathnet.ru/eng/tvp1233).

[Tr] J. A. Tropp. User-friendly tail bounds for sums of random matrices. Foundations of Computational Mathematics 12 (2012), 389–434. [Journal article](https://doi.org/10.1007/s10208-011-9099-z).

