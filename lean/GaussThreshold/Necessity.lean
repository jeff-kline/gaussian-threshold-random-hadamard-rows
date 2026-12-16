import GaussThreshold.Cosine

/-!
# L4 (necessity: few values cannot approximate a continuous distribution function)
-/

namespace GaussThreshold

open MeasureTheory ProbabilityTheory

variable {m : ℕ}

theorem jump_lemma (f : V m → ℝ) (G : ℝ → ℝ) (hG : Continuous G)
    (hG0 : ∀ t, 0 ≤ G t) (hG1 : ∀ t, G t ≤ 1) (t0 α : ℝ)
    (hα : α ≤ ((Finset.univ.filter fun y => f y = t0).card : ℝ) / (Fintype.card (V m) : ℝ)) :
    BddAbove (Set.range fun t => |empCdf f t - G t|) ∧
      α / 2 ≤ ⨆ t, |empCdf f t - G t| := by
  sorry

theorem few_values (f : V m → ℝ) (G : ℝ → ℝ) (hG : Continuous G)
    (hG0 : ∀ t, 0 ≤ G t) (hG1 : ∀ t, G t ≤ 1) (n : ℕ) (hn : 1 ≤ n)
    (hf : (Finset.univ.image f).card ≤ n) :
    1 / (2 * (n : ℝ)) ≤ ⨆ t, |empCdf f t - G t| := by
  sorry

theorem equal_weights (s : ℕ) (hs : 1 ≤ s) (w : Fin s → V m) (ε : Fin s → Bool) :
    (Finset.univ.image fun y : V m => (1 / Real.sqrt s) * ∑ k, sgn (ε k) * h (w k) y).card
      ≤ s + 1 := by
  sorry

theorem gaussian_cdf_continuous : Continuous Phi := by
  sorry

/-- Headline: an equal-weight signed sum of `s` Walsh rows is at Kolmogorov distance at least
`1 / (2 (s + 1))` from the standard normal. -/
theorem equal_weights_far (s : ℕ) (hs : 1 ≤ s) (w : Fin s → V m) (ε : Fin s → Bool) :
    1 / (2 * ((s : ℝ) + 1)) ≤
      ⨆ t, |empCdf (fun y : V m => (1 / Real.sqrt s) * ∑ k, sgn (ε k) * h (w k) y) t - Phi t| := by
  sorry

end GaussThreshold
