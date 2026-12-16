import Mathlib

/-!
# Definitions for the Gaussian-threshold formalization (round 0)

Columns are `V m = Fin m → ZMod 2`; Walsh rows are indexed by the same set.
-/

namespace GaussThreshold

open MeasureTheory ProbabilityTheory

universe u

/-- The column / row index set `F_2^m`. -/
abbrev V (m : ℕ) := Fin m → ZMod 2

/-- Uniform average over a finite type. -/
noncomputable def mean {α : Type*} [Fintype α] (f : α → ℝ) : ℝ :=
  (Fintype.card α : ℝ)⁻¹ * ∑ a, f a

/-- Uniform average over the columns `y ∈ V m`. -/
noncomputable def avg {m : ℕ} (f : V m → ℝ) : ℝ :=
  (Fintype.card (V m) : ℝ)⁻¹ * ∑ y, f y

/-- The `F_2` dot product. -/
def dot {m : ℕ} (x y : V m) : ZMod 2 := ∑ i, x i * y i

/-- The Walsh matrix entry `h x y = (-1)^(x·y)`. -/
noncomputable def h {m : ℕ} (x y : V m) : ℝ := if dot x y = 0 then 1 else -1

/-- The sign `±1` attached to a Boolean. -/
def sgn (b : Bool) : ℝ := if b then 1 else -1

/-- The equal weight `1 / √s`. -/
noncomputable def xs (s : ℕ) : ℝ := 1 / Real.sqrt s

/-- Rows `p i`, `p i + u` (`i < l`) followed by singleton rows `r j`, as a family indexed by
`Fin (l + l + t)`. -/
def rows {m l t : ℕ} (p : Fin l → V m) (u : V m) (r : Fin t → V m) : Fin (l + l + t) → V m :=
  Fin.append (Fin.append p (fun i => p i + u)) r

/-- Empirical distribution function of `f` under the uniform measure on columns. -/
noncomputable def empCdf {m : ℕ} (f : V m → ℝ) (t : ℝ) : ℝ :=
  ((Finset.univ.filter fun y => f y ≤ t).card : ℝ) / (Fintype.card (V m) : ℝ)

/-- The standard normal distribution function. -/
noncomputable def Phi : ℝ → ℝ := ProbabilityTheory.cdf (gaussianReal 0 1)

/-- `(U, Z)` is a coupling of the uniform column with a standard normal: `P` is a probability
measure, `U` is uniform on `V m`, and `Z` is standard normal. -/
structure IsCoupling {m : ℕ} {Ω : Type u} [MeasurableSpace Ω] (P : Measure Ω) (U : Ω → V m)
    (Z : Ω → ℝ) : Prop where
  isProb : IsProbabilityMeasure P
  measU : ∀ v : V m, MeasurableSet (U ⁻¹' {v})
  unif : ∀ v : V m, P (U ⁻¹' {v}) = (Fintype.card (V m) : ENNReal)⁻¹
  measZ : Measurable Z
  lawZ : P.map Z = gaussianReal 0 1

/-- Number of ordered pairs `(i, j) ∈ T × T`, `i ≠ j`, with `i + j = u`. -/
def pairCount {m : ℕ} (T : Finset (V m)) (u : V m) : ℕ :=
  ((T ×ˢ T).filter fun ij => ij.1 ≠ ij.2 ∧ ij.1 + ij.2 = u).card

/-- Maximum of `pairCount T u` over `u ≠ 0`. -/
def maxPairCount {m : ℕ} (T : Finset (V m)) : ℕ :=
  (Finset.univ.filter fun u : V m => u ≠ 0).sup (pairCount T)

/-- `∑_{i ≠ j ∈ T} (avg (w h_i h_j))^2`. -/
noncomputable def pairEnergy {m : ℕ} (T : Finset (V m)) (w : V m → ℝ) : ℝ :=
  ∑ ij ∈ (T ×ˢ T).filter (fun ij => ij.1 ≠ ij.2), (avg fun y => w y * h ij.1 y * h ij.2 y) ^ 2

/-- The conclusion of the conditional converse with lower bound `g`: a weight vector supported on
`S`, of unit `ℓ²` norm and sup norm `≤ 1/√s`, whose cosine average is at distance `≥ g` from
`exp (-1/2)`, and whose `L¹` distance to a standard normal is `≥ g` under every coupling. -/
def Converse {m : ℕ} (S : Finset (V m)) (s : ℕ) (g : ℝ) : Prop :=
  ∃ a : V m → ℝ, (∀ x, x ∉ S → a x = 0) ∧ ∑ x, a x ^ 2 = 1 ∧
    (∀ x, |a x| ≤ 1 / Real.sqrt s) ∧
    g ≤ |avg (fun y => Real.cos (∑ x, a x * h x y)) - Real.exp (-1 / 2)| ∧
    ∀ (Ω : Type u) [MeasurableSpace Ω] (P : Measure Ω) (U : Ω → V m) (Z : Ω → ℝ),
      IsCoupling P U Z → g ≤ ∫ ω, |(∑ x, a x * h x (U ω)) - Z ω| ∂P

end GaussThreshold
