module

public import Mathlib
import Derivations
import OAI.NumberTheory.ABC.Main

/-!
# Proof of the theorem of `Challenge.lean`

`OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` is the abc theorem of openai/math
(https://github.com/openai/math, commit `0a7d702`), in the constant form `AbcCond.MasserOesterle`.
The files under `OAI/` are copied verbatim from `lean/` of that commit: the import closure of
`OAI.NumberTheory.ABC.Main`. `AbcCond.Erdos367.erdos_367_parts_i_of_abc` (`Derivations.lean`)
derives part (i) of Erdős Problem 367 from it.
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
  AbcCond.Erdos367.erdos_367_parts_i_of_abc OAI.NumberTheory.ABC.abc.variants.lt_constant_mul

end Erdos367
