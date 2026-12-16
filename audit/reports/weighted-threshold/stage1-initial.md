STAGE: INITIAL
VERDICT: NOT-BROKEN

EVIDENCE:

1. D matches the pair obstruction in every regime (heuristic derivation plus numerics).
   In Walsh, a set of s/2 pairs {a, a xor u} with a common u and equal signs gives f = (1 + w_u) g. So f = 0 on half the
   columns, and W2 is bounded away from 0. If only m such pairs are used among s rows, f is a scale mixture with weights
   N(0, 1 - 2m/s) and N(0, 1 + 2m/s). That keeps W2 bounded away iff m/s stays bounded below.
   P_u (the number of u-pairs in S) is roughly Poisson(mu/2) over N values of u, so max_u P_u is about
   mu + log N / log(2 + log N / mu), which is D up to constants:
   - k <= N^{1/2-c}: max P_u is bounded (about 1/(2c)), and D -> 1 + 1/(2c), also bounded.
   - k = sqrt(N) (log N)^beta with 0 <= beta < 1/2: both are about log N / ((1 - 2 beta) log log N).
   - k >= sqrt(N log N): both are about mu.
   - k = N/log N: both are about mu = N / log^2 N.
   Measured (stage1-work/pairs_vs_D.out; N = 2^12, 2^16, 2^20; 8 samples per cell; k from N^0.3 to N/log N):
   max_u P_u / D ranged over 0.39-0.96 with no drift toward 0 or infinity across regimes. The low ratios (about 0.4)
   occur only where D is about 2.5 and max P_u = 1.
   D = o(k) holds in all regimes: if k <= N^{1/3}, D is bounded; otherwise log N = O(log k) = o(k) and mu = k(k/N) = o(k).

2. I checked candidate obstructions beyond pairs; each reduces to pairs or vanishes.
   - Triples {a, a+u, a+v} with a common (u, v): this is a subset of the u-pair structure, so it gives no larger count.
     With different base characters, X + Y + w X Y sums have the same conditional variance for both values of w,
     so they do not obstruct.
   - Affine planes with a common (u, v): there are about N p^4 per direction pair (p = k/N), which is fewer than the
     u-pairs (N p^2). The (+,+,+,-) pattern gives |phi| = 2 constant, which is conditionally Gaussian.
   - Full cosets of a d-dimensional subgroup: at most N p^{2^d} rows, decreasing in d.
   - Rows inside one coset of a large subgroup: f factors through the quotient. This is the same problem at a smaller
     scale with the same density p.
   - Many directions u_1..u_r, each carrying P pairs: the scale-mixture variance of sigma^2 is fixed by Parseval at
     sum c_u^2, about 2P/s. With P at most about D (Poisson tail with r <= s), the strength is about sqrt(D/s) -> 0 iff
     s/D -> infinity. This gives the same threshold, though a different rate from the single-u obstruction.
   - Large sum_u c_u^2 under flat weights (fourth-moment excess of about mu): this is the column-0 spike (f(0) = sum a_i,
     mass 1/N). Its contribution to W2^2 is at most k/N -> 0. The same bound k/N holds for spikes on any subgroup
     of columns.
   - Non-Walsh matrices: for a fixed +-1 function g, h_j = g h_i pairs each row with at most one other row, so a class
     has at most N/2 pairs and there are at most N - 1 full-size classes. Walsh is extremal for exact pair classes.
     Kronecker products W_L (x) A have fewer full-size classes (L - 1).
   No counterexample was found.

3. Numerics (n about 4096, one thread). Files: stage1-work/w2_*.out.
   Method: empirical W2 against normalised Gaussian quantiles. For each s I computed:
   - a flat random-sign baseline;
   - the max-u pair obstruction;
   - projected gradient ascent of W2^2 over {sum a^2 = 1, |a_i| <= 1/sqrt(s)}, with the support allowed to be all of S.
   Results:
   - Below threshold, the Walsh pair obstruction gives W2 of about 0.40-0.50, against Paley ascent at 0.15-0.33 for the
     same (k, s).
     Examples: k = 256, s/D = 1.23: 0.415 vs 0.21. k = 128, s/D = 1.47: 0.44 vs 0.15.
   - For s/D >= about 2.5, Walsh ascent equals Paley ascent within noise (k = 256: 0.22/0.19-0.21 vs 0.22/0.21;
     k = 512, s >= 128: 0.31-0.33 vs 0.31-0.32).
   - Ascent reaches the same plateau on i.i.d. random sign rows (k = 512: 0.35-0.36).
   - The plateau grows with k/n (about 0.14 at k = 128, 0.21 at k = 256, 0.32 at k = 512). It is a finite-size generic
     term of Diaconis-Freedman type (an n-point cloud in R^k), not Walsh structure.
   At this size the numerics are consistent with the claims and cannot separate thresholds sharper than a factor of
   about 2-3.

4. Switching consequence (stage1-work/switch_signs.out). On a u-invariant set of s rows:
   - all-plus row signs give E|f| = 0.559-0.570 (theory sqrt(2/pi)/sqrt(2) = 0.564);
   - same signs on half the pairs and opposite signs on the other half give 0.786-0.798 (sqrt(2/pi) = 0.798).
   So the claim "below it some choice gives a strictly smaller value" holds when the row signs are fixed and only the
   column signs are optimized, as the sentence's first half states. It fails for the full Gale-Berlekamp value
   (max over row and column signs): the pair obstruction is cancelled by the half-split signs. The statement
   is correct as written but easy to misread. See SUSPICIONS.

COVERAGE:
- Analytic heuristics for both necessity and sufficiency at the level of pair, triple, plane, coset and multi-direction
  structure.
- Regimes: k <= N^{1/2-c}; k ~ sqrt(N) polylog^beta; k ~ sqrt(N log N); k ~ N/log N.
- Numerics:
  - Walsh: N = 4096 for W2; up to 2^20 for pair counts.
  - Paley: q = 4091, order 4092.
  - i.i.d. random signs as calibration.
  - k = 64, 128, 256, 512.
  - Small restart counts (2-3), local ascent only. This is a weak adversary and is not exhaustive.
- Not covered:
  - rigorous treatment of multi-scale weights beyond the heuristics;
  - Kronecker or other non-Walsh constructions numerically;
  - the rate of convergence;
  - n much larger than N.

DEPENDENCIES: Poisson approximation for P_u (k = o(N)). The informal conditional-CLT / scale-mixture picture.
Finite-n numerics do not prove anything either way.

EXPOSURE: packet-stage1.md only (packet revision: statements from weighted-switching-threshold.md sha256
a7f30ba6...; packet file sha1 d8040d89). I opened no other file in the parent or sibling folders. No literature lookups.
Tools: ~/.venvs/claude/bin/python (numpy, scipy). Scripts: stage1-work/pairs_vs_D.py, w2_adversary.py, switch_signs.py,
each with a matching .out file.

RESOURCES: About 140 CPU seconds total and about 15 minutes wall. All runs were under nice with
OMP/OPENBLAS/MKL/VECLIB thread variables set to 1 before numpy was imported. I observed no multithreaded use
(user time was about equal to real time in the timed runs). The largest matrix was 512 x 4096 rows, and pair counting
used up to about 1e6 XOR pairs.

SUSPICIONS:
1. Uniformity over a. The sup is over a k-dimensional set of coefficient vectors, and Walsh columns are not independent
   samples. At finite size the generic k/n term (step 3) is the largest effect above threshold. The proof needs a
   net/chaining or comparison argument whose only randomness is S, and it must close for k up to o(N), e.g.
   N/log N. Check that this term really is o(1) uniformly and is not quietly absorbed into D.
2. Multi-direction pair obstructions give strength about sqrt(D/s), not D/s. That is the same threshold, but if the
   proof bounds only max_u |c_u| (a single direction), it misses this. Check that the proof controls sum_u c_u^2 (or an
   equivalent) after removing spikes.
3. The spike terms (column 0, and subgroup-coset columns) blow up fourth moments by about mu. Any moment-method step
   must truncate. Check that the W2 bound is not derived from an untruncated fourth moment.
4. Wording of the switching consequence. "Strictly smaller value" holds only with row signs fixed. Under the full
   Gale-Berlekamp max over row signs, the pair obstruction gives no decrease (step 4). Check how the statement is used
   downstream in the switching paper.
5. Claim B's constant: "bounded away" depends on the implied constant in s = O(D). That is fine, but the statement
   should say so. In the k <= N^{1/2-c} regime Claim B is trivial (s bounded).
6. In Claim A, "uniformly over input matrices" relies on Walsh being extremal for pair classes (at most N - 1 classes of
   size N/2). For approximate products (h_i h_j highly correlated with g but not equal), check that the proof's
   covering bound over g is polynomial in N.
