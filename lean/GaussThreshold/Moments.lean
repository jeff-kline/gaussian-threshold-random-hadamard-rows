import GaussThreshold.Defs
import GaussThreshold.Necessity

/-!
# Round 2: the moment-matching block (finite part of Proposition 7.4)

Statements pinned by the orchestrator (round 2). A block of `r = (t^2+2)/3` signs whose sum `J`
is `±t` with probability `r/(2t^2)` each and `0` with probability `1 - r/t^2`, uniform on the
slice given `J`. It matches independent fair signs in every moment of order at most four, yet its
normalized sum has an atom at zero of mass `2/3 - 2/(3t^2)`.
-/

namespace GaussThreshold

open Finset

/-- Sign vectors of length `r`. -/
abbrev Signs (r : ℕ) := Fin r → Bool

/-- The sum of the signs. -/
noncomputable def ssum {r : ℕ} (x : Signs r) : ℝ := ∑ i, sgn (x i)

/-- Number of sign vectors of length `r` with sum `J`. -/
noncomputable def sliceCard (r : ℕ) (J : ℝ) : ℝ :=
  ((univ.filter fun x : Signs r => ssum x = J).card : ℝ)

/-- Admissible parameters: `t ≥ 4`, `t` even, `3 ∤ t`. -/
def Admissible (t : ℕ) : Prop := 4 ≤ t ∧ Even t ∧ ¬ 3 ∣ t

/-- Block length `r = (t^2 + 2)/3`. -/
def blockLen (t : ℕ) : ℕ := (t ^ 2 + 2) / 3

/-- The block law. -/
noncomputable def blockP (t : ℕ) (x : Signs (blockLen t)) : ℝ :=
  if ssum x = (t : ℝ) then ((blockLen t : ℝ) / (2 * (t : ℝ) ^ 2)) / sliceCard (blockLen t) t
  else if ssum x = -(t : ℝ) then
    ((blockLen t : ℝ) / (2 * (t : ℝ) ^ 2)) / sliceCard (blockLen t) (-(t : ℝ))
  else if ssum x = 0 then (1 - (blockLen t : ℝ) / (t : ℝ) ^ 2) / sliceCard (blockLen t) 0
  else 0

/-- Distribution function of the normalized sum `J / √r` under the block law. -/
noncomputable def blockCdf (t : ℕ) (τ : ℝ) : ℝ :=
  ∑ x : Signs (blockLen t), if ssum x / Real.sqrt (blockLen t) ≤ τ then blockP t x else 0

theorem blockLen_spec (t : ℕ) (ht : Admissible t) :
    3 * blockLen t = t ^ 2 + 2 ∧ Even (blockLen t) ∧ t ≤ blockLen t := by
  obtain ⟨h4, ⟨s, hs⟩, h3⟩ := ht
  have hmod : t ^ 2 % 3 = 1 := by
    have : t % 3 = 1 ∨ t % 3 = 2 := by omega
    rcases this with h | h <;> rw [Nat.pow_mod, h] <;> norm_num
  have hsq : t ^ 2 = 4 * (s * s) := by rw [hs]; ring
  have h16 : 4 * t ≤ t ^ 2 := by nlinarith [Nat.mul_le_mul_right t h4]
  have e : 3 * blockLen t = t ^ 2 + 2 := by unfold blockLen; omega
  refine ⟨e, ?_, ?_⟩
  · rw [Nat.even_iff]; omega
  · omega

/-! ### Helper lemmas (round 2) -/

theorem sgn_sq (b : Bool) : sgn b * sgn b = 1 := by cases b <;> simp [sgn]

theorem sgn_not (b : Bool) : sgn (!b) = -sgn b := by cases b <;> simp [sgn]

/-- Flip every sign. -/
def flipS {r : ℕ} (x : Signs r) : Signs r := fun i => !x i

@[simp] theorem flipS_apply {r : ℕ} (x : Signs r) (i : Fin r) : flipS x i = !x i := rfl

theorem flipS_involutive (r : ℕ) : Function.Involutive (flipS : Signs r → Signs r) := by
  intro x
  funext i
  simp

theorem ssum_flip {r : ℕ} (x : Signs r) : ssum (flipS x) = -ssum x := by
  unfold ssum
  simp [sgn_not, Finset.sum_neg_distrib]

theorem sliceCard_neg (r : ℕ) (J : ℝ) : sliceCard r (-J) = sliceCard r J := by
  have h : (univ.filter fun x : Signs r => ssum x = -J).card =
      (univ.filter fun x : Signs r => ssum x = J).card := by
    rw [Finset.card_filter, Finset.card_filter]
    exact Fintype.sum_bijective flipS (flipS_involutive r).bijective _ _ (fun x => by
      simp only [ssum_flip, neg_eq_iff_eq_neg])
  unfold sliceCard
  rw [h]

theorem sum_ite_ssum (r : ℕ) (J K : ℝ) :
    ∑ x : Signs r, (if ssum x = J then K else 0) = sliceCard r J * K := by
  rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
  rfl

theorem exists_ssum (r k : ℕ) (hk : k ≤ r) : ∃ x : Signs r, ssum x = 2 * (k : ℝ) - r := by
  refine ⟨fun i => decide ((i : ℕ) < k), ?_⟩
  have h1 : ∀ i : Fin r, sgn (decide ((i : ℕ) < k)) = if (i : ℕ) < k then (1 : ℝ) else -1 := by
    intro i
    by_cases h : (i : ℕ) < k <;> simp [sgn, h]
  have h2 : ssum (fun i : Fin r => decide ((i : ℕ) < k)) =
      ∑ i : Fin r, (if (i : ℕ) < k then (1 : ℝ) else -1) := by
    unfold ssum
    exact Finset.sum_congr rfl (fun i _ => h1 i)
  rw [h2]
  have h3 : ∑ i : Fin r, (if (i : ℕ) < k then (1 : ℝ) else -1) =
      ∑ j ∈ range r, (if j < k then (1 : ℝ) else -1) :=
    Fin.sum_univ_eq_sum_range (fun j : ℕ => if j < k then (1 : ℝ) else -1) r
  rw [h3, ← Finset.sum_range_add_sum_Ico _ hk]
  have c1 : ∀ j ∈ range k, (if j < k then (1 : ℝ) else -1) = 1 :=
    fun j hj => if_pos (Finset.mem_range.1 hj)
  have c2 : ∀ j ∈ Ico k r, (if j < k then (1 : ℝ) else -1) = -1 :=
    fun j hj => if_neg (by have := (Finset.mem_Ico.1 hj).1; omega)
  have e1 : ∑ j ∈ range k, (if j < k then (1 : ℝ) else -1) = k := by
    rw [Finset.sum_congr rfl c1]
    simp
  have e2 : ∑ j ∈ Ico k r, (if j < k then (1 : ℝ) else -1) = -((r : ℝ) - k) := by
    rw [Finset.sum_congr rfl c2]
    simp [Nat.cast_sub hk]
  rw [e1, e2]
  ring

theorem sliceCard_ne_zero {r : ℕ} {J : ℝ} (h : ∃ x : Signs r, ssum x = J) :
    sliceCard r J ≠ 0 := by
  obtain ⟨x, hx⟩ := h
  unfold sliceCard
  have : (univ.filter fun x : Signs r => ssum x = J).card ≠ 0 :=
    (Finset.card_pos.2 ⟨x, by simp [hx]⟩).ne'
  exact_mod_cast this

theorem slice_exists (t : ℕ) (ht : Admissible t) :
    (∃ x : Signs (blockLen t), ssum x = (t : ℝ)) ∧
    (∃ x : Signs (blockLen t), ssum x = -(t : ℝ)) ∧
    ∃ x : Signs (blockLen t), ssum x = 0 := by
  obtain ⟨_, hre, htr⟩ := blockLen_spec t ht
  obtain ⟨a, ha⟩ := hre
  obtain ⟨s, hs⟩ := ht.2.1
  have haR : (blockLen t : ℝ) = a + a := by exact_mod_cast ha
  have hsR : (t : ℝ) = s + s := by exact_mod_cast hs
  have hsa : s ≤ a := by omega
  refine ⟨?_, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := exists_ssum (blockLen t) (a + s) (by omega)
    refine ⟨x, ?_⟩
    rw [hx]
    push_cast
    linarith
  · obtain ⟨x, hx⟩ := exists_ssum (blockLen t) (a - s) (by omega)
    refine ⟨x, ?_⟩
    rw [hx, Nat.cast_sub hsa]
    linarith
  · obtain ⟨x, hx⟩ := exists_ssum (blockLen t) a (by omega)
    refine ⟨x, ?_⟩
    rw [hx]
    linarith

/-- Weight constants of the block law. -/
noncomputable def cT (t : ℕ) : ℝ := (blockLen t : ℝ) / (2 * (t : ℝ) ^ 2)

noncomputable def c0 (t : ℕ) : ℝ := 1 - (blockLen t : ℝ) / (t : ℝ) ^ 2

/-- The block law as a function of the sum. -/
noncomputable def bw (t : ℕ) (s : ℝ) : ℝ :=
  if s = (t : ℝ) then cT t / sliceCard (blockLen t) t
  else if s = -(t : ℝ) then cT t / sliceCard (blockLen t) (-(t : ℝ))
  else if s = 0 then c0 t / sliceCard (blockLen t) 0
  else 0

theorem blockP_eq (t : ℕ) (x : Signs (blockLen t)) : blockP t x = bw t (ssum x) := rfl

theorem bw_t (t : ℕ) : bw t (t : ℝ) = cT t / sliceCard (blockLen t) t := by
  unfold bw
  rw [if_pos rfl]

theorem bw_negt (t : ℕ) (h : (0 : ℝ) < t) :
    bw t (-(t : ℝ)) = cT t / sliceCard (blockLen t) (-(t : ℝ)) := by
  have hne : ¬ (-(t : ℝ) = t) := by intro h'; linarith
  unfold bw
  rw [if_neg hne, if_pos rfl]

theorem bw_zero (t : ℕ) (h : (0 : ℝ) < t) : bw t 0 = c0 t / sliceCard (blockLen t) 0 := by
  have h1 : ¬ ((0 : ℝ) = t) := by intro h'; linarith
  have h2 : ¬ ((0 : ℝ) = -(t : ℝ)) := by intro h'; linarith
  unfold bw
  rw [if_neg h1, if_neg h2, if_pos rfl]

theorem bw_other (t : ℕ) (s : ℝ) (h1 : s ≠ t) (h2 : s ≠ -(t : ℝ)) (h3 : s ≠ 0) : bw t s = 0 := by
  unfold bw
  rw [if_neg h1, if_neg h2, if_neg h3]

theorem t_pos (t : ℕ) (ht : Admissible t) : (0 : ℝ) < t := by
  have : 0 < t := by have := ht.1; omega
  exact_mod_cast this

theorem bw_neg (t : ℕ) (ht : Admissible t) (s : ℝ) : bw t (-s) = bw t s := by
  have htpos := t_pos t ht
  have hN := sliceCard_neg (blockLen t) (t : ℝ)
  by_cases h1 : s = t
  · subst h1
    rw [bw_negt t htpos, bw_t, hN]
  · by_cases h2 : s = -(t : ℝ)
    · subst h2
      rw [neg_neg, bw_t, bw_negt t htpos, hN]
    · by_cases h3 : s = 0
      · subst h3
        rw [neg_zero]
      · rw [bw_other t s h1 h2 h3,
          bw_other t (-s) (fun h => h2 (by linarith)) (fun h => h1 (by linarith))
            (fun h => h3 (by linarith))]

theorem cT_nonneg (t : ℕ) : 0 ≤ cT t := by
  unfold cT
  positivity

theorem c0_nonneg (t : ℕ) (ht : Admissible t) : 0 ≤ c0 t := by
  obtain ⟨h3r, _, _⟩ := blockLen_spec t ht
  have h3 : (3 : ℝ) * blockLen t = (t : ℝ) ^ 2 + 2 := by exact_mod_cast h3r
  have h4 : (4 : ℝ) ≤ t := by exact_mod_cast ht.1
  have hpos : (0 : ℝ) < (t : ℝ) ^ 2 := by
    have : (0 : ℝ) < t := by linarith
    positivity
  have : (blockLen t : ℝ) / (t : ℝ) ^ 2 ≤ 1 := by
    rw [div_le_one hpos]
    nlinarith
  unfold c0
  linarith

theorem bw_nonneg (t : ℕ) (ht : Admissible t) (s : ℝ) : 0 ≤ bw t s := by
  unfold bw
  have hN : ∀ J, 0 ≤ sliceCard (blockLen t) J := fun J => by unfold sliceCard; positivity
  split_ifs
  · exact div_nonneg (cT_nonneg t) (hN _)
  · exact div_nonneg (cT_nonneg t) (hN _)
  · exact div_nonneg (c0_nonneg t ht) (hN _)
  · exact le_refl 0

theorem sum_bw (t : ℕ) (ht : Admissible t) (f : ℝ → ℝ) :
    ∑ x : Signs (blockLen t), bw t (ssum x) * f (ssum x) =
      cT t * f (t : ℝ) + cT t * f (-(t : ℝ)) + c0 t * f 0 := by
  have htpos := t_pos t ht
  obtain ⟨hx1, hx2, hx3⟩ := slice_exists t ht
  have N1 := sliceCard_ne_zero hx1
  have N2 := sliceCard_ne_zero hx2
  have N3 := sliceCard_ne_zero hx3
  have key : ∀ s : ℝ, bw t s * f s =
      (if s = (t : ℝ) then cT t / sliceCard (blockLen t) t * f t else 0) +
      (if s = -(t : ℝ) then cT t / sliceCard (blockLen t) (-(t : ℝ)) * f (-(t : ℝ)) else 0) +
      (if s = 0 then c0 t / sliceCard (blockLen t) 0 * f 0 else 0) := by
    intro s
    by_cases h1 : s = t
    · have hn2 : ¬ ((t : ℝ) = -(t : ℝ)) := by intro h; linarith
      have hn3 : ¬ ((t : ℝ) = 0) := by intro h; linarith
      subst h1
      rw [bw_t, if_pos rfl, if_neg hn2, if_neg hn3]
      ring
    · by_cases h2 : s = -(t : ℝ)
      · have hn1 : ¬ (-(t : ℝ) = t) := by intro h; linarith
        have hn3 : ¬ (-(t : ℝ) = 0) := by intro h; linarith
        subst h2
        rw [bw_negt t htpos, if_neg hn1, if_pos rfl, if_neg hn3]
        ring
      · by_cases h3 : s = 0
        · subst h3
          have hn1 : ¬ ((0 : ℝ) = t) := by intro h; linarith
          have hn2 : ¬ ((0 : ℝ) = -(t : ℝ)) := by intro h; linarith
          rw [bw_zero t htpos, if_neg hn1, if_neg hn2, if_pos rfl]
          ring
        · rw [bw_other t s h1 h2 h3, if_neg h1, if_neg h2, if_neg h3]
          ring
  have aux : ∀ (N c g : ℝ), N ≠ 0 → N * (c / N * g) = c * g := by
    intro N c g hN
    field_simp
  rw [Finset.sum_congr rfl (fun x _ => key (ssum x)), Finset.sum_add_distrib,
    Finset.sum_add_distrib, sum_ite_ssum, sum_ite_ssum, sum_ite_ssum, aux _ _ _ N1,
    aux _ _ _ N2, aux _ _ _ N3]

/-- Weighted moment: `∑_x g(J(x)) J(x)^k ∏_{i ∈ A} x_i`. -/
noncomputable def mom {r : ℕ} (g : ℝ → ℝ) (A : Finset (Fin r)) (k : ℕ) : ℝ :=
  ∑ x : Signs r, g (ssum x) * ssum x ^ k * ∏ i ∈ A, sgn (x i)

theorem exists_perm_image {r : ℕ} (A B : Finset (Fin r)) (h : A.card = B.card) :
    ∃ σ : Equiv.Perm (Fin r), A.image σ = B := by
  have hc : Fintype.card {x // x ∈ A} = Fintype.card {x // x ∈ B} := by simp [h]
  let e : {x // x ∈ A} ≃ {x // x ∈ B} := Fintype.equivOfCardEq hc
  refine ⟨Equiv.extendSubtype e, ?_⟩
  have hsub : A.image (Equiv.extendSubtype e) ⊆ B := by
    intro y hy
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hy
    rw [Equiv.extendSubtype_apply_of_mem e a ha]
    exact (e ⟨a, ha⟩).2
  exact Finset.eq_of_subset_of_card_le hsub
    (le_of_eq (by rw [Finset.card_image_of_injective _ (Equiv.injective _)]; exact h.symm))

theorem mom_exch {r : ℕ} (g : ℝ → ℝ) (A B : Finset (Fin r)) (h : A.card = B.card) (k : ℕ) :
    mom g A k = mom g B k := by
  obtain ⟨σ, hσ⟩ := exists_perm_image A B h
  subst hσ
  unfold mom
  let e : Signs r ≃ Signs r :=
    { toFun := fun x j => x (σ.symm j)
      invFun := fun x i => x (σ i)
      left_inv := fun x => by funext i; simp
      right_inv := fun x => by funext j; simp }
  refine Fintype.sum_equiv e _ _ (fun x => ?_)
  have hs : ssum (e x) = ssum x := by
    unfold ssum
    exact Equiv.sum_comp σ.symm (fun i => sgn (x i))
  have hp : ∏ i ∈ A.image σ, sgn (e x i) = ∏ i ∈ A, sgn (x i) := by
    rw [Finset.prod_image (fun a _ b _ hab => σ.injective hab)]
    refine Finset.prod_congr rfl (fun i _ => ?_)
    show sgn (x (σ.symm (σ i))) = sgn (x i)
    simp
  rw [hs, hp]

theorem mom_succ {r : ℕ} (g : ℝ → ℝ) (A : Finset (Fin r)) (k : ℕ) :
    mom g A (k + 1) = ∑ i ∈ A, mom g (A.erase i) k + ∑ i ∈ Aᶜ, mom g (insert i A) k := by
  have key : ∀ x : Signs r, g (ssum x) * ssum x ^ (k + 1) * ∏ i ∈ A, sgn (x i) =
      ∑ i ∈ A, g (ssum x) * ssum x ^ k * ∏ j ∈ A.erase i, sgn (x j) +
      ∑ i ∈ Aᶜ, g (ssum x) * ssum x ^ k * ∏ j ∈ insert i A, sgn (x j) := by
    intro x
    have h1 : ssum x * ∏ i ∈ A, sgn (x i) =
        ∑ i ∈ A, ∏ j ∈ A.erase i, sgn (x j) + ∑ i ∈ Aᶜ, ∏ j ∈ insert i A, sgn (x j) := by
      unfold ssum
      rw [Finset.sum_mul,
        ← Finset.sum_add_sum_compl A (fun i => sgn (x i) * ∏ j ∈ A, sgn (x j))]
      congr 1
      · refine Finset.sum_congr rfl (fun i hi => ?_)
        rw [← Finset.mul_prod_erase A (fun j => sgn (x j)) hi, ← mul_assoc, sgn_sq, one_mul]
      · refine Finset.sum_congr rfl (fun i hi => ?_)
        rw [Finset.prod_insert (Finset.mem_compl.1 hi)]
    rw [← Finset.mul_sum, ← Finset.mul_sum, ← mul_add, ← h1]
    ring
  unfold mom
  simp only [key]
  rw [Finset.sum_add_distrib]
  congr 1 <;> exact Finset.sum_comm

theorem mom_rec {r : ℕ} (g : ℝ → ℝ) (A B C : Finset (Fin r)) (a k n : ℕ) (hA : A.card = a)
    (hB : 0 < a → B.card + 1 = a) (hC : C.card = a + 1) (hn : n = k + 1) :
    mom g A n = (a : ℝ) * mom g B k + ((r : ℝ) - a) * mom g C k := by
  subst hn
  rw [mom_succ]
  have hle : a ≤ r := by
    rw [← hA]
    simpa using Finset.card_le_univ A
  congr 1
  · have h : ∀ i ∈ A, mom g (A.erase i) k = mom g B k := by
      intro i hi
      apply mom_exch
      have hpos : 0 < a := by rw [← hA]; exact Finset.card_pos.2 ⟨i, hi⟩
      have := hB hpos
      rw [Finset.card_erase_of_mem hi]
      omega
    rw [Finset.sum_congr rfl h, Finset.sum_const, nsmul_eq_mul, hA]
  · have h : ∀ i ∈ Aᶜ, mom g (insert i A) k = mom g C k := by
      intro i hi
      apply mom_exch
      rw [Finset.card_insert_of_notMem (Finset.mem_compl.1 hi), hC, hA]
    rw [Finset.sum_congr rfl h, Finset.sum_const, nsmul_eq_mul, Finset.card_compl,
      Fintype.card_fin, hA, Nat.cast_sub hle]

theorem mom_odd {r : ℕ} (g : ℝ → ℝ) (hg : ∀ s, g (-s) = g s) (A : Finset (Fin r)) (k : ℕ)
    (h : Odd (A.card + k)) : mom g A k = 0 := by
  have h1 : ∀ x : Signs r, g (ssum (flipS x)) * ssum (flipS x) ^ k * ∏ i ∈ A, sgn (flipS x i) =
      -(g (ssum x) * ssum x ^ k * ∏ i ∈ A, sgn (x i)) := by
    intro x
    have hp : ∏ i ∈ A, sgn (flipS x i) = (-1) ^ A.card * ∏ i ∈ A, sgn (x i) := by
      simp only [flipS_apply, sgn_not]
      rw [show ∏ i ∈ A, -sgn (x i) = ∏ i ∈ A, ((-1 : ℝ) * sgn (x i)) from
        Finset.prod_congr rfl (fun i _ => by ring), Finset.prod_mul_distrib, Finset.prod_const]
    have hodd : (-1 : ℝ) ^ A.card * (-1) ^ k = -1 := by
      rw [← pow_add]
      exact h.neg_one_pow
    rw [ssum_flip, hg, hp, neg_pow (ssum x) k]
    linear_combination (g (ssum x) * ssum x ^ k * ∏ i ∈ A, sgn (x i)) * hodd
  have hS : ∑ x : Signs r, g (ssum x) * ssum x ^ k * ∏ i ∈ A, sgn (x i) =
      ∑ x : Signs r, -(g (ssum x) * ssum x ^ k * ∏ i ∈ A, sgn (x i)) :=
    Fintype.sum_bijective flipS (flipS_involutive r).bijective _ _ (fun x => by
      beta_reduce
      have := h1 x
      linarith)
  rw [Finset.sum_neg_distrib] at hS
  unfold mom
  linarith

/-- Summing a nonempty product of signs over all sign vectors gives `0`. -/
theorem sum_prod_sgn {r : ℕ} (A : Finset (Fin r)) (hA : A.Nonempty) :
    ∑ x : Signs r, ∏ i ∈ A, sgn (x i) = 0 := by
  obtain ⟨i0, hi0⟩ := hA
  have h : ∏ i : Fin r, ∑ b ∈ (Finset.univ : Finset Bool), (if i ∈ A then sgn b else 1)
      = ∑ x ∈ Fintype.piFinset (fun _ : Fin r => (Finset.univ : Finset Bool)),
          ∏ i : Fin r, (if i ∈ A then sgn (x i) else 1) :=
    Finset.prod_univ_sum (fun _ : Fin r => (Finset.univ : Finset Bool))
      (fun i b => if i ∈ A then sgn b else 1)
  have h1 : ∏ i : Fin r, ∑ b ∈ (Finset.univ : Finset Bool), (if i ∈ A then sgn b else 1) = 0 := by
    apply Finset.prod_eq_zero (Finset.mem_univ i0)
    simp [Fintype.sum_bool, hi0, sgn]
  rw [h1, Fintype.piFinset_univ] at h
  have h2 : ∀ x : Signs r, ∏ i : Fin r, (if i ∈ A then sgn (x i) else 1) = ∏ i ∈ A, sgn (x i) := by
    intro x
    rw [Finset.prod_ite_mem, Finset.univ_inter]
  simp only [h2] at h
  exact h.symm

theorem mean_prod_zero {r : ℕ} (A : Finset (Fin r)) (hA : A.Nonempty) :
    mean (fun x : Signs r => ∏ i ∈ A, sgn (x i)) = 0 := by
  show (Fintype.card (Signs r) : ℝ)⁻¹ * ∑ x : Signs r, ∏ i ∈ A, sgn (x i) = 0
  rw [sum_prod_sgn A hA, mul_zero]

theorem mean_prod_empty (r : ℕ) :
    mean (fun x : Signs r => ∏ i ∈ (∅ : Finset (Fin r)), sgn (x i)) = 1 := by
  show (Fintype.card (Signs r) : ℝ)⁻¹ * ∑ x : Signs r, ∏ i ∈ (∅ : Finset (Fin r)), sgn (x i) = 1
  have hc : (Fintype.card (Signs r) : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [Finset.prod_empty, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  exact inv_mul_cancel₀ hc

theorem chain_gen {r : ℕ} (hr : 4 ≤ r) (g : ℝ → ℝ) (T : ℝ)
    (h0 : mom g (∅ : Finset (Fin r)) 0 = 1) (h2 : mom g (∅ : Finset (Fin r)) 2 = r)
    (h4 : mom g (∅ : Finset (Fin r)) 4 = r * T) (hT : T = 3 * r - 2) :
    (∀ A : Finset (Fin r), A.card = 2 → mom g A 0 = 0) ∧
    (∀ A : Finset (Fin r), A.card = 4 → mom g A 0 = 0) := by
  have hrR : (4 : ℝ) ≤ r := by exact_mod_cast hr
  have hex : ∀ a : ℕ, a ≤ r → ∃ S : Finset (Fin r), S.card = a := by
    intro a ha
    obtain ⟨S, -, hS⟩ := Finset.exists_subset_card_eq
      (s := (Finset.univ : Finset (Fin r))) (n := a) (by simpa using ha)
    exact ⟨S, hS⟩
  obtain ⟨S1, hS1⟩ := hex 1 (by omega)
  obtain ⟨S2, hS2⟩ := hex 2 (by omega)
  obtain ⟨S3, hS3⟩ := hex 3 (by omega)
  obtain ⟨S4, hS4⟩ := hex 4 hr
  have hE : (∅ : Finset (Fin r)).card = 0 := Finset.card_empty
  have cancel : ∀ c p q : ℝ, c ≠ 0 → c * (p - q) = 0 → p = q := by
    intro c p q hc h
    have := (mul_eq_zero.1 h).resolve_left hc
    linarith
  have r0 : (r : ℝ) ≠ 0 := (by linarith : (0 : ℝ) < r).ne'
  have r1 : (r : ℝ) - 1 ≠ 0 := (by linarith : (0 : ℝ) < r - 1).ne'
  have r2 : (r : ℝ) - 2 ≠ 0 := (by linarith : (0 : ℝ) < r - 2).ne'
  have r3 : (r : ℝ) - 3 ≠ 0 := (by linarith : (0 : ℝ) < r - 3).ne'
  have e1 := mom_rec g ∅ ∅ S1 0 1 2 hE (fun h => absurd h (lt_irrefl 0)) (by omega) (by norm_num)
  push_cast at e1
  have p1 : mom g S1 1 = 1 := cancel _ _ _ r0 (by linarith)
  have e2 := mom_rec g ∅ ∅ S1 0 3 4 hE (fun h => absurd h (lt_irrefl 0)) (by omega) (by norm_num)
  push_cast at e2
  have u3 : mom g S1 3 = T := cancel _ _ _ r0 (by linarith)
  have e3 := mom_rec g S1 ∅ S2 1 2 3 hS1 (fun _ => by omega) (by omega) (by norm_num)
  push_cast at e3
  have q2 : mom g S2 2 = 2 := cancel _ _ _ r1 (by linarith)
  have e4 := mom_rec g S2 S1 S3 2 1 2 hS2 (fun _ => by omega) (by omega) (by norm_num)
  push_cast at e4
  have s3 : mom g S3 1 = 0 := cancel _ _ _ r2 (by linarith)
  have e5 := mom_rec g S1 ∅ S2 1 0 1 hS1 (fun _ => by omega) (by omega) (by norm_num)
  push_cast at e5
  have m2 : mom g S2 0 = 0 := cancel _ _ _ r1 (by linarith)
  have e6 := mom_rec g S3 S2 S4 3 0 1 hS3 (fun _ => by omega) (by omega) (by norm_num)
  push_cast at e6
  have m4 : mom g S4 0 = 0 := cancel _ _ _ r3 (by linarith)
  refine ⟨fun A hA => ?_, fun A hA => ?_⟩
  · exact (mom_exch g A S2 (by omega) 0).trans m2
  · exact (mom_exch g A S4 (by omega) 0).trans m4

theorem mom_empty (t : ℕ) (ht : Admissible t) (k : ℕ) :
    mom (bw t) (∅ : Finset (Fin (blockLen t))) k =
      cT t * (t : ℝ) ^ k + cT t * (-(t : ℝ)) ^ k + c0 t * 0 ^ k := by
  have h1 : mom (bw t) (∅ : Finset (Fin (blockLen t))) k =
      ∑ x : Signs (blockLen t), bw t (ssum x) * (ssum x) ^ k := by
    unfold mom
    simp
  rw [h1]
  exact sum_bw t ht (fun s => s ^ k)

theorem chain (t : ℕ) (ht : Admissible t) :
    (∀ A : Finset (Fin (blockLen t)), A.card = 2 → mom (bw t) A 0 = 0) ∧
    (∀ A : Finset (Fin (blockLen t)), A.card = 4 → mom (bw t) A 0 = 0) := by
  obtain ⟨h3r, _, htr⟩ := blockLen_spec t ht
  have h3 : (3 : ℝ) * blockLen t = (t : ℝ) ^ 2 + 2 := by exact_mod_cast h3r
  have ht4 : 4 ≤ t := ht.1
  have ht0 : (t : ℝ) ≠ 0 := (t_pos t ht).ne'
  refine chain_gen (r := blockLen t) (by omega) (bw t) ((t : ℝ) ^ 2) ?_ ?_ ?_ ?_
  · rw [mom_empty t ht 0]
    simp only [pow_zero, mul_one]
    unfold cT c0
    ring
  · rw [mom_empty t ht 2]
    unfold cT c0
    field_simp
    ring
  · rw [mom_empty t ht 4]
    unfold cT c0
    field_simp
    ring
  · linarith

theorem moment_zero (t : ℕ) (ht : Admissible t) (A : Finset (Fin (blockLen t)))
    (hA : A.card ≤ 4) (hpos : 0 < A.card) :
    ∑ x, blockP t x * ∏ i ∈ A, sgn (x i) = 0 := by
  have hmom : ∑ x, blockP t x * ∏ i ∈ A, sgn (x i) = mom (bw t) A 0 := by
    unfold mom
    simp [blockP_eq]
  rw [hmom]
  obtain ⟨hch2, hch4⟩ := chain t ht
  have hsym := bw_neg t ht
  have : A.card = 1 ∨ A.card = 2 ∨ A.card = 3 ∨ A.card = 4 := by omega
  rcases this with h | h | h | h
  · exact mom_odd (bw t) hsym A 0 (by rw [h]; exact ⟨0, by norm_num⟩)
  · exact hch2 A h
  · exact mom_odd (bw t) hsym A 0 (by rw [h]; exact ⟨1, by norm_num⟩)
  · exact hch4 A h

/-- Item 1: the block law is a probability distribution. -/
theorem block_prob (t : ℕ) (ht : Admissible t) :
    (∀ x, 0 ≤ blockP t x) ∧ ∑ x, blockP t x = 1 := by
  refine ⟨fun x => ?_, ?_⟩
  · rw [blockP_eq]
    exact bw_nonneg t ht _
  · have := sum_bw t ht (fun _ => (1 : ℝ))
    simp only [mul_one] at this
    simp only [blockP_eq]
    rw [this]
    unfold cT c0
    ring

/-- Item 2: every moment of order at most four agrees with independent fair signs. (Moments of a
multiset of indices reduce to a set, since `sgn b ^ 2 = 1`.) -/
theorem block_matches_indep (t : ℕ) (ht : Admissible t) (A : Finset (Fin (blockLen t)))
    (hA : A.card ≤ 4) :
    ∑ x, blockP t x * ∏ i ∈ A, sgn (x i) =
      mean (fun x : Signs (blockLen t) => ∏ i ∈ A, sgn (x i)) := by
  by_cases hne : A = ∅
  · subst hne
    rw [mean_prod_empty]
    simp only [Finset.prod_empty, mul_one]
    exact (block_prob t ht).2
  · have hne' : A.Nonempty := Finset.nonempty_iff_ne_empty.2 hne
    rw [mean_prod_zero A hne']
    exact moment_zero t ht A hA (Finset.card_pos.2 hne')

/-- Item 3a: the rows of the block are orthonormal. -/
theorem block_rows_orthonormal (t : ℕ) (ht : Admissible t) (i j : Fin (blockLen t)) :
    ∑ x, blockP t x * (sgn (x i) * sgn (x j)) = if i = j then 1 else 0 := by
  by_cases hij : i = j
  · subst hij
    rw [if_pos rfl]
    have : ∀ x : Signs (blockLen t), blockP t x * (sgn (x i) * sgn (x i)) = blockP t x := by
      intro x
      rw [sgn_sq, mul_one]
    simp only [this]
    exact (block_prob t ht).2
  · rw [if_neg hij]
    have h := block_matches_indep t ht {i, j} (by rw [Finset.card_pair hij]; norm_num)
    have hm := mean_prod_zero ({i, j} : Finset (Fin (blockLen t))) ⟨i, by simp⟩
    rw [hm] at h
    simp only [Finset.prod_pair hij] at h
    exact h

/-- Symmetric-difference index set of two pairs. -/
def psd {r : ℕ} (i j k l : Fin r) : Finset (Fin r) := ({i, j} ∪ {k, l}) \ ({i, j} ∩ {k, l})

theorem prod_mul_prod_sgn {r : ℕ} (x : Signs r) (P Q : Finset (Fin r)) :
    (∏ i ∈ P, sgn (x i)) * ∏ i ∈ Q, sgn (x i) = ∏ i ∈ (P ∪ Q) \ (P ∩ Q), sgn (x i) := by
  have hI : (∏ i ∈ P ∩ Q, sgn (x i)) * ∏ i ∈ P ∩ Q, sgn (x i) = 1 := by
    rw [← Finset.prod_mul_distrib]
    exact Finset.prod_eq_one (fun i _ => sgn_sq _)
  calc (∏ i ∈ P, sgn (x i)) * ∏ i ∈ Q, sgn (x i)
      = (∏ i ∈ P ∪ Q, sgn (x i)) * ∏ i ∈ P ∩ Q, sgn (x i) :=
        (Finset.prod_union_inter).symm
    _ = ((∏ i ∈ (P ∪ Q) \ (P ∩ Q), sgn (x i)) * ∏ i ∈ P ∩ Q, sgn (x i)) *
          ∏ i ∈ P ∩ Q, sgn (x i) := by
        rw [Finset.prod_sdiff Finset.inter_subset_union]
    _ = ∏ i ∈ (P ∪ Q) \ (P ∩ Q), sgn (x i) := by
        rw [mul_assoc, hI, mul_one]

/-- Item 3b: products of distinct unordered pairs of rows are orthonormal. -/
theorem block_pair_orthonormal (t : ℕ) (ht : Admissible t) (i j k l : Fin (blockLen t))
    (hij : i ≠ j) (hkl : k ≠ l) :
    ∑ x, blockP t x * ((sgn (x i) * sgn (x j)) * (sgn (x k) * sgn (x l))) =
      if ({i, j} : Finset (Fin (blockLen t))) = {k, l} then 1 else 0 := by
  have hx : ∀ x : Signs (blockLen t),
      (sgn (x i) * sgn (x j)) * (sgn (x k) * sgn (x l)) = ∏ m ∈ psd i j k l, sgn (x m) := by
    intro x
    have h := prod_mul_prod_sgn x ({i, j} : Finset (Fin (blockLen t))) {k, l}
    rw [Finset.prod_pair hij, Finset.prod_pair hkl] at h
    exact h
  simp only [hx]
  by_cases hPQ : ({i, j} : Finset (Fin (blockLen t))) = {k, l}
  · rw [if_pos hPQ]
    have hemp : psd i j k l = ∅ := by
      unfold psd
      rw [hPQ]
      simp
    rw [hemp]
    simp only [Finset.prod_empty, mul_one]
    exact (block_prob t ht).2
  · rw [if_neg hPQ]
    have hcard : (psd i j k l).card ≤ 4 := by
      calc (psd i j k l).card
          ≤ (({i, j} : Finset (Fin (blockLen t))) ∪ {k, l}).card :=
            Finset.card_le_card Finset.sdiff_subset
        _ ≤ ({i, j} : Finset (Fin (blockLen t))).card + ({k, l} : Finset (Fin (blockLen t))).card :=
            Finset.card_union_le _ _
        _ ≤ 2 + 2 := add_le_add Finset.card_le_two Finset.card_le_two
    have hAne : (psd i j k l).Nonempty := by
      by_contra hcon
      rw [Finset.not_nonempty_iff_eq_empty] at hcon
      unfold psd at hcon
      rw [Finset.sdiff_eq_empty_iff_subset] at hcon
      apply hPQ
      apply Finset.Subset.antisymm
      · exact Finset.subset_union_left.trans (hcon.trans Finset.inter_subset_right)
      · exact Finset.subset_union_right.trans (hcon.trans Finset.inter_subset_left)
    have hm := block_matches_indep t ht (psd i j k l) hcard
    rw [mean_prod_zero _ hAne] at hm
    exact hm

/-- Item 4a: the atom at zero. -/
theorem block_atom (t : ℕ) (ht : Admissible t) :
    ∑ x, (if ssum x = 0 then blockP t x else 0) = 2 / 3 - 2 / (3 * (t : ℝ) ^ 2) := by
  have htpos := t_pos t ht
  obtain ⟨h3r, _, _⟩ := blockLen_spec t ht
  have h3 : (3 : ℝ) * blockLen t = (t : ℝ) ^ 2 + 2 := by exact_mod_cast h3r
  have hr : (blockLen t : ℝ) = ((t : ℝ) ^ 2 + 2) / 3 := by linarith
  have key := sum_bw t ht (fun s => if s = 0 then (1 : ℝ) else 0)
  have e1 : ∀ x : Signs (blockLen t), (if ssum x = 0 then blockP t x else 0) =
      bw t (ssum x) * (if ssum x = 0 then (1 : ℝ) else 0) := by
    intro x
    rw [blockP_eq]
    split_ifs <;> simp
  have h1 : ¬ ((t : ℝ) = 0) := by intro h; linarith
  have h2 : ¬ (-(t : ℝ) = 0) := by intro h; linarith
  have ht0 : (t : ℝ) ≠ 0 := h1
  rw [Finset.sum_congr rfl (fun x _ => e1 x), key, if_neg h1, if_neg h2, if_pos rfl]
  unfold cT c0
  rw [hr]
  field_simp
  ring

/-- A distribution function with a jump of size `α` at `τ0` is at sup distance at least `α / 2`
from every continuous `G` with values in `[0, 1]`. -/
theorem jump_lemma_gen (F G : ℝ → ℝ) (hG : Continuous G) (hF0 : ∀ τ, 0 ≤ F τ)
    (hF1 : ∀ τ, F τ ≤ 1) (hG0 : ∀ τ, 0 ≤ G τ) (hG1 : ∀ τ, G τ ≤ 1) (τ0 α : ℝ)
    (hjump : ∀ τ < τ0, F τ + α ≤ F τ0) :
    BddAbove (Set.range fun τ => |F τ - G τ|) ∧ α / 2 ≤ ⨆ τ, |F τ - G τ| := by
  have hbdd : BddAbove (Set.range fun τ => |F τ - G τ|) := by
    refine ⟨1, ?_⟩
    rintro _ ⟨τ, rfl⟩
    have h1 := hF0 τ
    have h2 := hF1 τ
    have h3 := hG0 τ
    have h4 := hG1 τ
    show |F τ - G τ| ≤ 1
    rw [abs_le]
    constructor <;> linarith
  refine ⟨hbdd, ?_⟩
  have hle : ∀ τ, |F τ - G τ| ≤ ⨆ τ, |F τ - G τ| := fun τ => le_ciSup hbdd τ
  set S := ⨆ τ, |F τ - G τ| with hS
  by_contra hcon
  push_neg at hcon
  have hε : 0 < α - 2 * S := by linarith
  obtain ⟨δ, hδ, hδ'⟩ := Metric.continuousAt_iff.1 (hG.continuousAt (x := τ0)) (α - 2 * S) hε
  have hdist : dist (τ0 - δ / 2) τ0 < δ := by
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith
  have hG' := hδ' hdist
  rw [Real.dist_eq] at hG'
  have hj := hjump (τ0 - δ / 2) (by linarith)
  have a1 := abs_le.1 (hle τ0)
  have a2 := abs_le.1 (hle (τ0 - δ / 2))
  have a3 := abs_lt.1 hG'
  linarith [a1.1, a1.2, a2.1, a2.2, a3.1, a3.2]

/-- Item 4b: Kolmogorov distance of the normalized block sum from the standard normal. -/
theorem block_far (t : ℕ) (ht : Admissible t) :
    1 / 3 - 1 / (3 * (t : ℝ) ^ 2) ≤ ⨆ τ, |blockCdf t τ - Phi τ| := by
  have hw := (block_prob t ht).1
  have hF0 : ∀ τ, 0 ≤ blockCdf t τ := fun τ => by
    unfold blockCdf
    refine Finset.sum_nonneg (fun x _ => ?_)
    split_ifs
    · exact hw x
    · exact le_refl 0
  have hF1 : ∀ τ, blockCdf t τ ≤ 1 := fun τ => by
    unfold blockCdf
    calc ∑ x : Signs (blockLen t), (if ssum x / Real.sqrt (blockLen t) ≤ τ then blockP t x else 0)
        ≤ ∑ x : Signs (blockLen t), blockP t x := by
          refine Finset.sum_le_sum (fun x _ => ?_)
          split_ifs
          · exact le_refl _
          · exact hw x
      _ = 1 := (block_prob t ht).2
  have hjump : ∀ τ : ℝ, τ < 0 →
      blockCdf t τ + (2 / 3 - 2 / (3 * (t : ℝ) ^ 2)) ≤ blockCdf t 0 := by
    intro τ hτ
    rw [← block_atom t ht]
    unfold blockCdf
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_le_sum (fun x _ => ?_)
    have hwx := hw x
    by_cases h2 : ssum x = 0
    · have h1 : ¬ (ssum x / Real.sqrt (blockLen t) ≤ τ) := by
        intro h
        rw [h2, zero_div] at h
        linarith
      have h3 : ssum x / Real.sqrt (blockLen t) ≤ 0 := by rw [h2, zero_div]
      rw [if_neg h1, if_pos h2, if_pos h3]
      linarith
    · rw [if_neg h2]
      by_cases h1 : ssum x / Real.sqrt (blockLen t) ≤ τ
      · rw [if_pos h1, if_pos (le_trans h1 hτ.le)]
        linarith
      · rw [if_neg h1]
        split_ifs <;> linarith
  have := (jump_lemma_gen (blockCdf t) Phi gaussian_cdf_continuous hF0 hF1
    (fun τ => ProbabilityTheory.cdf_nonneg _ τ) (fun τ => ProbabilityTheory.cdf_le_one _ τ) 0 (2 / 3 - 2 / (3 * (t : ℝ) ^ 2))
    hjump).2
  calc 1 / 3 - 1 / (3 * (t : ℝ) ^ 2) = (2 / 3 - 2 / (3 * (t : ℝ) ^ 2)) / 2 := by ring
    _ ≤ _ := this

/-- Non-vacuity: `t = 4` is admissible, with block length `6` and atom `5/8`. -/
theorem block_nonvacuity :
    Admissible 4 ∧ blockLen 4 = 6 ∧ 2 / 3 - 2 / (3 * ((4 : ℕ) : ℝ) ^ 2) = (5 : ℝ) / 8 := by
  refine ⟨⟨le_refl 4, ⟨2, rfl⟩, by decide⟩, ?_, by norm_num⟩
  unfold blockLen
  norm_num

end GaussThreshold
