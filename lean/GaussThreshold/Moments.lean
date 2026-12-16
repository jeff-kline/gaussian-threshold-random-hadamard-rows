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
  sorry

/-- Item 1: the block law is a probability distribution. -/
theorem block_prob (t : ℕ) (ht : Admissible t) :
    (∀ x, 0 ≤ blockP t x) ∧ ∑ x, blockP t x = 1 := by
  sorry

/-- Item 2: every moment of order at most four agrees with independent fair signs. (Moments of a
multiset of indices reduce to a set, since `sgn b ^ 2 = 1`.) -/
theorem block_matches_indep (t : ℕ) (ht : Admissible t) (A : Finset (Fin (blockLen t)))
    (hA : A.card ≤ 4) :
    ∑ x, blockP t x * ∏ i ∈ A, sgn (x i) =
      mean (fun x : Signs (blockLen t) => ∏ i ∈ A, sgn (x i)) := by
  sorry

/-- Item 3a: the rows of the block are orthonormal. -/
theorem block_rows_orthonormal (t : ℕ) (ht : Admissible t) (i j : Fin (blockLen t)) :
    ∑ x, blockP t x * (sgn (x i) * sgn (x j)) = if i = j then 1 else 0 := by
  sorry

/-- Item 3b: products of distinct unordered pairs of rows are orthonormal. -/
theorem block_pair_orthonormal (t : ℕ) (ht : Admissible t) (i j k l : Fin (blockLen t))
    (hij : i ≠ j) (hkl : k ≠ l) :
    ∑ x, blockP t x * ((sgn (x i) * sgn (x j)) * (sgn (x k) * sgn (x l))) =
      if ({i, j} : Finset (Fin (blockLen t))) = {k, l} then 1 else 0 := by
  sorry

/-- Item 4a: the atom at zero. -/
theorem block_atom (t : ℕ) (ht : Admissible t) :
    ∑ x, (if ssum x = 0 then blockP t x else 0) = 2 / 3 - 2 / (3 * (t : ℝ) ^ 2) := by
  sorry

/-- A distribution function with a jump of size `α` at `τ0` is at sup distance at least `α / 2`
from every continuous `G` with values in `[0, 1]`. -/
theorem jump_lemma_gen (F G : ℝ → ℝ) (hG : Continuous G) (hF0 : ∀ τ, 0 ≤ F τ)
    (hF1 : ∀ τ, F τ ≤ 1) (hG0 : ∀ τ, 0 ≤ G τ) (hG1 : ∀ τ, G τ ≤ 1) (τ0 α : ℝ)
    (hjump : ∀ τ < τ0, F τ + α ≤ F τ0) :
    BddAbove (Set.range fun τ => |F τ - G τ|) ∧ α / 2 ≤ ⨆ τ, |F τ - G τ| := by
  sorry

/-- Item 4b: Kolmogorov distance of the normalized block sum from the standard normal. -/
theorem block_far (t : ℕ) (ht : Admissible t) :
    1 / 3 - 1 / (3 * (t : ℝ) ^ 2) ≤ ⨆ τ, |blockCdf t τ - Phi τ| := by
  sorry

/-- Non-vacuity: `t = 4` is admissible, with block length `6` and atom `5/8`. -/
theorem block_nonvacuity :
    Admissible 4 ∧ blockLen 4 = 6 ∧ 2 / 3 - 2 / (3 * ((4 : ℕ) : ℝ) ^ 2) = (5 : ℝ) / 8 := by
  sorry

end GaussThreshold
