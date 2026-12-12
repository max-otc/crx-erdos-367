# Erdős Problem #367, part (i): Lean 4 proof

First public Lean-checked proof, conditional on abc, published 8 Dec 2026 (https://github.com/max-otc/crx-erdos-367, commit 6111419, PALOMAR-2026-12-08-000078). Unconditional since OpenAI's abc release on 12 Dec 2026; the Lean build against openai/math passes with standard axioms.

**Result.** `Challenge.lean` states, and `Solution.lean` proves, part (i) of Erdős Problem 367 in its formal-conjectures form (`Erdos367.erdos_367.parts.i`, commit 599cfdf): for every fixed k ≥ 1, the product of the 2-full parts of n, …, n+k−1 is at most n^(2+o(1)). Axioms: propext, Classical.choice, Quot.sound.

**Proof.** The bound n^(2+ε) is the argument of de Weger and van de Woestijne (Acta Arith. 90 (1999), Prop. 3.3), as presented by Shorey and Tijdeman (arXiv:1612.05438, Section 8); Langevin (C. R. Acad. Sci. Paris 317 (1993)) gives the radical bound in general. `Derivations.lean` holds the derivation from the constant form of abc. The abc input is `OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` from openai/math (https://github.com/openai/math, commit 0a7d702).

**OAI/.** The import closure of `OAI.NumberTheory.ABC.Main` (507 files), copied from `lean/` of openai/math at commit 0a7d702 with the changes listed in `OAI/PATCHES.md`, under its Apache-2.0 licence (`OAI/LICENSE`). `OAI/SHA256SUMS` lists the files.

**Build.** Lean v4.35.0-rc2, Mathlib `065356127b1d`: `lake exe cache get && lake build`. `OAI/PATCHES.md` lists the changes to the openai/math files for this toolchain.

**History.** Version 1 (commit 806437d, branch `palomar`) proved the same statement from the abc conjecture as a hypothesis.

**License.** Apache-2.0 (`LICENSE`). Definitions and statements copied from formal-conjectures (Google DeepMind) are under its Apache-2.0 licence.

Max Guillabert (CRX), 12 December 2026.
