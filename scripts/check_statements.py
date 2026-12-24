#!/usr/bin/env python3
"""Verify statement and definition identity across the pinned upstream file, Challenge.lean,
Solution.lean, the Erdos1183 proof modules, comparator.json and UPSTREAM_COMMIT.txt.

Word-for-word (whitespace-normalized) checks:

  1. the vendored upstream file has the pinned SHA-256 and byte length;
  2. the upstream definitions `IsMonochromatic`, `f`, `F` are copied word for word into
     `Erdos1183/Upstream.lean` (a text comparison, not a kernel check), and the two that occur in
     the compared statements also into `Challenge.lean`; no theorem of the project restates an
     upstream theorem;
  3. every compared theorem has one identical statement in `Challenge.lean`, in `Solution.lean`
     and in the `_thm` backing theorem of its proof module;
  4. every definition restated in `Challenge.lean` is word for word the definition of its
     proof module;
  5. `comparator.json` lists exactly the compared theorems and the three standard axioms.

`--self-test` plants five faults through the real entry path and requires each to be reported
(exit 10 and a `VIOLATION:` line), then runs the positive control (exit 0, `CONTROL_OK`).
"""
from __future__ import annotations

import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
UPSTREAM_PATH = ROOT / "upstream/UPSTREAM_1183.lean"
UPSTREAM_SHA256 = "db6b4d8a05a16c9bced8ff28646386f5801c07d543445059c2b050fef991f89e"
UPSTREAM_BYTES = 8086
UPSTREAM_COMMIT = "064100a8918e62900d24066f9c66a6976d8366bb"

UPSTREAM_DEFS = [  # (name, module file, Challenge namespace)
    ("IsMonochromatic", "Erdos1183/Upstream.lean"),
    ("f", "Erdos1183/Upstream.lean"),
    ("F", "Erdos1183/Upstream.lean"),
]

# (public name, backing `*_thm` name, module file)
COMPARED = [
    ("ub_main", "ub_main_thm", "Erdos1183/Main.lean"),
    ("H_le_ub", "H_le_ub_thm", "Erdos1183/Extremal.lean"),
    ("ub_eq_two_pow", "ub_eq_two_pow_thm", "Erdos1183/Extremal.lean"),
    ("ub_ap", "ub_ap_thm", "Erdos1183/Extremal.lean"),
    ("H_ap", "H_ap_thm", "Erdos1183/Extremal.lean"),
    ("H_cube4", "H_cube4_thm", "Erdos1183/Cut.lean"),
    ("cut_single_false", "cut_single_false_thm", "Erdos1183/Cut.lean"),
    ("subadditive_false", "subadditive_false_thm", "Erdos1183/Cut.lean"),
    ("cut_band_false", "cut_band_false_thm", "Erdos1183/Cut.lean"),
    ("lemma_PF", "lemma_PF_thm", "Erdos1183/Product.lean"),
    ("lemma_PF_H", "lemma_PF_H_thm", "Erdos1183/Product.lean"),
    ("x2_doubling", "x2_doubling_thm", "Erdos1183/Doubling.lean"),
    ("f_le_H_max", "f_le_H_max_thm", "Erdos1183/Upstream.lean"),
    ("f_le_ranks", "f_le_ranks_thm", "Erdos1183/Upstream.lean"),
    ("rank_family_attains", "rank_family_attains_thm", "Erdos1183/Upstream.lean"),
]

# upstream definitions restated in Challenge.lean (the union-only function `F` is not)
UPSTREAM_IN_CHALLENGE = {"IsMonochromatic", "f"}

# definitions restated in Challenge.lean: (name, module file)
CHALLENGE_DEFS = [
    ("UIClosed", "Erdos1183/Basic.lean"),
    ("cands", "Erdos1183/UB.lean"),
    ("tmax", "Erdos1183/UB.lean"),
    ("reflect", "Erdos1183/UB.lean"),
    ("TS", "Erdos1183/UB.lean"),
    ("CubeValid", "Erdos1183/UB.lean"),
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

AXIOMS = ["propext", "Quot.sound", "Classical.choice"]


def norm_ws(s: str) -> str:
    return " ".join(s.split())


def extract_def(text: str, name: str) -> str:
    pat = re.compile(
        r"(?ms)^(?:open scoped Classical in\n)?(?:noncomputable )?def " + re.escape(name) +
        r"(?:\.\{[^}]*\})?\b.*?(?=^\S|\Z)")
    m = pat.search(text)
    if not m:
        raise ValueError(f"definition {name!r} not found")
    body = m.group(0)
    if body.startswith("open scoped Classical in\n"):
        body = body[len("open scoped Classical in\n"):]
    return norm_ws(body)


def extract_stmt(text: str, name: str) -> str:
    pat = re.compile(r"(?ms)^(?:theorem )" + re.escape(name) + r"(?:\.\{[^}]*\})?\b(.*?):=")
    m = pat.search(text)
    if not m:
        raise ValueError(f"theorem {name!r} not found")
    return norm_ws(m.group(1))


def check_all(ov: dict[str, str] | None = None) -> list[str]:
    """Run every identity check on the files (or on overrides). Returns the list of problems."""
    o = ov or {}

    def read(rel: str) -> str:
        return o[rel] if rel in o else (ROOT / rel).read_text(encoding="utf-8")

    errors: list[str] = []

    up_bytes = o["upstream_bytes"].encode("utf-8") if "upstream_bytes" in o else UPSTREAM_PATH.read_bytes()
    sha = hashlib.sha256(up_bytes).hexdigest()
    if sha != UPSTREAM_SHA256 or len(up_bytes) != UPSTREAM_BYTES:
        errors.append(f"upstream digest/size mismatch: sha={sha} len={len(up_bytes)}")
    commit = norm_ws(o["commit"]) if "commit" in o else norm_ws((ROOT / "upstream/UPSTREAM_COMMIT.txt").read_text())
    if commit != UPSTREAM_COMMIT:
        errors.append(f"upstream commit mismatch: {commit!r}")

    up_text = read("upstream/UPSTREAM_1183.lean")
    ups_lean = read("Erdos1183/Upstream.lean")
    chal = read("Challenge.lean")
    sol = read("Solution.lean")
    comp = json.loads(read("comparator.json"))

    # 2. upstream definitions copied word for word (text comparison); no upstream theorem restated
    for dname, _ in UPSTREAM_DEFS:
        try:
            d_up = extract_def(up_text, dname)
            d_ours = extract_def(ups_lean, dname)
            if d_up != d_ours:
                errors.append(f"upstream definition {dname} differs between upstream and Upstream.lean")
            if dname in UPSTREAM_IN_CHALLENGE:
                if extract_def(chal, dname) != d_up:
                    errors.append(f"upstream definition {dname} differs between upstream and Challenge.lean")
            elif re.search(r"(?m)^(?:noncomputable )?def " + re.escape(dname) + r"\b", chal):
                errors.append(f"{dname} is restated in Challenge.lean although no compared statement uses it")
        except ValueError as exc:
            errors.append(str(exc))
    for pub, thm, rel in COMPARED:
        if re.search(r"(?m)^theorem erdos_", read(rel)):
            errors.append(f"{rel} restates an upstream theorem")
    # every definition of Challenge.lean is used by a compared statement or by one that is
    for dname, rel in CHALLENGE_DEFS:
        used = any(re.search(r"(?<![A-Za-z0-9_'])" + re.escape(dname) + r"(?![A-Za-z0-9_'])", extract_stmt(chal, pub))
                   for pub, _, _ in COMPARED) or any(
            re.search(r"(?<![A-Za-z0-9_'])" + re.escape(dname) + r"(?![A-Za-z0-9_'])", extract_def(chal, other))
            for other, _ in CHALLENGE_DEFS if other != dname)
        if not used:
            errors.append(f"definition {dname} is restated in Challenge.lean but used by no statement or definition there")

    # 3. compared theorems: one statement in Challenge, Solution and the backing theorem
    for pub, thm, rel in COMPARED:
        try:
            s_mod = extract_stmt(read(rel), thm)
            s_ch = extract_stmt(chal, pub)
            s_sol = extract_stmt(sol, pub)
            if not (s_mod == s_ch == s_sol):
                errors.append(f"statement mismatch for compared theorem {pub}")
            if thm not in sol:
                errors.append(f"Solution.lean does not cite the backing theorem {thm}")
        except ValueError as exc:
            errors.append(str(exc))

    # 4. restated definitions identical to the proof modules
    for dname, rel in CHALLENGE_DEFS:
        try:
            if extract_def(read(rel), dname) != extract_def(chal, dname):
                errors.append(f"restated definition {dname} differs from {rel}")
        except ValueError as exc:
            errors.append(str(exc))

    # 5. comparator.json
    expected_names = [
        "Erdos1183.Upstream." + pub if rel == "Erdos1183/Upstream.lean" else "Erdos1183." + pub
        for pub, _, rel in COMPARED]
    if comp.get("theorem_names") != expected_names:
        errors.append("comparator.json theorem_names is not the compared theorem list")
    if sorted(comp.get("permitted_axioms", [])) != sorted(AXIOMS):
        errors.append("comparator.json permitted_axioms is not the three standard axioms")
    if comp.get("challenge_module") != "Challenge" or comp.get("solution_module") != "Solution":
        errors.append("comparator.json module names are wrong")

    # 6. the public names are not declared in the proof modules (they live in Solution.lean only)
    for pub, _, rel in COMPARED:
        if re.search(r"(?m)^theorem " + re.escape(pub) + r"(?:\.\{[^}]*\})?\b", read(rel)):
            errors.append(f"public name {pub} is already declared in {rel}")
    return errors


def main() -> int:
    if "--self-test" in sys.argv:
        violations = 0
        chal = (ROOT / "Challenge.lean").read_text(encoding="utf-8")
        sol = (ROOT / "Solution.lean").read_text(encoding="utf-8")
        ups = (ROOT / "Erdos1183/Upstream.lean").read_text(encoding="utf-8")
        comp = (ROOT / "comparator.json").read_text(encoding="utf-8")
        plants = [
            ("upstream definition altered in Upstream.lean",
             {"Erdos1183/Upstream.lean": ups.replace("∃ b : Bool, ∀ A ∈ ℱ, c A = b", "∃ b : Bool, ∀ A ∈ ℱ, c A = !b", 1)}),
            ("compared statement weakened in Solution.lean",
             {"Solution.lean": sol.replace("9 * 2 ^ (L - 1) ≤ H (td3 L)", "9 * 2 ^ (L - 1) + 1 ≤ H (td3 L)", 1)}),
            ("Challenge statement altered",
             {"Challenge.lean": chal.replace(": UB (ap a d n) = 2 ^ n := by",
                                             ": UB (ap a d n) = 2 ^ (n + 1) := by", 1)}),
            ("comparator theorem dropped",
             {"comparator.json": comp.replace('"Erdos1183.cut_band_false",', "", 1)}),
            ("upstream file byte flipped",
             {"upstream_bytes": (ROOT / "upstream/UPSTREAM_1183.lean").read_text(encoding="utf-8").replace("sSup {m : ℕ |", "sSup {m : ℕ | ", 1)}),
        ]
        for label, ov in plants:
            rc, lines = report(ov)
            first = next((l for l in lines if l.startswith("VIOLATION:")), "")
            if rc == 10 and first:
                violations += 1
                print(f"VIOLATION: {label}: {len(lines)} problem(s) reported: {first}")
            else:
                print(f"VIOLATION: PLANT MISSED: {label} (exit {rc})")
                return 10
        rc, lines = report()
        if rc != 0:
            print("\n".join(lines))
            return 10
        if violations != len(plants):
            print(f"VIOLATION: {violations}/{len(plants)} plants reported")
            return 10
        print("CONTROL_OK")
        return 0
    rc, lines = report()
    print("\n".join(lines))
    return rc


def report(ov: dict[str, str] | None = None) -> tuple[int, list[str]]:
    """The normal entry path: every check, turned into (exit code, output lines)."""
    errors = check_all(ov)
    if errors:
        return 10, [f"VIOLATION: {e}" for e in errors]
    return 0, [f"PASS: {len(COMPARED)} compared statements identical in Challenge, Solution and modules; "
               f"{len(UPSTREAM_DEFS)} upstream definitions word for word "
               f"({len(UPSTREAM_IN_CHALLENGE)} of them also in Challenge.lean); no upstream theorem restated; "
               f"{len(CHALLENGE_DEFS)} restated definitions identical; comparator.json consistent"]


if __name__ == "__main__":
    raise SystemExit(main())
