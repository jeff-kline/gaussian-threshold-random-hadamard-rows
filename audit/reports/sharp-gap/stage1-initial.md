STAGE: INITIAL
VERDICT: NOT-BROKEN

EVIDENCE:
No counterexample, contradiction, vacuity or wrong order in gamma was found for Claims G, M, U or T. Every
numerical probe landed on or above the square-wave scale. Details follow; scripts are in stage1-work/.

1. Torus reduction for Claim G (min over nonconstant signs of m * tail / Var, with m = 1/gamma and
   Lambda subject to |J| <= m * rank(J) for every J; for integer m this is the m-fold matroid union, so
   greedy selection is optimal).
   - T^1 (tail1d.py): Nelder-Mead over sign functions with 2, 4 or 6 jumps, 24 random starts per m. The
     optimum is the square wave every time: m*tail/Var = 0.1894, 0.1987, 0.2016, 0.2024 for m = 1, 2, 4, 8.
     The limit is 2/pi^2 = 0.2026.
   - T^2, families (tail2d.py): sgn of random sparse trigonometric polynomials over 12 frequency classes,
     including (1,0), (0,1), (1,1), (1,-1), (2,1) and others. This covers Schur-triple and
     common-difference waves. 150 random draws plus Nelder-Mead per m; all refinements collapse back to a
     one-dimensional square wave. Best values 0.1988 (m=2), 0.2015 (m=3), 0.2518 (m=4), against square
     0.1987, 0.2007, 0.2014.
   - T^2, cell-constant local search (tail2d_cells.py, 20x20 cells, exact sinc-corrected coefficients):
     the square-wave start is a local optimum under single-cell flips. Random smooth starts end at 0.33
     to 0.83.
   - T^r, r = 2..5 (tail_rdim.py): sgn(sum cos theta_i), sgn(prod cos theta_i) and
     sgn(cos theta_1 + 0.3 sum cos theta_i). Even with the rank constraint dropped entirely (top r*m
     classes captured, which can only lower the tail), m*tail/Var is between 0.27 and 4.6, and it grows
     with r and m.
   - Conclusion of probe: Theta(gamma) is consistent with everything tested. The best constant found is
     the square wave, about 0.2/m in label count. Under the literal definition (tail outside S itself, so
     both +ja and -ja must lie in S) that becomes about 0.4*gamma, matching the packet's square-wave
     figure. Nothing came near o(gamma). Nothing tested approaches c = 1e-23 either: that constant is
     loose but not contradicted.

2. Claim T (claimT.py, claimT_cube.py). Amplitudes and phases were maximised exactly by L-BFGS on an
   N^r grid with N > 4 * max|v|, so the fourth moment is exact. gamma_max = min_J rank(J)/|J| was found
   by brute force (n <= 16). Ratios of max E Y^4 / ||Y||^4 to L:
   - APs of length 2..10: 0.56 to 0.64.
   - Boxes [1,k]^2 (k = 2..4) and [1,2]^3: 0.74 to 0.84.
   - {0,1}^d \ 0 (d = 2..6): 0.83, 0.90, 0.93, 0.90, 0.85.
   - K_{2,k} hub/star configurations: 0.83 to 0.95.
   - Two parallel APs: about 0.84.
   - Coset {i + kn/d} (torsion, analytic): 1.5d against L = 2d, so 0.75.
   The largest ratio observed is 0.95 L. Claim T's 12L has more than tenfold slack on all of these.

3. Claim M, V <= 2L E V (analytic). Configurations that R does contain w.h.p.:
   - Pairs with common difference, giving blocks {j + d : d in D} with |D| < 1/gamma.
   - Torsion cosets {i + kn/d}.
   - Hubs K_{t,k} with t + 1 < 1/gamma.
   In each case the conditional variance given hub or torsion phases satisfies V / E V <= |block| < 1/gamma <= L/2.
   That is inside 2L. Non-mixture limits, such as a product of two Gaussians, would need a dense
   bipartite structure between two growing sets. The rank/degeneracy condition (edges <= (1/gamma - 1) * vertices)
   forbids it. Third moments that come from the many Schur triples in R (gamma < 1/3) live on spikes of
   vanishing measure: for T = R cap [1, l], the spike's L^2 mass equals the density p = n^-gamma -> 0.
   So these give no distributional obstruction.

4. Claim U (analytic). Fully contained rank-1 structures (APs, cosets) of size below 1/gamma give Theta(1)
   mass only at heights up to about sqrt(2/gamma), roughly sqrt(L). The packet's bound C sqrt(L) t is then
   at least 4C, which is trivial. Higher-rank boxes {0,1}^d with 2^d ~ d/gamma: a Y^2-tilted
   large-deviation computation (per-factor tilted mean of log(2 cos^2) = ln 2 + 1 - 2 ln 2 = 0.307)
   gives height * mass ~ e^{0.153 d}, against sqrt(L) ~ e^{0.347 d}. Structures of density q < 1 in R
   contribute mass about q, and the union bound forces q * |structure| <= rank/gamma. No construction
   produced mass above sqrt(L)/height.

5. Claim G upper bound. The count n * n^{-2K gamma} of a with +-a, +-3a, ..., +-(2K-1)a in S grows
   when 2K < 1/gamma. At gamma just below 1/8, K = 3 gives tail 0.067 against 32 gamma = 4. 32 gamma
   exceeds 1 throughout (1/8, 1), so the trivial bound covers that range. No issue.

COVERAGE:
- Claim G lower-bound order in gamma, via the torus reduction: r = 1 (systematic), r = 2 (families and
  local search), r = 3..5 (named families only, constraint dropped). Not covered: an r-uniform search;
  sign functions in Z_n not arising from a bounded-rank torus (the many-small-coefficient regime is
  covered only through the analytic Claim M checks); intermediate coefficient profiles across many scales.
- Claim T: 21 explicit configurations, ranks 1 to 8.
- Claims M and U: analytic only. No simulation of random R in Z_n was run, because the regimes of
  interest (s -> infinity with n^-gamma density) are not reachable at laptop n.
- Quantifier and definition reading: done; see the suspicions below.

DEPENDENCIES: numpy 2.0.2, scipy 1.13.1 in ~/.venvs/claude. The matroid-union characterisation of
"|J| <= m rank(J) for all J" (Nash-Williams/Edmonds) justifies the greedy selection. Grid quadrature is
exact for the trigonometric polynomials in claimT.py. In tail2d.py, fine-grid FFTs (512^2) carry O(1/N)
aliasing error. The square-wave references reproduce the exact values to 1e-4 (0.1987 and 0.2007
against the analytic 0.1987 and 0.2008), so that error is negligible at the scale of the conclusions.

EXPOSURE: packet revision (sha 6a41adde... of sharp-gap.md; packet file sha256 7d9f87c2...). Files read:
packet-stage1.md only, plus my own scripts in stage1-work/ (tail1d.py, tail2d.py, greedy2d.py,
tail2d_cells.py, tail_rdim.py, claimT.py, claimT_lib.py, claimT_cube.py). The directory listing showed
sharp-gap-6a41adde-audited.md and stage2-work/; neither was opened. Sources: none external.
Tools: bash, ~/.venvs/claude/bin/python under nice.

RESOURCES: about 80 CPU seconds in total across 6 runs (largest run 30.6 s), single core, largest grid
3.2M points (20^5) or about 1e6 x 63 entries, no matrices. Wall time about 20 minutes, against the
allocation of 30 minutes and 1200 CPU seconds.

SUSPICIONS (for the proof auditor; none turned into a counterexample):
S1. Definition of E_S. The packet says "Sigma over j not in S cup {0}" with S not symmetric, while R uses
    "i or -i in S". Under the literal reading, a label with only one of +-i in S captures at most half of
    that wave's energy. Check that the proof's capture bound is Var - Sigma_{i in R} (energy of wave i)
    and that the upper-bound construction requires +-(2j-1)a in S (2K < 1/gamma), not just one sign.
    Otherwise the constants C = 32 and the "~0.4 gamma" figure are inconsistent.
S2. Quantifier order in Claims M and U. "W.h.p. in R, for every sequence (deterministic given R)" spans
    all n while the probability is per n. The proof needs events E_n with P(E_n) -> 1 on which the
    conclusion holds uniformly over every T, a and A chosen after R: exponentially many T, with
    s -> infinity. A per-selection-rule probability bound would not suffice. Check that no union bound
    over T is implicit.
S3. Relation heights. For any pair of labels there is a relation c1 i1 + c2 i2 = 0 mod n with
    |c| <= sqrt(n) (pigeonhole). The rank condition rank(J) >= gamma |J| therefore holds w.h.p. only for
    heights <= H_n -> infinity slowly. Check that the limit-group argument (Claim T and the torus step)
    uses only fixed relations, and that the w.h.p. event is stated with a growing height cap.
S4. Torsion and composite n. R contains w.h.p. pairs i, i + n/2 (gamma < 1/2) and cosets {i + kn/d}
    with d < 1/gamma. The limit groups have finite components, and V in Claim M can depend on x mod d,
    a variable outside A*. Check that "rank" means the torsion-free rank (dimension), and that
    Z independent of (A*, V) is proved with such hidden torsion variables present.
S5. Claim U for unbounded sums. E Y^4 is NOT bounded over sums on R: the normalised sum over R cap [1, l]
    has E Y^4 ~ p * s, and the whole of R gives about n^{1-2gamma}. So Claim U cannot follow from
    Claim T plus Chebyshev directly (that route would give C = sqrt(12)/4 ~ 0.87). It needs a separate
    removal of vanishing-density spikes. This is where "no log loss" can fail; audit it first along
    with Claim M.
S6. Torus geometry uniform in r. The rank budget |J| <= r/gamma allows any dimension r, so the torus
    lower bound must have a constant independent of r. Numerics here stop at r = 5 and named families.
    Check the r-uniformity explicitly.
S7. Middle-scale coefficients. Profiles like 1/k across many scales are neither "few large" nor flat
    (|a_i| <= K/sqrt(s) with K fixed). Check that the averaging/splitting step produces flat pieces with
    a fixed K, A supported on o(s) labels with bounded L^2 norm, and no dyadic sum over scales.
S8. Constants. Claim T's 12L has more than tenfold slack (observed <= 0.95 L), and Claim M's 2L
    (observed bound < L/2) has about fourfold slack. The final c = 1e-23 is so far below everything
    observed that any error is more likely structural (S2, S5, S6, S7) than numerical.
