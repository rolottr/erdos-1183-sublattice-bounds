# Erdős Problem #1183 — Union/Intersection-Closed Families, the Birkhoff Upper Bound `UB`, Product-Layer Lower Bound, and Rank-Colouring Bridge (Lean 4)

> **Status (`v0.1.0`, 2026-12-24):** All 15 compared theorems are kernel-checked in Lean 4 (`v4.37.0`, Mathlib `v4.37.0`, module system) with zero `sorry` outside `Challenge.lean`, zero `admit`, zero `native_decide`, standard axioms only (`propext`, `Classical.choice`, `Quot.sound`), `leanchecker` kernel replay, Comparator verification, and independent second-kernel checks (`con-ron`, `nanoda`). Independent cross-family AI reviews (proof-blind statement check and blind adversarial review) passed with zero objections; no human mathematician peer review has been conducted. The upstream conjecture `erdos_1183.parts.i` (estimating `f(n)`) remains **open** and is **not claimed** here.

[Erdős Problem #1183](https://www.erdosproblems.com/1183) asks to estimate `f(n)`, the largest `m`
such that every 2-colouring of the subsets of `{1, …, n}` contains a monochromatic family of at
least `m` sets closed under unions and intersections. The upstream statement `erdos_1183.parts.i`
in [`FormalConjectures/ErdosProblems/1183.lean`](https://github.com/google-deepmind/formal-conjectures/blob/064100a8918e62900d24066f9c66a6976d8366bb/FormalConjectures/ErdosProblems/1183.lean)
of `google-deepmind/formal-conjectures` is **open and not claimed**, and no theorem of this
repository restates or re-proves an upstream theorem. What this repository formalizes is the
structural theory of the extremal function `H(T)` — the largest union/intersection-closed family
whose member cardinalities all lie in a finite size set `T` — and its bridge to the upstream
function `f`.

## What Is Proved (Lean 4 v4.37.0, Mathlib v4.37.0, Module System)

All 15 headline theorems are stated in [`Challenge.lean`](Challenge.lean) (statement-only `sorry`
holes, importing `Mathlib` only) and proved in [`Solution.lean`](Solution.lean) (delegating to
backing `*_thm` theorems in `Erdos1183/*`), compared by `lake comparator` against
[`comparator.json`](comparator.json) and checked by the independent kernels `con-ron` and `nanoda`.

| Name | Statement |
|---|---|
| `Erdos1183.ub_main` | **Complete maximal-antichain upper bound.** For every finite `T ⊆ ℕ` and every finite union/intersection-closed family `F` with `{‖A‖ \| A ∈ F} ⊆ T`, `‖F‖ ≤ UB T`. Proved from a set-level Birkhoff representation (`A = L ∪ ⋃ {q ∈ Q \| q ⊆ A}`, join-irreducibles, private sets `D q`, `‖Φ I‖ = ‖L‖ + Σ w`), maximal join-irreducibles, fibre partition, induction on `‖T‖`, and the complement family. No chain-block assumption. |
| `Erdos1183.H_le_ub` | The exact extremal function satisfies `H T ≤ UB T`. |
| `Erdos1183.ub_eq_two_pow` | `UB T = 2 ^ tmax T` whenever `T` is nonempty and `{0, …, tmax T} ⊆ T` (full cubes: exact). |
| `Erdos1183.ub_ap`, `Erdos1183.H_ap` | `UB (ap a d n) = H (ap a d n) = 2 ^ n` for arithmetic progressions `{a + k d \| k ≤ n}`, `d > 0` (cell powersets: exact). |
| `Erdos1183.H_cube4` | `H {0, 1, 2, 3} = 8`. |
| `Erdos1183.cut_single_false`, `Erdos1183.subadditive_false`, `Erdos1183.cut_band_false` | The naive cut lemmas for `H` are **false**, with non-degenerate separated hypotheses: `cut_single_false` refutes the top-element cut `H T ≤ 1 + H {s ∈ T \| s < tmax T}`, while `subadditive_false` and `cut_band_false` require nonempty separated bands (`max A < min B`). All fail on `T = {0, 1, 2, 3}`, `A = {0, 1}`, `B = {2, 3}`. |
| `Erdos1183.lemma_PF`, `Erdos1183.lemma_PF_H` | **Lemma PF (product layer).** If `TAIL` is union/intersection-closed and every member size `t` satisfies `s + t + q a ∈ T` for all `a ≤ c₀`, then the product of the cell-powerset family (base `s`, `c₀` cells of size `q`) with `TAIL` is union/intersection-closed, has all member sizes in `T`, and has `2 ^ c₀ * ‖TAIL‖` members; hence `2 ^ c₀ * ‖TAIL‖ ≤ H T`. |
| `Erdos1183.x2_doubling` | **`×2` doubling construction.** `9 * 2 ^ (L − 1) ≤ H (td3 L)` for every `L ≥ 2`, where `td3 L` is the isolated `d = 3` cluster size set (the 9-mask core × top cube). |
| `Erdos1183.Upstream.f_le_H_max` | **Bridge to upstream `f`.** For every 2-colouring `c` of the subsets of `Fin n`, `f n ≤ max (H (sizeSet c false)) (H (sizeSet c true))`. |
| `Erdos1183.Upstream.f_le_ranks` | **Rank-colouring reduction.** For every binary word `w` of length `n + 1`, `f n ≤ max (H (ranks w false)) (H (ranks w true))`. |
| `Erdos1183.Upstream.rank_family_attains` | For a rank colouring there is a monochromatic union/intersection-closed family of colour `b` with exactly `H (ranks w b)` members (attaining the bound of `mono_family_le`). |

Additional supporting lemmas proved in the modules (not compared in `comparator.json`): the
reflected cube bound `ub_le_two_pow_reflect` (`UB T ≤ 2 ^ (tmax T − min T)` for nonempty `T`),
the valid one-sided single-weight bound `ubdir_single_weight_lower` (which holds for `UBdir`,
not `UB`), `UBdir_le_two_pow_div`, the transfer lemmas `exists_transfer` / `exists_transfer_fin`,
and the Birkhoff lattice isomorphism lemmas (`Phi_inj`, `Phi_inter`, `card_Phi`).

## What Is **Not** Claimed

* **`erdos_1183.parts.i` / `parts.ii` / `parts.iii`:** None of the upstream theorems is proved or
  restated here. `erdos_1183.parts.i` (estimating `f(n)`) remains open; `parts.iii` (superpolynomial
  and subexponential growth of the union-only function `F(n)`) is marked solved upstream with a
  registered proof.
* **No word-level asymptotic bound on `f(n)`:** No theorem here establishes a new asymptotic upper
  or lower bound on `f(n)` over binary rank words.
* **Rank-colouring reduction is classical:** Restricting to colourings depending only on subset
  size goes back to work cited by Erdős `[Er78]`, and Ali Uyar's Lean 4.37.0 formalization
  (Zenodo, 2026-12-15, DOI `10.5281/zenodo.25228116`) proves a `53n/88 − O(1)` lower bound via
  rank words. `f_le_ranks` and `rank_family_attains` are not claimed as new, and none of Uyar's
  statements is proved, adapted, or imported here.
* **Text comparison against upstream definitions:** The upstream definitions `IsMonochromatic`, `f`,
  and `F` are copied word for word from the vendored file `upstream/UPSTREAM_1183.lean` (pinned
  commit `064100a8918e62900d24066f9c66a6976d8366bb`, SHA-256
  `db6b4d8a05a16c9bced8ff28646386f5801c07d543445059c2b050fef991f89e`, 8,086 bytes) and checked by
  `scripts/check_statements.py` (with 5 planted negative controls). This is a text comparison, not
  a kernel check against the `formal-conjectures` package; `lake comparator` compares `Challenge.lean`
  against `Solution.lean`.

## Prior Work (Checked 2026-12-24)

All external work is cited neutrally without judgment of correctness (see
[`docs/prior_work_2026-12-24.md`](docs/prior_work_2026-12-24.md) for the full release-day search):

* **Erdős & Ulam (`[Er78]`):** Catalogued at [erdosproblems.com/1183](https://www.erdosproblems.com/1183),
  [erdosproblems.ai/problems/1183](https://erdosproblems.ai/problems/1183), and
  [erdosproblemaday.com/problem/1183](https://erdosproblemaday.com/problem/1183). The trivial bound
  `f(n) ≥ (n + 1)/2` is proved upstream in `FormalConjectures/ErdosProblems/1183.lean`.
* **Garrett Birkhoff (1937):** *Rings of sets*, Duke Math. J. 3(3), 443–454
  ([doi:10.1215/S0012-7094-37-00334-X](https://doi.org/10.1215/S0012-7094-37-00334-X)). The classical
  representation theorem for finite distributive lattices is re-proved here at the set level in
  `Erdos1183/Basic.lean` and `Erdos1183/Birkhoff.lean`.
* **Ali Uyar (2026-12-15):** *Rank Words and a Lower Bound for Monochromatic Sublattices*
  ([doi:10.5281/zenodo.25228116](https://doi.org/10.5281/zenodo.25228116); Lean 4.37.0 code at
  [`aliuyar1234/verified-discrete-frontiers`](https://github.com/aliuyar1234/verified-discrete-frontiers/tree/main/results/206-erdos-ulam-1183)),
  proving a `53n/88 − O(1)` lower bound for `f(n)` and studying rank words. Independent development;
  none of its statements is proved, adapted, or used here.
* **backlands420 (2026-12-22):** Exact value `F(8) = 8` for the union-only function with LRAT
  certificates ([`backlands420/erdos-1183-f8`](https://github.com/backlands420/erdos-1183-f8);
  [erdosproblemaday.com/submission/zzek35](https://erdosproblemaday.com/submission/zzek35)), extending
  the `f(1..7)` and `F(1..7)` working report at
  [erdosproblemaday.com/report/1183](https://erdosproblemaday.com/report/1183).
* **Union-only growth questions (`parts.iii`) & partial bounds:** Deep Bhattacharjee, Priyabrata
  Mandal, and Ushashi Bhattacharya ([doi:10.5281/zenodo.23050879](https://doi.org/10.5281/zenodo.23050879),
  `arXiv:2610.02833`), Mira Leung's registered Lean proof of `parts.iii`
  ([`PALOMAR-2026-12-10-000008`](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-10-000008&version=1)),
  Przemyslaw Chojecki ([ulam.ai/research/erdos1183.pdf](https://www.ulam.ai/research/erdos1183.pdf)),
  and Star Fleet Math (Colin Snyder) as listed on `erdosproblems.ai/problems/1183`.

No earlier Lean 4 formalization of `H(T)`, `UB(T)`, the maximal-antichain fibre bound, the
cut-lemma refutations, Lemma PF, or the `×2` doubling construction was found on 2026-12-24 in the
checked sources.

## Repository Layout

```text
Challenge.lean, Solution.lean, comparator.json   generated verbatim by scripts/gen_challenge.py
Erdos1183.lean                                   umbrella module
Erdos1183/Basic.lean      UIClosed, least/greatest members, join-irreducibles, Birkhoff decomposition
Erdos1183/Birkhoff.lean   Birkhoff map, private sets D q, weights, |Phi L I| = |L| + Σ w
Erdos1183/UB.lean         cube-valid weight multisets, TS, UBdir, UBfuel, UB = min (UBdir T) (UBdir (reflect T))
Erdos1183/Bridge.lean     Finset.powerset vs Multiset.powerset
Erdos1183/Main.lean       maximal join-irreducibles, direct recurrence bound, ub_main_thm
Erdos1183/Extremal.lean   H, H ≤ UB, tightness on cubes and arithmetic progressions
Erdos1183/Cut.lean        valid single-weight bound, failure of the naive cut lemmas
Erdos1183/Product.lean    prod2, Lemma PF
Erdos1183/Doubling.lean   td3, core × top cube, x2_doubling_thm
Erdos1183/Upstream.lean   pinned upstream definitions, bridge to f
scripts/                  gen_challenge.py, check_statements.py, lean_gate.py, leanlex.py, lean/GateAudit.lean
upstream/                 vendored UPSTREAM_1183.lean, UPSTREAM_COMMIT.txt, UPSTREAM_PATH.txt
docs/                     prior_work_2026-12-24.md
verify.sh                 one-command end-to-end verification
formalization.yaml        Palomar v0.4 metadata
```

## How to Verify

Run the single verification script (requires `elan` and `>= 12 GiB` free RAM):

```sh
bash verify.sh
```

This checks:
1. Word-for-word statement and upstream definition identity (`scripts/check_statements.py` plus its
   5 planted negative controls) and freshness of `Challenge.lean` / `Solution.lean` / `comparator.json`
   (`scripts/gen_challenge.py --check`).
2. `Challenge.lean` elaboration (exactly 15 deliberate `sorry` warnings and 0 other diagnostics).
3. Zero-warning `lake build Erdos1183 Solution`.
4. `scripts/lean_gate.py` source scan, pinned `lake-manifest.json` check, `leanchecker` kernel
   replay of all 12 modules, and out-of-band axiom audit on all 30 declarations (15 public theorems
   and 15 backing `*_thm` theorems — standard axioms only).
5. `lake comparator --config comparator.json` when available locally, and full Palomar mechanical
   preflight (`lake comparator`, `con-ron`, `nanoda`) in `.github/workflows/palomar-preflight.yml`.

## AI Involvement

* **Lean 4 formalization & verification scripts:** Authored by an AI coding agent using Z.AI GLM-5.4
  High under the supervision of Nicolas Fernando Martini, who selected the problem, directed the
  mathematical scope, oversaw verification and prior-work auditing, and approved publication.
* **Independent cross-family verification (2026-12-23, on the exact shipped Lean sources and
  `comparator.json`):** A Google Gemini proof-blind statement check (`MATCH / NON-VACUOUS (15/15)`)
  and an independent Google Gemini blind adversarial review (`NO OBJECTION FOUND`, zero blocking or
  non-blocking findings) both passed after two earlier review revisions tightened `cut_single_false`,
  `subadditive_false`, `cut_band_false`, and the upstream bridge.
* **Trust base:** All mathematical claims rest on the Lean 4 kernel, `leanchecker`, Comparator, and
  independent second-kernel verification (`con-ron`, `nanoda`), not on AI outputs. No human
  mathematician peer review has been performed.

## License

Apache License 2.0 (see [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE)).
