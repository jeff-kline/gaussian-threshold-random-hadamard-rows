# Lean statement-fidelity audit, 2026-12-16

**Verdict: PASS.** Every Lean statement is EQUAL to its paper source or is a justified WEAKER/STRONGER variant with the exact scope stated below. I found no statement that is false as written, none that the Bochner or `iSup` conventions make vacuous, and no hypothesis that cannot be met.

- Lean read: worktree `gaussian-threshold-random-hadamard-rows-lean`, branch `lean`, commit `d79c084` ("Lean round 0 report"), files `lean/GaussThreshold/{Defs,Walsh,Cosine,Necessity,Theorems}.lean`. The commit was unchanged when this file was written. The only untracked file was `lean/rounds/round0-review.md`.
- Paper read: `gaussian-threshold-random-hadamard-rows_release/paper/main.tex`, working tree (uncommitted on top of `3f7dc19`), blob `c48b456c`. Sections read: §1 (Theorem 1, Theorem 2, the W2/Kolmogorov paragraph), §3 (`M_S`), §6.1 (`L_u`, `lem:load`), §6.2 (`eq:cosgap`, `eq:atoms`, assembly, `eq:walshlimit`), §6.3.
- Proofs were ignored. Only statements were audited.

## Numerical checks

Script: `[local scratch path redacted]`. It ran in `~/.venvs/claude` on one core under `nice`.

- **`cos_gap`.** Checked for all `1 ≤ s ≤ 400` and `0 ≤ l ≤ s/2`. The minimum slack is `-2e-16`. This is floating-point noise at `l ∈ {0,1}`, where the two sides are exactly equal (both are 0).
- **`avg_cos_indep` and `avg_cos_shared`.** Checked exactly, by enumerating every signing, on 300 random instances with `m ≤ 4`, `s ≤ 11` and repeated rows allowed. The maximum error is `7e-15`.
- **`exists_signing`.** On the same 300 instances, repeated rows included, there were 0 failures.
- **`nonvacuity`.** In the `m = 3` instance, the best signing gives `|avg cos − e^{-1/2}| = 0.0968`. The claimed bound is `g = 6/392 = 0.0153`, so the statement is true, with slack of about 6×.
- **`equal_weights_far`.** On 300 random instances with `m ≤ 4` and `s ≤ 8`, the minimum slack over `1/(2(s+1))` is `0.083`.

## Table

| Lean declaration | Paper sentence or equation it formalizes | Verdict | Reason |
|---|---|---|---|
| `V m`, `dot`, `h` (Defs) | §6: "index rows and columns by $\F_2^m$ and put $h_x(y)=(-1)^{x\cdot y}$" | EQUAL | `h x y = if dot x y = 0 then 1 else -1` matches the paper's definition. Rows and columns are both `Fin m → ZMod 2`. When `m = 0` there is one row and one column, and the `hu : u ≠ 0` hypotheses exclude that case wherever it matters. |
| `avg` (Defs) | §1.1: "Regard them as random variables on a uniform column. Write $\E$ …" | EQUAL | `avg f = (2^m)⁻¹ Σ_y f y` is the uniform column expectation. `mean` is the same average over a sign space. |
| `xs s = 1/√s` (Defs) | §6.2: "$\beta=s^{-1/2}$" | EQUAL | When `s = 0` the value is `1/0 = 0` in Lean. Every statement that uses `xs` assumes `1 ≤ s`. |
| `rows p u r` (Defs) | §6.2: "Take $l$ … pairs $\{x,x+u\}$ … complete them arbitrarily to $s$ selected labels" | EQUAL | The row list is laid out as `p`, then `p+u`, then the singletons `r`, so `s = l+l+t`. Distinctness is not built in. It enters only in `conditional_converse`, through `hdist`. |
| `empCdf` (Defs) | §1.1: "$\PP(X_a\le t)$ is the fraction of columns on which $X_a\le t$" | EQUAL | The convention is `≤ t`, with the uniform column measure. |
| `Phi` (Defs) | "the normal distribution function $\Phi$" | EQUAL | `cdf (gaussianReal 0 1)`. Mathlib's `cdf μ x = (μ (Iic x)).toReal`, which is the `≤` convention. |
| `IsCoupling` (Defs) | §1.1: "$W_2$ … infimum … over pairs $(U,V)$ with the two given laws". §6.2: "every coupling of $X$ with $Z$" | DIFFERENT (equivalent for this use) | Lean couples the **uniform column** `U` with `Z`, not `X_a` with `Z`. Every coupling of the uniform column with `Z` induces a coupling of `X_a = f(U)` with `Z`. Conversely, every coupling π of `Law(X_a)` with `N(0,1)` lifts to a coupling of `U` with `Z` on `Ω = V m × ℝ`, which lives in `Type 0`: set `P = Σ_v 2^{-m} δ_v ⊗ π(dz ∣ X = f v)`. Because `X_a` has finitely many atoms of positive mass, this conditioning is elementary. So "∀ coupling `(U,Z)`, `E|f(U)−Z| ≥ g`" ⇔ `W₁(Law X_a, N) ≥ g`, and `W₁ ≥ g` gives `W₂ ≥ g` by Cauchy–Schwarz. The fields are satisfiable (take the product measure on `V m × ℝ`). `measU` together with finiteness makes `f ∘ U` measurable. |
| `Converse S s g` (Defs) | Thm 1: "$\mathcal A_s(S)=\{a:\operatorname{supp}a\subseteq S,\ \|a\|_2=1,\ \|a\|_\infty\le s^{-1/2}\}$", together with `eq:cosgap` "$W_2(\Law(X),\Nor)\ge l(l-1)/(8s^2)$" | WEAKER (justified) | The admissible-set clauses match the paper exactly. The cosine clause and the coupling clause deliver `W₁` and hence `W₂ ≥ g`, by the lift above. It does **not** record the extra claim in Thm 1 and §6.2 that "One may take exactly $s$ nonzero entries, each $\pm1/\sqrt s$". The **universe** `Converse.{0}` quantifies only over `Ω : Type 0`. That is weaker than quantifying over all universes, but it loses nothing for W₁/W₂ because the lifting space is in `Type 0`. **Bochner:** `|f(U) − Z| ≤ max|f| + |Z|` and `Z ∈ L¹`, so the integral is always a genuine integral. Non-integrability would in any case make the clause false for `g > 0`, not vacuous. |
| `pairCount T u` (Defs) | §3: "The pairs are ordered … each diagonal entry counts the ordered pairs giving that character". §6.1: "$L_u$ count the pairs contained in $S$" | EQUAL (ordered) | Lean counts **ordered** pairs `i ≠ j` with `i + j = u`, so for `u ≠ 0`, `pairCount = 2 L_u`. Lean does not define `L_u`, and the factor-2 identity is not stated. It is immediate: the ordered pairs are `(x, x+u)` with `x, x+u ∈ T`. |
| `maxPairCount` (Defs) | §6.1: "$\|M_S\|=2\max_{u\ne0}L_u$" | EQUAL | `sup` over `u ≠ 0` of `pairCount` equals `2 max L_u`. When `m = 0` the index set is empty and the `sup` is 0. The paper has no `m = 0` case. |
| `pairEnergy T w` (Defs) | §3: "$M_S=\sum_{i\ne j\in S}(h_ih_j)\otimes(h_ih_j)^*$" | EQUAL (quadratic form) | `pairEnergy T w = ⟨M_T w, w⟩`, using the probability inner product `⟨w,g⟩ = E wg`. Lean never builds the operator. Because `M_T` is positive semidefinite (a sum of `g⊗g*`), its operator norm equals the supremum of this form over `E w² ≤ 1`. |
| `h_mul`, `h_sq` (Walsh) | §1: "In a Walsh matrix the product of any two rows is another row" | EQUAL | Standard facts. |
| `sum_h_mul` (Walsh) | §1.1: "$\E h_ih_j=\ones_{\{i=j\}}$" | EQUAL | The statement is the unnormalized orthogonality `Σ_y = 2^m δ`. When `m = 0` it holds as `1 = 2^0`. |
| `card_dot_one` (Walsh) | §6.2: "Half the columns see no pairs and half see doubled pairs" | EQUAL | Requires `u ≠ 0`. |
| `pair_sum_cancel`, `pair_sum_double`, `two_law` (Walsh) | §6.2: "the pair contribution in column $y$ is $\pm\beta h_x(y)(1+h_u(y))$. There are exactly two column laws over these signs" | EQUAL | These are pointwise column identities. No `u ≠ 0` hypothesis is needed, and none is used. |
| `pair_energy` (Walsh) | §3: "In a Walsh system this operator is diagonal in the character basis, and each diagonal entry counts the ordered pairs giving that character" | EQUAL | `⟨M_T w,w⟩ = Σ_{u≠0} pairCount(u)·ŵ(u)²`. |
| `pair_energy_le` + `pair_energy_eq` (Walsh) | §6.1: "$\|M_S\|=2\max_{u\ne0}L_u$" | EQUAL (via the quadratic form) | `le` gives `≤` by Parseval. `eq` gives attainment at `w = h_{u*}`, where `avg (h²) = 1`. Attainment needs `0 < m` (a nonzero `u*` must exist). Together they are the norm identity for a PSD operator. The bridge `pairCount = 2L_u` is not stated (see `pairCount`). |
| `avg_cos_indep` (Cosine) | §6.2: "Under rule (A) every column gives $\cos^s\beta$ … $E_A=\cos^s\beta$" | STRONGER (true) | It holds for every real `x`, for any rows (repeats allowed), and at `s = 0`. Verified exactly by enumeration. |
| `avg_cos_shared` (Cosine) | §6.2: "$E_B=\cos^s\beta\,\frac{(1+t)^l+(1-t)^l}2$", stated before the `tan` substitution as "$\cos^{s-2l}\beta\cos^l2\beta$" / "$\cos^{s-2l}\beta$" | STRONGER (true) | Stated in the pre-substitution form `cos^t x (1+cos^l 2x)/2`, for any real `x` and any `p, r` (repeats allowed), with `u ≠ 0`. Correctly reduces to `cos^t x` when `l = 0`. The `tan` rewrite is internal to the proof of `cos_gap`. |
| `cos_gap` (Cosine) | §6.2: "$E_B-E_A\ge\cos^s\beta\binom l2t^2\ge\frac{l(l-1)}{4s^2}$" | EQUAL | Hypotheses are `1 ≤ s` and `2l ≤ s`. `s − 2l` is natural-number subtraction, which is safe under `hl`. At `s = 1`, `tan²β ≈ 2.43 > 1`, so `1 − t < 0`. The even-power expansion still gives the bound. The two sides are equal for `l ∈ {0,1}`. Checked numerically for `s ≤ 400`. |
| `integral_cos_gaussian` (Cosine) | §6.2: "Since $\E\cos Z=e^{-1/2}$" | EQUAL | `cos` is bounded, so the integral is genuine. |
| `exists_signing` (Cosine) | §6.2: "So some signing in that rule has $\lvert\E\cos X-e^{-1/2}\rvert\ge l(l-1)/(8s^2)$" | STRONGER (true) | Neither distinctness nor membership in `S` is assumed, because the averaging argument does not need them. Verified on 300 random instances, repeats included. The signing is over all `s` rows (`Fin (l+l+t) → Bool`). The rule-(A)/(B) witness is one such signing. |
| `coupling_lower` (Cosine) | §6.2: "Since $\cos$ is $1$-Lipschitz, every coupling of $X$ with $Z$ has $\E\lvert X-Z\rvert$ at least this much" | EQUAL (couplings of `U`; see `IsCoupling`) | The integrand is integrable, so the Bochner convention is not triggered. |
| `jump_lemma` (Necessity) | Implicit in `eq:atoms`: "Its distribution function is constant between consecutive atoms …" | STRONGER (true) | `G` is any continuous function with values in `[0,1]`. It need not be a cdf. An atom of mass `≥ α` forces `sup ≥ α/2`, using the left limit at the atom. The `BddAbove` conjunct makes the real `⨆` meaningful. If the set were unbounded, `⨆ = 0` would make the conclusion false, not vacuous. |
| `few_values` (Necessity) | `eq:atoms` (first half): "Let $\nu$ be a law with at most $s+1$ atoms … Kolmogorov distance at least $1/(2(s+1))$" | STRONGER in `G`; restricted to column laws | It holds for any continuous `G` with values in `[0,1]`, and follows from pigeonhole plus `jump_lemma`. That is a different proof route from the paper's interval-mass argument, with the same bound. It covers laws of functions on `V m`, not arbitrary atomic `ν`. For the paper's use that is enough. |
| `equal_weights` (Necessity) | §6.2: "applied to any sum with $s$ equal weights" (at most `s+1` values) | EQUAL | True for any rows. `hs` is not needed. |
| `gaussian_cdf_continuous` (Necessity) | "since the normal distribution function $\Phi$ is continuous" | EQUAL | — |
| `equal_weights_far` (Necessity) | `eq:atoms`: "$\sup_t\lvert\nu(-\infty,t]-\Phi(t)\rvert\ge\frac1{2(s+1)}$" | EQUAL (Kolmogorov half only) | Specialized to equal-weight Walsh sums. The **W₂ half**, "$W_2(\nu,\Nor)\ge\frac{\sqrt\pi}{4(s+1)}$", is **not** formalized. |
| `conditional_converse` (Theorems) | §6.2: "Take $l=\min(\lfloor s/2\rfloor,L_u)$ of its pairs … complete them arbitrarily to $s$ selected labels", then `eq:cosgap` | WEAKER (justified; deterministic part only) | The hypotheses are: `l` distinct pairs of the `u`-matching (`hdist` injective on `p ++ (p+u)`) inside `S`, `u ≠ 0`, `1 ≤ s`, `2l ≤ s ≤ |S|`. The conclusion is `Converse.{0} S s (l(l−1)/(8s²))`. This is the paper's deterministic step for a **given** `l`. The choice of `l` from `max L_u`, the probability, and the "exactly `s` entries `±1/√s`" shape are outside it. The statement is true: take `t = s − 2l` further labels from `S`, which `hSs` permits, and apply `exists_signing` and `coupling_lower`. Edge cases: when `l ∈ {0,1}` the bound is 0, which is trivially true. `S = ∅` or `m = 0` makes the hypotheses unsatisfiable, so the statement is vacuous there, which is correct. |
| `nonvacuity` (Theorems) | — (an instance) | EQUAL | With `m = 3`, `u = e₁`, `p = (0, e₂, e₃)` and singleton `e₂+e₃`, `S` has 7 elements. The six pair labels are distinct and lie in `S`. `s = 7 = |S|`, `2l = 6 ≤ 7`, `g = 3·2/(8·49) = 6/392`. Every hypothesis of `conditional_converse` is met, and the conclusion is numerically true (best `0.0968 ≥ 0.0153`). |

## Edge cases summarized

- **`m = 0`.** No `u ≠ 0` exists, so `card_dot_one`, `avg_cos_shared`, `exists_signing` and `conditional_converse` are vacuous there. The unconditional statements (`sum_h_mul`, `few_values`, `equal_weights_far`) are true at `m = 0`.
- **`l = 0` or `l = 1`.** The bound `l(l−1)/(8s²)` is 0, and `cos_gap` holds with equality.
- **`t = 0`.** Covered (`Fin 0`).
- **`s = 1`.** Covered. `β = 1 < π/2` and `cos β > 0`.
- **`S` empty.** Excluded by `1 ≤ s ≤ |S|`.
- **`u = 0`.** Excluded wherever it matters (`hu`). When `l ≥ 1`, `hdist` excludes it independently.

## Paper claims the formalization does NOT cover

1. **Lemma `lem:load`.** The claim "with high probability $\max L_u\ge D/128$" is not formalized. Nor is any probabilistic statement.
2. **Lemma `lem:operator`.** The bound `‖M_S‖ ≤ 32K²D` and `eq:opbound` are not formalized.
3. **Sufficiency in Thm 1 (`eq:main`).** All of §§2–5 and §7 are outside the formalization.
4. **The Thm 1 converse as stated.** The probabilistic statement and the constant `c(C) = 3α_C²/64` are not formalized. Missing pieces are the case split on `α_C s ≥ 4`, the choice `l = min(⌊s/2⌋, L_u)`, and the inequality `l − 1 ≥ α_C s/2`.
5. **The W₂ half of `eq:atoms`.** The bound "$W_2(\nu,\Nor)\ge\sqrt\pi/(4(s+1))$" is not formalized. The bounded-`s` branch of the Thm 1 converse uses it. Lean has only the Kolmogorov half.
6. **"One may take exactly $s$ nonzero entries, each $\pm1/\sqrt s$."** The proof constructs such entries, but `Converse` does not record their shape.
7. **The equivalence of `W₂` and Kolmogorov distance at second moment 1, and "the converse also holds for this distance".** Not formalized.
8. **Theorem 2.** None of it is formalized: `eq:walshlimit` (triangular-array CLT), the sparse `κ` limits, and §6.3 (bent signing, positive density).
9. **Theorem 3 and §§8–10.** Not formalized.
10. **The `W₁ → W₂` step and the lift from couplings of `X` to couplings of `U`.** These are paper-side reasoning. Lean states the bound over couplings of the uniform column.

### Prose suggestions

- For `conditional_converse`, suggested wording: "Lean verifies, for every $l$ disjoint pairs with a common nonzero shift inside $S$ and every $2l\le s\le|S|$, that some $a\in\mathcal A_s(S)$ has $\lvert\E\cos X_a-e^{-1/2}\rvert\ge l(l-1)/(8s^2)$ and $\E\lvert X_a-Z\rvert\ge l(l-1)/(8s^2)$ under every coupling of the uniform column with $Z$, hence `eq:cosgap`; the random pair count (Lemma `lem:load`), the bounded-$s$ $W_2$ bound and the assembly of $c(C)$ are on paper."
- Do not say that Lean proves `‖M_S‖ = 2 max L_u` unless the prose adds "as a quadratic-form identity with ordered pair counts".

## Comparison with `lean/rounds/round0.md` and `round0-review.md` (read after the table above)

The two files agree with every verdict above. Nothing they report contradicts the table.

**In those files, not in my table:**

- Why `IsCoupling` couples a space `Ω` rather than putting a measure on `V m × ℝ`: `V m` has no `MeasurableSpace` instance in Mathlib. This changes nothing in the assessment.
- The mirror counts. The smallest `cos_gap` ratio for `l ≥ 2` is `1.22`, consistent with my exact checks.
- CI runs 49895869292 and 49896979670 are green. I did not rerun CI.

**In my table, not in those files:**

1. **The bounded-`s` W₂ bound is missing.** The review says L4 matches "the paper's bounded-s bound 1/(2(s+1))". That is true only of the Kolmogorov half of `eq:atoms`. The W₂ half, `√π/(4(s+1))`, is not formalized. It is the half the bounded-`s` branch of the Thm 1 converse actually uses. Release prose must not claim that Lean covers the bounded-`s` case in W₂.
2. **`Converse` does not record the weight shape.** It omits Thm 1's "exactly `s` nonzero entries, each `±1/√s`". The review does not mention this.
3. **The step from couplings of `U` to `W₁` needs an explicit lift.** The review asserts that `Converse.{0}` "suffices for W1". The reason is the elementary lift given in the `IsCoupling` row: `P = Σ_v 2^{-m} δ_v ⊗ π(dz ∣ X = f v)` on `V m × ℝ : Type 0`. `round0.md` item 4 calls the formulation "equivalent (take Omega = V × R)". That is equivalence with couplings of **U**. Equivalence with couplings of **X_a** needs the lift. Both are correct, but the lift should be stated wherever prose turns the Lean conclusion into `W₂`.
4. **Several statements are more general than the paper, and still true.**
   - `exists_signing` assumes neither distinctness nor membership in `S`.
   - `few_values` and `jump_lemma` accept any continuous `G` with values in `[0,1]`, not only cdfs.
   - `few_values` uses a pigeonhole route, not the paper's interval-mass argument.
5. **The norm identity holds only as a quadratic form.** `‖M_S‖ = 2 max L_u` is proved in that form, with ordered counts. `L_u` itself and the identity `pairCount = 2L_u` are not stated in Lean. The prose should say "quadratic-form identity with ordered pair counts".
