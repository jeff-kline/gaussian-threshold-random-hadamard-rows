# Lean round 0: setup, definitions, statements (all proofs `sorry`)

Branch `lean` from 3f7dc19. `lean/ALLOW_SORRY` present. Toolchain and Mathlib pin copied from
the prescribed-maximal-sizes release (Lean v4.36.0, Mathlib v4.36.0, GPL-3.0-only).

## Files
`.github/workflows/lean.yml` (adapted), `Makefile` (`make lean`), `lean/lakefile.toml`,
`lean/lean-toolchain`, `lean/lake-manifest.json`, `lean/ALLOW_SORRY`, `lean/GaussThreshold.lean`,
`lean/GaussThreshold/{Defs,Walsh,Cosine,Necessity,Theorems}.lean`, `lean/GaussThresholdAudit.lean`,
`audit/lean/mirror.py`, `audit/lean/mirror-output.txt`.

## Definitions (Defs.lean)
`V m := Fin m -> ZMod 2`; `mean` (uniform average over any Fintype); `avg` (over `V m`);
`dot`; `h x y := if dot x y = 0 then 1 else -1`; `sgn : Bool -> R` (signs are `Bool`, mapped to
+-1; used throughout); `xs s := 1 / sqrt s`; `rows p u r : Fin (l+l+t) -> V m`
(= `Fin.append (Fin.append p (p . + u)) r`); `empCdf f t`; `Phi := cdf (gaussianReal 0 1)`;
`IsCoupling P U Z` (structure: probability measure, `U` uniform on `V m`, `Z` standard normal);
`pairCount`, `maxPairCount`, `pairEnergy`; `Converse S s g` (the conclusion of L3: weight vector
`a` supported in `S`, `sum a^2 = 1`, `|a x| <= 1/sqrt s`, cosine-average gap `>= g`, and
`E|X - Z| >= g` under every coupling).

## Pinned declarations (namespace `GaussThreshold`; full statements in the files)
Walsh.lean: `h_mul`, `h_sq`, `sum_h_mul`, `card_dot_one`, `pair_sum_cancel`, `pair_sum_double`,
`two_law` (real coefficients delta, eps; stated as an `if dot u y = 1`), `pair_energy`,
`pair_energy_le`, `pair_energy_eq`.
Cosine.lean: `avg_cos_indep`, `avg_cos_shared`, `cos_gap`, `integral_cos_gaussian`,
`exists_signing`, `coupling_lower`.
Necessity.lean: `jump_lemma`, `few_values`, `equal_weights`, `gaussian_cdf_continuous`,
`equal_weights_far`.
Theorems.lean: `conditional_converse`, `nonvacuity`.

Key statements:
- `cos_gap (s l) (1 <= s) (2l <= s) : l(l-1)/(4 s^2) <= cos(xs s)^(s-2l) (1 + cos(2 xs s)^l)/2 - cos(xs s)^s`.
- `exists_signing (p : Fin l -> V m) u (u != 0) (r : Fin t -> V m) (1 <= l+l+t)`:
  `exists eps : Fin (l+l+t) -> Bool, l(l-1)/(8 (l+l+t)^2) <= |avg (y => cos (xs (l+l+t) * sum_k sgn (eps k) * h (rows p u r k) y)) - exp(-1/2)|`.
- `conditional_converse S u (u != 0) p (Function.Injective (Fin.append p (p . + u) : Fin (l+l) -> V m))
  (p i in S) (p i + u in S) s (1 <= s) (2l <= s) (s <= S.card) : Converse S s (l(l-1)/(8 s^2))`.
- `nonvacuity : Converse S 7 (6/392)` for m = 3, u = e1, base points 0, e2, e3, S = the six pair
  points plus e2+e3. Proved from `conditional_converse`; all hypotheses by `decide +kernel`
  (they elaborate and check in CI; only `conditional_converse` itself is `sorry`).
- `equal_weights_far : 1/(2(s+1)) <= sup_t |empCdf f t - Phi t|` for `f y = (1/sqrt s) sum_k sgn(eps k) h (w k) y`.

## Degenerate-value checks (by hand, plus mirror for (c))
- l = 0: `cos_gap` RHS 0 = LHS 0 (real arithmetic `0*(0-1)=0`); `exists_signing`, `conditional_converse` bound 0, trivially true. l = 1: `cos_gap` LHS 0, RHS `cos^(s-2)(1+cos 2x)/2 - cos^s = 0`; true with equality.
- t = 0: `avg_cos_shared` with `cos x ^ 0 = 1`, fine; empty singleton sums fine.
- m = 0 (`V 0` one element, `h = 1`, `dot = 0`): `sum_h_mul` 1 = 2^0; `card_dot_one` and all `u != 0` hypotheses vacuous; `pair_energy*`: both sides 0 (no `u != 0`) so `pair_energy_eq` needs `0 < m` (added hypothesis, else `exists ustar != 0` is false).
- s = 0: excluded by `1 <= s` in `cos_gap`, `exists_signing`, `conditional_converse`, `equal_weights*`. `avg_cos_indep`/`avg_cos_shared` are true for every real x and every s, so they carry no positivity hypothesis.
- `jump_lemma` for `alpha <= 0` is trivially true (sup is nonneg); `BddAbove` is part of the conclusion (|F - G| <= 1).
- `few_values` needs `1 <= n` (kept). `equal_weights` true for all s but stated with `1 <= s`.
Added hypotheses: `u != 0` (L2b, e, L3), `1 <= s`, `2l <= s`, `s <= S.card`, `0 < m` in `pair_energy_eq`, `1 <= n`.

## Deviations from the brief
1. `import Mathlib` (whole), not only `Mathlib.Tactic`: Probability/Gaussian modules are needed.
2. L2 (a), (b) are stated for every real scale `x` (stronger; the paper uses `x = 1/sqrt s`). (c), (e) use `xs`.
3. (e) is stated for the explicit row family `rows p u r : Fin (l+l+t) -> V m` (s := l+l+t, avoiding casts); L3 has `s` free, so its proof must set `t = s - 2l`.
4. Couplings are stated as `(Omega, P, U, Z)` with `IsCoupling` instead of a measure on `V x R`, because `V m` has no `MeasurableSpace` instance in Mathlib; equivalent (take `Omega = V x R`). `Omega : Type u` (universe-polymorphic); `Converse` is instantiated at `Type 0`.
5. L3 distinctness: single hypothesis `Function.Injective (Fin.append p (p . + u))` covers injectivity of `p` and pairwise distinctness of all 2l points.
6. `jump_lemma` includes `BddAbove` in its conclusion; `Phi` is `ProbabilityTheory.cdf (gaussianReal 0 1)`.
7. `pair_energy_eq` is a separate theorem (equality case), with `0 < m`.
8. Defs.lean `Converse` is a def (so `nonvacuity` can be stated at the 6/392 bound).

## Mirror (audit/lean/mirror.py, m <= 4, venv python)
```
L1 two_law checks: 6200
L2 (a),(b) instances: 92
L2 (c) instances: 10099  min ratio rhs/lhs (l>=2): 1.2207
L5 random T: 160
L4 few_values random f: 240
L4 equal_weights: 480
FAILURES: none
```

## CI
Run 49895869292 (commit a8-initial): success, about 4.5 min; `Build completed successfully (18262 jobs)`; only `declaration uses sorry` warnings and the Mathlib-module-system notice; all 23 audited declarations print `sorryAx` plus the three standard axioms (expected under ALLOW_SORRY); placeholder step non-fatal as designed. No compile errors, no statement fixes needed.
