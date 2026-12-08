# Erdős Problem #367 (i), conditional on the abc conjecture, for every k

**Credit.** The bound follows from Langevin (C. R. Acad. Sci. Paris 317 (1993)) and de Weger–van de Woestijne (Acta Arith. 90 (1999), Prop. 3.3). S. D. Hughes gave the abc argument for #367 on the erdosproblems forum (10 June 2026) and a Lean proof for k = 3 (`scottdhughes/erdos367`). A Lean bridge from Alpöge's abc statement to the formal-conjectures abc is also in `riccardobrasca/statements_12_07`. This repository adds a Lean 4 proof of formal-conjectures `erdos_367.parts.i` from abc for every k.

**Statement.** Part (i) of Erdős Problem #367, copied verbatim from formal-conjectures (`ErdosProblems/367.lean`) as `FC_parts_i`.

**Hypothesis.** The abc conjecture in the Masser–Oesterlé form (`MasserOesterle`, `AbcCond/Conjectures.lean`). `masserOesterle_of_statement` derives it from `AbcInequalityRationals.Statement`, the explicit abc statement released by L. Alpöge on 7 December 2026 (`Alpoge/`, copied byte for byte; its proof is not yet released).

**Theorems** (`AbcCond/Erdos367.lean`; the core bound is `powerful_part_consecutive_upper` in `AbcCond/Erdos935.lean`):

| Theorem | Statement | Axioms |
|---|---|---|
| `erdos_367_parts_i_of_abc` | `MasserOesterle → FC_parts_i` | propext, Classical.choice, Quot.sound |
| `erdos_367_parts_i` | the same from Alpöge's statement | also `sorryAx` until his proof is released |

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `lake exe cache get && lake build`.

**License.** Apache-2.0 for `AbcCond/`. The files in `Alpoge/` belong to their author (`Alpoge/SOURCE.md`).

Max Guillabert (CRX), 8 December 2026.
