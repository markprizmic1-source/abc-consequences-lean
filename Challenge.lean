module

public import Mathlib

/-!
# The Fermat–Catalan, weak Hall and Pillai conjectures from the abc conjecture

The repository formal-conjectures records three open problems that the abc conjecture is known to
imply:

* `FermatCatalanConjecture.fermat_catalan`: the equation `a^m + b^n = c^k` with `a, b, c` coprime
  and `1/m + 1/n + 1/k < 1` has only finitely many solutions, counted by the triple
  `(a^m, b^n, c^k)`;
* `Hall.weak_hall_conjecture`: for every `ε > 0` there is `C > 0` with
  `|y² − x³| > C |x|^(1/2 − ε)` whenever `y² ≠ x³`;
* `Catalan.pillais_conjecture`: for positive integers `a, b, c`, the equation `a xⁿ − b yᵐ = c` has
  only finitely many solutions with `x, y, m, n > 1` and `(m, n) ≠ (2, 2)`.

This file states the three implications. In each theorem the hypothesis `habc` is the statement of
formal-conjectures' `ABC.abc`, and the conclusion is the statement of the corresponding
formal-conjectures theorem, word for word. `ABC.radical`, the Fermat–Catalan definitions and the
Hall definitions are copied verbatim from formal-conjectures at commit
bac2f2e7484f4ad64ce293add671dfa4774ba5ac (`FormalConjectures/Wikipedia/ABC.lean`,
`FermatCatalanConjecture.lean`, `Hall.lean` and `Catalan.lean`).
-/

@[expose] public section

namespace ABC

/-- The radical of `n`: the product of the distinct primes dividing `n`. -/
def radical (n : ℕ) : ℕ := n.primeFactors.prod id

end ABC

open scoped Function

namespace FermatCatalanConjecture

/--
The set of solutions to the Fermat-Catalan Conjecture, i.e. the
set of solutions $(a,b,c,m,n,k)$ to the equation $a^m + b^n = c^k$
where $\frac 1 m + \frac 1 n + \frac 1 k < 1$.
-/
def FermatCatalanSet' : Set (Fin 6 → ℕ) :=
    { f : Fin 6 → ℕ |
        (∀ i, 0 < f i) ∧
        (({0, 1, 2} : Set <| Fin 6).Pairwise (Nat.Coprime on f)) ∧
        (f 0) ^ (f 3) + (f 1) ^ (f 4) = (f 2) ^ (f 5) ∧
        ∑ i ∈ Finset.Icc 3 5, (1 / f i : ℝ) < 1 }

def FermatCatalanSet : Set (ℕ × ℕ × ℕ) :=
    (fun f => ((f 0) ^ (f 3), (f 1) ^ (f 4), (f 2) ^ (f 5))) '' FermatCatalanSet'

/-- The proposition that the Fermat-Catalan Conjecture is true. -/
def fermatCatalanConjecture : Prop :=
  FermatCatalanSet.Finite

/-- **Fermat–Catalan from abc.** The abc conjecture, in the form of formal-conjectures' `ABC.abc`,
implies the Fermat–Catalan conjecture, in the form of `FermatCatalanConjecture.fermat_catalan`. -/
theorem fermat_catalan.variants.of_abc
    (habc : ∀ (ε : ℝ), 0 < ε →
      {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
        a + b = c ∧ (ABC.radical (a * b * c) : ℝ) ^ (1 + ε) < c}.Finite) :
    fermatCatalanConjecture := by
  sorry

end FermatCatalanConjecture

namespace Catalan

/-- **Pillai from abc.** The abc conjecture, in the form of formal-conjectures' `ABC.abc`, implies
Pillai's conjecture, in the form of `Catalan.pillais_conjecture`. -/
theorem pillais_conjecture.variants.of_abc
    (habc : ∀ (ε : ℝ), 0 < ε →
      {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
        a + b = c ∧ (ABC.radical (a * b * c) : ℝ) ^ (1 + ε) < c}.Finite)
    (a b c : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    { (x, y, m, n) : (ℕ × ℕ × ℕ × ℕ) |
      1 < x ∧ 1 < y ∧ 1 < m ∧ 1 < n ∧ (m, n) ≠ (2, 2) ∧
      a * x^n - b * y^m = c }.Finite := by
  sorry

end Catalan

open Real

namespace Hall

def HallIneq (C : ℝ) (e : ℝ) : Prop :=
  ∀ x y : ℤ, y ^ 2 ≠ x ^ 3 → |y ^ 2 - x ^ 3| > C * (|x| : ℝ) ^ e

def HallConjectureExp (e : ℝ) : Prop := ∃ C : ℝ, C > 0 ∧ HallIneq C e

/-- **Weak Hall from abc.** The abc conjecture, in the form of formal-conjectures' `ABC.abc`,
implies the weak Hall conjecture, in the form of `Hall.weak_hall_conjecture`. -/
theorem weak_hall_conjecture.variants.of_abc
    (habc : ∀ (ε : ℝ), 0 < ε →
      {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
        a + b = c ∧ (ABC.radical (a * b * c) : ℝ) ^ (1 + ε) < c}.Finite)
    (ε : ℝ) (hε : ε > 0) :
    HallConjectureExp (2⁻¹ - ε) := by
  sorry

end Hall
