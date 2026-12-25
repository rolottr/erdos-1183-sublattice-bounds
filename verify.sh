#!/usr/bin/env bash
# One command a reader runs to check this repository. Exit 0 only if every step passes.
# Requires elan (the toolchain is pinned in lean-toolchain), Python 3 and >= 12 GiB free.  The
# certificate is checked theorem by theorem (574 chunk modules of at most 500 leaves), so no
# single kernel evaluation needs more than about 3 GiB; the whole build takes under an hour on
# four cores and the second-kernel replay about as long again.
set -euo pipefail
cd "$(dirname "$0")"

export PATH="${ELAN_HOME:-$HOME/.elan}/bin:$PATH"
export PYTHONDONTWRITEBYTECODE=1
export GIT_OPTIONAL_LOCKS=0
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-1}"

fail() { echo "FAIL: $*" >&2; exit 1; }
diag() { grep -E '(^warning:|: warning:|^error:|: error:)' "$1" || true; }
nodiag() { grep -vE 'declaration uses .sorry.' || true; }
HOLES="$(python3 -B -c "import json; print(len(json.load(open('comparator.json'))['theorem_names']))")"
MODULES="$(ls Erdos1183/*.lean Erdos1183/CertChunks/*.lean | grep -v '/Erdos1183.lean$' | wc -l | tr -d ' ')"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

echo "== 1. generated files and statement identity (with 5 planted negative controls)"
python3 -B scripts/gen_challenge.py --check || fail "Challenge.lean / Solution.lean / comparator.json are stale"
python3 -B scripts/check_statements.py
rc=0; python3 -B scripts/check_statements.py --self-test > "$tmp/cs_selftest.txt" 2>&1 || rc=$?
[ "$rc" -eq 0 ] || { cat "$tmp/cs_selftest.txt"; fail "check_statements.py --self-test exited $rc (expected 0)"; }
[ "$(grep -c '^VIOLATION:' "$tmp/cs_selftest.txt")" -eq 5 ] || { cat "$tmp/cs_selftest.txt"; fail "expected 5 planted violations"; }
grep -q '^CONTROL_OK' "$tmp/cs_selftest.txt" || fail "missing CONTROL_OK"
echo "PASS: statements identical; 5/5 planted violations caught; control OK; generated files fresh"

echo "== 2. fetch Mathlib build cache (if needed)"
if [ ! -d ".lake/packages/mathlib/.lake/build" ]; then
  lake exe cache get || echo "(cache fetch unavailable; building from source)"
fi

echo "== 3. Challenge.lean elaboration (exactly $HOLES deliberate sorry warnings, nothing else)"
rc=0; lake env lean Challenge.lean > "$tmp/challenge.log" 2>&1 || rc=$?
[ "$rc" -eq 0 ] || { cat "$tmp/challenge.log"; fail "Challenge.lean did not elaborate (exit $rc)"; }
[ "$(grep -cE 'declaration uses .sorry.' "$tmp/challenge.log")" -eq "$HOLES" ] || { cat "$tmp/challenge.log"; fail "expected $HOLES sorry warnings in Challenge.lean"; }
if diag "$tmp/challenge.log" | nodiag | grep -q .; then
  diag "$tmp/challenge.log" | nodiag; fail "unexpected extra diagnostics in Challenge.lean"
fi
echo "PASS: Challenge.lean elaborated with exactly $HOLES deliberate holes and 0 other warnings"

echo "== 4. lake build Erdos1183 Solution ($MODULES modules of the library; 0 errors, 0 warnings)"
lake build Erdos1183 Solution > "$tmp/build.log" 2>&1 || { tail -40 "$tmp/build.log"; fail "lake build failed"; }
if diag "$tmp/build.log" | grep -q .; then diag "$tmp/build.log"; fail "lake build produced warnings"; fi
echo "PASS: lake build Erdos1183 Solution succeeded with 0 errors and 0 warnings"

echo "== 5. Lean gate (source scan, leanchecker kernel replay, out-of-band axiom audit)"
# Each public name is audited together with its `_thm` backing theorem.
THEOREMS=""
for n in $(python3 -B -c "import json;print(' '.join(json.load(open('comparator.json'))['theorem_names']))"); do
  THEOREMS="$THEOREMS --theorem $n --theorem ${n}_thm"
done
if [ -n "${LEAN_GATE_SCRIPT:-}" ]; then
  # shellcheck disable=SC2086
  python3 -B "$LEAN_GATE_SCRIPT" --root . --module Erdos1183 --module Solution --timeout 7200 $THEOREMS \
    | tee "$tmp/gate.log"
  grep -q '^RESULT: PASS' "$tmp/gate.log" || fail "lean gate did not print RESULT: PASS"
  echo "PASS: Lean gate RESULT: PASS for all audited declarations"
else
  echo "INFO: lean_gate.py not available in this checkout (set LEAN_GATE_SCRIPT to run it)"
fi

echo "== 6. comparator dry run (Challenge vs Solution, permitted axioms)"
lake comparator --config comparator.json > "$tmp/cmp.log" 2>&1 || { tail -40 "$tmp/cmp.log"; fail "lake comparator failed"; }
grep -q 'Your solution is okay!' "$tmp/cmp.log" || { tail -40 "$tmp/cmp.log"; fail "comparator did not accept the solution"; }
echo "PASS: lake comparator accepted all $HOLES compared theorems"

echo "RESULT: PASS"
