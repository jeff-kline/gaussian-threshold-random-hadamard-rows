# Lean round 1: proofs of all pinned declarations

All 23 pinned declarations (Walsh, Cosine, Necessity, Theorems) are proved; `lean/ALLOW_SORRY` is removed and the strict
placeholder/axiom check passes. Every pinned theorem depends only on `propext`, `Classical.choice`, `Quot.sound`.

## Statements
Unchanged. Statement texts of all pinned theorems were compared with the round-0 commit b42fefa (script, whitespace
normalized): identical (the only reported difference is a parser artifact for `h_mul`, whose proof is now a term).
`Defs.lean` and `GaussThresholdAudit.lean` are unchanged. Additions: new module `GaussThreshold/Basic.lean` (helper lemmas
on `ZMod 2`, `dot`, `h`, `sgn`; imported by `Walsh.lean`) and helper lemmas inside the other modules.

## Method
CI is the only compiler. During development proofs lived in `lean/Wip/` (a second library `GaussWip`, each module importing the
sorry-stated lib modules) so a failing proof in one file did not hide errors in the others; once green the files replaced
the lib modules and `Wip/` was deleted.

## Runs
| run | content | minutes | outcome |
|---|---|---|---|
| 49901624473 | Basic, Walsh, Cosine, Necessity, Theorems as Wip modules | ~5 | main green; Basic, Walsh compile; errors in Cosine (5), Necessity (1), Theorems (3) |
| 49903214864 | Basic+Walsh promoted; fixes | ~5.5 | Cosine, Necessity compile; one error left in Theorems |
| 49904464355 | fix `hbound` | ~5 | all Wip modules compile |
| 49905593184 | all merged, strict mode | ~4 | green, no placeholders, standard axioms only |

No declaration failed in 3 consecutive runs (the stall rule was never close).

## Per-declaration status
Walsh: h_mul, h_sq, sum_h_mul, card_dot_one, pair_sum_cancel, pair_sum_double, two_law, pair_energy, pair_energy_le,
pair_energy_eq: proved (first run). Cosine: avg_cos_indep, avg_cos_shared, cos_gap, integral_cos_gaussian, exists_signing,
coupling_lower: proved. Necessity: jump_lemma, few_values, equal_weights, gaussian_cdf_continuous, equal_weights_far: proved.
Theorems: conditional_converse, nonvacuity: proved (nonvacuity via `decide +kernel` hypotheses).
