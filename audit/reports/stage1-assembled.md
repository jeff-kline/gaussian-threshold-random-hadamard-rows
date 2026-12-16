STAGE: INITIAL
VERDICT: NOT-BROKEN

EVIDENCE:
I found no counterexample, contradiction or quantifier failure that I could check. Below are the checks I made and the notes that remain. None of the notes is a refutation.

A (uniform normality)
- D and maximum load. D tracks the classical maximum load of k^2/2 balls in N bins, up to constants, in every regime:
  - k^2 = N^alpha with alpha < 1: both D and the maximum load are about 1/(1-alpha), and both are bounded.
  - k^2/N ~ 1: both are about log N/log log N.
  - k^2/N >> log N: both are of order k^2/N.
  For a fixed x, the number of pairs {i, i xor x} inside S is about Bin(N/2, (k/N)^2), with mean k^2/(2N), which is the per-bin law of the balls model. The factor 2 inside the logarithm does not matter.
  Numerics, Walsh N = 4096, 20 trials per k. The maximum XOR-pair load was 1.35, 2.4, 4.1, 8.35, 19.1, 50.9 against D = 2.76, 3.58, 5.56, 10.9, 26.0, 76.0 for k = 16, 32, 64, 128, 256, 512. The load stays between about 0.5D and 0.75D.
- Converse witness. Take the L pairs with common XOR x as the s = 2L rows. Then X = (1+h_x)Y/sqrt(2L), which has an atom of mass 1/2 at 0. Measured E|X| was about 0.54-0.64 (about 0.56 for k >= 64), against sqrt(2/pi) = 0.798. The predicted value is sqrt(2/pi)/sqrt(2) = 0.564.
  - When D is bounded, s <= CD is bounded. X then takes at most s+1 values, so W_2 >= c(s) > 0 and c can depend on C alone.
  - When D -> infinity, c = c(C) needs the maximum load to be at least c'D with high probability, uniformly across regimes. This is plausible from the balls-in-bins heuristics above. I did not prove it.
  - s = 1 is fine: the law is ±1, or constant 1 if the all-ones row is sampled.
- Arbitrary row means. With mu_i = E h_i, Bessel gives sum_i mu_i^2 <= 1. Hence |E X_a| <= (sum over i in S of mu_i^2)^{1/2}, and the expected value of that sum is at most k/N -> 0, uniformly over arrays. So nonzero row means do not break the claim.
- Is Walsh the worst array? For any orthogonal ±1 array, a given product value h_i h_j = v occurs on at most N/2 disjoint pairs. Walsh attains this for every v, so in the union-bound sense it is the extremal pair structure. For character arrays (any n = 2^M), a subspace is extremal. This is a heuristic for the uniformity over arrays, not a proof.
- Fourth moment (note). With equal positive weights on S in Walsh, E X^4 is about 3 + k^2/N, which diverges when k^2 >> N even though s/D -> infinity. The excess comes from the single column 0, so W_2 is not affected. A proof that goes through fourth moments or the fourth-moment chaos criterion would fail here; the W_2 statement as written is unaffected.

B (switching)
- Identity. G(T,eps)/(n sqrt s) = E|X_a| exactly, with a = eps/sqrt(s) on T. So the uniform claim follows from A, using |E|X| - E|Z|| <= W_1 <= W_2.
- s = k. I checked analytically that k/D -> infinity whenever k -> infinity and k = o(N), across all regimes: the k^2/N term is o(k), and the log term is at most about 3 when k <= N^{1/3} and is o(k) when k >= N^{1/3}. So the s = k case lies inside the hypothesis. "Both extremes" is unexplained (I read it as the maximum and minimum over signs). This is a wording note only.
- Converse on 2^m. For s = 2L, Jensen gives E|X| <= 1/sqrt(2) < sqrt(2/pi) rigorously. For 2L < s <= CD, the bound needs conditional Gaussianity of the remaining rows, or a union of a bounded number of near-maximal bins. I did not verify this.
- 4^m claim. I used the Maiorana-McFarland bent signing b(x,y) = x·y on F_2^6 x F_2^6 (|WHT| = 64 at every point, checked). Normalized G over 20 trials at N = 4096:

  | lambda | measured        | predicted E\|sqrt(lam)+sqrt(1-lam)Z\| |
  |--------|-----------------|----------------------------------------|
  | 0.05   | 0.7991 ± 0.0020 | 0.7981                                 |
  | 0.25   | 0.8032          | 0.8031                                 |
  | 0.5    | 0.8247          | 0.8249                                 |
  | 0.9    | 0.9490          | 0.9489                                 |
  | 1      | 1.0000          | 1.0000                                 |

- The inequality E|sqrt(lam)+sqrt(1-lam)Z| > sqrt(2/pi) holds on a grid from 1e-6 to 1, with minimum excess 6.6e-14 at lam = 1e-6. The expansion is sqrt(2/pi)(1 + t^4/12 + ...) with t^2 = lam/(1-lam); the t^2 term cancels exactly. The numerics match this: at lam = 1e-2 the excess is 6.70e-6 against a prediction of 6.78e-6. So the inequality is strict but very weak as lam -> 0.

C (cyclic Fourier approximation)
- Upper bound 32 gamma. Take a coprime to n with ±a, ±3a, ..., ±(2K-1)a all in S. The expected number of such a is phi(n) p^{2K}, with p = n^{-gamma}, and this tends to infinity when 2K*gamma < 1. The square wave f(x) = sign cos(2 pi a x/n) then leaves about (8/pi^2)·sum over odd k >= 2K+1 of 1/k^2, which is about 0.4 gamma, far below 32 gamma. It works for all n because phi(n) >> n/log log n.
  Numerics: n = 65537 (prime), 65536 (2^16) and 60060 (highly composite), with gamma = 0.02, 0.05, 0.1. The best square-wave ratio was 0.0018-0.036, at or below about 0.36 gamma, always under 32 gamma. The densities at these n are 0.33-0.80, so this is a sanity check, not an asymptotic one.
- Lower bound 10^-23 gamma. It cannot be falsified numerically. Subgroup-supported f (f = (-1)^x for n even, or functions on cosets of index d) give ratio 0 only with probability at most about sum over d|n of p^{d-1}. That is at most tau(n)·n^{-gamma} = o(1). The order-two frequency n/2 lies in S with probability about n^{-gamma} -> 0.
- The S ∪ (-S) version has the smaller numerator, so it is the stronger statement and implies the S version. Nothing to fix there.

D (two conditional assertions)
- D1. Several attacks fail:
  - A = h_x with x the maximum-load XOR: its effect is at most 2L·B_0^2/k = o(1), because L <~ D = o(k).
  - A overlapping S: the overlap carries L^2 mass at most B_0 sqrt(r/k) -> 0.
  - Degree-2 relations, i.e. sums of A's labels that land in S: these give about sqrt(p) -> 0.
  - Spike correlations. With all-positive weights and A a normalized sum of r characters, E[A X^2] is about sqrt(r)·k/N, which diverges if k >> N^{2/3}. But it lives on a vanishing set of columns and does not affect the bounded test functional.
  Notes:
  - (i) "the supremum" does not say what it is taken over; I presume a, A and the label set.
  - (ii) The bound on A's coefficient norm has no name.
  - (iii) A is L^2-bounded, not L^infinity-bounded.
  - (iv) A union-bound heuristic over the roughly N^r choices of A weakens once r log N >~ N, which is allowed when k is close to N. I found no construction that exploits it.
- D2. Every construction I tried stays within the bound 2⌈2/gamma⌉ sigma^2:
  - n even: pairs (i, n/2 - i) give X = (1 + (-1)^x)Y and V in {0, 2 sigma^2}. This structure survives the exclusion of the order-two label.
  - A divisor d of n with d < 1/gamma gives V = d sigma^2 · 1(d|x).
  - An arithmetic progression or generalized progression P with n p^{|P|} -> infinity, which forces |P| < 1/gamma, gives max V/sigma^2 = |P| < 1/gamma.
  I found no flat-coefficient spike that carries L^2 mass, so E V = sigma^2 is consistent.

COVERAGE:
- All four sections were attacked against the requested degenerate cases:
  - k very small (S linearly independent, so exact independent Rademachers)
  - k near N^{1/2}
  - s = 1 and bounded s
  - nonzero row means
  - n != N
  - 2^m versus 4^m
  - gamma near 0 and 1
  - n prime, a power of 2, or highly composite
  - the order-two frequency
- I did not attempt:
  - a proof that the maximum load is >= c'D with high probability uniformly (A converse, B converse)
  - the conditional Gaussianity needed in the B converse for 2L < s <= CD
  - any check of the 10^-23 gamma constant
  - a rigorous version of the "Walsh is extremal" heuristic behind the uniformity over arrays in A

DEPENDENCIES: No proofs were read. The conclusions rest on heuristic reasoning plus the numerics above. The NOT-BROKEN verdict is a failed attack, not a verification.

EXPOSURE:
- Packet: audit/inputs/statements-draft-2026-12-16.md
- SHA-256: e7c7e85ef1e73cee9b599bf58b47ee641cd6d0657a2629b881d10a139ea9fe9f
- No other repository file was opened. The reports directory listing was viewed only to confirm the output path.
- Sources: standard facts from memory (Bessel's inequality, balls-in-bins maximum load, bent and Maiorana-McFarland functions, Fourier series of the square wave). No web access.
- Tools: ~/.venvs/claude/bin/python with numpy 2.0.2 and scipy 1.13.1. Scripts are in audit/work/stage1-assembled/ (walsh_checks.py, cyclic_checks.py).

RESOURCES: About 14 minutes wall time. About 71 CPU seconds of numerics (1.2 s Walsh, 69 s cyclic), single-threaded with nice and BLAS threads set to 1. The largest object was a length-65537 FFT; the largest Walsh order was 4096.
