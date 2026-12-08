# History

Times ET. Newest last. Corrections and withdrawals go here as new entries.

| When | Version | Event | AI role | Human |
|---|---|---|---|---|
| 2026-12-07 23:18 | – | Work starts on Alpöge's 7 Dec statements-only release. | AI builds the problem table. | – |
| 2026-12-07 23:57 | 0.1 | `erdos_367_parts_i_of_abc` and the 935 core lemmas compile (files pinned for the second check); standard axioms; note v1. | AI writes the Lean proofs and the note. | – |
| 2026-12-08 00:05 | 0.1 | Independent check: PASS (axioms, statement match by `Iff.rfl`, proof, credit); 6 fixes, none blocking. | Independent AI check. | – |
| 2026-12-08 00:11 | 0.2 | Fixes applied (note: δ < 1, k = 1, 935(iii) corollary, citations; Lean header credit). | AI. | – |
| 2026-12-08 00:49 | 0.2 | Sweep: 135 hits, 36 marked "claim"; none covers the Lean claim. Prior derivation on record: S. D. Hughes (forum, 10 Jun 2026; Lean for k = 3, and for every k from a hypothesis). | Search script; AI reads. | – |
| 2026-12-08 01:51 | 0.3 | Check for stronger statements: finite shift sets, folded in as a remark. | Independent AI run. | – |
| 2026-12-08 01:53 | 0.3 | Release files: comparator accepted (Lean kernel; Lean kernel and nanoda); `--trust=0 -DwarningAsError=true` passes; definition tests pass. | AI packs the files and runs the checks. | – |
| 2026-12-08 02:00 | 0.3 | Note for release: Hughes, Prizmic and Brasca credited; Formal proof and Provenance sections. | AI. | – |
| 2026-12-08 02:06 | 0.4 | Independent release check: statement match, tests and Lean references PASS; credit FAIL (Prizmic's 01:58 revision covers 367(i) in prose; Alpöge's initial). Fixes applied in the note, README and metadata; tests reworded, (1, 8, 11) replaces (1, 8, 10). | Independent AI check; AI applies the fixes. | – |
| 2026-12-08 03:13 | 0.5 | Release files added to this repository: note (`paper/`), `verify.sh`, `AbcCond/Release367/` (challenge, solution, tests), fidelity, attribution, prior art. README credit: M. V. Prizmic's paper added. | AI integrates the files and runs the build check. | – |
| pending | 1.0 | Sign-off. | – | pending: Max Guillabert |

## Status

- 367 stays open: both theorems are conditional.
- This repository was made public at 01:46 ET on 8 Dec 2026 with the Lean files and README. The note, the replay script and the checks were added on 8 Dec 2026 (version 0.5).
