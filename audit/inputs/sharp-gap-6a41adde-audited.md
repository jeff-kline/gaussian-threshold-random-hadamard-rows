# How much of a binary signal can random frequencies capture?

Private candidate proof, 15 December 2026. INTERNAL-NONINDEPENDENT. Pending independent proof and priority checks. This new argument does not use the proposed stability theorem, a random selection theorem, or the bounds on the constants in compression. It uses the elementary sampling ideas of Section 2 of [the stability note](stability.md), supplied here as well.

Fix $0<\gamma<1$. In $\mathbb Z/n$ choose a uniform set $S$ of $\lfloor n^{1-\gamma}\rfloor$ nonzero frequencies. All integrals use uniform probability and $e_j(x)=\exp(2\pi ijx/n)$. The candidate is that with probability tending to one
$$
 c\gamma\ \le\
 \inf_{f:\mathbb Z/n\to\{-1,1\},\,\operatorname{Var} f>0}
 \frac{\sum_{j\notin S\cup\{0\}}|\widehat f(j)|^2}{\operatorname{Var} f}
 \ \le\ C\gamma                                                     \tag{1}
$$
with absolute positive constants, for all cyclic orders. The deliberately loose choices $c=10^{-23}$ and $C=32$ suffice in the argument below. The limit is for each fixed $\gamma$. No uniform convergence as $\gamma$ varies is asserted.

**Strategy.** Frequencies in a bounded list behave like directions on a torus. A long list with coefficients on one scale instead produces a mixture of normal distributions. We need the second fact even with the value of a much shorter sum given. Grouping coefficient scales and averaging the boundaries lets us keep the same order of magnitude in estimates for large values of arbitrary sums. Finally cut off a small amount of energy at the bottom of the coefficient list. Either a large group sits at the cut, or the bottom portion cannot predict a rounding of the top. Both possibilities yield the gap.

## 1. The upper bound

For $\gamma\le1/8$ set $b=\lfloor1/(4\gamma)\rfloor$. For each frequency $a$ of order $>4b$, request all $2b$ frequencies $\pm(2j-1)a$, $1\le j\le b$. There are $n-O_b(1)$ choices, since $ka=0$ has at most $k$ solutions. A requested list intersects $O_b(1)$ other lists by the same equation count. Greedily retain $\gg_b n$ disjoint lists. The expected number fully sampled is $\gg_b n^{1-2b\gamma}$, and their indicators have nonpositive pairwise covariance by sampling without replacement. Hence some list is present with high probability.

At the selected order $q$ take the square wave that is $+1$ on $0,\ldots,\lfloor q/2\rfloor-1$ and $-1$ elsewhere, pulled back by the character $a$. At harmonic $l$ with $1\le |l|\le q/2$ its coefficient has modulus
$$
 \frac{2|\sin(\pi l\lfloor q/2\rfloor/q)|}{q|\sin(\pi l/q)|}.
$$
This is at most $1/|l|$, and for even $l$ it is at most $\pi/(2q)$. Thus the omitted energy is at most $2/(2b-1)+\pi^2/(4q)$ and variance is at least $1-1/q^2$. The ratio is at most $4/b\le32\gamma$. For larger $\gamma$ use the trivial upper bound one. This accounts for both frequency signs.

## 2. What a typical sample permits

Enlarge to $S\cup(-S)$ for the lower bound. Use one label $i$ per pair, represented by $1\le i<n/2$. The order-two exception has probability $o(1)$ and is discarded. Write $R$ for these labels. Any $v$ distinct labels belong to $R$ with probability at most $(3n^{-\gamma})^v$. Our real sums use one function per label,
$$
 h_i=\sqrt2\cos(2\pi ix/n+\phi_i),\qquad X=\sum_{i\in T} a_i h_i ,
$$
with arbitrary phases and real coefficients. They are orthonormal. Put $L=\lceil 2/\gamma\rceil$.

We list typical properties. Each assertion with fixed auxiliary constants holds with probability tending to one. In sequential proofs take a diagonal sequence satisfying eventually each of countably many fixed requirements. Concretely, if the conclusion fails with probability bounded below along a subsequence, intersect the failure with successively longer finite lists of requirements and choose deterministic counterexamples. All thresholds may be rounded to rationals. Rules involving continuously varying parameters below use explicit finite grids.

**(a) Finite linear patterns.** On any fixed bounded number of distinct labels, any fixed system of integer homogeneous equations of rational rank $v-r$ in $v$ labels has $O(n^r)$ solutions modulo $n$. Fix free variables and use the determinant of a nonsingular minor to bound the number of possibilities for the rest. Thus no such pattern with $r<\gamma v$ occurs eventually. This applies to every sublist as well.

**(b) Clusters.** Fix any bounded number $h$ of residues $D$, allowed to depend on the sample. Link labels if some $\pm i\pm j$ lies in $D$. Except for $O_{h,\gamma}(1)$ vertices, all components have size at most $L$. Indeed a connected list of $m$ distinct vertices has $O_{h,m}(n^{h+1})$ descriptions from the shifts, a root and a signed tree, so all components have bounded size by taking $m>(h+1)/\gamma$. A family of $r$ disjoint connected lists of size $L+1$ has $O_{h,r,L}(n^{h+r})$ descriptions. Take $r$ large enough that $h+r<\gamma r(L+1)$. These counts and the inclusion bound suffice. This holds for every induced subgraph.

**(c) Products.** Uniformly for $T\subset R$ with $s=|T|\to\infty$, every choice of phases and all multipliers $v$ with $|v|\le1$,
$$
 \sum_{i,j\in T,\ i\ne j}\|P_T(v h_i h_j)\|_2^2=o(s^2),             \tag{2}
$$
where $P_T$ projects on the $h_i$. To see this, count signed relations $\pm i\pm j\pm k\pm l=0$ on four distinct vertices in $T$. Their number is $o(s^3)$. Otherwise at least $c s$ vertices each have $\ge c s^2$ incident triples for some fixed $c>0$, since two other vertices with the first leave only boundedly many choices. Select a seed with small constant probability $q$ independently on each vertex. For each such vertex the count of its triples in the seed has expectation at least $q^3 c s^2$ and variance $O(s^3)$ by counting pairs of triples that overlap. Thus some seed of size at most $2qs$ predicts at least $cs/2$ vertices outside it at threshold $q^3 c s^2/2$, decreasing $q$ if needed. The list meeting the threshold has size $O_{q,c}(s)$ over the population. The union bound costs at most
$$
 (s+1)n^{2qs}2^{O_{q,c}(s)}(3n^{-\gamma})^{cs/2},
$$
summable for sufficiently small $q$ and sufficiently large $s$. The repeated-index contributions to the squared Hilbert–Schmidt norm of $M=\sum_{i\ne j}(h_i h_j)\otimes(h_i h_j)^*$ are $O(s^2)$ by orthogonality or fixing two labels. Expansion into exponentials now gives $\|M\|_{\rm HS}^2=o(s^3)$. Pair $M$ with the rank-$s$ contraction $M_{\bar v} P_T M_v$ where $M_v$ denotes multiplication. This gives (2).

**(d) Lists and weights.** For a fixed rule with at most $n^{b s}$ descriptions, a list of at most $D s$ labels per description contains at most $2bs/\gamma$ sampled labels for all sufficiently large $s$, with high probability. Here $b,D>0$ are fixed. Use the inclusion bound, $2^{Ds}$ subsets and a union bound.

For any prescribed families of at most $n^{b s}$ nonnegative weight vectors at each size $s$, order their entries decreasingly. With high probability the sampled weight beyond the first $m$ entries is at most
$$
                  C_{b,\gamma}(s/m)\sum_i w_i                         \tag{3}
$$
simultaneously for $1\le s,m\le n$ with $m/s\le n^{\gamma/2}$. To prove this and a bound for all larger ratios, normalize the total to one, set the first $m$ entries to zero and put $t=\gamma\log(n)/2$. Expanding the exponential as a product and using convexity on $[0,1]$ gives
$$
 \mathbb E \exp(t m\sum_{i\in R} w_i)\le \exp(3 n^{-\gamma/2}m).
$$
The uniform version for all $1\le s,m\le n$ is
$$
       \sum_{i\in R,\ {\rm rank}>m}w_i
          \le C_{b,\gamma}(s/m+n^{-\gamma/2})\sum_i w_i.               \tag{4}
$$
It follows by exponential Markov with a sufficiently large constant. Formula (3) is used only for $m/s$ bounded, or $m/s\le n^{\gamma/2}$, where it follows from (4).

When estimating real projections take $w_i$ to be the sum of squared complex coefficients on the pair $\pm i$. A real sum of at most $s$ terms of bounded norm can be specified to $O(n^{-6})$ uniform accuracy with $n^{O(s)}$ choices by a mesh $n^{-10}$ on its real sine and cosine coefficients. This also works for bounded Lipschitz functions of a fixed number of those sums. In particular all such lists below are predetermined, with rounded data. Fixed real scalar parameters may also be gridded.


## 3. A normal mixture at one coefficient scale

Suppose $s\to\infty$, $|T|=s$, $|a_i|\le K/\sqrt s$ for a fixed $K$. Let $A$ be any bounded-$L^2$ real sum using $o(s)$ other labels, with an optional bounded constant. Along a subsequence we claim
$$
                   (A,X)\ \Longrightarrow\ (A_*,\sqrt V Z),            \tag{5}
$$
where $Z$ is standard real normal independent of $(A_*,V)$,
$$
                0\le V\le 2L\lim\|X\|_2^2,\qquad
                \mathbb E V=\lim\|X\|_2^2 .
$$
Take the limit of norms along a subsequence. In particular there is no loss of second moment. $V$ need not be independent of $A_*$. All distributions here are over the uniform point of the cyclic group. A sum with at most $s$ terms and this coefficient bound also works, by replacing $s$ by the actual count or using vanishing norm if the count is bounded.

### Choosing clusters

For a fixed finite set of shifts form the components of Section 2(b) on $T$, splitting components larger than $L$ into singletons. Put $X_C=\sum_{i\in C} a_i h_i$ and $V_D=\sum_C X_C^2$. We have $\mathbb E V_D=\|X\|_2^2$ and $0\le V_D\le2L\|X\|_2^2$. Moreover $V_D$ can be approximated in $L^2$ to $o(1)$ by a bounded sum of $O_{D,L}(1)$ characters, where the subscript uses only the number of shifts. Indeed each connected pair satisfies $j=\pm i+d$ with $d$ a signed sum of at most $L$ shifts. In $h_i h_j$ one frequency pair is then among a bounded list, and the other has form $\pm 2i+d'$, with bounded multiplicity because doubling has kernel of size at most two. This includes the diagonal. The remaining squared norm is $O_{D,L,K}(1/s)$, and the sum of absolute coefficients is bounded by $2L\|X\|_2^2$.

Build nested shift lists $D_m$ starting empty. At step $m+1$ include all frequencies with coefficient magnitude at least $1/m$ in
$$
               v_m=\exp(i t X+i u A+i z V_{D_m})
$$
for the first $m$ rational triples $(t,u,z)$ of an enumeration. This uses boundedly many shifts for fixed $m$ by Parseval. For any fixed later stage $l>m$, pairs together at $m$ stay together at $l$ except on $O_{l,\gamma}(1)$ exceptional vertices. Pass to a diagonal subsequence with joint distributional limits of $X,A,V_{D_m}$ and numerical limits of
$$
                  B_m=\sum_C\sum_{i,j\in C}|a_i a_j|.
$$
These latter limits increase to a number at most $L\lim\|X\|_2^2$. Since $|h_i h_j|\le2$, the limsup of $\|V_{D_l}-V_{D_m}\|_\infty$ is at most twice the difference of the limiting $B$'s. Thus the limiting variances converge uniformly up to null sets to $V$. For each fixed rational triple all different-cluster pairs at stage $m$, except those meeting the exceptional vertices, satisfy
$$
                        |\langle v_m h_i,h_j\rangle|\le\tau_m,
                  \qquad \lim_{m\to\infty}\tau_m=0                    \tag{6}
$$
in the limsup over $n$. Indeed the previous stage put the four relevant large frequencies in $D_m$, and changing $V_{D_{m-1}}$ to $V_{D_m}$ costs $o_m(1)$. For estimates involving (6) omit the exceptional vertices entirely from the noise sums and target labels. Their supported terms have $O_m(s^{-1/2})$ sup norm, so this entails vanishing error in projected norm for fixed $m$.

### Predicting a characteristic function

Fix a rational triple and stage $m$. Write $v=v_m$, $U=\exp(i u A+i z V_{D_m})$. Independently keep clusters with indicators $I_C$ of mean $p$, a small fixed rational number. Define
$$
       Y= U\prod_C[1+I_C(e^{itX_C}-1)/p]
        =v\prod_C[1+\xi_C r_C],\quad
       \xi_C=I_C/p-1,\quad r_C=1-e^{-itX_C}.
$$
The norm $\|Y\|_\infty$ is bounded by a constant depending on $p,t,K,L$ since each retained factor has squared modulus $1+2(p^{-2}-p^{-1})(1-\cos(tX_C))$ and $\sum X_C^2$ is bounded. The same applies to partial products.

Except with probability $o(1)$ over the auxiliary choices, at most $2ps$ labels are retained by the variance bound $O(Ls)$. On this event $Y$ has an $o(1)$ approximation in $L^2$ with at most $n^{b p s}$ descriptions for an absolute $b$ independent of $p,m$. Encode the retained labels, their phases and coefficients, and the partition into clusters, then $A$ and the bounded character sum approximating $V_{D_m}$. Use the grids of Section 2 and at most one extra label per retained label to identify its cluster. The extra fixed or $o(s)$ labels cost $o(s)$ in the exponent. Keep only descriptions with the above fixed norm bound enlarged by one. Gridding the product costs $o(1)$ by the partial-product bounds, and gridding the phase of $U$ costs $o(1)$ in $L^2$. In particular the rule uses no unretained labels apart from the explicitly encoded auxiliary sums.

By the list property applied to the top $D s$ pair energies of each approximant, there is a random exceptional list $J\subseteq T$ of size at most $2bp s/\gamma$ such that outside $J$ the projected coefficient norm of $Y$ on $T$ is at most $C_{p,t,K,L}/\sqrt D+o(1)$. Take all of $T$ in the top ranking if the population is smaller than $Ds$, meaning the list rule in that case returns the entire population. Here $D$ can be any arbitrarily large fixed integer.

The projection of the product expansion gives
$$
          P_T Y=P_T\left(v+it v\sum_C\xi_C X_C\right)+o_{L^2}(1)        \tag{7}
$$
in mean square over the auxiliary choices for fixed parameters. Distinct subsets of clusters have orthogonal centered random coefficients. The error replacing $r_C$ by $itX_C$ in degree one is bounded in mean square by $O_p(\sum_C\|X_C\|_\infty^4)=o(1)$. In every fixed degree $\ge2$, fix all but two clusters. Divide their factors by the corresponding sup bounds and absorb them into the multiplier in (2). For the remaining two, replacement by $itX_C,itX_{C'}$ costs $O_{t,K,L}(s^{-3/2})$ in norm per pair before summing squares. By Cauchy–Schwarz over at most $L^2$ terms per pair the sum of squared projected main terms is at most a constant times $s^{-2}$ times the sum in (2). Sum the other squared sup bounds using $\sum_C\|X_C\|_\infty^2\le2L K^2$. Finally the mean-square tail of degrees above $r$ is bounded by $\sum_{l>r} (2t^2LK^2/p)^l/l!$ by the same product bound. This proves (7).


### Recovering the normal identity

For a label $j$ whose cluster $C(j)$ is omitted, its projected coefficient on the right of (7), before the error, is
$$
 b_j+Z_j,\quad b_j=\langle v(1-itX_{C(j)}),h_j\rangle,\qquad
 Z_j=it\sum_{C\ne C(j)}\xi_C\langle v X_C,h_j\rangle .
$$
The mean of $Z_j$ conditional on omission is zero. The vector $b$ has bounded norm by Bessel and $\sum_C |C|\|X_C\|_2^2\le L K^2$. For nonexceptional indices in (6) the coefficients multiplying the $\xi_C$ have maximum $O(\tau_m/\sqrt s)$ and squared sum $O(1/s)$ by Cauchy–Schwarz within each cluster and Bessel applied to $\bar v h_j$. Hence
$$
              \mathbb E |Z_j|^4\le C s^{-2}(p^{-2}+\tau_m^2 p^{-3})
$$
by expanding and pairing indices, with $C$ independent of $m,p$. Exceptional source clusters can be removed in mean square by Bessel and independence as noted above. Exceptional targets cost $o(1)$ when paired against $a$.

Multiply the omitted coefficients by $a_j$ and sum. Outside $J$ the expected absolute contribution of $Y$ is at most $O_{p,t,K,L}(D^{-1/2})+o(1)$. The event of retaining too many labels contributes $o(1)$ by the uniform norm bound. On $J$ use (7). The $b$ part costs $O(\sqrt{p/\gamma})$. The noise contribution is at most
$$
  \frac K{\sqrt s}(2bp s/\gamma)^{3/4}
               \left(\sum_j\mathbb E|Z_j|^4\right)^{1/4}
       \le C_{\gamma,K,L,t}(p^{1/4}+\sqrt{\tau_m}).
$$
This estimate allows $J$ to depend on every coin. Without the restriction to $J$, the expectation of the sum over omitted indices is $(1-p)\sum a_j b_j+o(1)$. Sending $n$ to infinity, then $D,m$ to infinity and finally $p$ to zero gives, in the limiting joint law,
$$
 \mathbb E[(X_*-it V)e^{itX_*+iu A_*+iz V}]=0.                        \tag{8}
$$
The $X$ term passes by bounded second moments. The identity extends by continuity to real triples. Uniqueness of Fourier transforms in $(A_*,V)$ gives the conditional characteristic function equation $\varphi'(t)=-t V\varphi(t)$ with $\varphi(0)=1$ (first on rational $t$, then by finite conditional first moment). This proves (5). Since $\mathbb E V$ is the limiting squared norm, $X^2$ is uniformly integrable on this subsequence. The fourth moment of the **limit** is at most $6L(\lim\|X\|_2^2)^2$. We never assume a fourth moment bound for the untruncated finite sums.

## 4. Bounded lists and the torus estimate

For a fixed finite list, pass to a subsequence so each integer relation either eventually holds or eventually fails. The limiting phases are Haar distributed on the closed subgroup of a torus cut out by the relations, as is seen by integrating characters. Its identity component is a torus, and the restricted characters have integer frequency vectors $u_i$ there. Equivalently take a basis of the integer nullspace of the relations as columns and read off the rows. These facts also follow by integer diagonalization of the relation matrix. On every sublist $J$ the rank of its vectors is at least $\gamma |J|$ by Section 2(a), since rational dependencies clear denominators to give actual integer relations after a fixed multiple. No vector vanishes. The full Haar law preserves orthogonality, even when the connected component alone does not.

There is a positive definite change of metric such that the resulting unit directions $v_i$ satisfy $\sum_i v_i v_i^\top\le L I$. Here is a proof. Minimize
$$
  \log\det(I+\sum_i e^{t_i}u_i u_i^\top)-L^{-1}\sum_i t_i .
$$
By determinant expansion it is at least the maximum weight of an independent subset minus $L^{-1}\sum t_i$ (nonzero Gram determinants are integers). Greedily taking independent vectors in decreasing positive weight gives at least $\gamma\sum t_i^+$ by integrating the rank of the positive level sets. Thus the minimum exists by coercivity. With $M=I+\sum e^{t_i}u_i u_i^\top$ there, differentiation yields $e^{t_i}\|M^{-1/2}u_i\|^2=1/L$. Normalize these transformed vectors to obtain the assertion.

Run the heat semigroup on each component in this metric, so that $P_t$ damps the $i$th wave by $e^{-\lambda_i t}$ with $\lambda_i=4\pi^2\|M^{-1/2}u_i\|^2$. For a real sum $Y$ as in Section 2, with any phases, the unit-direction bound gives
$$
   \|\nabla P_tY\|_\infty^2\le 2L\sum_i a_i^2\lambda_i e^{-2\lambda_i t}.
$$
Integration by parts on the torus, then averaging components, gives
$$
 \mathbb E Y^4=12\int_0^\infty\mathbb E[(P_tY)^2|\nabla P_tY|^2]\,dt
                 \le 12 L\|Y\|_2^4.                                   \tag{9}
$$
The limit at infinity is zero since every wave moves on the identity component. This applies also to the difference of two translates, which just changes phases and coefficients.

## 5. A uniform bound on energy at large values

For all sequences of real sums $Y$ on $R$ of norm one and each fixed $0<t\le1$, we claim
$$
 \limsup_n\mathbb E[Y^2\,1_{\{|Y|>4/t\}}]\le C\sqrt L\,t                \tag{10}
$$
for an absolute $C$. This is the step where a logarithmic loss would hurt.

Set $F(x)=x^2/2+(\cos(tx)-1)/t^2$, $g=F'$. Thus $0\le F''(x)=1-\cos(tx)\le\min(2,t^2x^2/2)$, and $F\ge x^2/4$ for $|x|>4/t$. Sort coefficients by decreasing magnitude into blocks $X_j$ of ranks $2^j,\ldots,2^{j+1}-1$. Put $w_j=2^{j/2}\max|a_i|$ on that block. Then $\sum w_j^2\le3$ by comparison to preceding blocks. Let $P_j$ now denote the sum before block $j$, and $\Delta_i=g(P_i+X_i)-g(P_i)$.

For $i<j$ the list estimate (4) applied to $\Delta_i$ gives
$$
 |\langle X_j,\Delta_i\rangle|
 \le C_\gamma w_j w_i(2^{-(j-i)/4}+n^{-\gamma/4})+O(n^{-5}).          \tag{11}
$$
Indeed $\|\Delta_i\|_2\le2w_i$ and descriptions have $n^{O(2^i)}$ choices. On the first $m=\lceil2^{(i+j)/2}\rceil$ pairs use $\sqrt m\max_{X_j}|a_i|$ for the coefficient norm. On the rest apply (4) and Cauchy–Schwarz. Mesh errors are absorbed in the displayed error.

Group adjacent blocks in runs of $W$ blocks, starting with an initial possibly shorter run, averaging over the $W$ offsets. For a run with sum $B$ and preceding sum $P$, Taylor expansion gives a linear term $\mathbb E[B g(P)]$. Across all runs this includes exactly the pairs of (11) in different runs. Their separation probability is at most $(j-i)/W$. By $\sum_i w_i w_{i+r}\le3$, the average total absolute cross cost is at most $C_\gamma/W+o(1)$.

The quadratic remainder is at most
$$
           \int_0^1\mathbb E[B^2 F''(P+u B)]\,du.
$$
For a run let $a^2$ be the sum of its $w_j^2$. For fixed $W$, $B/a$ has norm at most one and maximum coefficient at most $2^{W/2}/\sqrt{\#\text{ terms}}$ (omit zero runs). Along any sequence of runs extract a subsequence. For growing counts Section 3 gives a limit of $B/a$ of fourth moment $\le6L$ with uniformly integrable squares. For bounded counts Section 4 gives fourth moment $\le12L$ in the limit and uniform boundedness. In either case truncate $B/a$ at a large constant, use Cauchy–Schwarz and $\mathbb E[F''(P+uB)^2]\le t^2\|P+uB\|_2^2\le t^2$, then remove the truncation by uniform integrability. The remainder is at most $(\sqrt{12L}\,t+o(1))a^2$ uniformly over runs, since a violating sequence would contradict this subsequence argument. The bound holds uniformly in $u$.

Sum the Taylor expansions from zero and average offsets. We obtain $\limsup\mathbb E F(Y)\le3\sqrt{12L}\,t+C_\gamma/W$. Let $W$ tend to infinity **after** $n$. This proves (10). Only the vanishing error depends on the width and on uncontrolled sampling constants.


## 6. Cutting the coefficient list

Let $f$ be a nonconstant sign, $m=\mathbb E f$, $v=\operatorname{Var} f$, and $m+Y$ its real orthogonal projection on the enlarged sample and constant. Write $e=f-m-Y$ and $\delta=\|e\|_2^2$. Suppose along a counterexample sequence
$$
                           \delta\le d v/L                            \tag{12}
$$
for a sufficiently small absolute $d>0$. We pass freely to subsequences. All small constants below are absolute.

**Small variance.** We may assume $v\ge v_0/L$ for some fixed small $v_0>0$. Otherwise the minority set has mass at least $v/4$ and there $|f-m|\ge1$. Off a set of mass at most $4\delta$, $|Y|\ge1/2$ on that minority set. For $d$ small this forces at least $1/32$ of the energy of $Y/\|Y\|_2$ at magnitude at least $\sqrt{L/v_0}/2$. Apply (10) with $t=10\sqrt{v_0/L}$ and choose $v_0$ small enough for a contradiction.

**A bounded head cannot suffice.** Fix $a>0$ much smaller than $v_0$ and then $b>0$ much smaller than $a$. Put $r=b/L$. If some bounded number of leading coefficients leaves squared tail at most $r$, write $H$ for that head. Its variance is at least $v_0/(2L)$, and $\|f-m-H\|_2^2\le (d+b)/L$. Take its torus limit as in Section 4. There
$$
                  \mathbb E\,\operatorname{dist}(m+H,\{\pm1\})^2
                              \le(d+b)/L
$$
using the limiting mean and coefficients. There is a translation on the identity component with $\|H(\cdot+y)-H\|_2^2=a/L$, by continuity from zero and averaging over that component (average squared displacement $2\|H\|_2^2$). Write $D$ for this difference. Its distance to $\{0,\pm2\}$ has squared mean at most $4(d+b)/L$. On $|D|\le1$ the distance is $|D|$. On $|D|>1$ bound the energy by the fourth moment. Equation (9) gives
$$
                     a\le4(d+b)+12a^2 ,
$$
impossible for the indicated choices. This step needs only the torus limit, not small nonzero translations of the original finite group.

**The cut escapes to infinity.** Take $k$ minimal such that the energy strictly after rank $k$ is at most $r$. Now $k\to\infty$ and that energy tends to $r$, since a single coefficient there has square at most $1/k$. Order by decreasing magnitude and use zero padding. After extracting limits at ranks $\lfloor 2^j k\rfloor$ for each fixed integer $j$, put
$$
            q=\lim_{j\to\infty}\lim_n\sum_{\ell>2^j k}a_\ell^2
                       \in[0,r].
$$

**If $q$ is appreciable.** Fix an absolute small $\eta>0$ and suppose $q\ge\eta r$. By slow diagonalization choose $J_n\to\infty$ such that both cuts $2^{J_n}k$ and $2^{2J_n}k$ leave energy tending to $q$. Split $m+Y=P+M+B$ into the prefix, middle, and final tail at these cuts. Then $\|M\|_2\to0$ and $\|B\|_2^2\to q$. Put $g(x)=\max(-1,\min(1,2x))$.

We have $\langle B,g(P)\rangle\to0$. Indeed $P$ uses at most $s=2^{J_n}k$ labels. Among the first $Ds$ pair energies of $g(P)$ the $B$ coefficients have squared sum $\le Ds/(2^{2J_n}k)$, and beyond them (4) costs $O_\gamma(1/D)+o(1)$ in squared projected norm. Use the gridded description and let $D\to\infty$.

On the other hand $\langle B,f\rangle=\|B\|_2^2$. Since $g(P)=f$ whenever $|B|\le1/4$ and $|e+M|\le1/4$,
$$
 \|g(P)-f\|_2^2\le64\,\mathbb E[B^2 1_{\{|B|>1/4\}}]+64\|e+M\|_2^2.
$$
By (10) with $t=20\sqrt q$ the limsup of the first expectation is at most $20 C\sqrt{Lq}\,q$. Hence by Cauchy–Schwarz
$$
                    q\le1280 C\sqrt b\,q+64 d/L .
$$
Choose $b$ so small that the first term is at most $q/2$, and $d<\eta b/128$. This is impossible.

**If $q$ is small.** Suppose $q<\eta r$. For fixed large $J$ write $X$ for the terms of ranks $(2^{-J} k,2^J k]$ and $A$ for the constant plus the terms through rank $\lfloor 2^{-J_n} k\rfloor$ where $J_n\to\infty$ sufficiently slowly. By the same diagonalization the limiting squared mass omitted between $A$ and $X$ tends to zero as $J\to\infty$, since the limiting tail energies at $2^{-J} k$ are monotone bounded. The later omitted mass tends to $q$ in the same order of limits. In particular as $J\to\infty$
$$
 \liminf_n\|X\|_2^2\ge r-q-o_J(1),\qquad
 \limsup_n\mathbb E\,\operatorname{dist}(A+X,\{\pm1\})^2
                  \le d/L+q+o_J(1)
$$
by orthogonality. For each sufficiently large fixed $J$ the block has $\Omega_J(k)$ terms and each coefficient is $O_J(k^{-1/2})$, while $A$ uses $o(k)$ labels. Apply (5). For any real center and standard deviation $\sigma>0$, a normal variable is within $\sigma/8$ of either letter with probability at most $1/(2\sqrt{2\pi})$ by the density bound. Therefore its expected squared distance from the letters is at least $\sigma^2/100$, also valid for $\sigma=0$. Conditioning on $(A_*,V)$ and using lower semicontinuity gives
$$
                       (r-q)/100\le d/L+q
$$
after sending $J$ to infinity. Take $\eta=1/1000$ and then $d$ sufficiently small as above. This is the last contradiction. Since $L\le3/\gamma$, (12) is excluded with high probability, proving the proposed lower bound in (1).

**Constant check.** The constant in (10) can be taken to be $4\sqrt{12}<14$. Take $v_0=10^{-10}$, $a=10^{-12}$, $b=10^{-16}$, $\eta=10^{-3}$ and $d=10^{-22}$. Then $140\sqrt{v_0}<1/32$, $4(d+b)+12a^2<a$, $1280\cdot14\sqrt b<1/2$, $64d<\eta b/2$ and $(1-\eta)b/100>d+\eta b$. This only makes the gap constant explicit, not a sample size for the asymptotic probability.

## 7. Scope and points to check independently

The upper bound is elementary. The pivotal new assertion for the lower bound is (5), especially the adaptive choice of cluster shifts, the list description of the characteristic-function predictor, and the fourth-moment control on the random exceptional list. Equation (10) uses uniform integrability only for individual runs of a fixed number of dyadic scales, never for the full sum in advance. The $C_\gamma/W$ term is allowed to be arbitrarily bad in $\gamma$, because the offset width is sent to infinity at fixed $\gamma$. The final constants in (1) are absolute. Optimizing them, allowing $\gamma$ to decay with $n$, and computing any exact limiting extremum remain separate questions.

