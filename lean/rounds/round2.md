# Round 2 plan (orchestrator, Opus 5.5, 16 December 2026)

Scope (author-approved "attempt lean as you propose"): the finite part of Proposition 7.4.
Pinned statements in `GaussThreshold/Moments.lean`: blockLen_spec, block_prob (item 1),
block_matches_indep (item 2), block_rows_orthonormal and block_pair_orthonormal (item 3),
block_atom and block_far via jump_lemma_gen (item 4), block_nonvacuity (t = 4).
Stays on paper: independence across blocks and leftover labels, realization by a column list,
the complete block in a typical sample, Theorem 6.

Rules: pinned statements may not change (syntax-only elaboration fixes allowed, each reported);
no sorry/admit/native_decide/axiom at the end; standard axioms only; remove ALLOW_SORRY when done.
Fallback if the general identity stalls (3 consecutive failing runs on one declaration): report;
the orchestrator decides whether to pin a t = 4 instance proved by `decide`.
