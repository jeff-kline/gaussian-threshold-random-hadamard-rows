# Round 0 statement review (orchestrator, Opus 5.5, 16 December 2026)

Checked against runs 49895869292 and 49896979670 (green, `sorry` bodies under ALLOW_SORRY).

Verdict: statements ACCEPTED for round 1.

- Defs: `h`, `avg`, `mean`, `rows`, `empCdf`, `Phi = cdf (gaussianReal 0 1)`, `IsCoupling`, `pairCount` (ordered pairs, so it is 2 L_u), `maxPairCount`, `pairEnergy`, `Converse` match the paper's objects.
- L1 `two_law`, `pair_sum_cancel`, `pair_sum_double`, `card_dot_one`, `sum_h_mul`: correct, no hidden hypotheses.
- L5 `pair_energy` (identity), `pair_energy_le` (Parseval: the sum over u of avg(w h_u)^2 is avg(w^2)), `pair_energy_eq` (0 < m): together they say the norm of M_T is 2 max L_u. Correct, including T empty.
- L2 (a), (b) hold for every real x; (b) needs u ≠ 0 (half the columns). (c) is checked at l = 0, 1, where both sides are 0. (e) shared-sign signings are full sign vectors equal on indices i and l + i. (f): the integral is finite because f(U) is bounded and Z is Gaussian, so the Bochner-integral convention does not make it vacuous.
- L3 `conditional_converse`: injectivity of `Fin.append p (p · + u)` gives the 2l distinct points. `Converse.{0}` quantifies over couplings on `Type`-valued spaces; this suffices for W1 and hence for W2 at least g. Record this as a fidelity note, not a defect.
- L4: `jump_lemma`, `few_values`, `equal_weights`, `equal_weights_far` match the paper's bounded-s bound 1/(2(s+1)).
- Non-vacuity: m = 3, u = e1, base points 0, e2, e3, S of 7 elements, s = 7, bound 6/392; hypotheses by `decide +kernel`.
