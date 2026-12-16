import GaussThreshold.Walsh

/-!
# L2 (cosine argument)
-/

namespace GaussThreshold

open MeasureTheory ProbabilityTheory

universe u

variable {m : ℕ}

/-- (a) Independent signs on all rows (stated for every real scale `x`; the paper uses `x = 1/√s`). -/
theorem avg_cos_indep (s : ℕ) (w : Fin s → V m) (x : ℝ) :
    mean (fun ε : Fin s → Bool => avg fun y => Real.cos (x * ∑ i, sgn (ε i) * h (w i) y)) =
      Real.cos x ^ s := by
  sorry

/-- (b) Independent signs on singletons, one shared sign per pair (any real scale `x`). -/
theorem avg_cos_shared {l t : ℕ} (p : Fin l → V m) (u : V m) (hu : u ≠ 0) (r : Fin t → V m)
    (x : ℝ) :
    mean (fun δε : (Fin l → Bool) × (Fin t → Bool) =>
        avg fun y => Real.cos (x * (∑ i, sgn (δε.1 i) * (h (p i) y + h (p i + u) y) +
          ∑ j, sgn (δε.2 j) * h (r j) y))) =
      Real.cos x ^ t * (1 + Real.cos (2 * x) ^ l) / 2 := by
  sorry

/-- (c) The gap between the two schemes, at `x = 1/√s`. -/
theorem cos_gap (s l : ℕ) (hs : 1 ≤ s) (hl : 2 * l ≤ s) :
    (l : ℝ) * ((l : ℝ) - 1) / (4 * (s : ℝ) ^ 2) ≤
      Real.cos (xs s) ^ (s - 2 * l) * (1 + Real.cos (2 * xs s) ^ l) / 2 - Real.cos (xs s) ^ s := by
  sorry

/-- (d) `E cos Z = exp (-1/2)` for a standard normal `Z`. -/
theorem integral_cos_gaussian :
    ∫ z, Real.cos z ∂(gaussianReal 0 1) = Real.exp (-1 / 2) := by
  sorry

/-- (e) Some signing is far from `exp (-1/2)`. The rows are `rows p u r : Fin (l + l + t) → V m`
and `s = l + l + t`. -/
theorem exists_signing {l t : ℕ} (p : Fin l → V m) (u : V m) (hu : u ≠ 0) (r : Fin t → V m)
    (hs : 1 ≤ l + l + t) :
    ∃ ε : Fin (l + l + t) → Bool,
      (l : ℝ) * ((l : ℝ) - 1) / (8 * ((l + l + t : ℕ) : ℝ) ^ 2) ≤
        |avg (fun y => Real.cos (xs (l + l + t) * ∑ k, sgn (ε k) * h (rows p u r k) y)) -
          Real.exp (-1 / 2)| := by
  sorry

/-- (f) A coupling lower bound: `|E cos f(U) - exp (-1/2)| ≤ E |f(U) - Z|`. -/
theorem coupling_lower {Ω : Type u} [MeasurableSpace Ω] (P : Measure Ω) (U : Ω → V m)
    (Z : Ω → ℝ) (hc : IsCoupling P U Z) (f : V m → ℝ) :
    |avg (fun v => Real.cos (f v)) - Real.exp (-1 / 2)| ≤ ∫ ω, |f (U ω) - Z ω| ∂P := by
  sorry

end GaussThreshold
