# Prior-Work Record — Erdős Problem #1183 (Checked 2026-12-24)

Release-day check performed on 2026-12-24 UTC across `erdosproblems.com/1183`, `teorth/erdosproblems`,
`erdosproblems.ai/problems/1183` (page and API), `erdosproblemaday.com/problem/1183` (and report/submissions),
`google-deepmind/formal-conjectures` (`FormalConjectures/ErdosProblems/1183.lean` and open/merged/closed PRs),
`BoltonBailey/formal-conjectures-ai-review` (default-branch audits and open PRs), GitHub repository and Lean
code search, Palomar Registry, arXiv, Zenodo, OEIS, and web search. All third-party claims are recorded
neutrally without judgment of correctness.

## Summary of Related External Work

| Source | Work / Status | Date | Link | Relation to This Repository |
|---|---|---|---|---|
| `erdosproblems.com` / `teorth/erdosproblems` | Problem #1183 (Erdős–Ulam `[Er78, p. 39]`): `state: open`; records trivial bound `f(n) ≥ (n + 1)/2` and Howorka's rank-colouring observation for `F(n)`. | 2026-03-07 | https://www.erdosproblems.com/1183 | Original problem statement; upstream `erdos_1183.parts.i` remains open and is not claimed here. |
| `erdosproblemaday.com` | Status `OPEN`; working report gives exhaustive small values `f(1..7) = 1,2,2,3,3,4,4` and `F(1..7) = 1,2,2,3,4,5,7`. | 2026-08-12 | https://erdosproblemaday.com/report/1183 | Small-`n` exhaustive values; unrelated to our general `H(T)` / `UB(T)` theory. |
| `backlands420` | Exact union-only value `F(8) = 8` with checkable LRAT certificates (EPAD submission `zzek35`, VERIFIED, claimed PARTIAL). | 2026-12-22 | https://github.com/backlands420/erdos-1183-f8 | Union-only function `F(8)`; unrelated to `H(T)`, `UB(T)`, or `f(n)`. |
| Ali Uyar | *Rank Words and a Lower Bound for Monochromatic Sublattices* (Zenodo v1; Lean 4.37.0): proves `53n/88 − O(1)` lower bound on `f(n)` and formalizes rank-word reduction. | 2026-12-15 | https://doi.org/10.5281/zenodo.25228116 | Independent Lean 4.37.0 development. None of its statements is proved, adapted, or imported here; our rank-colouring bridge (`f_le_ranks`, `rank_family_attains`) is not claimed as new. |
| `erdosproblems.ai` / Bhattacharjee, Mandal & Bhattacharya | Preprint (`arXiv:2610.02833`) resolving the two union-only growth questions on `F(n)` (`erdos_1183.parts.iii`); `erdosproblems.ai` marks the growth questions solved while noting exact orders remain open. | 2026-09-30 | https://doi.org/10.5281/zenodo.23050879 | Concerns union-only growth (`parts.iii`); untouched and unclaimed here. |
| Mira Leung (Palomar Registry) | Registered Lean 4 proof of `erdos_1183.parts.iii`, linked from `google-deepmind/formal-conjectures` PR #9332. | 2026-12-10 | https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-10-000008&version=1 | Concerns `parts.iii` only; not imported or compared here. |
| Przemyslaw Chojecki; Star Fleet Math (Colin Snyder) | Partial upper/quantitative bounds on `F(n)` and `f(n)` listed on `erdosproblems.ai/problems/1183`. | 2026-03-18 / 2026-07-15 | https://www.ulam.ai/research/erdos1183.pdf | Partial bounds on `F(n)` and `f(n)`; not used here. |
| Garrett Birkhoff | *Rings of sets*, Duke Math. J. 3(3), 443–454 (classical representation theorem for finite distributive lattices). | 1937 | https://doi.org/10.1215/S0012-7094-37-00334-X | Re-proved at the set level in `Erdos1183/Basic.lean` and `Erdos1183/Birkhoff.lean`. |

## Verdict (2026-12-24)

No earlier Lean 4 formalization of the extremal function `H(T)`, the complete maximal-antichain upper
bound `UB(T)`, the exactness theorems on cubes and arithmetic progressions, the cut-lemma refutations,
Lemma PF, or the `×2` doubling construction was found on 2026-12-24 in the checked sources.
The upstream problem `erdos_1183.parts.i` (estimating `f(n)`) remains open and is not claimed.
