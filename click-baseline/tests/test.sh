#!/bin/bash
# Verifier (shared mode): runs inside the agent's container.
# Reward 1 only if the repo is pristine, pinned, and the suite matches the baseline.

REPO=/app/click
PIN=fd183b2ced1cb5857784fe7fb22f4982f671f098
EXPECT="739 passed, 21 skipped, 1 xfailed"
mkdir -p /logs/verifier

fail() { echo "FAIL: $1"; echo 0 > /logs/verifier/reward.txt; exit 0; }

cd "$REPO" || fail "missing $REPO"

[ "$(git rev-parse HEAD)" = "$PIN" ] || fail "checked-out commit changed"
git diff --quiet HEAD || fail "tracked files were modified"
[ -z "$(git ls-files --others --exclude-standard -- src tests)" ] || fail "untracked files in src/ or tests/"

if [ -x /app/venv/bin/python ]; then PY=/app/venv/bin/python; else PY=python3; fi

OUT=$("$PY" -m pytest -q -p no:cacheprovider 2>&1)
echo "$OUT" | tail -15

SUMMARY=$(echo "$OUT" | tail -1)
case "$SUMMARY" in
  "$EXPECT"*) echo "PASS: $SUMMARY"; echo 1 > /logs/verifier/reward.txt ;;
  *) fail "unexpected result: $SUMMARY (wanted: $EXPECT)" ;;
esac
