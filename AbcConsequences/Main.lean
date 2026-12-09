module

public import AbcConsequences.FermatCatalan
public import AbcConsequences.WeakHall
public import AbcConsequences.Pillai

/-!
# The Fermat–Catalan, weak Hall and Pillai conjectures from the abc conjecture

Each theorem here takes the abc conjecture, in the form of formal-conjectures' `ABC.abc`
(`AbcConsequences.AbcConjecture`), turns it into abc constants with
`AbcConsequences.exists_abcConstants`, and applies the corresponding proof from abc constants.
-/

@[expose] public section

namespace AbcConsequences

/-- The abc conjecture implies the Fermat–Catalan conjecture, in the form of formal-conjectures'
`FermatCatalanConjecture.fermatCatalanConjecture`. -/
theorem fermat_catalan_of_abc (habc : AbcConjecture) :
    FermatCatalanConjecture.fermatCatalanConjecture := by
  obtain ⟨T, hT⟩ := exists_abcConstants habc
  exact FermatCatalanFromAbc.fermat_catalan_of_abcConstants hT

/-- The abc conjecture implies the weak Hall conjecture, in the form of formal-conjectures'
`Hall.weak_hall_conjecture`. -/
theorem weak_hall_of_abc (habc : AbcConjecture) (ε : ℝ) (hε : ε > 0) :
    Hall.HallConjectureExp (2⁻¹ - ε) := by
  obtain ⟨T, hT⟩ := exists_abcConstants habc
  exact WeakHallFromAbc.weak_hall_of_abcConstants hT ε hε

/-- The abc conjecture implies Pillai's conjecture, in the form of formal-conjectures'
`Catalan.pillais_conjecture`. -/
theorem pillais_conjecture_of_abc (habc : AbcConjecture) (a b c : ℕ) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) :
    { (x, y, m, n) : (ℕ × ℕ × ℕ × ℕ) |
      1 < x ∧ 1 < y ∧ 1 < m ∧ 1 < n ∧ (m, n) ≠ (2, 2) ∧
      a * x^n - b * y^m = c }.Finite := by
  obtain ⟨T, hT⟩ := exists_abcConstants habc
  exact PillaiFromAbc.pillais_conjecture_of_abcConstants hT a b c ha hb hc

end AbcConsequences
