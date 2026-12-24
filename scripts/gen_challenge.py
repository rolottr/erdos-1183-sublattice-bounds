#!/usr/bin/env python3
"""Generate Challenge.lean and Solution.lean from the proof modules.

Every compared definition is copied word for word from the module that declares it, and every
compared theorem statement is copied word for word from its `*_thm` backing theorem, so the
Challenge statement and the Solution statement are identical by construction.  Run from the
project root:

    python3 scripts/gen_challenge.py            # writes Challenge.lean and Solution.lean
    python3 scripts/gen_challenge.py --check    # exit 1 if the files on disk differ

The comparator.json theorem list is derived from the same COMPARED table.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# Definitions restated in Challenge.lean, in dependency order: (name, module file).  Only the
# definitions that occur in a compared theorem statement are restated; the ingredients of the
# `×2` construction (`cval`, `coreBlock`, `coreMasks`, `core`, `topBlock`, `top`) and the
# union-only upstream function `F` stay in their proof modules.
DEFS = [
    ("UIClosed", "Erdos1183/Basic.lean"),
    ("cands", "Erdos1183/UB.lean"),
    ("tmax", "Erdos1183/UB.lean"),
    ("reflect", "Erdos1183/UB.lean"),
    ("TS", "Erdos1183/UB.lean"),
    ("CubeValid", "Erdos1183/UB.lean"),
    ("__instance_cubeValid", "Erdos1183/UB.lean"),
    ("cubeValid", "Erdos1183/UB.lean"),
    ("UBdir", "Erdos1183/UB.lean"),
    ("UBfuel", "Erdos1183/UB.lean"),
    ("UB", "Erdos1183/UB.lean"),
    ("H", "Erdos1183/Extremal.lean"),
    ("ap", "Erdos1183/Extremal.lean"),
    ("cellBase", "Erdos1183/Extremal.lean"),
    ("cells", "Erdos1183/Extremal.lean"),
    ("prod2", "Erdos1183/Product.lean"),
    ("td3", "Erdos1183/Doubling.lean"),
    ("IsMonochromatic", "Erdos1183/Upstream.lean"),
    ("f", "Erdos1183/Upstream.lean"),
    ("sizeSet", "Erdos1183/Upstream.lean"),
    ("rankColoring", "Erdos1183/Upstream.lean"),
    ("ranks", "Erdos1183/Upstream.lean"),
]

# Compared theorems: (public name, backing `*_thm` name, module file, namespace, doc line)
COMPARED = [
    ("ub_main", "ub_main_thm", "Erdos1183/Main.lean", "Erdos1183",
     "complete maximal-antichain upper bound `|F| ≤ UB T`"),
    ("H_le_ub", "H_le_ub_thm", "Erdos1183/Extremal.lean", "Erdos1183",
     "the exact extremal function is bounded by the recurrence `H T ≤ UB T`"),
    ("ub_eq_two_pow", "ub_eq_two_pow_thm", "Erdos1183/Extremal.lean", "Erdos1183",
     "exactness on full cubes `UB T = 2 ^ tmax T`"),
    ("ub_ap", "ub_ap_thm", "Erdos1183/Extremal.lean", "Erdos1183",
     "exactness on arithmetic progressions `UB (ap a d n) = 2 ^ n`"),
    ("H_ap", "H_ap_thm", "Erdos1183/Extremal.lean", "Erdos1183",
     "the cell-powerset lower bound `H (ap a d n) = 2 ^ n`"),
    ("H_cube4", "H_cube4_thm", "Erdos1183/Cut.lean", "Erdos1183",
     "the exact value `H {0,1,2,3} = 8`"),
    ("cut_single_false", "cut_single_false_thm", "Erdos1183/Cut.lean", "Erdos1183",
     "failure of the naive top-element cut lemma `H T ≤ 1 + H {s ∈ T | s < tmax T}`"),
    ("subadditive_false", "subadditive_false_thm", "Erdos1183/Cut.lean", "Erdos1183",
     "failure of subadditivity of `H` over separated bands"),
    ("cut_band_false", "cut_band_false_thm", "Erdos1183/Cut.lean", "Erdos1183",
     "failure of the band cut lemma for separated bands"),
    ("lemma_PF", "lemma_PF_thm", "Erdos1183/Product.lean", "Erdos1183",
     "Lemma PF: the product-layer family is closed, has sizes in `T` and `2 ^ c₀ * |TAIL|` members"),
    ("lemma_PF_H", "lemma_PF_H_thm", "Erdos1183/Product.lean", "Erdos1183",
     "the product-layer lower bound `2 ^ c₀ * |TAIL| ≤ H T`"),
    ("x2_doubling", "x2_doubling_thm", "Erdos1183/Doubling.lean", "Erdos1183",
     "the `×2` doubling bound `9 * 2 ^ (L - 1) ≤ H (td3 L)`"),
    ("f_le_H_max", "f_le_H_max_thm", "Erdos1183/Upstream.lean", "Erdos1183.Upstream",
     "bridge to the upstream `f`: `f n ≤ max (H (sizeSet c false)) (H (sizeSet c true))`"),
    ("f_le_ranks", "f_le_ranks_thm", "Erdos1183/Upstream.lean", "Erdos1183.Upstream",
     "the rank-colouring reduction `f n ≤ max (H (ranks w false)) (H (ranks w true))`"),
    ("rank_family_attains", "rank_family_attains_thm", "Erdos1183/Upstream.lean",
     "Erdos1183.Upstream",
     "for a rank colouring the maximal monochromatic closed family of colour `b` has "
     "`H (ranks w b)` members"),
]


def read(rel: str) -> str:
    return (ROOT / rel).read_text(encoding="utf-8")


def extract_def(text: str, name: str) -> str:
    if name == "__instance_cubeValid":
        pat = re.compile(r"(?ms)^instance \(T : Finset ℕ\) : DecidablePred \(CubeValid T\) :=.*?(?=^\S|\Z)")
        m = pat.search(text)
        if not m:
            raise ValueError("CubeValid decidability instance not found")
        return m.group(0).rstrip() + "\n"
    pat = re.compile(
        r"(?ms)^(?:open scoped Classical in\n)?(?:noncomputable )?def " + re.escape(name) +
        r"\b.*?(?=^\S|\Z)")
    m = pat.search(text)
    if not m:
        raise ValueError(f"definition {name!r} not found")
    body = m.group(0).rstrip() + "\n"
    if name == "H" and not body.startswith("open scoped Classical in"):
        body = "open scoped Classical in\n" + body
    return body


def extract_stmt(text: str, name: str) -> str:
    pat = re.compile(r"(?ms)^theorem " + re.escape(name) + r"\b(.*?):=")
    m = pat.search(text)
    if not m:
        raise ValueError(f"theorem {name!r} not found")
    return m.group(1).rstrip()


def explicit_args(stmt: str) -> str:
    """Names of the explicit binders of a theorem statement (the text before `:=`)."""
    depth = 0
    binders = []
    cur = []
    i = 0
    while i < len(stmt):
        ch = stmt[i]
        if depth == 0 and ch == ":" and (i + 1 == len(stmt) or stmt[i + 1] in " \n"):
            break
        if ch in "([{":
            depth += 1
            if depth == 1 and ch == "(":
                cur = []
        elif ch in ")]}":
            depth -= 1
            if depth == 0 and ch == ")":
                binders.append("".join(cur))
        elif depth == 1:
            cur.append(ch)
        i += 1
    names = []
    for b in binders:
        if " : " in b:
            names.extend(b.split(" : ")[0].split())
        elif ":" in b:
            names.extend(b.split(":")[0].split())
    return " ".join(names)


def build() -> tuple[str, str, list[str]]:
    core = [d for d in DEFS if d[0] not in ("IsMonochromatic", "f", "sizeSet", "rankColoring", "ranks")]
    ups = [d for d in DEFS if d not in core]
    challenge = ["module", "", "public import Mathlib", "", CHALLENGE_DOC, "@[expose] public section",
                 "", "namespace Erdos1183", "", "variable {α : Type*} [DecidableEq α]", ""]
    for name, rel in core:
        challenge.append(extract_def(read(rel), name))
    challenge += ["namespace Upstream", ""]
    for name, rel in ups:
        challenge.append(extract_def(read(rel), name))
    challenge += ["end Upstream", "", "section", "open Filter Asymptotics", ""]
    for pub, thm, rel, ns, doc in COMPARED:
        if ns == "Erdos1183.Upstream":
            continue
        challenge.append(f"/-- {doc} (proved in `Solution.lean` from `{thm}`). -/\n")
        challenge.append(f"theorem {pub}{extract_stmt(read(rel), thm)} := by\n  sorry\n")
    challenge += ["end", "", "section", "namespace Upstream", "open Filter Asymptotics", ""]
    for pub, thm, rel, ns, doc in COMPARED:
        if ns != "Erdos1183.Upstream":
            continue
        challenge.append(f"/-- {doc} (proved in `Solution.lean` from `{thm}`). -/\n")
        challenge.append(f"theorem {pub}{extract_stmt(read(rel), thm)} := by\n  sorry\n")
    challenge += ["end Upstream", "", "end", "", "end Erdos1183", ""]
    challenge_text = "\n".join(challenge)

    solution = ["module", "", "public import Erdos1183", "", SOLUTION_DOC, "@[expose] public section", "",
                "namespace Erdos1183", "", "section", "open Filter Asymptotics", ""]
    for pub, thm, rel, ns, doc in COMPARED:
        if ns == "Erdos1183.Upstream":
            continue
        solution.append(f"/-- Proved from `{thm}` (`{rel}`). -/\n")
        stmt = extract_stmt(read(rel), thm)
        solution.append(f"theorem {pub}{stmt} :=\n  {thm} {explicit_args(stmt)}\n".rstrip() + "\n")
    solution += ["end", "", "section", "namespace Upstream", "open Filter Asymptotics", ""]
    for pub, thm, rel, ns, doc in COMPARED:
        if ns != "Erdos1183.Upstream":
            continue
        solution.append(f"/-- Proved from `{thm}` (`{rel}`). -/\n")
        stmt = extract_stmt(read(rel), thm)
        solution.append(f"theorem {pub}{stmt} :=\n  {thm} {explicit_args(stmt)}\n".rstrip() + "\n")
    solution += ["end Upstream", "", "end", "", "end Erdos1183", ""]
    solution_text = "\n".join(solution)
    names = ["Erdos1183." + pub if ns == "Erdos1183" else "Erdos1183.Upstream." + pub
             for pub, _, _, ns, _ in COMPARED]
    return challenge_text, solution_text, names


CHALLENGE_DOC = """/-!
# Challenge: Erdős Problem #1183 — union/intersection-closed families and the complete
maximal-antichain upper bound

[Erdős Problem #1183](https://www.erdosproblems.com/1183) asks to estimate `f(n)`, the largest
`m` such that every 2-colouring of the subsets of `{1, …, n}` has a monochromatic family of at
least `m` sets closed under unions and intersections (`IsMonochromatic`, `f`, copied word for word
from the pinned upstream file `FormalConjectures/ErdosProblems/1183.lean` of
`google-deepmind/formal-conjectures`, commit `064100a8918e62900d24066f9c66a6976d8366bb`).  The
upstream problem `erdos_1183.parts.i` is **open and not claimed**, and no theorem below restates
an upstream theorem.

This file imports `Mathlib` only.  It restates, word for word, every definition that occurs in a
theorem statement: union/intersection-closed families (`UIClosed`), the complete
maximal-antichain upper bound `UB` (cube-valid weight multisets, shifted size sets `TS`, the
one-sided functional `UBdir`, the fuelled recursion `UBfuel`), the exact extremal function `H`,
the arithmetic progression `ap`, the product family `prod2` with its cell-powerset building
blocks (`cellBase`, `cells`), the size set `td3` of the `d = 3` cluster, and the colouring
dictionary (`IsMonochromatic`, `f`, `sizeSet`, `rankColoring`, `ranks`); and it states the
theorems proved in `Solution.lean` (each left as a deliberate `sorry` hole here):

* `ub_main`: for every finite size set `T` and every finite union/intersection-closed family `F`
  with all member cardinalities in `T`, `|F| ≤ UB T` (Birkhoff's representation theorem at the
  set level; no chain-block assumption).
* `H_le_ub`, `ub_eq_two_pow`, `ub_ap`, `H_ap`: `H T ≤ UB T`, and exactness `= 2 ^ tmax T` on full
  cubes and `= 2 ^ n` on arithmetic progressions.
* `H_cube4`, `cut_single_false`, `subadditive_false`, `cut_band_false`: the exact value
  `H {0,1,2,3} = 8`, the failure of the naive top-element cut lemma, and the failure of
  subadditivity and of the band cut lemma for separated bands.
* `lemma_PF`, `lemma_PF_H`: the product-layer multi-scale lower bound (Lemma PF).
* `x2_doubling`: the `×2` doubling construction `9 * 2 ^ (L - 1) ≤ H (td3 L)`.
* `f_le_H_max`, `f_le_ranks`, `rank_family_attains`: the bridge from the upstream `f` to `H`.
-/"""

SOLUTION_DOC = """/-!
# Solution: Erdős Problem #1183 — union/intersection-closed families and the complete
maximal-antichain upper bound

Proves every theorem stated in `Challenge.lean` by delegating to its `_thm` backing theorem in the
`Erdos1183` modules, over the definitions restated in `Challenge.lean`.

There is no `sorry`, `admit`, or `native_decide` in this file or in any module it imports, and
every theorem depends at most on the three standard axioms `propext`, `Classical.choice`, and
`Quot.sound`.  `Erdos1183/Upstream.lean` copies the upstream definitions `IsMonochromatic`, `f`
and `F` word for word from the pinned upstream file (a text comparison made by
`scripts/check_statements.py`, not a kernel check); no theorem restates an upstream theorem.  The
upstream problem `erdos_1183.parts.i` (estimating `f(n)`) remains open and is not claimed here.
-/"""


def main() -> int:
    challenge, solution, names = build()
    if "--check" in sys.argv:
        ok = True
        for rel, text in (("Challenge.lean", challenge), ("Solution.lean", solution)):
            if (ROOT / rel).read_text(encoding="utf-8") != text:
                print(f"STALE: {rel} differs from the generated text", file=sys.stderr)
                ok = False
        comp = json.loads((ROOT / "comparator.json").read_text(encoding="utf-8"))
        if comp["theorem_names"] != names:
            print("STALE: comparator.json theorem list differs", file=sys.stderr)
            ok = False
        print("CONTROL_OK" if ok else "VIOLATION: generated files are stale", file=sys.stderr)
        return 0 if ok else 10
    (ROOT / "Challenge.lean").write_text(challenge, encoding="utf-8")
    (ROOT / "Solution.lean").write_text(solution, encoding="utf-8")
    (ROOT / "comparator.json").write_text(json.dumps({
        "challenge_module": "Challenge",
        "solution_module": "Solution",
        "theorem_names": names,
        "permitted_axioms": ["propext", "Quot.sound", "Classical.choice"],
    }, indent=2) + "\n", encoding="utf-8")
    print(f"wrote Challenge.lean, Solution.lean, comparator.json ({len(names)} compared theorems)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
