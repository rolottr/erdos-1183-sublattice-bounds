#!/usr/bin/env bash
# End-to-end verification script for Erdős Problem #1183 (Lean 4 / Mathlib v4.37.0).
# Requires elan (toolchain pinned in lean-toolchain) and >= 12 GiB free RAM.
set -euo pipefail
cd "$(dirname "$0")"

export PATH="${ELAN_HOME:-$HOME/.elan}/bin:$PATH"
export PYTHONDONTWRITEBYTECODE=1
export GIT_OPTIONAL_LOCKS=0
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-1}"

fail() { echo "FAIL: $*" >&2; exit 1; }
diag() { grep -E '(^warning:|: warning:|^error:|: error:)' "$1" || true; }
nodiag() { grep -vE 'declaration uses .sorry.' || true; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

echo "== 1. statement and definition identity (with 5 planted negative controls)"
python3 -B scripts/check_statements.py
rc=0; python3 -B scripts/check_statements.py --self-test > "$tmp/cs_selftest.txt" 2>&1 || rc=$?
[ "$rc" -eq 0 ] || { cat "$tmp/cs_selftest.txt"; fail "check_statements.py --self-test exited $rc (expected 0)"; }
[ "$(grep -c '^VIOLATION:' "$tmp/cs_selftest.txt")" -eq 5 ] || { cat "$tmp/cs_selftest.txt"; fail "expected 5 planted violations"; }
grep -q '^CONTROL_OK' "$tmp/cs_selftest.txt" || fail "missing CONTROL_OK"
python3 -B scripts/gen_challenge.py --check || fail "Challenge.lean / Solution.lean / comparator.json are stale"
echo "PASS: statements identical; 5/5 planted violations caught; control OK; generated files fresh"

echo "== 2. fetch Mathlib build cache (if needed)"
if [ ! -d ".lake/packages/mathlib/.lake/build" ]; then
  lake exe cache get || echo "(cache fetch unavailable; building from source)"
fi

echo "== 3. Challenge.lean elaboration (exactly 15 deliberate sorry warnings, nothing else)"
rc=0; lake env lean Challenge.lean > "$tmp/challenge.log" 2>&1 || rc=$?
[ "$rc" -eq 0 ] || { cat "$tmp/challenge.log"; fail "Challenge.lean did not elaborate (exit $rc)"; }
[ "$(grep -cE 'declaration uses .sorry.' "$tmp/challenge.log")" -eq 15 ] || { cat "$tmp/challenge.log"; fail "expected 15 sorry warnings in Challenge.lean"; }
if diag "$tmp/challenge.log" | nodiag | grep -q .; then
  diag "$tmp/challenge.log" | nodiag; fail "unexpected extra diagnostics in Challenge.lean"
fi
echo "PASS: Challenge.lean elaborated with exactly 15 deliberate holes and 0 other warnings"

echo "== 4. lake build Erdos1183 Solution (0 errors, 0 warnings)"
lake build Erdos1183 Solution > "$tmp/build.log" 2>&1 || { cat "$tmp/build.log"; fail "lake build failed"; }
if diag "$tmp/build.log" | grep -q .; then diag "$tmp/build.log"; fail "lake build produced warnings"; fi
echo "PASS: lake build Erdos1183 Solution succeeded with 0 errors and 0 warnings"

echo "== 5. Lean gate (source scan, leanchecker kernel replay, out-of-band axiom audit)"
THEOREMS=""
for n in $(python3 -B -c "import json;print(' '.join(json.load(open('comparator.json'))['theorem_names']))"); do
  THEOREMS="$THEOREMS --theorem $n --theorem ${n}_thm"
done
LEAN_GATE="${LEAN_GATE_SCRIPT:-scripts/lean_gate.py}"
# shellcheck disable=SC2086
python3 -B "$LEAN_GATE" --root . --module Erdos1183 --module Solution $THEOREMS \
  | tee "$tmp/gate.log"
grep -q '^RESULT: PASS' "$tmp/gate.log" || fail "lean gate did not print RESULT: PASS"
echo "PASS: Lean gate RESULT: PASS for all 30 audited declarations"

echo "== 6. comparator check (when lake comparator is available in the environment)"
if lake comparator --help >/dev/null 2>&1; then
  lake comparator --config comparator.json > "$tmp/cmp.log" 2>&1 || { tail -40 "$tmp/cmp.log"; fail "lake comparator failed"; }
  grep -q 'Your solution is okay!' "$tmp/cmp.log" || { tail -40 "$tmp/cmp.log"; fail "comparator did not accept the solution"; }
  echo "PASS: lake comparator accepted all 15 compared theorems"
else
  echo "INFO: lake comparator not installed in this environment (verified in .github/workflows/palomar-preflight.yml)"
fi

echo "RESULT: PASS"
