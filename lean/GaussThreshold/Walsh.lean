import GaussThreshold.Basic

/-!
# L1 (Walsh structure) and L5 (pair energy), with proofs
-/

namespace GaussThreshold

open Finset

variable {m : ℕ}

theorem h_mul (x z y : V m) : h x y * h z y = h (x + z) y :=
  (h_add_left x z y).symm

theorem h_sq (x y : V m) : h x y ^ 2 = 1 := by
  rcases h_cases x y with hh | hh <;> rw [hh] <;> norm_num

theorem dot_single (w : V m) (i : Fin m) : dot w (Pi.single i (1 : ZMod 2) : V m) = w i := by
  unfold dot
  simp [Pi.single_apply]

theorem sum_h_ne {w : V m} (hw : w ≠ 0) : ∑ y : V m, h w y = 0 := by
  obtain ⟨i, hi⟩ : ∃ i, w i ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    exact hw (funext hcon)
  have hi1 : w i = 1 := by
    rcases zmod2_cases (w i) with h0 | h1
    · exact absurd h0 hi
    · exact h1
  have hwe : h w (Pi.single i (1 : ZMod 2) : V m) = -1 :=
    h_of_dot_one (by rw [dot_single, hi1])
  have hsh : ∑ y : V m, h w (y + (Pi.single i (1 : ZMod 2) : V m)) = ∑ y : V m, h w y :=
    Equiv.sum_comp (Equiv.addRight (Pi.single i (1 : ZMod 2) : V m)) (fun y => h w y)
  have hsh2 : ∑ y : V m, h w (y + (Pi.single i (1 : ZMod 2) : V m)) = -∑ y : V m, h w y := by
    simp only [h_add_right, hwe, mul_neg, mul_one, Finset.sum_neg_distrib]
  linarith

theorem card_dot_one {u : V m} (hu : u ≠ 0) :
    2 * (univ.filter (fun y : V m => dot u y = 1)).card = 2 ^ m := by
  have hs := sum_h_ne hu
  have hpt : ∀ y : V m, h u y =
      (if dot u y = 0 then (1 : ℝ) else 0) - (if dot u y = 1 then (1 : ℝ) else 0) := by
    intro y
    rcases zmod2_cases (dot u y) with ha | ha
    · rw [h_of_dot_zero ha]; simp [ha]
    · rw [h_of_dot_one ha]; simp [ha]
  have e0 : ∑ y : V m, (if dot u y = 0 then (1 : ℝ) else 0) =
      ((univ.filter (fun y : V m => dot u y = 0)).card : ℝ) := by
    first | exact Finset.sum_boole _ _ | simp
  have e1 : ∑ y : V m, (if dot u y = 1 then (1 : ℝ) else 0) =
      ((univ.filter (fun y : V m => dot u y = 1)).card : ℝ) := by
    first | exact Finset.sum_boole _ _ | simp
  have hs2 : ((univ.filter (fun y : V m => dot u y = 0)).card : ℝ) -
      ((univ.filter (fun y : V m => dot u y = 1)).card : ℝ) = 0 := by
    have hsub : ∑ y : V m, h u y = ∑ y : V m, (if dot u y = 0 then (1 : ℝ) else 0) -
        ∑ y : V m, (if dot u y = 1 then (1 : ℝ) else 0) := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl (fun y _ => hpt y)
    rw [e0, e1] at hsub
    linarith
  have hc : ((univ.filter (fun y : V m => dot u y = 0)).card : ℝ) +
      ((univ.filter (fun y : V m => dot u y = 1)).card : ℝ) = 2 ^ m := by
    rw [← e0, ← e1, ← Finset.sum_add_distrib]
    have : ∀ y : V m, (if dot u y = 0 then (1 : ℝ) else 0) + (if dot u y = 1 then (1 : ℝ) else 0) = 1 := by
      intro y
      rcases zmod2_cases (dot u y) with ha | ha <;> simp [ha]
    rw [Finset.sum_congr rfl (fun y _ => this y)]
    simp [card_V]
  have : (2 : ℝ) * ((univ.filter (fun y : V m => dot u y = 1)).card : ℝ) = 2 ^ m := by
    linarith
  exact_mod_cast this

theorem pair_sum_cancel {u : V m} (x y : V m) (hy : dot u y = 1) :
    h x y + h (x + u) y = 0 := by
  rw [h_add_left, h_of_dot_one hy]
  ring

theorem pair_sum_double {u : V m} (x y : V m) (hy : dot u y = 0) :
    h x y + h (x + u) y = 2 * h x y := by
  rw [h_add_left, h_of_dot_zero hy]
  ring

theorem sum_h_mul (x z : V m) :
    ∑ y, h x y * h z y = if x = z then (2 : ℝ) ^ m else 0 := by
  have e : ∀ y : V m, h x y * h z y = h (x + z) y := fun y => h_mul x z y
  simp_rw [e]
  by_cases hxz : x = z
  · have hz : x + z = 0 := by
      rw [hxz]
      funext i
      exact zmod2_add_self (z i)
    rw [if_pos hxz, hz]
    simp [h_zero_left, card_V]
  · have hz : x + z ≠ 0 := fun hcon =>
      hxz (by
        funext i
        exact zmod2_eq_of_add_zero (x i) (z i) (congrFun hcon i))
    rw [if_neg hxz]
    exact sum_h_ne hz

theorem two_law {l t : ℕ} (p : Fin l → V m) (u : V m) (r : Fin t → V m)
    (δ : Fin l → ℝ) (ε : Fin t → ℝ) (c : ℝ) (y : V m) :
    c * (∑ i, δ i * (h (p i) y + h (p i + u) y) + ∑ j, ε j * h (r j) y) =
      if dot u y = 1 then c * ∑ j, ε j * h (r j) y
      else c * (2 * ∑ i, δ i * h (p i) y + ∑ j, ε j * h (r j) y) := by
  rcases zmod2_cases (dot u y) with hu | hu
  · have hne : ¬ (dot u y = 1) := by rw [hu]; decide
    rw [if_neg hne]
    have e1 : ∀ i, δ i * (h (p i) y + h (p i + u) y) = 2 * (δ i * h (p i) y) := by
      intro i
      rw [pair_sum_double (p i) y hu]
      ring
    rw [Finset.sum_congr rfl (fun i _ => e1 i), ← Finset.mul_sum]
  · rw [if_pos hu]
    have e1 : ∀ i, δ i * (h (p i) y + h (p i + u) y) = 0 := by
      intro i
      rw [pair_sum_cancel (p i) y hu, mul_zero]
    rw [Finset.sum_congr rfl (fun i _ => e1 i)]
    simp

/-! ### L5 -/

theorem h_comm' (x y : V m) : h x y = h y x := h_comm x y

theorem sum_h_h (y z : V m) : ∑ u : V m, h u y * h u z = if y = z then (2 : ℝ) ^ m else 0 := by
  rw [← sum_h_mul y z]
  exact Finset.sum_congr rfl (fun u _ => by rw [h_comm u y, h_comm u z])

theorem parseval (a : V m → ℝ) :
    ∑ u : V m, (∑ y, a y * h u y) ^ 2 = (2 : ℝ) ^ m * ∑ y, a y ^ 2 := by
  have step1 : ∀ u : V m, (∑ y, a y * h u y) ^ 2 =
      ∑ y, ∑ z, (a y * a z) * (h u y * h u z) := by
    intro u
    rw [sq, Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun z _ => ?_
    ring
  simp_rw [step1]
  rw [Finset.sum_comm]
  have hy : ∀ y : V m, ∑ u : V m, ∑ z : V m, (a y * a z) * (h u y * h u z) =
      (2 : ℝ) ^ m * a y ^ 2 := by
    intro y
    rw [Finset.sum_comm]
    calc ∑ z : V m, ∑ u : V m, (a y * a z) * (h u y * h u z)
        = ∑ z : V m, (a y * a z) * (if y = z then (2 : ℝ) ^ m else 0) := by
          refine Finset.sum_congr rfl fun z _ => ?_
          rw [← Finset.mul_sum, sum_h_h]
      _ = (2 : ℝ) ^ m * a y ^ 2 := by
          simp [Finset.sum_ite_eq] <;> ring
  simp_rw [hy]
  rw [← Finset.mul_sum]

theorem avg_one : avg (fun _ : V m => (1 : ℝ)) = 1 := by
  unfold avg
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  exact inv_mul_cancel₀ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)

theorem parseval_avg (w : V m → ℝ) :
    ∑ u : V m, (avg fun y => w y * h u y) ^ 2 = avg (fun y => w y ^ 2) := by
  simp only [avg, mul_pow]
  rw [← Finset.mul_sum, parseval, card_V]
  push_cast
  field_simp <;> ring

theorem pair_energy (T : Finset (V m)) (w : V m → ℝ) :
    pairEnergy T w =
      ∑ u ∈ univ.filter (fun u : V m => u ≠ 0),
        (pairCount T u : ℝ) * (avg fun y => w y * h u y) ^ 2 := by
  have key : ∀ i j : V m, (avg fun y => w y * h i y * h j y) = avg fun y => w y * h (i + j) y := by
    intro i j
    simp only [avg, mul_assoc, h_mul]
  unfold pairEnergy
  simp_rw [key]
  have hmaps : ∀ ij ∈ (T ×ˢ T).filter (fun ij : V m × V m => ij.1 ≠ ij.2),
      ij.1 + ij.2 ∈ univ.filter (fun u : V m => u ≠ 0) := by
    intro ij hij
    simp only [Finset.mem_filter, Finset.mem_product] at hij
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro h0
    apply hij.2
    funext i
    exact zmod2_eq_of_add_zero (ij.1 i) (ij.2 i) (congrFun h0 i)
  rw [← Finset.sum_fiberwise_of_maps_to hmaps]
  refine Finset.sum_congr rfl fun u _ => ?_
  have hfib : ∀ ij ∈ ((T ×ˢ T).filter (fun ij : V m × V m => ij.1 ≠ ij.2)).filter
        (fun ij : V m × V m => ij.1 + ij.2 = u),
      (avg fun y => w y * h (ij.1 + ij.2) y) ^ 2 = (avg fun y => w y * h u y) ^ 2 := by
    intro ij hij
    rw [(Finset.mem_filter.1 hij).2]
  have hcard : (((T ×ˢ T).filter (fun ij : V m × V m => ij.1 ≠ ij.2)).filter
      (fun ij : V m × V m => ij.1 + ij.2 = u)).card = pairCount T u := by
    unfold pairCount
    rw [Finset.filter_filter]
  rw [Finset.sum_congr rfl hfib, Finset.sum_const, nsmul_eq_mul, hcard]

theorem pair_energy_le (T : Finset (V m)) (w : V m → ℝ) :
    pairEnergy T w ≤ (maxPairCount T : ℝ) * avg (fun y => w y ^ 2) := by
  rw [pair_energy, ← parseval_avg, Finset.mul_sum]
  have h1 : ∑ u ∈ univ.filter (fun u : V m => u ≠ 0),
        (pairCount T u : ℝ) * (avg fun y => w y * h u y) ^ 2 ≤
      ∑ u ∈ univ.filter (fun u : V m => u ≠ 0),
        (maxPairCount T : ℝ) * (avg fun y => w y * h u y) ^ 2 := by
    refine Finset.sum_le_sum fun u hu => ?_
    have : pairCount T u ≤ maxPairCount T := Finset.le_sup (f := pairCount T) hu
    have : (pairCount T u : ℝ) ≤ (maxPairCount T : ℝ) := by exact_mod_cast this
    exact mul_le_mul_of_nonneg_right this (sq_nonneg _)
  refine h1.trans ?_
  refine Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) ?_
  intro u _ _
  exact mul_nonneg (Nat.cast_nonneg _) (sq_nonneg _)

theorem pair_energy_eq (hm : 0 < m) (T : Finset (V m)) :
    ∃ ustar : V m, ustar ≠ 0 ∧ pairCount T ustar = maxPairCount T ∧
      pairEnergy T (h ustar) = (maxPairCount T : ℝ) * avg (fun y => h ustar y ^ 2) := by
  have hne : (univ.filter (fun u : V m => u ≠ 0)).Nonempty := by
    refine ⟨(Pi.single ⟨0, hm⟩ (1 : ZMod 2) : V m), ?_⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro h0
    have := congrFun h0 ⟨0, hm⟩
    simp at this
  obtain ⟨ustar, hmem, hsup⟩ := Finset.exists_mem_eq_sup _ hne (pairCount T)
  have hu0 : ustar ≠ 0 := by simpa using hmem
  refine ⟨ustar, hu0, ?_, ?_⟩
  · unfold maxPairCount; exact hsup.symm
  · have hA : ∀ u : V m, (avg fun y => h ustar y * h u y) = if ustar = u then 1 else 0 := by
      intro u
      unfold avg
      rw [sum_h_mul, card_V]
      split_ifs
      · push_cast; field_simp
      · simp
    rw [pair_energy]
    simp_rw [hA]
    have hsum : ∑ u ∈ univ.filter (fun u : V m => u ≠ 0),
        (pairCount T u : ℝ) * (if ustar = u then (1 : ℝ) else 0) ^ 2 = pairCount T ustar := by
      rw [Finset.sum_eq_single ustar]
      · simp
      · intro b _ hb
        simp [Ne.symm hb]
      · intro hnot
        exact absurd hmem hnot
    rw [hsum]
    simp only [h_sq]
    rw [avg_one]
    unfold maxPairCount
    rw [hsup, mul_one]

end GaussThreshold
