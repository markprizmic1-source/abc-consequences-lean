module

public import AbcConsequences

/-!
# Proofs of the statements in `Challenge.lean`

The proofs are in `AbcConsequences/`: `Bridge.lean` turns the abc conjecture into abc constants,
and `FermatCatalan.lean`, `WeakHall.lean` and `Pillai.lean` prove the three conjectures from them.
-/

@[expose] public section

namespace FermatCatalanConjecture

theorem fermat_catalan.variants.of_abc
    (habc : ∀ (ε : ℝ), 0 < ε →
      {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
        a + b = c ∧ (ABC.radical (a * b * c) : ℝ) ^ (1 + ε) < c}.Finite) :
    fermatCatalanConjecture :=
  AbcConsequences.fermat_catalan_of_abc habc

end FermatCatalanConjecture

namespace Catalan

theorem pillais_conjecture.variants.of_abc
    (habc : ∀ (ε : ℝ), 0 < ε →
      {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
        a + b = c ∧ (ABC.radical (a * b * c) : ℝ) ^ (1 + ε) < c}.Finite)
    (a b c : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    { (x, y, m, n) : (ℕ × ℕ × ℕ × ℕ) |
      1 < x ∧ 1 < y ∧ 1 < m ∧ 1 < n ∧ (m, n) ≠ (2, 2) ∧
      a * x^n - b * y^m = c }.Finite :=
  AbcConsequences.pillais_conjecture_of_abc habc a b c ha hb hc

end Catalan

open Real

namespace Hall

theorem weak_hall_conjecture.variants.of_abc
    (habc : ∀ (ε : ℝ), 0 < ε →
      {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
        a + b = c ∧ (ABC.radical (a * b * c) : ℝ) ^ (1 + ε) < c}.Finite)
    (ε : ℝ) (hε : ε > 0) :
    HallConjectureExp (2⁻¹ - ε) :=
  AbcConsequences.weak_hall_of_abc habc ε hε

end Hall
