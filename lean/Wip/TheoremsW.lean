import GaussThreshold.Basic
import GaussThreshold.Cosine
import GaussThreshold.Necessity

/-!
# L3 (conditional converse) and non-vacuity, with proofs
-/

namespace GaussThreshold

open MeasureTheory ProbabilityTheory

variable {m : ℕ}

theorem append_injective {α : Type*} {a b : ℕ} (f : Fin a → α) (g : Fin b → α)
    (hf : Function.Injective f) (hg : Function.Injective g) (hdis : ∀ i j, f i ≠ g j) :
    Function.Injective (Fin.append f g) := by
  intro x y hxy
  induction x using Fin.addCases with
  | left i =>
    induction y using Fin.addCases with
    | left j =>
      simp only [Fin.append_left] at hxy
      rw [hf hxy]
    | right j =>
      simp only [Fin.append_left, Fin.append_right] at hxy
      exact absurd hxy (hdis i j)
  | right i =>
    induction y using Fin.addCases with
    | left j =>
      simp only [Fin.append_left, Fin.append_right] at hxy
      exact absurd hxy.symm (hdis j i)
    | right j =>
      simp only [Fin.append_right] at hxy
      rw [hg hxy]

/-- L3. -/
theorem conditional_converse (S : Finset (V m)) (u : V m) (hu : u ≠ 0) {l : ℕ} (p : Fin l → V m)
    (hdist : Function.Injective (Fin.append p (fun i => p i + u) : Fin (l + l) → V m))
    (hpS : ∀ i, p i ∈ S) (hpuS : ∀ i, p i + u ∈ S) (s : ℕ) (hs : 1 ≤ s) (hl : 2 * l ≤ s)
    (hSs : s ≤ S.card) :
    Converse.{0} S s ((l : ℝ) * ((l : ℝ) - 1) / (8 * (s : ℝ) ^ 2)) := by
  obtain ⟨t, rfl⟩ : ∃ t, s = l + l + t := ⟨s - 2 * l, by omega⟩
  -- the pair points
  set P : Finset (V m) :=
    Finset.univ.image (Fin.append p (fun i => p i + u) : Fin (l + l) → V m) with hP
  have hPcard : P.card = l + l := by
    rw [hP, Finset.card_image_of_injective _ hdist]
    simp
  have hPS : P ⊆ S := by
    intro x hx
    rw [hP, Finset.mem_image] at hx
    obtain ⟨k, _, rfl⟩ := hx
    induction k using Fin.addCases with
    | left i => simpa only [Fin.append_left] using hpS i
    | right i => simpa only [Fin.append_right] using hpuS i
  have hRcard : t ≤ (S \ P).card := by
    have := Finset.card_sdiff_add_card_eq_card hPS
    omega
  obtain ⟨R, hRsub, hRc⟩ := Finset.exists_subset_card_eq hRcard
  -- enumerate R
  let e : {x // x ∈ R} ≃ Fin t := Fintype.equivFinOfCardEq (by rw [Fintype.card_coe]; exact hRc)
  let r : Fin t → V m := fun j => (e.symm j : V m)
  have hr_inj : Function.Injective r := by
    intro i j hij
    have : e.symm i = e.symm j := Subtype.ext hij
    exact e.symm.injective this
  have hrR : ∀ j, r j ∈ R := fun j => (e.symm j).2
  have hrS : ∀ j, r j ∈ S := fun j => (Finset.mem_sdiff.1 (hRsub (hrR j))).1
  have hrP : ∀ j, r j ∉ P := fun j => (Finset.mem_sdiff.1 (hRsub (hrR j))).2
  -- the rows
  set w : Fin (l + l + t) → V m := rows p u r with hw
  have hwinj : Function.Injective w := by
    rw [hw]
    unfold rows
    refine append_injective _ _ hdist hr_inj ?_
    intro i j hij
    apply hrP j
    rw [← hij, hP, Finset.mem_image]
    exact ⟨i, Finset.mem_univ _, rfl⟩
  have hwS : ∀ k, w k ∈ S := by
    intro k
    rw [hw]
    unfold rows
    induction k using Fin.addCases with
    | left i =>
      simp only [Fin.append_left]
      exact hPS (by
        rw [hP, Finset.mem_image]
        exact ⟨i, Finset.mem_univ _, rfl⟩)
    | right j =>
      simp only [Fin.append_right]
      exact hrS j
  -- obtain the far signing
  obtain ⟨ε, hε⟩ := exists_signing p u hu r hs
  set c : Fin (l + l + t) → ℝ := fun k => sgn (ε k) * xs (l + l + t) with hc
  set a : V m → ℝ := fun x => ∑ k, if w k = x then c k else 0 with ha
  have haw : ∀ k, a (w k) = c k := by
    intro k
    rw [ha]
    simp only
    rw [Finset.sum_eq_single k]
    · simp
    · intro k' _ hk'
      rw [if_neg (fun hh => hk' (hwinj hh))]
    · intro hnot
      exact absurd (Finset.mem_univ k) hnot
  have hs0 : (0 : ℝ) < ((l + l + t : ℕ) : ℝ) := by exact_mod_cast hs
  have hsq : Real.sqrt ((l + l + t : ℕ) : ℝ) ^ 2 = ((l + l + t : ℕ) : ℝ) := Real.sq_sqrt hs0.le
  have hxs2 : xs (l + l + t) ^ 2 = 1 / ((l + l + t : ℕ) : ℝ) := by
    unfold xs
    rw [div_pow, hsq]
    norm_num
  have hc2 : ∀ k, c k ^ 2 = 1 / ((l + l + t : ℕ) : ℝ) := by
    intro k
    rw [hc]
    simp only
    rw [mul_pow, hxs2]
    rcases sgn_cases (ε k) with h1 | h1 <;> rw [h1] <;> norm_num
  have hax : ∀ x, x ∉ S → a x = 0 := by
    intro x hx
    rw [ha]
    simp only
    refine Finset.sum_eq_zero (fun k _ => ?_)
    rw [if_neg]
    intro hh
    exact hx (hh ▸ hwS k)
  have hsum_sq : ∑ x, a x ^ 2 = 1 := by
    have h1 : ∀ x, a x ^ 2 = ∑ k, if w k = x then c k * a x else 0 := by
      intro x
      rw [sq]
      conv_lhs => rw [ha]
      simp only
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl (fun k _ => ?_)
      split_ifs <;> simp [ha]
    simp_rw [h1]
    rw [Finset.sum_comm]
    have h2 : ∀ k, ∑ x, (if w k = x then c k * a x else 0) = c k ^ 2 := by
      intro k
      rw [Finset.sum_ite_eq, if_pos (Finset.mem_univ _), haw k]
      ring
    simp_rw [h2, hc2]
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    exact mul_one_div_cancel hs0.ne'
  have hbound : ∀ x, |a x| ≤ 1 / Real.sqrt ((l + l + t : ℕ) : ℝ) := by
    intro x
    by_cases hx : ∃ k, w k = x
    · obtain ⟨k, rfl⟩ := hx
      have hx0 : 0 ≤ xs (l + l + t) := by unfold xs; positivity
      have hxe : xs (l + l + t) = 1 / Real.sqrt ((l + l + t : ℕ) : ℝ) := rfl
      rw [haw k, hc]
      simp only [abs_mul]
      rcases sgn_cases (ε k) with h1 | h1 <;> rw [h1] <;>
        simp only [abs_one, abs_neg, one_mul, abs_of_nonneg hx0] <;>
        exact le_of_eq hxe
    · push_neg at hx
      rw [ha]
      simp only
      rw [Finset.sum_eq_zero (fun k _ => by rw [if_neg (hx k)])]
      simp
  have hcosarg : ∀ y, ∑ x, a x * h x y =
      xs (l + l + t) * ∑ k, sgn (ε k) * h (rows p u r k) y := by
    intro y
    have : ∀ x, a x * h x y = ∑ k, if w k = x then c k * h x y else 0 := by
      intro x
      rw [ha]
      simp only
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl (fun k _ => ?_)
      split_ifs <;> simp
    simp_rw [this]
    rw [Finset.sum_comm]
    have h3 : ∀ k, ∑ x, (if w k = x then c k * h x y else 0) = c k * h (w k) y := by
      intro k
      rw [Finset.sum_ite_eq, if_pos (Finset.mem_univ _)]
    simp_rw [h3]
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    rw [hc]
    simp only [hw]
    ring
  refine ⟨a, hax, hsum_sq, hbound, ?_, ?_⟩
  · have : (fun y => Real.cos (∑ x, a x * h x y)) =
        fun y => Real.cos (xs (l + l + t) * ∑ k, sgn (ε k) * h (rows p u r k) y) := by
      funext y
      rw [hcosarg y]
    rw [this]
    exact hε
  · intro Ω _ P' U Z hcoup
    have h1 := coupling_lower P' U Z hcoup (fun y => ∑ x, a x * h x y)
    have h2 : (fun y => Real.cos (∑ x, a x * h x y)) =
        fun y => Real.cos (xs (l + l + t) * ∑ k, sgn (ε k) * h (rows p u r k) y) := by
      funext y
      rw [hcosarg y]
    have h3 : (l : ℝ) * ((l : ℝ) - 1) / (8 * ((l + l + t : ℕ) : ℝ) ^ 2) ≤
        |avg (fun v => Real.cos (∑ x, a x * h x v)) - Real.exp (-1 / 2)| := by
      rw [h2]
      exact hε
    exact h3.trans h1

/-- Non-vacuity. -/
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
