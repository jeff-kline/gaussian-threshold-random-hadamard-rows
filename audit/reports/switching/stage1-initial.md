STAGE: INITIAL
VERDICT: NOT-BROKEN

EVIDENCE:

No counterexample, contradiction or quantifier failure was found for Claims W, Q or P. NOT-BROKEN means only that nothing broke within this scope. It does not confirm the claims.

1. Claim P (checked; it holds).
   - F(a) = a(2Phi(a/b) - 1) + 2b phi(a/b), with b = sqrt(1 - a^2). This closed form matches numerical quadrature to 1e-6.
   - F(a) > sqrt(2/pi) on (0,1]. The minimum of F - C on a 20001-point grid is at a -> 0, where the difference is at roundoff level.
   - Near 0, F(a) - C ~ C a^4/12 (at a = 0.1: 6.70e-6 computed against 6.65e-6 predicted). So the margin F(sqrt(lambda)) - C ~ C lambda^2/12 is tiny at small lambda.
   - Construction check (Walsh, n = 4096 = 4^6, inner-product bent function, eps_i = sign(hat eta(i)) on a random S, lambda = 1/4). Normalized value minus C was +0.00509. The prediction F(0.5) - C is +0.00517.
   - Heuristic: f/sqrt(k) ~ sqrt(lambda) eta(j) + sqrt(1 - lambda) Z, which is consistent with the numbers.

2. Claim Q numerics. The quantity is max (and min) over eps of ||H_S^T eps||_1 / (n sqrt k). Search method: alternating eps/eta maximization, then a single-flip hill climb, with 6-10 random restarts. One instance also used 200 kick iterations.
   - At fixed delta = k/N, the best-found excess max - C does not depend on n. It is about 0.14 sqrt(delta).
     - delta = 1/16: excess +0.035, +0.035, +0.036, +0.035, +0.036 at n = 512, 1024, 2048, 4096, 8192 (3 samples each).
     - delta = 1/64: excess +0.015, +0.017, +0.017 at n = 2048, 4096, 8192.
     - Values at n = 4096: delta 1/2 gives +0.094, 1/4 gives +0.067, 1/8 gives +0.049, 1/16 gives +0.036, 1/32 gives +0.026.
   - The min side behaves the same way: C - min is about 0.15 sqrt(delta).
   - The proposed edge-of-range cases at n = 4096 are consistent with this curve:
     - k = N/m = 341: +0.043.
     - k = N/sqrt(m) = 1182: +0.075.
     - k = N/log m = 1648: +0.086.
   - Walsh shows no structural excess over generic matrices.
     - Paley I (n = 1020 and 4092) gives the same numbers to within about 0.005.
     - A generic null (k Gaussian rows orthonormalized and scaled to norm sqrt(n), so no sign structure) gives slightly larger numbers. At n = 4096: +0.071 (1/4), +0.054 (1/8), +0.041 (1/16).
   - Structured signings did not beat random restarts, either raw or after the hill climb. At m = 12, delta = 1/16:
     - Bent seed: raw -0.003, after climb +0.034.
     - Plateaued seeds on the affine coset that best matches S (d = 4, 6, 8; best cosets held 7/16, 13/64 and 35/256 points against expected 1, 4 and 16): raw at most +0.003, after climb +0.029 to +0.037.
     - Random restarts reached +0.038, and +0.041 after kicks.
   - With N << n (degree <= 3 or <= 4 Walsh characters on 12 bits, N = 299 or 794, n = 4096), the excess was smaller still: about 0.017-0.034 at delta = 1/16 to 1/4.
   - Reading of the trend (an inference, not proof): the uniform excess behaves like g(delta) ~ 0.14 sqrt(delta), independent of n. That is consistent with k = o(N) being the right range: o(1) if and only if delta -> 0. It also says Claim P's failure at positive density is generic (Paley and random orthonormal rows show it), not specific to Walsh. The bent construction gives only about C lambda^2/12, far below the observed excess of about 0.14 sqrt(lambda).

3. Structural attempts at k = o(N), Walsh with k = N/log N or N/log log N. All gave O(sqrt(delta)) or O(delta), with no fixed margin.
   - Subspaces inside S: a random S of density delta contains subspaces only up to size about m log m / log(1/delta), which is o(k). Spikes from such subspaces contribute n, compared with n sqrt(k).
   - Coset-adapted bent or Maiorana-McFarland signings: a coherent part of at most about sqrt(delta), or about delta where one class dominates.
   - Column-set alignment: for a column set J of density rho, the share of L2 mass is at most about (sqrt(rho) + sqrt(delta))^2 for random-like J. For subspace J it is rho(1 + delta/rho).
   - Low-degree signing (rows = degree <= 2 characters): top eigenvalue / Frobenius norm of the signed adjacency matrix is about sqrt(delta).
   - Gaussian mixtures: by Jensen they only lower L1.
   - Flatness: a fixed margin above C needs a Boolean eta with (1 - o(1)) of its Fourier mass on S, spread almost flat. I found no family that does this at density o(1).

COVERAGE:
- Claim P: the formula, the inequality, and the construction at one size (m = 12, lambda = 1/4).
- Claim Q/W: honest local-search numerics on Walsh (n = 256 to 8192), Paley (1020, 4092), low-degree characters (N << n), and a generic orthonormal null. Densities 1/2 down to 1/64. Both max and min. Heuristic analysis of the structures named in the packet.
- Not covered:
  - The proof itself (withheld).
  - Exact optimization over eps. Local search gives lower bounds on the max and upper bounds on the min, so a structured optimum missed by the search remains possible.
  - Sizes above n = 8192. Finite n cannot separate g(delta) = 0.14 sqrt(delta) from a slowly n-growing term; no growth was seen from 512 to 8192.
  - Non-Sylvester adversarial designs beyond Paley and low-degree characters. The k -> infinity very slowly regime was checked only heuristically.

DEPENDENCIES: numpy 2.0.2, scipy 1.13.1 (norm, quad) in ~/.venvs/claude. Sylvester and Paley I constructions written here, with H H^T = nI asserted in code. No literature results were relied on.

EXPOSURE:
- Packet: packet-stage1.md (statements from random-row-switching.md sha256 d9e600efe04eeca412af23ef289161531fca619bb42bbd2452f1eb1bb998ea6a; packet file sha1 2c369364...).
- Files opened: only the packet, plus my own scripts and outputs in stage1-work/ (p_check.py, q_search.py, q_run.py, q_null.py, q_scale.py, q_seeds.py, q_lowdeg.py, *.txt).
- Not opened: random-row-switching*.md, mixture-extension.md, sharp-gap.md, other audit folders, stage2-work.
- No web sources. Tools: bash, ~/.venvs/claude/bin/python under nice.

RESOURCES:
- About 200 CPU seconds in total and about 20 minutes wall.
- The first two runs used multithreaded BLAS (up to 231% CPU for about 19 s). All later runs were pinned to one thread (OMP/OPENBLAS/VECLIB = 1).
- Largest dense matrix 4096 x 4096. Order-8192 Walsh rows were generated only for S, never as the full matrix.

SUSPICIONS (for the proof auditor):
1. n is unbounded relative to N.
   - Because n can be chosen freely, Claim W amounts to a statement about every isotropic probability measure on {+-1}^N: column multiplicities give rational weights, and these are dense in the isotropy polytope. Example: the complete design n = 2^N.
   - Any error term in the proof with a factor of n or log n (for example a union bound over columns, or concentration in n) is fatal unless it is absorbed.
   - Check that every probability bound is in terms of N and k only.
2. Uniformity over 2^k signings.
   - McDiarmid in S has bounded differences of 1/sqrt(k), which gives only exp(-c t^2). That is useless against 2^k.
   - The proof needs concentration with exponent of order N t^2 or better (the observed excess about 0.14 sqrt(k/N) matches a sqrt(k/N) union-bound scale). Check where this comes from when N << n, and that column orthogonality (true only when N = n) is not used.
3. Moment methods cannot be uniform.
   - The signing eps_a = chi_a(x0) (Walsh) puts a spike f(x0) = k in one column. Then sup over eps of the 4th moment is about k^4/N, which is much larger than 3k^2.
   - Any step that controls the 4th or higher moments uniformly over eps must be wrong. Truncation must handle spikes; one column carries a second-moment fraction of at most k/n.
4. The o(1) is very slow at the edge of the range.
   - Numerically the excess is about 0.14 sqrt(k/N), the same for Walsh, Paley and generic rows.
   - At k = N/log log N this is about 0.14/sqrt(log log N), which never becomes small in practice. Prose implying practical sharpness of the constant should be checked.
5. Claim P is true, but its margin is tiny.
   - The margin is F(sqrt(lambda)) - C ~ C lambda^2/12, against an observed best excess of about 0.14 sqrt(lambda).
   - Failure at positive density appears generic (Paley, random orthonormal rows), so "Walsh demonstrates failure" undersells it. Positive density probably fails for typical matrices too, not only for worst-case ones.
   - Claim P also needs n = 4^m, because bent functions exist only in even dimension. Check that the "whp over S" concentration of the bent-signing value is actually proved.
6. Regime k -> infinity arbitrarily slowly (k << log N): check that the CLT error (about 1/sqrt(k), from Berry-Esseen for Rademacher-type sums) and the union bound over 2^k are both handled. Walsh with k < m linearly independent rows gives exact independence.
7. Claim Q, min-max side: the lower bound min over eps of ||f||_1 >= (C - o(1)) n sqrt(k) is separate content (it excludes heavy-tailed signings). It is not covered by the "random signs plus CLT" remark. Numerically C - min is about 0.15 sqrt(delta).
