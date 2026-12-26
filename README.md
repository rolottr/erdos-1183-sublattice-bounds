# Erdős Problem #1183 — union/intersection-closed families: the upper bounds `H(T) ≤ UB(T)` and the uniform lower bound `f(n) ≥ 611n/1000 − O(1)` (Lean 4)

Version `0.2.0` of `rolottr/erdos-1183-sublattice-bounds`, extending version `0.1.0` (the 15
upper-bound and bridge theorems, unchanged here and registered as
[`PALOMAR-2026-12-24-000275` v1](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-24-000275&version=1))
with four new uniform lower-bound theorems for `f(n)`. All 19 compared theorems are checked by the
Lean 4 v4.37.0 kernel, `lake comparator`, and the independent second kernels `con-ron` and
`nanoda`. Independent human mathematician peer review is pending (see **What is not proved**).

[Erdős Problem #1183](https://www.erdosproblems.com/1183) asks to estimate `f(n)`, the largest `m`
such that every 2-colouring of the subsets of `{1, …, n}` has a monochromatic family of at
least `m` sets closed under unions and intersections. The upstream statement
`erdos_1183.parts.i` (in
[`FormalConjectures/ErdosProblems/1183.lean`](https://github.com/google-deepmind/formal-conjectures/blob/064100a8918e62900d24066f9c66a6976d8366bb/FormalConjectures/ErdosProblems/1183.lean)
of `google-deepmind/formal-conjectures`) is **open and not claimed**, and no theorem of this
repository restates or re-proves an upstream theorem.

## The lower bound of this version

**For every `n`, `611 * n ≤ 1000 * f n + 611 * need 62 62`**, i.e.
`f(n) ≥ 611n/1000 − 611·N/1000` with the explicit constant `N = need 62 62`
(`Erdos1183.Upstream.f_lower_bound`, over the naturals; `f_lower_bound_real` over the reals).
Put plainly, the additive constant here is a huge Ramsey number (a tower of 62 hypergraph Ramsey
numbers), so the bound is only non-trivial for astronomically large `n`; the statement is uniform
in `n`, and the slope is the point. The coefficient `611/1000 = 0.611` is strictly larger than
`53/88 = 0.60227…`, the coefficient of the published `53n/88 − O(1)` bound of Ali Uyar (15
December 2026), and `f_lower_bound_beats_53_88` states the bound in that form. The earlier linear
lower bounds for `f` are the chain bound `(n + 1)/2` and `11n/20` (stated by Bhattacharjee,
Mandal and Bhattacharya on their Zenodo record of 14 October 2026, for families closed under union
and intersection; cited without judgment).

How it is proved (everything below is a Lean theorem; nothing is assumed):

1. **Rank words and recipes** (`Erdos1183/Recipe.lean`). A binary word `w` of length `n + 1`
   colours the ranks `0, …, n`; the colour-`b` ranks form a mask. Three constructions build a
   union/intersection-closed family whose member sizes are ranks of one colour: `chain` (the chain
   `[0, r)` through the ranks), `join j l r` (a family on the ranks `≤ j` with a shifted family on
   the ranks `≥ j` glued on top of the common prefix) and `double d b` (a family on the ranks `t`
   with `t + d` also a rank, with a fresh block of `d` points adjoined). `recipe_spec` proves from
   `UIClosed` that each recipe yields a closed family with at least `sizeN r z` members of the
   right sizes. These three constructions are the framework of Ali Uyar; see **Credit**.
2. **The certificate tree** (`Erdos1183/CertCore.lean`, `Erdos1183/CertChunks/`, `Erdos1183/Certificate.lean`).
   A finite binary tree whose leaves carry two recipes certifies: *every* binary word has a prefix
   of length `ℓ ≥ 2` whose two colour classes carry families of total size at least
   `611·ℓ/500`. The half-tree (`certSkel`) for words starting with `false` has 83,665 leaves,
   depth 62, and longest word 63; its colour mirror covers the other first letter. It is compiled
   into 574 chunk modules of at most 500 leaves, each with a kernel-evaluated theorem for its
   subtree, and a skeleton whose test is proved by rewriting with the chunk theorems only.
   `cert_exists` is the statement; `cert_sound` (`Erdos1183/Cert.lean`) turns a passing tree into
   the good-prefix statement.
3. **Transfer to arbitrary colourings** (`Erdos1183/Ramsey.lean`, `Erdos1183/Rounds.lean`). Mathlib
   has no finite Ramsey theorem for hypergraphs; one is proved here (`select_rank_homogeneous`):
   a pool of `need K K` points contains `K` points on which the colouring depends only on size.
   The rounds lemma then runs the certificate round after round on a growing base set. Each
   round contributes its certified paired size, and merging with the later rounds loses at most
   **one member in total**: the only possible common member is the new base, and the base has the
   colour of the last letter of the prefix, so it lies in at most one of the two families
   (`rounds_arithmetic`). The result is two closed monochromatic families with
   `611·|U| ≤ 500·(|G0| + |G1|)`.
4. **The bound for `f`** (`Erdos1183/LowerBound.lean`, `Erdos1183/LowerBoundCert.lean`). On the
   pool `univ : Finset (Fin n)` the run stops with `n < N + |U|`, one family has at least
   `611·(n + 1 − N)/1000` members and is a monochromatic sublattice of subsets of `Fin n`.

An independent exact-arithmetic Python verifier also parsed the 574 chunk modules and skeleton back
into the prefix tree, re-checked all 83,665 leaves, audited explicit families on 3,697 leaves, and
simulated the merge step of the rounds on 40 real prefixes (paired size 776 for 573 consumed
points); this Python replay is a cross-check only and is not part of the Lean proof.

## What is proved (Lean 4 v4.37.0, Mathlib v4.37.0, module system, kernel-checked)

All statements are in `Challenge.lean` (statement only, `sorry`) and `Solution.lean` (proved from
`Erdos1183/*`), compared by `lake comparator` (19 theorems, `Your solution is okay!`). The exported
`Solution` module is also accepted by two kernels independent of Lean's own, `con-ron` and `nanoda`.

| name | statement |
|---|---|
| `ub_main` | **Complete maximal-antichain upper bound.** For every finite `T ⊆ ℕ` and every finite union/intersection-closed family `F` with `{‖A‖ \| A ∈ F} ⊆ T`, `‖F‖ ≤ UB T`. Proof: set-level Birkhoff representation, maximal join-irreducibles, the fibre partition, induction on `‖T‖`, and the complement family. No chain-block assumption. |
| `H_le_ub` | the exact extremal function satisfies `H T ≤ UB T` |
| `ub_eq_two_pow` | `UB T = 2 ^ tmax T` whenever `T` is nonempty and `{0, …, tmax T} ⊆ T` (full cubes: exact) |
| `ub_ap`, `H_ap` | `UB (ap a d n) = H (ap a d n) = 2 ^ n` for arithmetic progressions `{a + k d \| k ≤ n}`, `d > 0` (cell powersets: exact) |
| `H_cube4` | `H {0,1,2,3} = 8` |
| `cut_single_false`, `subadditive_false`, `cut_band_false` | the naive cut lemmas for `H` are **false**, and the refutations exclude degenerate witnesses. All fail on `T = {0,1,2,3}`, `A = {0,1}`, `B = {2,3}`. |
| `lemma_PF`, `lemma_PF_H` | **Lemma PF (product layer).** If `TAIL` is union/intersection-closed and every member size `t` satisfies `s + t + q a ∈ T` for all `a ≤ c₀`, then the product of the cell-powerset family with `TAIL` is closed, has all member sizes in `T`, and has `2 ^ c₀ * ‖TAIL‖` members; hence `2 ^ c₀ * ‖TAIL‖ ≤ H T`. |
| `x2_doubling` | **`×2` doubling construction.** `9 * 2 ^ (L − 1) ≤ H (td3 L)` for every `L ≥ 2`. |
| `f_le_H_max` | **Bridge to upstream `f`.** For every 2-colouring `c` of the subsets of `Fin n`, `f n ≤ max (H (sizeSet c false)) (H (sizeSet c true))`. |
| `f_le_ranks` | **Rank-colouring reduction.** For every binary word `w` of length `n + 1`, `f n ≤ max (H (ranks w false)) (H (ranks w true))`. |
| `rank_family_attains` | for a rank colouring there is a closed family all of whose members have colour `b` with exactly `H (ranks w b)` members (so no larger one exists: `mono_family_le`) |
| `cert_exists` | **A passing certificate tree.** There is `c : Cert` with `ok 0 0 0 (Cert.node c (mirror c)) = true` and `depth c ≤ 62`: every rank word has a prefix whose two colour classes certify a paired size of at least `611/500` per letter. The 574 chunk theorems are kernel-evaluated. |
| `f_lower_bound` | **Uniform lower bound.** `611 * n ≤ 1000 * f n + 611 * need 62 62` for every `n`. |
| `f_lower_bound_real` | the same over `ℝ`: `(611/1000) * n − (611/1000) * N ≤ f n` with `N = (need 62 62 : ℝ)` |
| `f_lower_bound_beats_53_88` | `(53/88) * n − (611/1000) * N ≤ f n`: the form `53n/88 − O(1)` of the published bound |

Also proved (module lemmas, not compared): the reflected bound `ub_le_two_pow_reflect`,
`ubdir_single_weight_lower`, `UBdir_le_two_pow_div`, `exists_transfer` / `exists_transfer_fin`, the
lattice isomorphism lemmas of the Birkhoff map, the finite Ramsey theorem `ramsey_pool`,
`frames_exist`, `homogeneous_le`, the soundness `cert_sound` of a passing tree, the rounds lemma
`rounds_exist` and `exists_big_family`, and the arithmetic of a round `rounds_arithmetic`.

## What is **not** proved

* `erdos_1183.parts.i` / `parts.ii` / `parts.iii` (the upstream problem). The upstream file marks
  `parts.iii` as solved and links a registered proof (`PALOMAR-2026-12-10-000008`); none of the
  three is touched here.
* The growth constant of `f`. The lower bound holds for every `n` with an enormous additive
  constant; no upper bound of the form `f(n) ≤ (c + o(1)) n` is proved.
* That `611/500` is the largest paired ratio of the recipe system. An unformalized exact search
  over binary rank words finds the tree closed at word length 63 for `611/500` and *not* closed
  within 64 letters for `612/500` (two prefixes stay live); the Lean masks hold 64 bits, so
  `611/500` is the largest ratio this formalization can certify. The same search reproduces, at the
  paired ratio `6/5`, the 21,616 terminal prefixes and longest word 47 published for that constant.
* The `S ≤ v · P` conjecture (NA1) of the author's research notes and the word-level quantities
  `sumGrid`, `LB_4`; Lemma `SG` and the lemma called `DOM` in those notes.
* Statement identity with the upstream file is a **text** comparison, not a kernel check: the
  upstream definitions are vendored as text (`upstream/UPSTREAM_1183.lean`, SHA-256
  `db6b4d8a05a16c9bced8ff28646386f5801c07d543445059c2b050fef991f89e`, 8,086 bytes) and compared word
  for word by `scripts/check_statements.py` (with 5 planted negative controls); `lake comparator`
  checks `Challenge` against `Solution` only.
* **No human mathematician peer review has been conducted.** Independent cross-family AI reviews
  by Gemini 4 Neon (high effort, a different model family from the GLM-5.4 agent that wrote the
  Lean code) were completed for version `0.1.0` on 2026-12-23 (proof-blind statement check
  `MATCH / NON-VACUOUS (15/15)` and blind adversarial review `NO OBJECTION FOUND`) and for version
  `0.2.0` on 2026-12-25 (proof-blind statement check `MATCH / NON-VACUOUS (19/19)` and blind
  adversarial review `NO OBJECTION FOUND`); only minor non-blocking docstring, prose, and metadata
  cleanups were applied after the 2026-12-25 reviews, with zero changes to any Lean code, theorem
  statement, or proof term. Supervision by Nicolas Fernando Martini is authorship/maintaining, not
  an independent review.

## Credit & Prior Work (rechecked 2026-12-25)

As of 2026-12-25 (`erdosledger.com/problems/1183`, `erdosproblems.ai/problems/1183`,
`erdosproblemaday.com/problem/1183`, `mathmining.xyz`, Palomar Registry, GitHub, Zenodo, arXiv,
and `google-deepmind/formal-conjectures`), `erdos_1183.parts.i` (`f(n)`) remains open and no
earlier source was found reporting a uniform linear lower bound on `f(n)` stronger than
`53n/88 − O(1)`.

The lower bound is built on the **rank-word framework of Ali Uyar** (ORCID 0009-0005-7490-8446):
*Rank Words and a Lower Bound for Monochromatic Sublattices*, 15 December 2026,
[Zenodo, doi:10.5281/zenodo.25228116](https://doi.org/10.5281/zenodo.25228116),
[project page](https://aliuyar.dev/math/erdos-ulam-1183-monochromatic-sublattices/),
[Lean 4.37.0 sources](https://github.com/aliuyar1234/verified-discrete-frontiers/tree/main/results/206-erdos-ulam-1183).
That work proves `f(n) ≥ 53n/88 − O(1)` from a tree of 21,616 terminal prefixes. What is taken
from it is the mathematics: the reduction to binary rank words, the three single-colour
constructions (`chain`, `join`, `double` here) and the plan of a finite prefix-tree certificate
transferred by a Ramsey argument. **No file of that repository is copied, ported or imported**;
every line of Lean here was written for this repository, and the certificate at `611/500`, its
chunked kernel verification, the rounds lemma with its merge accounting and the resulting bound
are new. The upper-bound part (`H`, `UB`, Lemma PF, the `×2` construction) does not use that work;
its rank-colouring bridge is a classical observation and is not claimed as new. See `NOTICE` and
`formalization.yaml` for the full prior-work record (including Birkhoff 1937, Bhattacharjee–Mandal–Bhattacharya,
Mira Leung's `PALOMAR-2026-12-10-000008`, Przemyslaw Chojecki, `backlands420`, and `davidbp87-droid`).

## Layout

```
Challenge.lean, Solution.lean, comparator.json   generated verbatim from the modules by scripts/gen_challenge.py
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
Erdos1183/CertCore.lean   Recipe, sizeN, Cert, ok, mirror (imports Std only; lowMask and ok
                            write the power of two as Nat.pow, so that Challenge.lean, which
                            imports Mathlib, restates them as the same terms)
Erdos1183/Recipe.lean     explicit families `build` of the recipes, recipe_spec
Erdos1183/Cert.lean       rank masks of words, soundness of a passing tree (cert_sound)
Erdos1183/Ramsey.lean     finite Ramsey numbers, rank-homogeneous sets
Erdos1183/CertChunks/C0001.lean … C0574.lean   generated certificate, one subtree per module
Erdos1183/Certificate.lean                      generated skeleton, cert_exists_thm, cert_depth_eq
Erdos1183/Rounds.lean     the rounds lemma (rounds_exist, exists_big_family)
Erdos1183/LowerBound.lean, Erdos1183/LowerBoundCert.lean   the bound for f and its instantiation
scripts/gen_challenge.py, scripts/check_statements.py, verify.sh, upstream/*
formalization.yaml, CITATION.cff, comparator.json, lakefile.toml, lake-manifest.json, lean-toolchain, LICENSE, NOTICE
.github/workflows/        verify.yml (CI run of verify.sh) and palomar-preflight.yml (Palomar mechanical preflight)
```

The 576 generated Lean files (`CertChunks/C0001..C0574`, `Certificate.lean`, `LowerBoundCert.lean`)
hold about 26.2 MB; the largest has 933 lines (well under the registry limit of 10,000 lines per
file).

## Verify

```
./verify.sh                      # end-to-end check; needs elan, >= 12 GiB free
lake comparator --config comparator.json
python3 scripts/check_statements.py --self-test
LEAN_GATE_SCRIPT=/path/to/lean_gate.py ./verify.sh   # additionally runs leanchecker + axiom audit
```

The certificate is checked theorem by theorem: no single kernel evaluation touches more than one
chunk of at most 500 leaves (a few seconds and about 2.5 GiB for the largest chunk), and the
skeleton is proved by rewriting. A single-file certificate of the same tree exhausted 12 GiB; the
chunking is what makes kernel verification feasible. GitHub Actions runs both `.github/workflows/verify.yml`
(`verify.sh`) and `.github/workflows/palomar-preflight.yml` (Palomar's full mechanical pipeline
including `lake comparator`, `con-ron`, and `nanoda`) on `main`.

## Provenance & AI Involvement (summary; `formalization.yaml` has the full record)

Source-based. Birkhoff's representation theorem for finite distributive lattices is classical and
is re-proved here at the set level. The upstream definitions `IsMonochromatic`, `f`, `F` come from
the pinned upstream file and are copied word for word; no theorem restates an upstream theorem. The
extremal theory (`UB`, the cut-lemma refutations, Lemma PF, the doubling construction, the bridge)
follows the maintainer's own research notes. The rank-word framework of Ali Uyar is adapted for the
lower bound, with full credit and without any copied file; the certificate, its kernel verification,
the Ramsey module, the rounds lemma and the bound are new. AI coding agents (Z.AI GLM-5.4)
supervised by Nicolas Fernando Martini wrote the Lean code and scripts; independent cross-family
reviews were conducted by Google Gemini 4 Neon (high effort). Independent human mathematician peer
review of this work and of the work of Ali Uyar is pending.

## License

Apache-2.0 (`LICENSE`). See `NOTICE` for third-party attributions.
