# Erdős Problem #367 in full: Lean 4 proof

Lean-checked proof, conditional on abc, published 8 Dec 2026 (https://github.com/max-otc/crx-erdos-367, commit 6111419). Palomar registered version 1 as PALOMAR-2026-12-08-000078 from commit `806437d` (branch `palomar`), a snapshot with the formal-conjectures abc as hypothesis and no Alpöge file. Unconditional since OpenAI's abc release on 12 Dec 2026; the Lean build against openai/math passes with standard axioms.

**Unconditional version.** Branch `palomar-v2`, commit `dfddf38`: part (i) with no hypothesis, from `OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` (openai/math, commit `0a7d702`, Apache-2.0, vendored under `OAI/`). Filed on Palomar as version 2 of PALOMAR-2026-12-08-000078. The text below describes version 1.

**Checks.** Version 2 (commit `aac0884`, the port of `dfddf38` to Lean v4.35.0-rc2 and Mathlib `0653561`): CRX Lean build against openai/math `0a7d702` and an axiom check, 12 Dec 2026; no AI review of version 2 is on record. The label `agent-reviewed` in its Palomar metadata refers to the AI review of the version 1 derivation. Version 1: independent AI runs checked the Lean, the statement match, the proof and the credit (`history.md`).

**Credit.**
- Part (ii) and the variants `k_le_two` and `k_ge_three_lower`: W. van Doorn (erdosproblems.com forum, thread 367), as cited by formal-conjectures. The Lean proof here takes the Pell solutions x² = 8y² + 1 with n = x − 1, as in Daniel Veljjanoski, `veljjanoski/erdos935-palomar`, commit `80decbdd1cca367db2185caf5e62acefc28a71d6`, 1 November 2026 (Apache-2.0); `exists_pell_bound` adapts his `exists_pell`. S. D. Hughes, `scottdhughes/erdos367`, commit `6666c2f1bf7be45a2b91e70a24b1f1a2ab8b672b`, 10 June 2026, gives an earlier Lean proof of an n² log n lower bound with n = 8y²; its code is not used here.
- Variant `higher_full_parts`: Shuichi Kusaba, `kusasyu36/erdos367-higher-full-parts`, commit `9c995fbb1ec62bd675ac9bc162f9e2337d6db4f9`, 18 October 2026 (the `formal_proof` link of formal-conjectures). That repository has no license file, so its code is not copied; the proof here is written from the construction in the formal-conjectures docstring (ε = 1/(2r), x = 2^j + 1, n = x^r − 1).
- Part (i) from abc: Langevin (C. R. Acad. Sci. Paris 317 (1993)) and de Weger–van de Woestijne (Acta Arith. 90 (1999), Prop. 3.3). S. D. Hughes gave the abc argument for #367 on the erdosproblems forum (10 June 2026) and a Lean proof for k = 3 (`scottdhughes/erdos367`). M. V. Prizmic's paper of 8 December 2026 (`markprizmic1-source/oeis-conjecture-proofs`, commit `13c484f`) also derives part (i) from abc in prose. A Lean bridge from Alpöge's abc statement to the formal-conjectures abc is also in `riccardobrasca/statements_12_07`.

This repository adds the Lean 4 proof of part (i) from abc for every k, and states and proves the whole problem.

**Statements.** Every theorem of formal-conjectures `ErdosProblems/367.lean`, copied verbatim: `FC_parts_i`, `FC_parts_ii`, `FC_variants_k_le_two`, `FC_variants_k_ge_three_lower`, `FC_variants_higher_full_parts`. `FC_erdos_367` is their conjunction.

**Hypothesis** (part (i) only). The abc conjecture in the Masser–Oesterlé form (`MasserOesterle`, `AbcCond/Conjectures.lean`). `masserOesterle_of_statement` derives it from `AbcInequalityRationals.Statement`, the explicit abc statement released by L. Alpöge on 7 December 2026 (`Alpoge/`, fetched by `fetch-alpoge.sh` and checked by SHA-256; its proof is not yet released).

**Theorems** (namespace `AbcCond.Erdos367`):

| Theorem | Statement | Axioms |
|---|---|---|
| `erdos_367_of_abc` | `MasserOesterle → FC_erdos_367` (the whole problem) | propext, Classical.choice, Quot.sound |
| `erdos_367` | `FC_erdos_367`, from Alpöge's statement | also `sorryAx` until his proof is released |
| `erdos_367_parts_i_of_abc` | `MasserOesterle → FC_parts_i` | propext, Classical.choice, Quot.sound |
| `erdos_367_parts_ii` | `FC_parts_ii` | propext, Classical.choice, Quot.sound |
| `erdos_367_variants_k_le_two` | `FC_variants_k_le_two` | propext, Classical.choice, Quot.sound |
| `erdos_367_variants_k_ge_three_lower` | `FC_variants_k_ge_three_lower` | propext, Classical.choice, Quot.sound |
| `erdos_367_variants_higher_full_parts` | `FC_variants_higher_full_parts` | propext, Classical.choice, Quot.sound |
| `erdos_367_parts_i` | part (i) from Alpöge's statement | also `sorryAx` until his proof is released |

Files: `AbcCond/Erdos367.lean` (part (i); the core bound is `powerful_part_consecutive_upper` in `AbcCond/Erdos935.lean`), `AbcCond/Erdos367Solved.lean` (part (ii), variants), `AbcCond/Erdos367Full.lean` (the whole problem).

**Release theorems** (namespace `AbcCond.Release367`, `AbcCond/Release367/Solution.lean`): `erdos_367_parts_i_of_abc`, `erdos_367_parts_i_of_statement`. Each concludes the formal-conjectures text of `erdos_367.parts.i` verbatim, with `MasserOesterle` or `AbcInequalityRationals.Statement` as hypothesis. Axioms: propext, Classical.choice, Quot.sound (`AXIOMS.txt`). `lake comparator` accepts them against `AbcCond/Release367/Challenge.lean` with the Lean kernel and nanoda; `AbcCond/Release367/Tests.lean` checks the definitions on small cases.

| File | Content |
|---|---|
| `paper/erdos-367-abc.pdf`, `.tex` | note, 4 pages |
| `FIDELITY.md` | statement fidelity, edge cases, checks |
| `ATTRIBUTION.md`, `PRIOR-ART.md` | sources, licences, copied text; dated literature log |
| `history.md`, `cite.bib`, `AXIOMS.txt` | history, citation, `#print axioms` output |
| `verify.sh`, `comparator-nanoda.json`, `SHA256SUMS` | replay, comparator input, hashes |

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `./fetch-alpoge.sh && lake exe cache get && lake build`.

**Verify.** `./verify.sh`, about 2.5 min with the Mathlib cache present: hashes, build, `lake env lean --trust=0 -DwarningAsError=true` with the axiom check, definition tests, `lake comparator` with the Lean kernel and nanoda. On macOS comparator runs without its bubblewrap sandbox; on Linux it runs sandboxed.

**AI role and owner.** AI systems wrote the Lean proofs and the note, searched the literature and packed the release files; independent AI runs checked the Lean, the statement match, the proof and the credit (`history.md` per step). Checked and signed off by Max Guillabert (CRX), who answers for this release, and by C. Camelo (University of Warwick), 8 Dec 2026.

**License.** Apache-2.0 for `AbcCond/`; `exists_pell_bound` keeps the Apache-2.0 notice of its source. The files in `Alpoge/` belong to their author (`Alpoge/SOURCE.md`).

Max Guillabert (CRX), 8 December 2026.
