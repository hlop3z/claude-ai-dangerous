#!/bin/sh
# Run every check at the same time. Fail if any of them fails.
set -eu
cd "$(dirname "$0")"

LOGS="$(mktemp -d)"
trap 'rm -rf "$LOGS"' EXIT

CHECKS="check-core test-core test-install check-shell check-markdown"
for name in $CHECKS; do
  (
    status=0
    sh "./$name.sh" >"$LOGS/$name" 2>&1 || status=$?
    echo "$status" >"$LOGS/$name.status"
  ) &
done
wait

FAILED=""
for name in $CHECKS; do
  echo "== $name"
  cat "$LOGS/$name"
  [ "$(cat "$LOGS/$name.status")" = 0 ] || FAILED="$FAILED $name"
done
[ -z "$FAILED" ] || { echo "FAILED:$FAILED"; exit 1; }
if grep -qh '^unverified:' "$LOGS"/*; then
  echo "checks passed, except those marked unverified above"
else
  echo "all checks passed"
fi
