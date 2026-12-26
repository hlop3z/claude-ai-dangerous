#!/bin/sh
# Fail if the core names an optional tool, or one integration names another.
set -eu
cd "$(dirname "$0")/.."

OPENSPEC='openspec|opsx'
SUPERPOWERS='superpowers|brainstorming|writing-plans'
FAILED=0

# reject <why> <pattern> <file>...
reject() {
  why=$1
  pattern=$2
  shift 2
  status=0
  found="$(grep -HniE "$pattern" "$@")" || status=$?
  case $status in
    0) echo "FAIL: $why"; echo "$found"; FAILED=1 ;;
    1) ;;
    *) echo "FAIL: could not search for: $why"; FAILED=1 ;;
  esac
}

core="$(find .canon -type f ! -path '.canon/integrations/*')"
# shellcheck disable=SC2086 # core paths have no spaces
reject "the core names an optional tool" "$OPENSPEC|$SUPERPOWERS" $core AGENTS.md templates/checks.md
reject "the openspec integration names another tool" "$SUPERPOWERS" \
  .canon/integrations/openspec.md templates/openspec-config.yaml
reject "the superpowers integration names another tool" "$OPENSPEC" \
  .canon/integrations/superpowers.md

[ "$FAILED" = 0 ] || exit 1
echo "ok: core and integrations are separate"
