# Lean prose-against-code check (read-only, 2026-12-16)

Method: read lean/GaussThreshold/*.lean statements, GaussThresholdAudit.lean, lakefile, manifest, Makefile, workflow, and compared with paper/main.tex (Formal verification paragraph), README.md, VERIFICATION.md, ADMISSION.md. I did not run `lake build` (no .lake in the tree); verdicts are from reading statements. grep finds no sorry, native_decide or axiom in lean/GaussThreshold.

## Sentence by sentence (paper paragraph)

1. "rows multiply as h_x h_u = h_{x+u} and are orthogonal": SUPPORTED (h_mul; sum_h_mul gives sum_y h_x h_z = 2^m if x=z else 0; no hypotheses).
2. "for u != 0 ... vanishes on half the columns and equals 2h_x on the other half": SUPPORTED (pair_sum_cancel for dot u y = 1, pair_sum_double for dot u y = 0, card_dot_one: 2*#{y: dot u y=1} = 2^m, needs u != 0).
3. "the resulting split ... into two column laws": SUPPORTED, loosely. two_law is a pointwise identity in y (if dot u y = 1 ... else ...); the laws appear only inside avg_cos_shared / exists_signing.
4. "the two sign rules give average values of cos X equal to cos^s beta and cos^{s-2l} beta (1+cos^l 2beta)/2": SUPPORTED (avg_cos_indep, avg_cos_shared; both hold for any real scale x, any rows; shared needs u != 0; beta = s^{-1/2} is only specialised in cos_gap/exists_signing; the paper defines beta = s^{-1/2} in Section 6.2). Note: Lean averages over signs and columns, as in the paper.
5. "differ by at least l(l-1)/(4s^2)": SUPPORTED with hypotheses 1 <= s, 2l <= s (cos_gap, at x = s^{-1/2}). The prose omits 1 <= s.
6. "E cos Z = e^{-1/2}": SUPPORTED (integral_cos_gaussian, gaussianReal 0 1).
7. Conditional converse sentence: SUPPORTED with one wording point. conditional_converse needs u != 0, injectivity of the 2l labels (disjoint pairs), p i and p i+u in S, 1 <= s, 2l <= s <= |S|; Converse gives a supported on S, sum a^2 = 1, |a_x| <= s^{-1/2}, the cosine gap l(l-1)/(8s^2), and the E|X_a - Z| bound under every coupling. The prose correctly does NOT claim exactly s entries of size s^{-1/2}. Coupling wording: Lean couples the uniform column U with Z (IsCoupling: U uniform on V m, Z standard normal, P probability) and quantifies over Type 0 probability spaces (Converse.{0}); the prose says "every coupling of X_a with Z". Equivalent for a finite column space but the equivalence and the Type 0 restriction are not in Lean.
8. Jump lemma: SUPPORTED, and Lean is more general (f any function on columns with an atom of mass >= alpha; G continuous with 0<=G<=1, not necessarily a distribution function; sup of |empCdf - G| is bounded and >= alpha/2).
9. "a sum with s equal weights is at distance >= 1/(2(s+1)) from Phi": SUPPORTED (equal_weights: at most s+1 values; few_values: 1/(2n); equal_weights_far; hypothesis 1 <= s; weights are +-1/sqrt s on any s rows w_k, signs eps arbitrary). The route is pigeonhole plus jump lemma, not the jump lemma alone.
10. Pair-energy identity: SUPPORTED (pair_energy: pairEnergy = sum over u != 0 of pairCount T u * avg(w h_u)^2, where avg is the paper's normalised inner product and pairCount counts ordered pairs of distinct labels with i+j=u).
11. "<M_T w,w> <= max c_u ||w||^2 with equality at a maximizing row": SUPPORTED modulo definition. pair_energy_le gives the inequality with maxPairCount (max over u != 0), pair_energy_eq (0 < m) gives a ustar with equality at w = h_ustar. M_T itself is not defined in Lean; <M_T w,w> = sum |<w,h_i h_j>|^2 is the paper's definition. The prose omits 0 < m.
12. "this is the statement ||M_T|| = 2 max_u L_u": OVERSTATED. Lean has no operator, no norm, no L_u, and does not show c_u = 2 L_u (ordered vs unordered pairs) or that the norm of a positive operator equals the maximum of its quadratic form.
13. Non-vacuity: SUPPORTED. nonvacuity: m = 3, S has 7 labels (all of F_2^3 except (1,1,1)), u = (1,0,0), l = 3, s = 7, g = 6/392.

## Not-formalized list: incomplete

Listed correctly: Lemma load, c(C), the W_2 bound in eq:atoms, sufficiency of Theorems 1 and 4, Corollary 5, Prop 7.3, Theorems 2 and 3. Missing:
- the passage from the L^1 coupling bound to W_2 in eq:cosgap (Lean stops at E|X-Z|);
- the "exactly s nonzero entries +-s^{-1/2}" clause of Theorem 1's converse (Lean gives only |a_x| <= s^{-1/2});
- the case split on alpha_C and the choice l = min(floor(s/2), L_u) (Lean takes l as given).
Nothing in the prose implies the bent sum, Section 6.3 or Lemma 3.1 is checked; no change needed.

## README

- Paragraph: "The random pair count (Lemma 6.1), the sufficiency directions and Theorems 2-4 are proved on paper only." OVERSTATED as a negative: the Kolmogorov half of Theorem 4's necessity (equal_weights_far) is Lean-checked. Also omits Corollary 5, Proposition 7.3, c(C) and the W_2 step.
  Replace with: "The random pair count (Lemma 6.1), the constant c(C), the W_2 form of the bounds, the sufficiency directions of Theorems 1 and 4, Corollary 5, Proposition 7.3 and Theorems 2 and 3 are proved on paper only."
- "in the cosine test and under every coupling": acceptable; prefer "and in L^1 under every coupling of the uniform column with a standard normal".
- "the pair-count identity behind the operator norm in Section 6.1": SUPPORTED (identity and the max bound; not the norm statement).
- "make lean (Lean 4 and Mathlib v4.36.0, fetched from the Mathlib cache)": mostly SUPPORTED. Makefile: `lake exe cache get && lake build GaussThreshold && lake env lean GaussThresholdAudit.lean`; lean-toolchain v4.36.0, lakefile rev v4.36.0, manifest inputRev v4.36.0 (rev fc4f59e5...). Imprecise: only compiled files come from the cache; Mathlib source is fetched by lake from git. Replace with "(Lean v4.36.0 and Mathlib v4.36.0, pinned in lean/lake-manifest.json; needs elan and network access; compiled Mathlib files come from its cache)". Also say that the command prints the axioms used.
- Table row "Theorem 1 and the Walsh converse | proved on paper; the deterministic steps of the converse are machine-checked": SUPPORTED. The row "Theorem 4, Cor 5, Prop 7.3 | proved on paper" omits the checked necessity piece; add "(the s+1-value necessity bound is machine-checked)".

## VERIFICATION.md, ADMISSION.md

No Lean claim, none that cannot be backed. VERIFICATION.md says "every theorem is proved on paper, and no claim depends on a computer check", which is true but silent on `make lean`. Suggest adding: "Run `make lean` to check the formalization in lean/ (see README)." ADMISSION.md: R1 PENDING, no Lean mention; consistent.

## Terms

Paper paragraph uses paper terms (h_x, c_u(T), L_u, M_T, beta). Lean-only names (two_law, Converse, pairCount) do not appear. Fine.

Verdict: FIXES NEEDED (item 12 overstatement, incomplete not-formalized list, README Theorems 2-4 sentence, coupling wording, make lean wording, optional 1 <= s and 0 < m hypotheses).

## Second check (16 December 2026)

Method: statements read from lean/GaussThreshold/*.lean, GaussThresholdAudit.lean, lake-manifest.json, lakefile.toml, Makefile, .github/workflows/lean.yml, before this file was read. `lake build` not run; no placeholder, `native_decide` or `axiom` found by grep. Hypotheses abbreviated: u != 0, 1 <= s, 2l <= s <= |S|, `p` pairs injective (append), p i, p i + u in S.

| Claim (paper / README / VERIFICATION) | Verdict | Declaration, hypotheses |
|---|---|---|
| h_x h_u = h_{x+u}; orthogonal | SUPPORTED | h_mul, sum_h_mul (no hypotheses) |
| pair sum vanishes / doubles on half the columns | SUPPORTED | pair_sum_cancel, pair_sum_double, card_dot_one (u != 0) |
| split into two column laws | SUPPORTED | two_law is pointwise in y; laws used inside avg_cos_shared |
| averages cos^s, cos^{s-2l}(1+cos^l 2b)/2; gap >= l(l-1)/(4s^2) | SUPPORTED | avg_cos_indep, avg_cos_shared (u != 0), cos_gap (1 <= s, 2l <= s) |
| E cos Z = e^{-1/2} | SUPPORTED | integral_cos_gaussian |
| conditional converse, cosine and coupling bounds | SUPPORTED | conditional_converse = Converse.{0}; couples uniform column U with Z over Type-0 probability spaces; gives sup-norm <= s^{-1/2}, not exactly s entries |
| jump lemma, 1/(2(s+1)) | SUPPORTED | jump_lemma, few_values, equal_weights_far (1 <= s; any s rows, any signs; Walsh rows only) |
| pair-energy identity, max bound, equality | SUPPORTED | pair_energy, pair_energy_le, pair_energy_eq (0 < m); c_u = ordered pairCount; M_T, L_u, operator norm not in Lean |
| "passage to the operator norm is on paper" | SUPPORTED | honest; c_u(S)=2L_u is a paper step |
| m=3, three pairs, s=7 | SUPPORTED | nonvacuity |
| README "make lean" wording, table row | SUPPORTED | Makefile; manifest rev fc4f59e5, inputRev v4.36.0 |
| VERIFICATION: CI run 49906480734, commit 859f0bd | UNVERIFIED here | recorded only in lean/rounds/round1-review.md; no .git; workflow script matches the "no placeholders" claim |
| Paper opening: "necessity of s -> infinity" | OVERSTATED (minor) | only the Kolmogorov bound for Walsh rows is checked; the W_2 bound (eq:atoms) is paper-only |
| Paper: "at distance at least 1/(2(s+1)) from Phi" | OVERSTATED (minor) | metric unnamed; Lean is Kolmogorov (sup of CDF difference) |
| README not-formalized list "Theorem 4 with Corollary 5 and Proposition 7.3" | OVERSTATED (minor) | Theorem 4's Kolmogorov converse for Walsh rows is Lean-checked (equal_weights_far); only its sufficiency is paper-only |

Not-formalized lists: complete (paper and README together cover Lemma load, choice of l, weight shape, L^1-to-W_2 step, c(C), eq:atoms, sufficiency of Theorems 1 and 4, Corollary 5, Proposition 7.3, Theorems 2 and 3). No claim of Gaussian density bound, Lemma 3.1 or bent sums is made.

First-check fixes: item 12 (norm equality) RESOLVED; missing not-formalized items RESOLVED; README Theorems 2-4 sentence RESOLVED except the Theorem 4 point above; coupling wording RESOLVED (now "coupling of a uniform column y with Z"; Type-0 restriction is immaterial for finite column space, not stated); `make lean` wording RESOLVED; hypotheses 1 <= s and m >= 1 RESOLVED.

Fixes (all wording, none blocking correctness):
1. Paper: "of the necessity of $s\to\infty$" -> "of the Kolmogorov form of the necessity of $s\to\infty$ for Walsh rows".
2. Paper: "is at distance at least $1/(2(s+1))$ from $\Phi$" -> "is at Kolmogorov distance at least $1/(2(s+1))$ from $\Phi$".
3. README: "and Theorem 4 with Corollary 5 and Proposition 7.3" -> "the sufficiency direction of Theorem 4, Corollary 5 and Proposition 7.3".

Verdict (second check): FIXES NEEDED

## Coordinator dispositions of the second check (16 December 2026)

1. Paper opening now reads "the Kolmogorov form of the necessity of $s\to\infty$ for Walsh rows". Fixed.
2. Paper now says "at Kolmogorov distance at least $1/(2(s+1))$". Fixed.
3. Not applied. Theorem 4 concerns arrays satisfying condition (H), and Walsh matrices never satisfy (H) (the product of rows $x$ and $x+u$ is row $u$). The Lean bound for equal weights on Walsh rows is therefore not an instance of Theorem 4, and "Theorem 4 … proved on paper only" in the README is accurate.
4. The CI run 49906480734 at commit 859f0bd is recorded in `lean/rounds/round1-review.md` and `VERIFICATION.md`; the run on `main` after the merge is added to `VERIFICATION.md` when it exists.

Verdict: PASS after the coordinator dispositions above; the two remaining fixes were wording only, applied exactly as the second check proposed, and the third was declined with the reason given.

## Abstract sentence check (16 December 2026)

Sentence under test (paper/main.tex line 48, README line 11): "Lean 4 checks the deterministic steps of the Sylvester--Walsh converse; the probabilistic steps and the sufficiency direction are proved on paper."

**(1) Overreach.** Yes, mildly. "The deterministic steps" reads as all of them, but the paper's own Formal verification paragraph lists deterministic steps that Lean omits and that are neither probabilistic nor sufficiency: the choice l = min(floor(s/2), max L_u) (Section 6.2); the shape of the weights (exactly s entries +-s^{-1/2}); the step from E|X-Z| to W_2 in eq:cosgap; the W_2 half of eq:atoms; the case split on alpha_C s and the algebra giving c(C) = 3 alpha_C^2/64; and the passage from c_u(S) = 2L_u to the operator norm in 6.1 (L_u, M_S and the norm are not in Lean). Only Lemma 6.1 is probabilistic. The abstract has no list, so a reader cannot recover the gaps there. The body paragraph and README line 50 are accurate because each names the gaps.

**(2) "The sufficiency direction."** Misleading. Theorems 1 and 4 both have sufficiency directions, and both are paper-only. Theorems 2 and 3 (signed sums, cyclic gap) are not formalized and are not covered by either phrase. Lean's Kolmogorov bound for equal Walsh weights also is not an instance of Theorem 4 (Walsh fails condition H), so the singular does not map onto one theorem.

**(3) Consistency.** The opening of the Formal verification paragraph says "the deterministic steps of the Walsh converse" with the same overstatement, but its closing list repairs it. The README table row ("the deterministic steps of the converse are machine-checked") has the same pattern. Replacing "the" by "core" in both would align them.

**Proposed replacement (29 words):** "Lean 4 checks the core deterministic steps of the Sylvester--Walsh converse. The probabilistic steps, the remaining steps of the converse, and all other results are proved on paper."

Verdict (abstract sentence): FIXES NEEDED

## Coordinator disposition of the abstract sentence check (16 December 2026)

Fixed with author approval. The abstract and README sentence now reads "Lean 4 checks the comparison of two sign rules behind the Sylvester–Walsh converse; the rest of the converse and the other results are proved on paper." The checker's proposal "core deterministic steps" was not used, since "core" is a judgment the reader cannot check. The paper paragraph now opens "of the following deterministic steps of the Walsh converse" and the README paragraph "checks these deterministic steps of the Walsh converse:", each followed by the list of checked steps and the list of steps proved on paper only.

Verdict (abstract sentence, after disposition): PASS.

## Round 2 check (16 December 2026)

Compared with `lean/GaussThreshold/Moments.lean` (no `sorry` found by grep). `blockP` is the block law of the proof: `±t` each with mass `r/(2t^2)`, `0` with mass `1-r/t^2`, divided by `sliceCard` (uniform on the slice); `Admissible t` is `t>=4`, even, `3∤t`.

| Item | Verdict | Declaration, hypotheses |
|---|---|---|
| Paper/README: block law is a probability distribution | SUPPORTED | `block_prob` (Admissible t) |
| "every product of between one and four distinct coordinates has mean zero" | SUPPORTED | `moment_zero` (1<=|A|<=4); `block_matches_indep` is the form with the uniform mean, |A|<=4 (empty set gives total mass 1). README "every moment of order at most four" is a set-product statement; repeats reduce by `sgn^2=1` only on paper (minor) |
| "coordinates and products of distinct pairs orthonormal" | SUPPORTED | `block_rows_orthonormal`; `block_pair_orthonormal` (i≠j, k≠l, value 1 iff {i,j}={k,l}) |
| "sum vanishes with probability 2/3-2/(3t^2)" | SUPPORTED | `block_atom` |
| "distribution function of the sum divided by √r at Kolmogorov distance >= 1/3-1/(3t^2) from Φ" | SUPPORTED | `block_far` via `jump_lemma_gen`; `blockCdf` is the cdf of `ssum/√blockLen` under `blockP`; Φ is the Mathlib cdf of `gaussianReal 0 1` |
| "instance t=4, r=6 meets the hypotheses" | SUPPORTED | `block_nonvacuity`: `Admissible 4`, `blockLen 4 = 6`, atom 5/8 |
| Paper on-paper list | SUPPORTED, complete | independence across blocks, realization by columns, complete block in a sample, comparison array, W_2 bound, Theorems signed/cyclic/criterion all named |
| README on-paper list | SUPPORTED, complete | "parts of Proposition 7.4 beyond a single block" covers the same items (incl. W_2 step); Theorem 6 named |
| README table row, "moment computation for one block" | SUPPORTED but narrow | Lean also checks the atom and Kolmogorov distance; "finite computation" would be exact |
| Abstract Lean sentence | OVERSTATED (on-paper side) | "the other results are proved on paper" is false for the single-block part of Proposition 7.4 (`block_*`), and the sentence names only the sign-rule comparison although Lean checks far more (already accepted in the earlier check as a deliberate narrow claim) |

Fixes:
1. Abstract and README sentence: "Lean 4 checks the comparison of two sign rules behind the Sylvester–Walsh converse and the finite computation for one block of the Proposition 7.4 example; the rest of the converse and the other results are proved on paper."
2. Optional, README table: "the finite computation for one block of Proposition 7.4 is machine-checked in Lean 4".

Verdict (round 2): FIXES NEEDED

## Coordinator disposition of the round 2 check (16 December 2026)

The abstract's Lean sentence was moved to the end of the fourth paragraph and now reads "Lean 4 checks the comparison of two sign rules behind the Sylvester–Walsh converse and the moment computation behind the nearly linear examples; the rest is proved on paper." (author-approved; same in the README introduction). The optional change "moment computation" to "finite computation" in the README table was not applied; "moment computation" is the more specific phrase.

Verdict (round 2, after disposition): PASS.
