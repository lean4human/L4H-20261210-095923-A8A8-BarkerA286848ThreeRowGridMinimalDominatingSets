import Mathlib

open scoped BigOperators

abbrev a286848Vertex (n : ℕ) := Fin 3 × Fin n

/-- Ordinary grid adjacency is Manhattan distance one. -/
def a286848Grid (n : ℕ) : SimpleGraph (a286848Vertex n) where
  Adj u v := Nat.dist u.1.val v.1.val + Nat.dist u.2.val v.2.val = 1
  symm := ⟨by intro u v h; simpa only [Nat.dist_comm] using h⟩
  loopless := ⟨by intro v; simp⟩

/-- A dominating vertex subset is minimal under inclusion. -/
def a286848MinimalDominating {V : Type} (G : SimpleGraph V) (S : Finset V) : Prop :=
  let dominates (U : Set V) : Prop :=
    ∀ v : V, v ∈ U ∨ ∃ u ∈ U, G.Adj v u
  dominates (S : Set V) ∧
    ∀ T : Finset V, T ⊂ S → ¬ dominates (T : Set V)

noncomputable def a286848MinimalSets (n : ℕ) : Finset (Finset (a286848Vertex n)) := by
  classical
  exact Finset.univ.filter (a286848MinimalDominating (a286848Grid n))

noncomputable def a286848Count (n : ℕ) : ℕ :=
  (a286848MinimalSets n).card

/-- The series counts the labelled subsets at each positive width and has zero coefficient at degree zero. -/
noncomputable def a286848ActualSeries : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n = 0 then 0 else (a286848Count n : ℚ)

/-- Barker's numerator, including its leading factor of x, in increasing degree order. -/
def a286848Numerator : Fin 49 → ℤ :=
  ![0, 2, 3, -2, -1, 4, 10, -14, -32, -29,
    -2, -21, -140, -140, 126, 80, 127, 143, 695, 401,
    462, 582, -8, -490, -660, -721, -960, -714, -925, 25,
    206, 255, 494, 155, 443, -118, 80, -71, -172, 78,
    -105, 79, 7, -28, 33, -7, -4, 3, -1]

/-- Barker's denominator in increasing degree order. -/
def a286848Denominator : Fin 49 → ℤ :=
  ![1, -2, -2, -4, 8, -2, -2, -23, 14, 31,
    31, -45, 50, 83, 122, -141, -54, -105, 36, -85,
    -275, -222, 63, 90, -140, 253, 399, 234, 190, -87,
    59, -219, -222, -189, -270, 152, 56, 123, 158, -41,
    75, -62, -12, 21, -30, 7, 4, -3, 1]

def a286848P : PowerSeries ℚ := PowerSeries.mk fun n =>
  if h : n < 49 then (a286848Numerator ⟨n, h⟩ : ℚ) else 0

noncomputable def a286848Q : PowerSeries ℚ :=
  ∑ j : Fin 49, PowerSeries.C (a286848Denominator j : ℚ) * PowerSeries.X ^ j.val

def wishpool_target_prop : Prop :=
  a286848ActualSeries = a286848P * a286848Q⁻¹
