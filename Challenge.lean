module

public import Mathlib

/-!
# Erdős Problem 367, part (i), from the abc conjecture

Each theorem in this file proves a statement of formal-conjectures
(https://github.com/google-deepmind/formal-conjectures, commit `599cfdf`) from the abc conjecture
in the form `ABC.abc` of formal-conjectures: for every `ε > 0` there are only finitely many triples
`(a, b, c)` of pairwise coprime positive integers with `a + b = c` and `c > rad(abc) ^ (1 + ε)`, where
`rad(n)` is the product of the distinct prime factors of `n`. The abc conjecture is open; it is a
hypothesis of each theorem.

The definitions `ABC.radical` and `Erdos367.B` and the statements are copied verbatim from formal-conjectures
(Apache-2.0), files `FormalConjectures/Wikipedia/ABC.lean`, `FormalConjectures/ErdosProblems/367.lean`, with the same names. formal-conjectures states the hypothesis as the
theorem `ABC.abc`; this project cannot import formal-conjectures, so the hypothesis is written out,
copied verbatim from `ABC.abc`, with `open ABC in` so that `radical` resolves. Each theorem is named
after its formal-conjectures statement, with the suffix `_of_abc`.
-/

@[expose] public section

namespace ABC

/--
The radical of `n` denoted is the product of the distinct prime factors of `n`.
-/
def radical (n : ℕ) : ℕ := n.primeFactors.prod id

end ABC

open Asymptotics Filter

namespace Erdos367

/--
`B r n` is the $r$-full part of $n$: the product of prime powers $p^a \| n$ with $a \geq r$.
-/
def B (r n : ℕ) : ℕ :=
  ∏ i ∈ n.factorization.support with r ≤ n.factorization i, i ^ n.factorization i

open ABC in
/-- For every fixed $k \geq 1$, $\prod_{n \leq m < n+k} B_2(m) \ll n^{2+o(1)}$, where $B_2(m)$ is
the $2$-full part of $m$.

The conclusion is formal-conjectures `Erdos367.erdos_367.parts.i`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_367.parts.i_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    ∀ k : ℕ, 1 ≤ k →
    ∃ e : ℕ → ℝ,
      e =o[atTop] (1 : ℕ → ℝ) ∧
      ∀ᶠ n in atTop,
        ((∏ m ∈ .Ico n (n + k), B 2 m : ℕ) : ℝ) ≤ (n : ℝ) ^ (2 + e n) :=
  sorry

end Erdos367
