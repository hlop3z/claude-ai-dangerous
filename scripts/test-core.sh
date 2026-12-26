#!/bin/sh
# Test check-core.sh against throwaway copies of the toolkit.
set -eu

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
FAILED=0

# expect <pass|fail> <what> <file> <line to add>
expect() {
  rm -rf "$TMP/kit"
  mkdir "$TMP/kit"
  cp -R "$ROOT/.canon" "$ROOT/templates" "$ROOT/scripts" "$ROOT/AGENTS.md" "$TMP/kit/"
  echo "Role: methods" >"$TMP/kit/.canon/integrations/newtool.md"
  echo "$4" >>"$TMP/kit/$3"
  result=pass
  sh "$TMP/kit/scripts/check-core.sh" >/dev/null 2>&1 || result=fail
  if [ "$result" = "$1" ]; then echo "ok: $2"; else echo "FAIL: $2"; FAILED=1; fi
}

expect pass "a new integration may name itself" .canon/integrations/newtool.md "Use newtool"
expect fail "a new integration can't name another" .canon/integrations/newtool.md "Use openspec"
expect fail "a new integration can't name another's skill" .canon/integrations/newtool.md "Use brainstorming"
expect fail "an integration can't name a new one" .canon/integrations/openspec.md "Use newtool"
expect fail "a config template can't name another" templates/openspec-config.yaml "# Use newtool"
expect fail "the core can't name a new integration" .canon/README.md "Use newtool"
expect fail "AGENTS.md can't name an integration" AGENTS.md "Use openspec"

[ "$FAILED" = 0 ] || exit 1
echo "all core check tests passed"
