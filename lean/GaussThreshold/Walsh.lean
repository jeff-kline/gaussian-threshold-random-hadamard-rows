import GaussThreshold.Defs

/-!
# L1 (Walsh structure) and L5 (pair energy)
-/

namespace GaussThreshold

open Finset

variable {m : ℕ}

theorem h_mul (x z y : V m) : h x y * h z y = h (x + z) y := by
  sorry

theorem h_sq (x y : V m) : h x y ^ 2 = 1 := by
  sorry

theorem sum_h_mul (x z : V m) :
    ∑ y, h x y * h z y = if x = z then (2 : ℝ) ^ m else 0 := by
  sorry

theorem card_dot_one {u : V m} (hu : u ≠ 0) :
    2 * (univ.filter (fun y : V m => dot u y = 1)).card = 2 ^ m := by
  sorry

theorem pair_sum_cancel {u : V m} (x y : V m) (hy : dot u y = 1) :
    h x y + h (x + u) y = 0 := by
  sorry

theorem pair_sum_double {u : V m} (x y : V m) (hy : dot u y = 0) :
    h x y + h (x + u) y = 2 * h x y := by
  sorry

theorem two_law {l t : ℕ} (p : Fin l → V m) (u : V m) (r : Fin t → V m)
    (δ : Fin l → ℝ) (ε : Fin t → ℝ) (c : ℝ) (y : V m) :
    c * (∑ i, δ i * (h (p i) y + h (p i + u) y) + ∑ j, ε j * h (r j) y) =
      if dot u y = 1 then c * ∑ j, ε j * h (r j) y
      else c * (2 * ∑ i, δ i * h (p i) y + ∑ j, ε j * h (r j) y) := by
  sorry

/-- L5, the identity. -/
theorem pair_energy (T : Finset (V m)) (w : V m → ℝ) :
    pairEnergy T w =
      ∑ u ∈ univ.filter (fun u : V m => u ≠ 0), (pairCount T u : ℝ) * (avg fun y => w y * h u y) ^ 2 := by
  sorry

/-- L5, the upper bound. -/
theorem pair_energy_le (T : Finset (V m)) (w : V m → ℝ) :
    pairEnergy T w ≤ (maxPairCount T : ℝ) * avg (fun y => w y ^ 2) := by
  sorry

/-- L5, equality at `w = h u*` for a maximizing `u*` (needs a nonzero `u`, i.e. `0 < m`). -/
theorem pair_energy_eq (hm : 0 < m) (T : Finset (V m)) :
    ∃ ustar : V m, ustar ≠ 0 ∧ pairCount T ustar = maxPairCount T ∧
      pairEnergy T (h ustar) = (maxPairCount T : ℝ) * avg (fun y => h ustar y ^ 2) := by
  sorry

end GaussThreshold
