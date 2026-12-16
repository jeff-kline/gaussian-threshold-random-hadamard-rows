import GaussThreshold.Necessity

/-!
# L3 (conditional converse) and the non-vacuity instance
-/

namespace GaussThreshold

open MeasureTheory ProbabilityTheory



variable {m : ℕ}

/-- L3. Given `l` disjoint pairs `{p i, p i + u}` inside `S` and `2 l ≤ s ≤ |S|`, there is a unit
weight vector on `S` with all weights at most `1/√s` that is far from Gaussian. -/
theorem conditional_converse (S : Finset (V m)) (u : V m) (hu : u ≠ 0) {l : ℕ} (p : Fin l → V m)
    (hdist : Function.Injective (Fin.append p (fun i => p i + u) : Fin (l + l) → V m))
    (hpS : ∀ i, p i ∈ S) (hpuS : ∀ i, p i + u ∈ S) (s : ℕ) (hs : 1 ≤ s) (hl : 2 * l ≤ s)
    (hSs : s ≤ S.card) :
    Converse.{0} S s ((l : ℝ) * ((l : ℝ) - 1) / (8 * (s : ℝ) ^ 2)) := by
  sorry

/-- Non-vacuity at `m = 3`, `u = e₁`, base points `0, e₂, e₃`, `l = 3`, `s = 7`: bound `6/392`. -/
theorem nonvacuity :
    Converse.{0}
      ({0, ![1, 0, 0], ![0, 1, 0], ![1, 1, 0], ![0, 0, 1], ![1, 0, 1], ![0, 1, 1]} :
        Finset (V 3)) 7 (6 / 392) := by
  have key := conditional_converse
    ({0, ![1, 0, 0], ![0, 1, 0], ![1, 1, 0], ![0, 0, 1], ![1, 0, 1], ![0, 1, 1]} : Finset (V 3))
    (![1, 0, 0] : V 3) (by decide) (l := 3) (![0, ![0, 1, 0], ![0, 0, 1]] : Fin 3 → V 3)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) 7 (by norm_num) (by norm_num)
    (by decide +kernel)
  have hg : ((3 : ℕ) : ℝ) * (((3 : ℕ) : ℝ) - 1) / (8 * ((7 : ℕ) : ℝ) ^ 2) = 6 / 392 := by
    norm_num
  rw [hg] at key
  exact key

end GaussThreshold
