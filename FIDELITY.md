# Statement fidelity: Erdős Problem 367, conditional on abc

**Claim.** Each of two hypotheses implies the formal-conjectures statement `Erdos367.erdos_367.parts.i`: (1) the abc conjecture in the formal-conjectures form `ABC.abc.variants.lt_constant_mul`; (2) Alpöge's released `AbcInequalityRationals.Statement`. The problem itself stays open. Nothing unconditional is claimed.

## Informal statement

Problem text as quoted in the formal-conjectures docstring (`367.lean` lines 40–44; source [ErGr80]; erdosproblems.com/367 refuses automated fetches, 403):

> Let $B_2(n)$ be the $2$-full part of $n$ (that is, $B_2(n)=n/n'$ where $n'$ is the product of all primes that divide $n$ exactly once). Is it true that, for every fixed $k \geq 1$, $\prod_{n \leq m < n+k} B_2(m) \ll n^{2+o(1)}$?

Part (ii) ("or perhaps even ≪_k n²") is solved negatively (van Doorn) and is not part of this claim. The other formal-conjectures entries of 367 are marked solved.

## Lean statement

formal-conjectures `599cfdf`, `FormalConjectures/ErdosProblems/367.lean` lines 46–50, copied verbatim (with `B`, lines 37–38, verbatim):

```lean
∀ k : ℕ, 1 ≤ k →
    ∃ e : ℕ → ℝ,
      e =o[atTop] (1 : ℕ → ℝ) ∧
      ∀ᶠ n in atTop,
        ((∏ m ∈ .Ico n (n + k), B 2 m : ℕ) : ℝ) ≤ (n : ℝ) ^ (2 + e n)
```

Release theorems (`AbcCond/Release367/Challenge.lean`, proved in `Solution.lean`):

```lean
theorem erdos_367_parts_i_of_abc (h : AbcCond.MasserOesterle) : <statement above>
theorem erdos_367_parts_i_of_statement (h : AbcInequalityRationals.Statement) : <statement above>
```

`MasserOesterle` is FC `ABC.abc.variants.lt_constant_mul` (`Wikipedia/ABC.lean` lines 72–74) with the binders `(ε : ℝ) (hε : 0 < ε)` written as `∀ ε : ℝ, 0 < ε →`; `radical` is FC `ABC.radical` (line 33). Axioms of both: `propext, Classical.choice, Quot.sound` (`AXIOMS.txt`).

## Edge cases

| Case | Informal | Lean | Match |
|---|---|---|---|
| k = 1, 2 | included ("every fixed k ≥ 1") | `1 ≤ k` | yes |
| window | n ≤ m < n + k | `.Ico n (n + k)` | yes |
| B₂ | n/n′, n′ = primes dividing n exactly once | product of `p ^ v_p(m)` over `v_p(m) ≥ 2` | yes |
| m = 0 | not in range for large n | `B 2 0 = 1`; excluded by `∀ᶠ n` | yes |
| ≪ n^{2+o(1)} | implied constant allowed | `∃ e = o(1)` with `≤ n^(2+e n)` eventually; a constant is absorbed in `e` | yes (FC reading) |
| order of quantifiers | k fixed before o(1) | `∀ k, ∃ e` | yes |
| casts | product in ℕ | `(… : ℕ) : ℝ`, real power `n ^ (2 + e n)` | yes |

`AbcCond/Release367/Tests.lean` runs small cases against verbatim copies of the definitions: `B 2 1 = 1`, `B 2 8 = 8`, `B 2 12 = 4`, `B 2 10 = 1`, and the product of the statement at n = 8, k = 3 is 8 · 9 · 1 = 72; the triple (1, 8, 9) meets every premise of the abc hypothesis; (2, 4, 6) breaks coprimality and (1, 8, 11) breaks only a + b = c.

## Variant proved

Conditional only.

- Hypothesis (1) is the abc conjecture, open. An independent check (7–8 Dec 2026) proves `MasserOesterle ↔ FC abc` by `Iff.rfl` on the pasted FC text.
- Hypothesis (2) is Alpöge's file (SHA-256 `3272d992…f1af` as released; here with the module header, `Alpoge/SOURCE.md`): c ≤ T_j · rad(abc)^{1+1/(j+1)} with T_j = 2^2^2^(12j+90). His proof is not released. `masserOesterle_of_statement` derives (1) from (2).
- The unconditional form `AbcCond.Erdos367.erdos_367_parts_i` uses Alpöge's `sorry` placeholder and is not claimed.

## Audit

- Independent AI check, 7–8 Dec 2026 23:57–00:05 ET: axioms, statement match by `Iff.rfl` against the FC text, no hidden weakening (elaborated forms), proof in the note, credit. PASS; fixes applied.
- Independent AI check, 8 Dec 2026: release challenge text against FC, tests, edited note, credit.
- `lake comparator`: accepted, Lean kernel and nanoda (`verify.sh` step 6).

## Human sign-off

Sign-off: Max Guillabert (CRX) and C. Camelo (University of Warwick), 8 Dec 2026.
