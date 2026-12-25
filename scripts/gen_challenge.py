#!/usr/bin/env python3
"""Generate Challenge.lean and Solution.lean from the proof modules.

Every compared definition is copied word for word from the module that declares it, with the
docstring that precedes it there (`CHALLENGE_DOCS` gives the Challenge its own docstring where the
module has only a title or none), and every compared theorem statement is copied word for word from
its `*_thm` backing theorem, so the Challenge statement and the Solution statement are identical by
construction.  Run from the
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
    ("Recipe", "Erdos1183/CertCore.lean"),
    ("lowMask", "Erdos1183/CertCore.lean"),
    ("bitOf", "Erdos1183/CertCore.lean"),
    ("popc", "Erdos1183/CertCore.lean"),
    ("sizeN", "Erdos1183/CertCore.lean"),
    ("Cert", "Erdos1183/CertCore.lean"),
    ("depth", "Erdos1183/CertCore.lean"),
    ("mirror", "Erdos1183/CertCore.lean"),
    ("ok", "Erdos1183/CertCore.lean"),
    ("poolF", "Erdos1183/Ramsey.lean"),
    ("ramseyN", "Erdos1183/Ramsey.lean"),
    ("need", "Erdos1183/Ramsey.lean"),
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
    ("cert_exists", "cert_exists_thm", "Erdos1183/Certificate.lean", "Erdos1183",
      "a passing prefix-tree certificate of depth at most 62 at the paired ratio 611 / 500 "
      "(its chunks are checked by the kernel)"),
    ("f_le_H_max", "f_le_H_max_thm", "Erdos1183/Upstream.lean", "Erdos1183.Upstream",
     "bridge to the upstream `f`: `f n ≤ max (H (sizeSet c false)) (H (sizeSet c true))`"),
    ("f_le_ranks", "f_le_ranks_thm", "Erdos1183/Upstream.lean", "Erdos1183.Upstream",
     "the rank-colouring reduction `f n ≤ max (H (ranks w false)) (H (ranks w true))`"),
    ("rank_family_attains", "rank_family_attains_thm", "Erdos1183/Upstream.lean",
     "Erdos1183.Upstream",
     "for a rank colouring the maximal monochromatic closed family of colour `b` has "
     "`H (ranks w b)` members"),
    ("f_lower_bound", "f_lower_bound_thm", "Erdos1183/LowerBoundCert.lean", "Erdos1183.Upstream",
      "the uniform lower bound `611 * n ≤ 1000 * f n + 611 * need 62 62`, i.e. "
      "`f n ≥ 611n/1000 - 611 * need 62 62 / 1000`"),
    ("f_lower_bound_real", "f_lower_bound_real_thm", "Erdos1183/LowerBoundCert.lean",
      "Erdos1183.Upstream", "the uniform lower bound over the reals"),
    ("f_lower_bound_beats_53_88", "f_lower_bound_beats_53_88_thm", "Erdos1183/LowerBoundCert.lean",
      "Erdos1183.Upstream",
      "the bound in the form `53n/88 - O(1)`: the coefficient 53/88 of the published bound is "
      "smaller than 611/1000"),
]


def read(rel: str) -> str:
    return (ROOT / rel).read_text(encoding="utf-8")


# The docstring of a restated definition: copied word for word from its module like the definition,
# except where CHALLENGE_DOCS gives the Challenge its own (a module docstring that is only a title,
# or no docstring at all).
DOC = re.compile(r"/--.*?-/ *\n(?:open scoped Classical in\n)?", re.S)


def preceding_doc(before: str) -> str:
    """The doc comment that immediately precedes a definition, or an empty string."""
    i = before.rfind("/--")
    if i < 0:
        return ""
    m = DOC.fullmatch(before[i:])
    return m.group(0) if m else ""

CHALLENGE_DOCS = {
    "UBdir": "/-- The one-sided bound functional: over all cube-valid weight multisets `W` of `T`, the maximum "
             "of `1` plus the sum of `ub (TS T W S)` over the proper sub-multisets `S` of `W`. -/\n",
    "UBfuel": "/-- `UB` with fuel `n`: `T.card` once the fuel is gone or `T` has at most one element, otherwise "
              "the minimum of the one-sided functional at `T` and at the reflection of `T`, both taken over the "
              "bound with fuel `n`. -/\n",
    "UB": "/-- The complete maximal-antichain upper bound `UB T = UBfuel (|T| + 1) T`: `ub_main` proves `|F| ≤ UB T` "
          "for every union/intersection-closed family `F` whose member sizes all lie in `T`. -/\n",
    "cellBase": "/-- The base set of the cell-powerset family: the first `a` points of `Fin a ⊕ (Fin n × Fin d)`. -/\n",
    "cells": "/-- The cells above the rows `S`: the points of `Fin n × Fin d` whose row lies in `S`; with `cellBase` "
             "they form the cell-powerset family, a base set of size `a` together with any set of at most `n` "
             "cells of size `d`. -/\n",
    "td3": "/-- The size set of the `d = 3` cluster of length `L`: the multiples `11 j` for `j < L + 3`, together "
           "with `off + 11 j` for `j < L` and `off` one of `18`, `20`, `21`, `26`. -/\n",
    "Recipe": "/-- The three constructions of a single-colour family from a rank mask: `chain` (the chain of the "
              "ranks of the mask), `join j left right` (the family of `left` on the ranks below `j + 1`, with the "
              "family of `right` on the ranks from `j` upwards glued on top of it) and `double d base` (the family "
              "of `base` on the ranks `t` for which `t + d` is a rank as well). -/\n",
    "lowMask": "/-- The lower `j + 1` bits, that is `2 ^ (j + 1) - 1` (written with `Nat.pow`; see the end of the "
               "module documentation). -/\n",
    "sizeN": "/-- The Nat-valued shadow of the size of a recipe on a rank mask, used by the kernel-checked "
             "certificate test: `popc z` for `chain`; for `join j l r` the size of `l` on the ranks below `j + 1` "
             "plus the size of `r` on the ranks from `j` upwards, minus their one common member; for `double d b` "
             "twice the size of `b` on the ranks `t` with `t + d` also a rank (once, if `d = 0`). -/\n",
    "ok": "/-- The kernel-checked test of a certificate tree at a node of word length `n` with the rank masks `z0`, "
          "`z1` of the prefix reached: a leaf carrying the recipes `r0`, `r1` passes when `n` is at least `2` and "
          "`500 * (sizeN r0 z0 + sizeN r1 z1) ≥ 611 * n`, the certified paired size of the two colour classes is "
          "at least `611 / 500` per letter; a node passes when both of its children pass.  Bit `i` of a mask is set "
          "iff rank `i` has the letter's colour, and the new rank `n` is recorded by adding `2 ^ n` (written "
          "`Nat.pow 2 n`; see the end of the module documentation). -/\n",
}


def extract_def(text: str, name: str) -> str:
    if name == "__instance_cubeValid":
        pat = re.compile(r"(?ms)^instance \(T : Finset ℕ\) : DecidablePred \(CubeValid T\) :=.*?(?=^\S|\Z)")
        m = pat.search(text)
        if not m:
            raise ValueError("CubeValid decidability instance not found")
        start = m.start()
        key = "__instance_cubeValid"
    else:
        pat = re.compile(
            r"(?ms)^(?:open scoped Classical in\n)?(?:(?:noncomputable |public |protected )*def |inductive )" + re.escape(name) +
            r"\b.*?(?=^\S|\Z)")
        m = pat.search(text)
        if not m:
            raise ValueError(f"definition {name!r} not found")
        start = m.start()
        key = name
    body = text[start:m.end()].rstrip() + "\n"
    doc = CHALLENGE_DOCS.get(key) or preceding_doc(text[:start])
    if name == "H" and not body.startswith("open scoped Classical in"):
        # `open ... in` must precede the doc comment, and `H` needs the classical scope here
        return "open scoped Classical in\n" + doc + body
    return doc + body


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


# The `open` context of each module holding a backing theorem: every compared theorem is stated in
# Challenge.lean and in Solution.lean under exactly the context of its backing theorem, so that the
# registry's static preflight finds the three contexts identical.
CONTEXT = {
    "Erdos1183/Main.lean": ["open scoped Classical"],
    "Erdos1183/Extremal.lean": ["open scoped Classical"],
    "Erdos1183/Cut.lean": ["open scoped Classical"],
    "Erdos1183/Product.lean": ["open scoped Classical"],
    "Erdos1183/Doubling.lean": ["open scoped Classical"],
    "Erdos1183/Certificate.lean": ["open Recipe Cert"],
    "Erdos1183/Upstream.lean": ["open Filter Asymptotics", "open scoped Classical"],
    "Erdos1183/LowerBoundCert.lean": ["open scoped Classical"],
}


def emit_theorems(entries, challenge: bool) -> list[str]:
    """The theorems of `entries`, grouped into sections by the context of their backing theorem."""
    out, cur = [], None
    for pub, thm, rel, ns, doc in entries:
        ctx = CONTEXT[rel]
        if ctx != cur:
            if cur is not None:
                out += ["end", ""]
            out += ["section"] + ctx + [""]
            cur = ctx
        stmt = extract_stmt(read(rel), thm)
        if challenge:
            out.append(f"/-- {doc} (proved in `Solution.lean` from `{thm}`). -/\n")
            out.append(f"theorem {pub}{stmt} := by\n  sorry\n")
        else:
            out.append(f"/-- Proved from `{thm}` (`{rel}`). -/\n")
            out.append(f"theorem {pub}{stmt} :=\n  {thm} {explicit_args(stmt)}\n".rstrip() + "\n")
    if cur is not None:
        out += ["end", ""]
    return out


def build() -> tuple[str, str, list[str]]:
    core = [d for d in DEFS if d[0] not in ("IsMonochromatic", "f", "sizeSet", "rankColoring", "ranks")]
    ups = [d for d in DEFS if d not in core]
    # the type variables are in scope for the restated definitions only, so that every compared
    # theorem is stated in the same (empty) variable context as in Solution.lean and as its
    # backing theorem
    challenge = ["module", "", "public import Mathlib", "", CHALLENGE_DOC, "@[expose] public section",
                 "", "namespace Erdos1183", "", "section",
                 "variable {α : Type*} [DecidableEq α]", ""]
    for name, rel in core:
        challenge.append(extract_def(read(rel), name))
    challenge += ["end", "", "namespace Upstream", ""]
    for name, rel in ups:
        challenge.append(extract_def(read(rel), name))
    challenge += ["end Upstream", ""]
    challenge += emit_theorems([e for e in COMPARED if e[3] == "Erdos1183"], True)
    challenge += ["namespace Upstream", ""]
    challenge += emit_theorems([e for e in COMPARED if e[3] != "Erdos1183"], True)
    challenge += ["end Upstream", "", "end Erdos1183", ""]
    challenge_text = "\n".join(challenge)

    solution = ["module", "", "public import Erdos1183", "", SOLUTION_DOC, "@[expose] public section", "",
                "namespace Erdos1183", ""]
    solution += emit_theorems([e for e in COMPARED if e[3] == "Erdos1183"], False)
    solution += ["namespace Upstream", ""]
    solution += emit_theorems([e for e in COMPARED if e[3] != "Erdos1183"], False)
    solution += ["end Upstream", "", "end Erdos1183", ""]
    solution_text = "\n".join(solution)
    names = ["Erdos1183." + pub if ns == "Erdos1183" else "Erdos1183.Upstream." + pub
             for pub, _, _, ns, _ in COMPARED]
    return challenge_text, solution_text, names


CHALLENGE_DOC = """/-!
# Challenge: Erdős Problem #1183 — union/intersection-closed families: the upper bounds for `H` and the
uniform lower bound for `f`

[Erdős Problem #1183](https://www.erdosproblems.com/1183) asks to estimate `f(n)`, the largest
`m` such that every 2-colouring of the subsets of `{1, …, n}` has a monochromatic family of at
least `m` sets closed under unions and intersections (`IsMonochromatic`, `f`, copied word for word
from the pinned upstream file `FormalConjectures/ErdosProblems/1183.lean` of
`google-deepmind/formal-conjectures`, commit `064100a8918e62900d24066f9c66a6976d8366bb`).  The
upstream problem `erdos_1183.parts.i` is **open and not claimed**, and no theorem below restates
an upstream theorem.

This file imports `Mathlib` only.  It restates, word for word, every definition that occurs in a
theorem statement, and it states the theorems proved in `Solution.lean` (each left as a
deliberate `sorry` hole here).  The restated definitions are:

* union/intersection-closed families (`UIClosed`);
* the complete maximal-antichain upper bound `UB` (cube-valid weight multisets `cands`,
  `CubeValid`, `cubeValid`, shifted size sets `TS`, the one-sided functional `UBdir`, the fuelled
  recursion `UBfuel`);
* the exact extremal function `H`, the arithmetic progression `ap`, the product family `prod2`
  with its cell-powerset building blocks (`cellBase`, `cells`), and the size set `td3` of the
  `d = 3` cluster;
* the prefix-tree certificate: the three recipes (`Recipe`), the size shadow (`lowMask`, `bitOf`,
  `popc`, `sizeN`), the tree `Cert` with its `depth`, the colour exchange `mirror` and the
  kernel-checked test `ok`;
* the pool bounds of the finite Ramsey argument (`poolF`, `ramseyN`, `need`);
* the colouring dictionary (`IsMonochromatic`, `f`, `sizeSet`, `rankColoring`, `ranks`).

The theorems:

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
* `cert_exists`: a passing prefix-tree certificate of depth at most 62 at the paired ratio
  `611 / 500`; every binary rank word has a prefix whose two colour classes carry explicit closed
  families with a certified paired size of at least `611 / 500` per letter.
* `f_le_H_max`, `f_le_ranks`, `rank_family_attains`: the bridge from the upstream `f` to `H`.
* `f_lower_bound`, `f_lower_bound_real`, `f_lower_bound_beats_53_88`: the uniform lower bound
  `611 * n ≤ 1000 * f n + 611 * need 62 62` for every `n`, i.e.
  `f(n) ≥ 611n/1000 − 611 * need 62 62 / 1000`, over the naturals and over the reals, and in
  the form `53n/88 − O(1)` of the published bound.

`lowMask` and `ok` write the power of two as `Nat.pow 2 …` rather than with the `^` notation:
this file has `Mathlib` imported and the module that declares them imports `Std` only, and the
two environments resolve `^` on `Nat` to different (equivalent) instances; `lake comparator`
requires every restated definition to be the same term on both sides.
-/"""

SOLUTION_DOC = """/-!
# Solution: Erdős Problem #1183 — union/intersection-closed families: the upper bounds for `H` and the
uniform lower bound for `f`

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
