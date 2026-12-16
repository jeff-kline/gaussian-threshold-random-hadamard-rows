# Lean round 2: report (prover lane, Claude Sonnet 5.5)

All nine pinned declarations in `GaussThreshold/Moments.lean` are proved: blockLen_spec, block_prob, block_matches_indep,
block_rows_orthonormal, block_pair_orthonormal, block_atom, jump_lemma_gen, block_far, block_nonvacuity.
`lean/ALLOW_SORRY` is removed (strict check). No sorry/admit/native_decide/axiom in `lean/GaussThreshold`; every audited
declaration depends only on `propext`, `Classical.choice`, `Quot.sound`.

## Statements
Unchanged. The nine theorem statements (text up to `:= by`) and the definitions `ssum`, `sliceCard`, `Admissible`, `blockLen`,
`blockP`, `blockCdf` were compared with commit ff7ccc9 by whitespace-normalized text comparison: identical.
Syntax fixes to pinned statements: none. In the proof of `block_far` the Mathlib lemmas are written
`ProbabilityTheory.cdf_nonneg` / `ProbabilityTheory.cdf_le_one` (proof text only).

## Method
Single module (no Wip library: Lean reports every failing declaration in one file). CI was the only compiler.
Route: `mom g A k = sum_x g(J x) J(x)^k prod_{i in A} sgn(x i)`; exchangeability `mom_exch` (permutation extending a bijection
of index sets); recursion `mom_rec` from `J * prod_A = sum_{i in A} prod_{A\i} + sum_{i notin A} prod_{A+i}`; symmetry `mom_odd`
(flip all signs); `sum_bw` (closed form of any function of J under the block law); `chain_gen` solves the six linear equations
(r >= 4) giving mom = 0 for |A| = 2 and 4 from E J^2 = r, E J^4 = r t^2, t^2 = 3r - 2. Pair orthonormality uses
`prod_mul_prod_sgn` (product over symmetric difference). `jump_lemma_gen` copies the round-1 `jump_lemma` argument.

## Helpers added (all in Moments.lean)
sgn_sq, sgn_not, flipS, flipS_involutive, ssum_flip, sliceCard_neg, sum_ite_ssum, exists_ssum, sliceCard_ne_zero, slice_exists,
cT, c0, bw, blockP_eq, bw_t, bw_negt, bw_zero, bw_other, t_pos, bw_neg, cT_nonneg, c0_nonneg, bw_nonneg, sum_bw, mom,
exists_perm_image, mom_exch, mom_succ, mom_rec, mom_odd, sum_prod_sgn, mean_prod_zero, mean_prod_empty, chain_gen, mom_empty,
chain, moment_zero, psd, prod_mul_prod_sgn. `GaussThresholdAudit.lean` is unchanged.

## Runs
| run | content | minutes | outcome |
|---|---|---|---|
| 49926600583 | full first attempt, ALLOW_SORRY present | ~4 | two errors (unqualified `cdf_nonneg`, `cdf_le_one` in block_far); all else compiled |
| 49927462869 | qualified names | ~6.5 | green, all 32 audited declarations standard axioms (development mode) |
| 49928966598 | ALLOW_SORRY removed, strict mode | ~5 | green: "No placeholders found; every audited declaration uses only the standard axioms." |

No declaration failed in 3 consecutive runs.
