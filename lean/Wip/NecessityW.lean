import GaussThreshold.Basic

/-!
# L4 (necessity), with proofs
-/

namespace GaussThreshold

open MeasureTheory ProbabilityTheory

variable {m : ℕ}

theorem empCdf_nonneg (f : V m → ℝ) (t : ℝ) : 0 ≤ empCdf f t := by
  unfold empCdf
  positivity

theorem empCdf_le_one (f : V m → ℝ) (t : ℝ) : empCdf f t ≤ 1 := by
  unfold empCdf
  have hN : (0 : ℝ) < Fintype.card (V m) := by exact_mod_cast Fintype.card_pos
  rw [div_le_one hN]
  exact_mod_cast Finset.card_le_univ _

theorem jump_lemma (f : V m → ℝ) (G : ℝ → ℝ) (hG : Continuous G)
    (hG0 : ∀ t, 0 ≤ G t) (hG1 : ∀ t, G t ≤ 1) (t0 α : ℝ)
    (hα : α ≤ ((Finset.univ.filter fun y => f y = t0).card : ℝ) / (Fintype.card (V m) : ℝ)) :
    BddAbove (Set.range fun t => |empCdf f t - G t|) ∧
      α / 2 ≤ ⨆ t, |empCdf f t - G t| := by
  have hbdd : BddAbove (Set.range fun t => |empCdf f t - G t|) := by
    refine ⟨1, ?_⟩
    rintro _ ⟨t, rfl⟩
    have h1 := empCdf_nonneg f t
    have h2 := empCdf_le_one f t
    have h3 := hG0 t
    have h4 := hG1 t
    show |empCdf f t - G t| ≤ 1
    rw [abs_le]
    constructor <;> linarith
  refine ⟨hbdd, ?_⟩
  have hle : ∀ t, |empCdf f t - G t| ≤ ⨆ t, |empCdf f t - G t| := fun t => le_ciSup hbdd t
  set S := ⨆ t, |empCdf f t - G t| with hS
  by_contra hcon
  push_neg at hcon
  have hε : 0 < α - 2 * S := by linarith
  obtain ⟨δ, hδ, hδ'⟩ := Metric.continuousAt_iff.1 (hG.continuousAt (x := t0)) (α - 2 * S) hε
  have hdist : dist (t0 - δ / 2) t0 < δ := by
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith
  have hG' := hδ' hdist
  rw [Real.dist_eq] at hG'
  have hd : Disjoint (Finset.univ.filter fun y => f y ≤ t0 - δ / 2)
      (Finset.univ.filter fun y => f y = t0) := by
    rw [Finset.disjoint_filter]
    intro y _ h1 h2
    rw [h2] at h1
    linarith
  have hsub : (Finset.univ.filter fun y => f y ≤ t0 - δ / 2) ∪
      (Finset.univ.filter fun y => f y = t0) ⊆ Finset.univ.filter fun y => f y ≤ t0 := by
    intro y hy
    simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and] at hy ⊢
    rcases hy with h1 | h1
    · linarith
    · exact h1.le
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_union_of_disjoint hd] at hcard
  have hcardR : ((Finset.univ.filter fun y => f y ≤ t0 - δ / 2).card : ℝ) +
      ((Finset.univ.filter fun y => f y = t0).card : ℝ) ≤
      ((Finset.univ.filter fun y => f y ≤ t0).card : ℝ) := by exact_mod_cast hcard
  have hN : (0 : ℝ) < Fintype.card (V m) := by exact_mod_cast Fintype.card_pos
  have hα' := (le_div_iff₀ hN).1 hα
  have hjump : α ≤ empCdf f t0 - empCdf f (t0 - δ / 2) := by
    unfold empCdf
    rw [← sub_div, le_div_iff₀ hN]
    linarith
  have a1 := abs_le.1 (hle t0)
  have a2 := abs_le.1 (hle (t0 - δ / 2))
  have a3 := abs_lt.1 hG'
  linarith [a1.1, a1.2, a2.1, a2.2, a3.1, a3.2]

theorem few_values (f : V m → ℝ) (G : ℝ → ℝ) (hG : Continuous G)
    (hG0 : ∀ t, 0 ≤ G t) (hG1 : ∀ t, G t ≤ 1) (n : ℕ) (hn : 1 ≤ n)
    (hf : (Finset.univ.image f).card ≤ n) :
    1 / (2 * (n : ℝ)) ≤ ⨆ t, |empCdf f t - G t| := by
  set T : Finset ℝ := Finset.univ.image f with hT
  have hTne : T.Nonempty := by
    rw [hT]
    exact Finset.univ_nonempty.image f
  have hTpos : (0 : ℝ) < T.card := by exact_mod_cast hTne.card_pos
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hN : (0 : ℝ) < Fintype.card (V m) := by exact_mod_cast Fintype.card_pos
  have hmaps : ∀ a ∈ (Finset.univ : Finset (V m)), f a ∈ T := by
    intro a _
    rw [hT]
    exact Finset.mem_image_of_mem f (Finset.mem_univ a)
  have hb : T.card • ((Fintype.card (V m) : ℝ) / T.card) ≤ ((Finset.univ : Finset (V m)).card : ℝ) := by
    rw [nsmul_eq_mul, Finset.card_univ]
    exact le_of_eq (by field_simp)
  obtain ⟨t0, _, hcard⟩ := Finset.exists_le_card_fiber_of_nsmul_le_card_of_maps_to hmaps hTne hb
  have hTn : (T.card : ℝ) ≤ n := by exact_mod_cast hf
  have h1 : (Fintype.card (V m) : ℝ) ≤ ((Finset.univ.filter fun y => f y = t0).card : ℝ) * T.card := by
    rw [div_le_iff₀ hTpos] at hcard
    exact hcard
  have hα : 1 / (n : ℝ) ≤ ((Finset.univ.filter fun y => f y = t0).card : ℝ) /
      (Fintype.card (V m) : ℝ) := by
    rw [le_div_iff₀ hN]
    have hc0 : (0 : ℝ) ≤ ((Finset.univ.filter fun y => f y = t0).card : ℝ) := Nat.cast_nonneg _
    have : (Fintype.card (V m) : ℝ) / n ≤ ((Finset.univ.filter fun y => f y = t0).card : ℝ) := by
      rw [div_le_iff₀ hn0]
      nlinarith
    calc 1 / (n : ℝ) * (Fintype.card (V m) : ℝ) = (Fintype.card (V m) : ℝ) / n := by ring
      _ ≤ _ := this
  have := (jump_lemma f G hG hG0 hG1 t0 (1 / (n : ℝ)) hα).2
  calc 1 / (2 * (n : ℝ)) = 1 / (n : ℝ) / 2 := by field_simp
    _ ≤ _ := this

theorem equal_weights (s : ℕ) (hs : 1 ≤ s) (w : Fin s → V m) (ε : Fin s → Bool) :
    (Finset.univ.image fun y : V m => (1 / Real.sqrt s) * ∑ k, sgn (ε k) * h (w k) y).card
      ≤ s + 1 := by
  have key : ∀ y : V m, ∑ k, sgn (ε k) * h (w k) y =
      2 * ((Finset.univ.filter (fun k => sgn (ε k) * h (w k) y = 1)).card : ℝ) - s := by
    intro y
    have hk : ∀ k, sgn (ε k) * h (w k) y =
        2 * (if sgn (ε k) * h (w k) y = 1 then (1 : ℝ) else 0) - 1 := by
      intro k
      rcases sgn_cases (ε k) with h1 | h1 <;> rcases h_cases (w k) y with h2 | h2 <;>
        norm_num [h1, h2]
    calc ∑ k, sgn (ε k) * h (w k) y
        = ∑ k, (2 * (if sgn (ε k) * h (w k) y = 1 then (1 : ℝ) else 0) - 1) :=
          Finset.sum_congr rfl (fun k _ => hk k)
      _ = 2 * ((Finset.univ.filter (fun k => sgn (ε k) * h (w k) y = 1)).card : ℝ) - s := by
          rw [Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_boole]
          simp
  calc (Finset.univ.image fun y : V m => (1 / Real.sqrt s) * ∑ k, sgn (ε k) * h (w k) y).card
      ≤ (Finset.univ.image (fun j : Fin (s + 1) =>
          (1 / Real.sqrt s) * (2 * ((j : ℕ) : ℝ) - s))).card := by
        apply Finset.card_le_card
        intro v hv
        simp only [Finset.mem_image, Finset.mem_univ, true_and] at hv ⊢
        obtain ⟨y, rfl⟩ := hv
        refine ⟨⟨(Finset.univ.filter (fun k => sgn (ε k) * h (w k) y = 1)).card,
          Nat.lt_succ_of_le (le_trans (Finset.card_filter_le _ _) (by simp))⟩, ?_⟩
        simp [key y]
    _ ≤ (Finset.univ : Finset (Fin (s + 1))).card := Finset.card_image_le
    _ = s + 1 := by simp

theorem gaussian_cdf_continuous : Continuous Phi := by
  unfold Phi
  haveI : NullSingletonClass (gaussianReal 0 1) :=
    nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero
  have hmono : Monotone (cdf (gaussianReal 0 1)) := monotone_cdf _
  rw [continuous_iff_continuousAt]
  intro a
  rw [hmono.continuousAt_iff_leftLim_eq_rightLim, StieltjesFunction.rightLim_eq]
  have hs : (cdf (gaussianReal 0 1)).measure {a} = 0 := by
    rw [measure_cdf]
    exact measure_singleton a
  rw [StieltjesFunction.measure_singleton] at hs
  have h1 := ENNReal.ofReal_eq_zero.1 hs
  have h2 : Function.leftLim (cdf (gaussianReal 0 1)) a ≤ cdf (gaussianReal 0 1) a :=
    hmono.leftLim_le le_rfl
  linarith

/-- Headline. -/
theorem equal_weights_far (s : ℕ) (hs : 1 ≤ s) (w : Fin s → V m) (ε : Fin s → Bool) :
    1 / (2 * ((s : ℝ) + 1)) ≤
      ⨆ t, |empCdf (fun y : V m => (1 / Real.sqrt s) * ∑ k, sgn (ε k) * h (w k) y) t - Phi t| := by
  have := few_values (fun y : V m => (1 / Real.sqrt s) * ∑ k, sgn (ε k) * h (w k) y) Phi
    gaussian_cdf_continuous (fun t => cdf_nonneg _ t) (fun t => cdf_le_one _ t) (s + 1)
    (by omega) (equal_weights s hs w ε)
  push_cast at this
  exact this

end GaussThreshold
