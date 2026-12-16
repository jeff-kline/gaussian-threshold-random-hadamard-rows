import GaussThreshold.Defs

/-!
# Basic helper lemmas (round 1)
-/

namespace GaussThreshold

variable {m : ℕ}

theorem zmod2_cases (a : ZMod 2) : a = 0 ∨ a = 1 := by revert a; decide

theorem zmod2_add_self (a : ZMod 2) : a + a = 0 := by revert a; decide

theorem zmod2_one_add_one : (1 : ZMod 2) + 1 = 0 := by decide

theorem zmod2_eq_of_add_zero (a b : ZMod 2) (h : a + b = 0) : a = b := by
  revert a b; decide

theorem card_V (m : ℕ) : Fintype.card (V m) = 2 ^ m := by
  simp [V]

theorem dot_add_left (x z y : V m) : dot (x + z) y = dot x y + dot z y := by
  unfold dot
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun i _ => by simp only [Pi.add_apply, add_mul])

theorem dot_add_right (x y z : V m) : dot x (y + z) = dot x y + dot x z := by
  unfold dot
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun i _ => by simp only [Pi.add_apply, mul_add])

theorem dot_comm (x y : V m) : dot x y = dot y x := by
  unfold dot
  exact Finset.sum_congr rfl (fun i _ => mul_comm _ _)

theorem dot_zero_left (y : V m) : dot 0 y = 0 := by
  unfold dot
  simp

theorem h_zero_left (y : V m) : h 0 y = 1 := by
  unfold h
  rw [dot_zero_left]
  simp

theorem h_of_dot_zero {x y : V m} (hx : dot x y = 0) : h x y = 1 := by
  unfold h
  rw [if_pos hx]

theorem h_of_dot_one {x y : V m} (hx : dot x y = 1) : h x y = -1 := by
  unfold h
  have hne : ¬ (dot x y = 0) := by rw [hx]; decide
  rw [if_neg hne]

theorem h_cases (x y : V m) : h x y = 1 ∨ h x y = -1 := by
  rcases zmod2_cases (dot x y) with hx | hx
  · exact Or.inl (h_of_dot_zero hx)
  · exact Or.inr (h_of_dot_one hx)

theorem sgn_cases (b : Bool) : sgn b = 1 ∨ sgn b = -1 := by
  cases b <;> simp [sgn]

theorem h_comm (x y : V m) : h x y = h y x := by
  unfold h
  rw [dot_comm x y]

theorem h_add_left (x z y : V m) : h (x + z) y = h x y * h z y := by
  have e := dot_add_left x z y
  rcases zmod2_cases (dot x y) with ha | ha <;> rcases zmod2_cases (dot z y) with hb | hb
  · have h1 : h (x + z) y = 1 := h_of_dot_zero (by simp [e, ha, hb])
    rw [h1, h_of_dot_zero ha, h_of_dot_zero hb] <;> norm_num
  · have h1 : h (x + z) y = -1 := h_of_dot_one (by simp [e, ha, hb])
    rw [h1, h_of_dot_zero ha, h_of_dot_one hb] <;> norm_num
  · have h1 : h (x + z) y = -1 := h_of_dot_one (by simp [e, ha, hb])
    rw [h1, h_of_dot_one ha, h_of_dot_zero hb] <;> norm_num
  · have h1 : h (x + z) y = 1 := h_of_dot_zero (by simp [e, ha, hb, zmod2_one_add_one])
    rw [h1, h_of_dot_one ha, h_of_dot_one hb] <;> norm_num

theorem h_add_right (x y z : V m) : h x (y + z) = h x y * h x z := by
  rw [h_comm x (y + z), h_add_left, h_comm y x, h_comm z x]

end GaussThreshold
