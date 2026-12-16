# Stage 1 packet: switching value of random rows of an orthogonal sign matrix

Packet revision: statements from random-row-switching.md sha256 d9e600efe04eeca412af23ef289161531fca619bb42bbd2452f1eb1bb998ea6a. Proofs withheld.

## Setting

H is any N × n matrix with ±1 entries whose N rows are mutually orthogonal (so N ≤ n; e.g. N rows of a Hadamard
matrix, or a partial Hadamard matrix). The matrix may be chosen adversarially for each N. N → ∞. S is a uniform
k-subset of the rows with k → ∞ and k = o(N) (no polynomial sparsity assumed: k = N/log log N is allowed).

## Claim W (uniform Gaussianity of signed row sums)

With probability → 1, simultaneously for all 2^k signings ε ∈ {±1}^S, the empirical law over the n columns j of

    k^{−1/2} Σ_{i∈S} ε_i H_{ij}

is close to the standard normal law: max over ε of the Wasserstein-2 distance → 0 in probability.

## Claim Q (switching value)

Consequently, with probability → 1,

    max_{ε ∈ {±1}^S, η ∈ {±1}^n}  Σ_{i∈S, j≤n} ε_i H_{ij} η_j  =  (√(2/π) + o(1)) · n · √k,

and the same holds for min over ε of max over η. (Lower bound: random row signs plus the ordinary CLT. The content
is the uniform upper bound.)

## Claim P (positive density fails)

For the Walsh–Sylvester matrix of order n = 4^m and k/n → λ ∈ (0,1], there is a signing whose switching value is
at least (F(√λ) − o(1)) n√k with F(a) = E|a + √(1−a²) Z| > √(2/π). So k = o(N) cannot be weakened to a fixed
positive density in a statement uniform over all matrices.

## Your task

Find a concrete failure: counterexample, contradiction, quantifier drift, degenerate case, wrong range. Suggested
probes (not exhaustive):

- Structured inputs: Sylvester/Walsh, Paley, Kronecker products, matrices with many rows sharing a common factor,
  row sets containing large subgroups / affine subspaces (in Walsh, signed sums over a coset of a subspace are
  spikes or flat ±c functions — can a random k-subset with k = o(N) contain enough such structure, e.g. when
  k = N/log N or N/log log N, to push the max above √(2/π)?).
- The range: is k = o(N) really enough, or is some polynomial sparsity / k ≤ N/polylog needed? Try Walsh with
  N = n = 2^m and k = N/m, N/√m, etc., and try to construct a signing beating √(2/π) by a fixed margin
  (e.g. bent-function restrictions, sums of flat quadruples {a, a+u, a+v, a+u+v}, low-degree polynomial signings).
- Small exact or heuristic computations: for n up to 2^12 (matrix order ≤ 4096 is fine), sample S, then search
  for the best ε (local search / greedy / simulated annealing on ε with η = sign of column sums), and compare the
  normalized value with √(2/π) ≈ 0.7979 as k/N shrinks. Report the trend honestly; finite n is not proof either way.
- Claim P: verify the computation F(√λ) > √(2/π) and the construction.

## Rules

Statements only; you have not been given the proof and must not open random-row-switching.md, mixture-extension.md,
sharp-gap.md, or any audit-* folder other than your own output folder audit-switching-2026-12-16/stage1-work/.
Do not read other files in the parent directory. Primary-source literature lookups are allowed. Computation:
~/.venvs/claude/bin/python only (never system python; a hook blocks it); named script files run under nice; one
core; no matrices above order 25000 (prefer ≤ 4096); give a size estimate before any enumeration. Allocation:
about 30 minutes wall, about 1200 CPU seconds.
