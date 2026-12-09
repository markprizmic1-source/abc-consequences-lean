# The Fermat–Catalan, weak Hall and Pillai conjectures from the abc conjecture (Lean 4)

This repository proves, in Lean 4 with Mathlib, that the abc conjecture implies three open problems
recorded in [formal-conjectures](https://github.com/google-deepmind/formal-conjectures):

| Theorem (in `Challenge.lean` / `Solution.lean`) | Conclusion = statement of |
|---|---|
| `FermatCatalanConjecture.fermat_catalan.variants.of_abc` | `FermatCatalanConjecture.fermat_catalan` |
| `Hall.weak_hall_conjecture.variants.of_abc` | `Hall.weak_hall_conjecture` |
| `Catalan.pillais_conjecture.variants.of_abc` | `Catalan.pillais_conjecture` |

In each theorem the hypothesis `habc` is the statement of formal-conjectures' `ABC.abc`, written out,
and the conclusion is the formal-conjectures statement word for word (formal-conjectures commit
`bac2f2e7484f4ad64ce293add671dfa4774ba5ac`). The abc conjecture is **not** proved here; it is an
explicit hypothesis.

## How the proof goes

* `AbcConsequences/Bridge.lean`: from `ABC.abc` at a fixed `ε > 0`, the exceptional triples are
  finite, so with `K` one more than their largest `c`, every coprime `a + b = c` has
  `c ≤ K · rad(abc)^(1+ε)`.
* `AbcConsequences/FermatCatalan.lean`: with `ε = 1/42`, and `rad(a^m b^n c^k) ≤ abc`, every solution has
  `c^k ≤ K^1764`, so there are finitely many triples `(a^m, b^n, c^k)`.
* `AbcConsequences/WeakHall.lean`: applies the inequality, with the gcd divided out, to `y² + D = x³`
  (or `x³ + D = y²`), where `D = |y² − x³|`, at an exponent `ε = 1/(n+1)` with `3ε` at most the
  target loss and `ε ≤ 1/6`; this gives `D ≥ c₀ |x|^(1/2 − 3ε)`.
* `AbcConsequences/Pillai.lean`: with `ε = 1/12` and the gcd divided out, a solution of
  `a xⁿ − b yᵐ = c` gives `a xⁿ ≤ K (a b x y c)^(13/12)`; since `(m, n) ≠ (2, 2)`, this bounds `a xⁿ`
  in terms of `K` and `a b c` alone, so `x`, `y`, `m` and `n` are bounded.
* `AbcConsequences/Main.lean`: combines the bridge with the three proofs.

## Build

```
lake exe cache get
lake build
```

Lean `v4.36.0`, Mathlib `v4.36.0`. `#print axioms` for each of the three theorems gives
`[propext, Classical.choice, Quot.sound]`.

## History

The proofs were first written in Lean v4.33.1 with L. Alpöge's announced explicit abc inequality as
the hypothesis (`lean/fermat_catalan`, `lean/weak_hall`, `lean/pillai` in
[markprizmic1-source/oeis-conjecture-proofs](https://github.com/markprizmic1-source/oeis-conjecture-proofs)).
This version assumes only the abc conjecture as stated in formal-conjectures.

## License

MIT. See `LICENSE`.
