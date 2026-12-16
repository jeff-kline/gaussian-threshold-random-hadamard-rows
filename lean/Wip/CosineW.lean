import GaussThreshold.Basic
import GaussThreshold.Walsh

/-!
# L2 (cosine argument), with proofs
-/

namespace GaussThreshold

open MeasureTheory ProbabilityTheory

universe u

variable {m : ℕ}

/-! ### Sum over sign vectors of a cosine -/

theorem sum_cos_phase {ι : Type*} [Fintype ι] [DecidableEq ι] (θ : ℝ) (a : ι → ℝ) :
    ∑ ε : ι → Bool, Real.cos (θ + ∑ i, sgn (ε i) * a i) =
      Real.cos θ * ∏ i, (2 * Real.cos (a i)) := by
  have h1 : ∀ ε : ι → Bool,
      Complex.exp (((θ + ∑ i, sgn (ε i) * a i : ℝ) : ℂ) * Complex.I) =
        Complex.exp ((θ : ℂ) * Complex.I) *
          ∏ i, Complex.exp (((sgn (ε i) * a i : ℝ) : ℂ) * Complex.I) := by
    intro ε
    rw [← Complex.exp_sum, ← Complex.exp_add]
    congr 1
    push_cast
    rw [add_mul, Finset.sum_mul]
  have hc : ∀ r : ℝ, (2 * (Real.cos r : ℂ)) =
      Complex.exp ((r : ℂ) * Complex.I) + Complex.exp (-(r : ℂ) * Complex.I) := by
    intro r
    rw [Complex.ofReal_cos]
    exact Complex.two_cos _
  have h2 : ∑ ε : ι → Bool, ∏ i, Complex.exp (((sgn (ε i) * a i : ℝ) : ℂ) * Complex.I) =
      ∏ i, (2 * (Real.cos (a i) : ℂ)) := by
    have := Finset.prod_univ_sum (fun _ : ι => (Finset.univ : Finset Bool))
      (fun i b => Complex.exp (((sgn b * a i : ℝ) : ℂ) * Complex.I))
    rw [Fintype.piFinset_univ] at this
    rw [← this]
    refine Finset.prod_congr rfl (fun i _ => ?_)
    rw [Fintype.sum_bool, hc]
    simp [sgn]
  have h3 : ∑ ε : ι → Bool, Complex.exp (((θ + ∑ i, sgn (ε i) * a i : ℝ) : ℂ) * Complex.I) =
      Complex.exp ((θ : ℂ) * Complex.I) * ∏ i, (2 * (Real.cos (a i) : ℂ)) := by
    simp_rw [h1]
    rw [← Finset.mul_sum, h2]
  have h4 := congrArg Complex.re h3
  rw [Complex.re_sum] at h4
  simp_rw [Complex.exp_ofReal_mul_I_re] at h4
  have h5 : (∏ i, (2 * (Real.cos (a i) : ℂ))) = ((∏ i, 2 * Real.cos (a i) : ℝ) : ℂ) := by
    push_cast <;> rfl
  rw [h5, Complex.re_mul_ofReal, Complex.exp_ofReal_mul_I_re] at h4
  exact h4

theorem card_signs (s : ℕ) : (Fintype.card (Fin s → Bool) : ℝ) = 2 ^ s := by
  simp

/-- (a) Independent signs on all rows. -/
theorem avg_cos_indep (s : ℕ) (w : Fin s → V m) (x : ℝ) :
    mean (fun ε : Fin s → Bool => avg fun y => Real.cos (x * ∑ i, sgn (ε i) * h (w i) y)) =
      Real.cos x ^ s := by
  have hy : ∀ y : V m, ∑ ε : Fin s → Bool, Real.cos (x * ∑ i, sgn (ε i) * h (w i) y) =
      (2 * Real.cos x) ^ s := by
    intro y
    have e1 : ∀ ε : Fin s → Bool, x * ∑ i, sgn (ε i) * h (w i) y =
        0 + ∑ i, sgn (ε i) * (x * h (w i) y) := by
      intro ε
      rw [zero_add, Finset.mul_sum]
      exact Finset.sum_congr rfl (fun i _ => by ring)
    simp_rw [e1]
    refine (sum_cos_phase (ι := Fin s) 0 (fun i => x * h (w i) y)).trans ?_
    have e2 : ∀ i, 2 * Real.cos (x * h (w i) y) = 2 * Real.cos x := by
      intro i
      rcases h_cases (w i) y with hh | hh <;> rw [hh] <;> simp
    rw [Real.cos_zero, one_mul, Finset.prod_congr rfl (fun i _ => e2 i)]
    simp
  unfold mean avg
  have hsw : ∑ ε : Fin s → Bool, (Fintype.card (V m) : ℝ)⁻¹ *
      ∑ y, Real.cos (x * ∑ i, sgn (ε i) * h (w i) y) =
      (Fintype.card (V m) : ℝ)⁻¹ * ∑ y, ∑ ε : Fin s → Bool,
        Real.cos (x * ∑ i, sgn (ε i) * h (w i) y) := by
    rw [← Finset.mul_sum, Finset.sum_comm]
  rw [hsw]
  simp_rw [hy]
  rw [card_signs, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have hN : (Fintype.card (V m) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  field_simp <;> ring

theorem shared_y {l t : ℕ} (p : Fin l → V m) (u : V m) (r : Fin t → V m) (x : ℝ) (y : V m) :
    ∑ pr : (Fin l → Bool) × (Fin t → Bool),
      Real.cos (x * (∑ i, sgn (pr.1 i) * (h (p i) y + h (p i + u) y) +
        ∑ j, sgn (pr.2 j) * h (r j) y)) =
    (2 * Real.cos x) ^ t * (if dot u y = 1 then (2 : ℝ) ^ l else (2 * Real.cos (2 * x)) ^ l) := by
  simp only [Fintype.sum_prod_type]
  have hin : ∀ δ : Fin l → Bool,
      ∑ ε : Fin t → Bool, Real.cos (x * (∑ i, sgn (δ i) * (h (p i) y + h (p i + u) y) +
        ∑ j, sgn (ε j) * h (r j) y)) =
      Real.cos (x * ∑ i, sgn (δ i) * (h (p i) y + h (p i + u) y)) * (2 * Real.cos x) ^ t := by
    intro δ
    have e1 : ∀ ε : Fin t → Bool, x * (∑ i, sgn (δ i) * (h (p i) y + h (p i + u) y) +
        ∑ j, sgn (ε j) * h (r j) y) =
        x * ∑ i, sgn (δ i) * (h (p i) y + h (p i + u) y) +
          ∑ j, sgn (ε j) * (x * h (r j) y) := by
      intro ε
      rw [mul_add]
      congr 1
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun j _ => by ring)
    simp_rw [e1]
    refine (sum_cos_phase (ι := Fin t) (x * ∑ i, sgn (δ i) * (h (p i) y + h (p i + u) y))
      (fun j => x * h (r j) y)).trans ?_
    have e2 : ∀ j, 2 * Real.cos (x * h (r j) y) = 2 * Real.cos x := by
      intro j
      rcases h_cases (r j) y with hh | hh <;> rw [hh] <;> simp
    rw [Finset.prod_congr rfl (fun j _ => e2 j)]
    simp
  simp_rw [hin]
  rw [← Finset.sum_mul]
  have hδ : ∑ δ : Fin l → Bool,
      Real.cos (x * ∑ i, sgn (δ i) * (h (p i) y + h (p i + u) y)) =
      if dot u y = 1 then (2 : ℝ) ^ l else (2 * Real.cos (2 * x)) ^ l := by
    rcases zmod2_cases (dot u y) with hu | hu
    · have hne : ¬ (dot u y = 1) := by rw [hu]; decide
      rw [if_neg hne]
      have e : ∀ δ : Fin l → Bool, x * ∑ i, sgn (δ i) * (h (p i) y + h (p i + u) y) =
          0 + ∑ i, sgn (δ i) * (2 * x * h (p i) y) := by
        intro δ
        rw [zero_add, Finset.mul_sum]
        refine Finset.sum_congr rfl (fun i _ => ?_)
        rw [pair_sum_double (p i) y hu]
        ring
      simp_rw [e]
      refine (sum_cos_phase (ι := Fin l) 0 (fun i => 2 * x * h (p i) y)).trans ?_
      have e3 : ∀ i, 2 * Real.cos (2 * x * h (p i) y) = 2 * Real.cos (2 * x) := by
        intro i
        rcases h_cases (p i) y with hh | hh <;> rw [hh] <;> simp
      rw [Real.cos_zero, one_mul, Finset.prod_congr rfl (fun i _ => e3 i)]
      simp
    · rw [if_pos hu]
      have e : ∀ δ : Fin l → Bool,
          ∑ i, sgn (δ i) * (h (p i) y + h (p i + u) y) = 0 := by
        intro δ
        refine Finset.sum_eq_zero (fun i _ => ?_)
        rw [pair_sum_cancel (p i) y hu, mul_zero]
      simp_rw [e, mul_zero, Real.cos_zero]
      simp
  rw [hδ]
  ring

/-- (b) Independent signs on singletons, one shared sign per pair (any real scale `x`). -/
theorem avg_cos_shared {l t : ℕ} (p : Fin l → V m) (u : V m) (hu : u ≠ 0) (r : Fin t → V m)
    (x : ℝ) :
    mean (fun δε : (Fin l → Bool) × (Fin t → Bool) =>
        avg fun y => Real.cos (x * (∑ i, sgn (δε.1 i) * (h (p i) y + h (p i + u) y) +
          ∑ j, sgn (δε.2 j) * h (r j) y))) =
      Real.cos x ^ t * (1 + Real.cos (2 * x) ^ l) / 2 := by
  unfold mean avg
  have hsw : ∑ pr : (Fin l → Bool) × (Fin t → Bool), (Fintype.card (V m) : ℝ)⁻¹ *
      ∑ y, Real.cos (x * (∑ i, sgn (pr.1 i) * (h (p i) y + h (p i + u) y) +
        ∑ j, sgn (pr.2 j) * h (r j) y)) =
      (Fintype.card (V m) : ℝ)⁻¹ * ∑ y, ∑ pr : (Fin l → Bool) × (Fin t → Bool),
        Real.cos (x * (∑ i, sgn (pr.1 i) * (h (p i) y + h (p i + u) y) +
          ∑ j, sgn (pr.2 j) * h (r j) y)) := by
    rw [← Finset.mul_sum, Finset.sum_comm]
  rw [hsw]
  simp_rw [shared_y p u r x]
  rw [← Finset.mul_sum]
  -- count the columns
  have hK := card_dot_one hu
  have hc1 : ((Finset.univ.filter (fun y : V m => dot u y = 1)).card : ℝ) = (2 : ℝ) ^ m / 2 := by
    have : (2 : ℝ) * ((Finset.univ.filter (fun y : V m => dot u y = 1)).card : ℝ) = 2 ^ m := by
      exact_mod_cast hK
    linarith
  have hc0 : ((Finset.univ.filter (fun y : V m => ¬ dot u y = 1)).card : ℝ) = (2 : ℝ) ^ m / 2 := by
    have h0 := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (V m)))
      (fun y : V m => dot u y = 1)
    rw [Finset.card_univ, card_V] at h0
    have : ((Finset.univ.filter (fun y : V m => dot u y = 1)).card : ℝ) +
        ((Finset.univ.filter (fun y : V m => ¬ dot u y = 1)).card : ℝ) = 2 ^ m := by
      exact_mod_cast h0
    linarith
  have hsum : ∑ y : V m, (if dot u y = 1 then (2 : ℝ) ^ l else (2 * Real.cos (2 * x)) ^ l) =
      (2 : ℝ) ^ m / 2 * ((2 : ℝ) ^ l + (2 * Real.cos (2 * x)) ^ l) := by
    rw [Finset.sum_ite, Finset.sum_const, Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul, hc1, hc0]
    ring
  have hpr : (Fintype.card ((Fin l → Bool) × (Fin t → Bool)) : ℝ) = 2 ^ l * 2 ^ t := by
    simp
  rw [hsum, hpr, card_V]
  push_cast
  field_simp
  ring

/-! ### (c) the gap -/

theorem binom_even_lower (q : ℝ) (hq : 0 ≤ q) (l : ℕ) :
    1 + (l : ℝ) * ((l : ℝ) - 1) / 2 * q ^ 2 ≤ ((1 + q) ^ l + (1 - q) ^ l) / 2 ∧
      (l : ℝ) * q ≤ ((1 + q) ^ l - (1 - q) ^ l) / 2 := by
  induction l with
  | zero => norm_num
  | succ n ih =>
    obtain ⟨h1, h2⟩ := ih
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have hnn : (0 : ℝ) ≤ (n : ℝ) * ((n : ℝ) - 1) := by
      rcases Nat.eq_zero_or_pos n with h0 | h0
      · subst h0; simp
      · have : (1 : ℝ) ≤ n := by exact_mod_cast h0
        nlinarith
    have e1 : ((1 + q) ^ (n + 1) + (1 - q) ^ (n + 1)) / 2 =
        ((1 + q) ^ n + (1 - q) ^ n) / 2 + q * (((1 + q) ^ n - (1 - q) ^ n) / 2) := by ring
    have e2 : ((1 + q) ^ (n + 1) - (1 - q) ^ (n + 1)) / 2 =
        ((1 + q) ^ n - (1 - q) ^ n) / 2 + q * (((1 + q) ^ n + (1 - q) ^ n) / 2) := by ring
    have hU : 1 ≤ ((1 + q) ^ n + (1 - q) ^ n) / 2 := by
      have : 0 ≤ (n : ℝ) * ((n : ℝ) - 1) / 2 * q ^ 2 :=
        mul_nonneg (by linarith) (sq_nonneg q)
      linarith
    have k1 := mul_le_mul_of_nonneg_left h2 hq
    have k2 := mul_le_mul_of_nonneg_left hU hq
    push_cast
    constructor
    · rw [e1]
      nlinarith
    · rw [e2]
      nlinarith

theorem gap_alg (c q : ℝ) (k l : ℕ) (hqc : q * c ^ 2 = 1 - c ^ 2) :
    c ^ k * (1 + (2 * c ^ 2 - 1) ^ l) / 2 - c ^ (2 * l + k) =
      c ^ (2 * l + k) * (((1 + q) ^ l + (1 - q) ^ l) / 2 - 1) := by
  have e1 : 2 * c ^ 2 - 1 = c ^ 2 * (1 - q) := by nlinarith [hqc]
  have e2 : (1 : ℝ) = c ^ 2 * (1 + q) := by nlinarith [hqc]
  have e3 : (1 : ℝ) = (c ^ 2 * (1 + q)) ^ l := by
    rw [← e2]; simp
  have : c ^ k * (1 + (2 * c ^ 2 - 1) ^ l) / 2 =
      c ^ (2 * l + k) * (((1 + q) ^ l + (1 - q) ^ l) / 2) := by
    rw [e1]
    calc c ^ k * (1 + (c ^ 2 * (1 - q)) ^ l) / 2
        = c ^ k * ((c ^ 2 * (1 + q)) ^ l + (c ^ 2 * (1 - q)) ^ l) / 2 := by rw [← e3]
      _ = c ^ (2 * l + k) * (((1 + q) ^ l + (1 - q) ^ l) / 2) := by
          rw [mul_pow, mul_pow, ← pow_mul]
          ring
  rw [this]
  ring

theorem cos_pow_ge_half (s : ℕ) (hs : 1 ≤ s) : (1 : ℝ) / 2 ≤ Real.cos (xs s) ^ s := by
  have hs0 : (0 : ℝ) < s := by exact_mod_cast hs
  have hs1 : (1 : ℝ) ≤ s := by exact_mod_cast hs
  have hsq : Real.sqrt s ^ 2 = s := Real.sq_sqrt hs0.le
  have hx : xs s ^ 2 = 1 / s := by
    unfold xs
    rw [div_pow, hsq]
    norm_num
  have hcos := Real.one_sub_sq_div_two_le_cos (x := xs s)
  rw [hx] at hcos
  have ha : -2 ≤ -(1 / (2 * (s : ℝ))) := by
    have : 1 / (2 * (s : ℝ)) ≤ 1 := by
      rw [div_le_one (by positivity)]; linarith
    linarith
  have hb := one_add_mul_le_pow ha s
  have h0 : 0 ≤ 1 + -(1 / (2 * (s : ℝ))) := by
    have : 1 / (2 * (s : ℝ)) ≤ 1 := by
      rw [div_le_one (by positivity)]; linarith
    linarith
  have hle : 1 + -(1 / (2 * (s : ℝ))) ≤ Real.cos (xs s) := by
    have : 1 - 1 / (s : ℝ) / 2 = 1 + -(1 / (2 * (s : ℝ))) := by ring
    rw [← this]; exact hcos
  have hpow : (1 + -(1 / (2 * (s : ℝ)))) ^ s ≤ Real.cos (xs s) ^ s := by
    first
      | exact pow_le_pow_left₀ h0 hle s
      | exact pow_le_pow_left h0 hle s
      | gcongr
  have hc : (s : ℝ) * (1 / (2 * (s : ℝ))) = 1 / 2 := by
    field_simp
  linarith

theorem cos_gap (s l : ℕ) (hs : 1 ≤ s) (hl : 2 * l ≤ s) :
    (l : ℝ) * ((l : ℝ) - 1) / (4 * (s : ℝ) ^ 2) ≤
      Real.cos (xs s) ^ (s - 2 * l) * (1 + Real.cos (2 * xs s) ^ l) / 2 - Real.cos (xs s) ^ s := by
  have hs0 : (0 : ℝ) < s := by exact_mod_cast hs
  have hs1 : (1 : ℝ) ≤ s := by exact_mod_cast hs
  have hsq : Real.sqrt s ^ 2 = s := Real.sq_sqrt hs0.le
  have hx : xs s ^ 2 = 1 / s := by
    unfold xs
    rw [div_pow, hsq]
    norm_num
  have hxpos : 0 < xs s := by
    unfold xs
    exact div_pos one_pos (Real.sqrt_pos.2 hs0)
  have hxle : xs s ≤ 1 := by
    have h2 : xs s ^ 2 ≤ 1 := by
      rw [hx]; exact (div_le_one hs0).2 hs1
    by_contra hcon
    push_neg at hcon
    nlinarith
  have hpi := Real.pi_gt_three
  have hcpos : 0 < Real.cos (xs s) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have htan : xs s ≤ Real.tan (xs s) := Real.le_tan hxpos.le (by linarith)
  have hcne : Real.cos (xs s) ≠ 0 := hcpos.ne'
  have hqc : Real.tan (xs s) ^ 2 * Real.cos (xs s) ^ 2 = 1 - Real.cos (xs s) ^ 2 := by
    rw [Real.tan_eq_sin_div_cos, div_pow]
    field_simp
    linarith [Real.sin_sq_add_cos_sq (xs s)]
  have hqx : xs s ^ 2 ≤ Real.tan (xs s) ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.2 htan) (by linarith : 0 ≤ Real.tan (xs s) + xs s)]
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hl
  have hk' : s - 2 * l = k := by omega
  have hcs : Real.cos (xs s) ^ s = Real.cos (xs s) ^ (2 * l + k) := by rw [← hk]
  rw [hk', Real.cos_two_mul, hcs, gap_alg _ (Real.tan (xs s) ^ 2) k l hqc]
  have hq0 : 0 ≤ Real.tan (xs s) ^ 2 := sq_nonneg _
  obtain ⟨hD, _⟩ := binom_even_lower (Real.tan (xs s) ^ 2) hq0 l
  have hhalf := cos_pow_ge_half s hs
  rw [hcs] at hhalf
  set D := ((1 + Real.tan (xs s) ^ 2) ^ l + (1 - Real.tan (xs s) ^ 2) ^ l) / 2 - 1 with hDdef
  have hL : 0 ≤ (l : ℝ) * ((l : ℝ) - 1) / 2 := by
    rcases Nat.eq_zero_or_pos l with h0 | h0
    · subst h0; simp
    · have : (1 : ℝ) ≤ l := by exact_mod_cast h0
      have : 0 ≤ (l : ℝ) * ((l : ℝ) - 1) := by nlinarith
      linarith
  have hq2 : (1 / (s : ℝ)) ^ 2 ≤ (Real.tan (xs s) ^ 2) ^ 2 := by
    rw [← hx]
    first
      | exact pow_le_pow_left₀ (sq_nonneg _) hqx 2
      | exact pow_le_pow_left (sq_nonneg _) hqx 2
      | nlinarith [mul_nonneg (sub_nonneg.2 hqx) (add_nonneg (sq_nonneg (xs s)) (sq_nonneg (Real.tan (xs s))))]
  have hD' : (l : ℝ) * ((l : ℝ) - 1) / 2 * (1 / (s : ℝ)) ^ 2 ≤ D := by
    have := mul_le_mul_of_nonneg_left hq2 hL
    rw [hDdef]
    linarith
  have hD0 : 0 ≤ D := by
    have : 0 ≤ (l : ℝ) * ((l : ℝ) - 1) / 2 * (1 / (s : ℝ)) ^ 2 :=
      mul_nonneg hL (sq_nonneg _)
    linarith
  have := mul_le_mul_of_nonneg_right hhalf hD0
  have e : (l : ℝ) * ((l : ℝ) - 1) / (4 * (s : ℝ) ^ 2) =
      1 / 2 * ((l : ℝ) * ((l : ℝ) - 1) / 2 * (1 / (s : ℝ)) ^ 2) := by
    field_simp
    ring
  rw [e]
  nlinarith

/-! ### (d) the Gaussian integral of the cosine -/

/-- (d) `E cos Z = exp (-1/2)` for a standard normal `Z`. -/
theorem integral_cos_gaussian :
    ∫ z, Real.cos z ∂(gaussianReal 0 1) = Real.exp (-1 / 2) := by
  have hint : Integrable (fun x : ℝ => Complex.exp ((x : ℂ) * Complex.I)) (gaussianReal 0 1) := by
    refine Integrable.mono' (integrable_const (1 : ℝ)) ?_ (ae_of_all _ fun x => ?_)
    · exact (Complex.continuous_exp.comp
        (Complex.continuous_ofReal.mul continuous_const)).aestronglyMeasurable
    · exact (Complex.norm_exp_ofReal_mul_I x).le
  have h1 : charFun (gaussianReal 0 1) 1 =
      ∫ x : ℝ, Complex.exp ((x : ℂ) * Complex.I) ∂(gaussianReal 0 1) := by
    rw [charFun_apply_real]
    simp
  have h2 : charFun (gaussianReal 0 1) 1 = ((Real.exp (-1 / 2) : ℝ) : ℂ) := by
    rw [charFun_gaussianReal, Complex.ofReal_exp]
    congr 1
    first
      | (push_cast; ring)
      | (simp; ring)
      | norm_num
      | (simp; norm_num)
  have h3 := Complex.reCLM.integral_comp_comm hint
  simp only [Complex.reCLM_apply, Complex.exp_ofReal_mul_I_re] at h3
  rw [h3, ← h1, h2, Complex.ofReal_re]

/-! ### (e) some signing is far -/

theorem mean_close {α : Type*} [Fintype α] [Nonempty α] (F : α → ℝ) (c g : ℝ)
    (h : ∀ a, |F a - c| < g) : |mean F - c| < g := by
  have hN : (0 : ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  have hN' : (Fintype.card α : ℝ) ≠ 0 := hN.ne'
  have e : mean F - c = (Fintype.card α : ℝ)⁻¹ * ∑ a, (F a - c) := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    unfold mean
    field_simp
  rw [e, abs_mul, abs_of_pos (inv_pos.2 hN)]
  calc (Fintype.card α : ℝ)⁻¹ * |∑ a, (F a - c)|
      ≤ (Fintype.card α : ℝ)⁻¹ * ∑ a, |F a - c| := by
        apply mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) (inv_pos.2 hN).le
    _ < (Fintype.card α : ℝ)⁻¹ * ∑ _a : α, g := by
        apply mul_lt_mul_of_pos_left _ (inv_pos.2 hN)
        exact Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty (fun a _ => h a)
    _ = g := by
        rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
        field_simp

theorem two_mul_g (L S : ℝ) (hS : S ≠ 0) : L / (8 * S ^ 2) * 2 = L / (4 * S ^ 2) := by
  field_simp
  ring

theorem sum_rows {l t : ℕ} (p : Fin l → V m) (u : V m) (r : Fin t → V m)
    (pr : (Fin l → Bool) × (Fin t → Bool)) (y : V m) :
    ∑ k : Fin (l + l + t),
        sgn ((Fin.append (Fin.append pr.1 pr.1) pr.2 : Fin (l + l + t) → Bool) k) *
          h (rows p u r k) y =
      ∑ i, sgn (pr.1 i) * (h (p i) y + h (p i + u) y) + ∑ j, sgn (pr.2 j) * h (r j) y := by
  rw [Fin.sum_univ_add, Fin.sum_univ_add]
  simp only [rows, Fin.append_left, Fin.append_right, mul_add, Finset.sum_add_distrib]

/-- (e) Some signing is far from `exp (-1/2)`. -/
theorem exists_signing {l t : ℕ} (p : Fin l → V m) (u : V m) (hu : u ≠ 0) (r : Fin t → V m)
    (hs : 1 ≤ l + l + t) :
    ∃ ε : Fin (l + l + t) → Bool,
      (l : ℝ) * ((l : ℝ) - 1) / (8 * ((l + l + t : ℕ) : ℝ) ^ 2) ≤
        |avg (fun y => Real.cos (xs (l + l + t) * ∑ k, sgn (ε k) * h (rows p u r k) y)) -
          Real.exp (-1 / 2)| := by
  by_contra hcon
  push_neg at hcon
  set x := xs (l + l + t) with hx
  set F : (Fin (l + l + t) → Bool) → ℝ :=
    fun ε => avg (fun y => Real.cos (x * ∑ k, sgn (ε k) * h (rows p u r k) y)) with hF
  set g : ℝ := (l : ℝ) * ((l : ℝ) - 1) / (8 * ((l + l + t : ℕ) : ℝ) ^ 2) with hg
  have hA : |mean F - Real.exp (-1 / 2)| < g := mean_close F _ g hcon
  have hmeanA : mean F = Real.cos x ^ (l + l + t) := avg_cos_indep (l + l + t) (rows p u r) x
  let φ : (Fin l → Bool) × (Fin t → Bool) → (Fin (l + l + t) → Bool) :=
    fun pr => (Fin.append (Fin.append pr.1 pr.1) pr.2 : Fin (l + l + t) → Bool)
  have hB : |mean (fun pr => F (φ pr)) - Real.exp (-1 / 2)| < g :=
    mean_close (fun pr => F (φ pr)) _ g (fun pr => hcon (φ pr))
  have hpt : ∀ pr : (Fin l → Bool) × (Fin t → Bool), F (φ pr) =
      avg (fun y => Real.cos (x * (∑ i, sgn (pr.1 i) * (h (p i) y + h (p i + u) y) +
        ∑ j, sgn (pr.2 j) * h (r j) y))) := by
    intro pr
    simp only [hF, φ, sum_rows p u r pr]
  have hmeanB : mean (fun pr => F (φ pr)) = Real.cos x ^ t * (1 + Real.cos (2 * x) ^ l) / 2 := by
    rw [← avg_cos_shared p u hu r x]
    unfold mean
    rw [Finset.sum_congr rfl (fun pr _ => hpt pr)]
  have hs0 : (0 : ℝ) < ((l + l + t : ℕ) : ℝ) := by exact_mod_cast hs
  have hgap := cos_gap (l + l + t) l hs (by omega)
  have ht : l + l + t - 2 * l = t := by omega
  rw [ht] at hgap
  have h2g := two_mul_g ((l : ℝ) * ((l : ℝ) - 1)) ((l + l + t : ℕ) : ℝ) hs0.ne'
  rw [← hg] at h2g
  rw [hmeanA] at hA
  rw [hmeanB] at hB
  rw [abs_lt] at hA hB
  have hgap' : (l : ℝ) * ((l : ℝ) - 1) / (4 * ((l + l + t : ℕ) : ℝ) ^ 2) ≤
      Real.cos x ^ t * (1 + Real.cos (2 * x) ^ l) / 2 - Real.cos x ^ (l + l + t) := hgap
  linarith [hA.1, hA.2, hB.1, hB.2]

/-! ### (f) coupling lower bound -/

/-- (f) A coupling lower bound: `|E cos f(U) - exp (-1/2)| ≤ E |f(U) - Z|`. -/
theorem coupling_lower {Ω : Type u} [MeasurableSpace Ω] (P : Measure Ω) (U : Ω → V m)
    (Z : Ω → ℝ) (hc : IsCoupling P U Z) (f : V m → ℝ) :
    |avg (fun v => Real.cos (f v)) - Real.exp (-1 / 2)| ≤ ∫ ω, |f (U ω) - Z ω| ∂P := by
  haveI := hc.isProb
  letI : MeasurableSpace (V m) := ⊤
  haveI : DiscreteMeasurableSpace (V m) := ⟨fun _ => MeasurableSpace.measurableSet_top⟩
  have hUm : Measurable U := measurable_to_countable' hc.measU
  have hfm : Measurable f := Measurable.of_discrete
  have hZm := hc.measZ
  -- integrability
  have hI1 : Integrable (fun ω => Real.cos (f (U ω))) P := by
    refine Integrable.mono' (integrable_const (1 : ℝ)) ?_ (ae_of_all _ fun ω => ?_)
    · exact (Real.continuous_cos.measurable.comp (hfm.comp hUm)).aestronglyMeasurable
    · simpa using Real.abs_cos_le_one _
  have hI2 : Integrable (fun ω => Real.cos (Z ω)) P := by
    refine Integrable.mono' (integrable_const (1 : ℝ)) ?_ (ae_of_all _ fun ω => ?_)
    · exact (Real.continuous_cos.measurable.comp hZm).aestronglyMeasurable
    · simpa using Real.abs_cos_le_one _
  have hZint : Integrable Z P := by
    have h0 : Integrable (id : ℝ → ℝ) (gaussianReal 0 1) :=
      (memLp_id_gaussianReal 1).integrable (by simp)
    rw [← hc.lawZ] at h0
    exact (integrable_map_measure (by exact measurable_id.aestronglyMeasurable)
      hZm.aemeasurable).1 h0
  have hfU : Integrable (fun ω => f (U ω)) P := by
    have : Integrable (f : V m → ℝ) (P.map U) := Integrable.of_finite
    exact (integrable_map_measure this.aestronglyMeasurable hUm.aemeasurable).1 this
  have hgi : Integrable (fun ω => |f (U ω) - Z ω|) P := (hfU.sub hZint).abs
  -- the two expectations
  have hEU : ∫ ω, Real.cos (f (U ω)) ∂P = avg (fun v => Real.cos (f v)) := by
    rw [← integral_map (f := fun v => Real.cos (f v)) hUm.aemeasurable
      (Real.continuous_cos.measurable.comp hfm).aestronglyMeasurable]
    have hfin : Integrable (fun v : V m => Real.cos (f v)) (P.map U) := Integrable.of_finite
    rw [integral_fintype hfin]
    unfold avg
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun v _ => ?_)
    have hv : (P.map U).real {v} = (Fintype.card (V m) : ℝ)⁻¹ := by
      rw [measureReal_def, Measure.map_apply hUm (measurableSet_singleton v), hc.unif v]
      simp
    rw [hv, smul_eq_mul]
  have hEZ : ∫ ω, Real.cos (Z ω) ∂P = Real.exp (-1 / 2) := by
    rw [← integral_map hZm.aemeasurable Real.continuous_cos.aestronglyMeasurable, hc.lawZ,
      integral_cos_gaussian]
  calc |avg (fun v => Real.cos (f v)) - Real.exp (-1 / 2)|
      = |∫ ω, (Real.cos (f (U ω)) - Real.cos (Z ω)) ∂P| := by
        rw [integral_sub hI1 hI2, hEU, hEZ]
    _ ≤ ∫ ω, |Real.cos (f (U ω)) - Real.cos (Z ω)| ∂P := by
        simpa using norm_integral_le_integral_norm (μ := P)
          (fun ω => Real.cos (f (U ω)) - Real.cos (Z ω))
    _ ≤ ∫ ω, |f (U ω) - Z ω| ∂P :=
        integral_mono_of_nonneg (ae_of_all _ fun ω => abs_nonneg _) hgi
          (ae_of_all _ fun ω => Real.abs_cos_sub_cos_le _ _)

end GaussThreshold
