# Stage 1 packet: threshold for Gaussian column sums after adversarial row selection

Packet revision: statements from weighted-switching-threshold.md sha256 a7f30ba65e99d22fbf79edbec4977b0d11338f37395e6d05bbdc47e614dc4fae. Proofs withheld.

## Setting

H is any N × n matrix with ±1 entries and mutually orthogonal rows h_i (N ≤ n), viewed as functions on uniformly
weighted columns; it may be chosen adversarially. S is a uniform k-subset of rows, k → ∞, k = o(N). Put

    μ = k²/N,   H = log N,   D = 1 + μ + H / log(2 + H/μ).

For 1 ≤ s ≤ k let W(s) be the maximum, over all real coefficient vectors (a_i)_{i∈S} chosen after seeing S with
Σ a_i² = 1 and max |a_i| ≤ 1/√s, of the Wasserstein-2 distance between the column distribution of Σ_{i∈S} a_i h_i
and N(0,1).

## Claim A (sufficiency)

If s/D → ∞ then W(s) → 0 in probability, uniformly over input matrices.

## Claim B (necessity, Walsh)

Along Walsh–Sylvester orders N = 2^m (n = N), if s = O(D) then W(s) stays bounded away from 0 with high probability.
This already holds for equal-magnitude signings (a_i = ±1/√s) on exactly s rows of S chosen after seeing S.

## Consequences claimed

| Sample size | Required spread |
|---|---|
| k ≤ N^{1/2−c}, c > 0 fixed | just max |a_i| → 0 |
| k ~ √N | s ≫ log N / log log N |
| k ≥ √(N log N), k = o(N) | s/(k²/N) → ∞ |

Above the threshold, any s rows of S with any signs give switching value (√(2/π)+o(1)) n√s after optimizing column
signs; below it (with s → ∞) some choice gives a strictly smaller value. Since D = o(k), the full-sample case
(s = k, flat ±1 coefficients) is recovered.

## Your task

Find a concrete failure: counterexample, contradiction, wrong threshold (too high or too low), quantifier drift.
Suggested probes (not exhaustive):

- Necessity heuristics in Walsh: for each u, pairs {i, i⊕u} ⊂ S number ≈ k²/N on average, with maximum over u of
  order log N/log log N when k ~ √N. Is D the right scale in every regime, including k ≤ N^{1/2−c} (μ → 0, where
  D ~ 1 + H/log(H/μ) — is that bounded?), the transition k ≈ √N·(log N)^β, and k close to N (e.g. N/log N)?
  Are there obstructions beyond pair structure (triples, affine planes {a, a+u, a+v, a+u+v}, larger subspaces)
  that force a larger threshold in some regime?
- Sufficiency with arbitrary real weights: concentrated weights on a few rows are excluded by max|a_i| ≤ 1/√s;
  try weights spread over several scales, weights adapted to the pair structure, non-Walsh matrices (Paley,
  Kronecker products, random orthonormal sign rows) where row products are not rows.
- Small honest numerics (matrix order ≤ 4096; one core): sample S, search adversarial weights/subsets, measure W2
  or the score vs √(2/π) as s/D varies. Finite n is not proof either way.

## Rules

Statements only; you have not been given the proof and must not open weighted-switching-threshold.md,
random-row-switching.md, mixture-extension.md, sharp-gap.md, erasure-threshold.md, or any other file in the parent
directory, nor any audit-*/priority-* folder other than your own output folder
audit-weighted-threshold-2026-12-16/stage1-work/. Primary-source literature lookups are allowed. Computation:
~/.venvs/claude/bin/python only (never system python; a hook blocks it); named script files run under nice; one
core — set OMP_NUM_THREADS=1, OPENBLAS_NUM_THREADS=1, MKL_NUM_THREADS=1, VECLIB_MAXIMUM_THREADS=1 before importing
numpy; no matrices above order 25000 (prefer ≤ 4096); size estimate before any enumeration. Allocation: about 30
minutes wall, about 1200 CPU seconds.
