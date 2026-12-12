module

public import Mathlib

/-!
# Erdős Problem 367, part (i)

The definition `Erdos367.B` and the statement `Erdos367.erdos_367.parts.i` are copied verbatim from
formal-conjectures (https://github.com/google-deepmind/formal-conjectures, commit `599cfdf`,
Apache-2.0), file `FormalConjectures/ErdosProblems/367.lean`, with the same names.
-/

@[expose] public section

open Asymptotics Filter

namespace Erdos367

/--
`B r n` is the $r$-full part of $n$: the product of prime powers $p^a \| n$ with $a \geq r$.
-/
def B (r n : ℕ) : ℕ :=
  ∏ i ∈ n.factorization.support with r ≤ n.factorization i, i ^ n.factorization i

/-- For every fixed $k \geq 1$, $\prod_{n \leq m < n+k} B_2(m) \ll n^{2+o(1)}$, where $B_2(m)$ is
the $2$-full part of $m$. -/
theorem erdos_367.parts.i : ∀ k : ℕ, 1 ≤ k →
    ∃ e : ℕ → ℝ,
      e =o[atTop] (1 : ℕ → ℝ) ∧
      ∀ᶠ n in atTop,
        ((∏ m ∈ .Ico n (n + k), B 2 m : ℕ) : ℝ) ≤ (n : ℝ) ^ (2 + e n) :=
  sorry

end Erdos367
