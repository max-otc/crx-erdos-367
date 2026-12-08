# Erdős Problem #367, part (i), from the abc conjecture: Palomar snapshot

This branch is the snapshot submitted to the Palomar registry. The `main` branch holds the full release (paper, notes).

**Result.** `Challenge.lean` states, and `Solution.lean` proves, that the abc conjecture in the form of formal-conjectures `ABC.abc` implies part (i) of Erdős Problem 367 in its formal-conjectures form (`Erdos367.erdos_367.parts.i`, commit 599cfdf). Axioms: propext, Classical.choice, Quot.sound.

**Proof.** The product of the 2-full parts of n, …, n+k−1 is bounded by n^(2+ε) with the argument of de Weger and van de Woestijne (Acta Arith. 90 (1999), Prop. 3.3), as presented by Shorey and Tijdeman (arXiv:1612.05438, Section 8); Langevin (C. R. Acad. Sci. Paris 317 (1993)) gives the radical bound in general. `AbcCond.masserOesterle_of_abcFinite` passes from `ABC.abc` to its constant form.

**Also in the tree, not compared.** Part (ii) and the variants `k_le_two`, `k_ge_three_lower`, `higher_full_parts`, unconditional (`AbcCond/Erdos367Solved.lean`; one lemma adapted from D. Veljjanoski's `veljjanoski/erdos935-palomar`, Apache-2.0).

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `lake exe cache get && lake build`.

**License.** Apache-2.0 for the whole snapshot (`LICENSE`). Definitions and statements copied from formal-conjectures (Google DeepMind) are under its Apache-2.0 licence, as noted in each file.

Max Guillabert (CRX), 8 December 2026.
