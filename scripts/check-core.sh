#!/bin/sh
# Fail if the core names an optional tool, or one integration names another.
set -eu
cd "$(dirname "$0")/.."

FAILED=0

# The words that name a tool: its integration's file name, and any commands or skills listed here.
words_of() {
  case "$1" in
    openspec) echo 'openspec|opsx' ;;
    superpowers) echo 'superpowers|brainstorming|writing-plans' ;;
    *) echo "$1" ;;
  esac
}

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

TOOLS="$(for file in .canon/integrations/*.md; do basename "$file" .md; done)"
core="$(find .canon -type f ! -path '.canon/integrations/*')"

for tool in $TOOLS; do
  # shellcheck disable=SC2086 # core paths have no spaces
  reject "the core names an optional tool: $tool" "$(words_of "$tool")" $core AGENTS.md templates/checks.md
  for other in $TOOLS; do
    [ "$other" != "$tool" ] || continue
    set -- ".canon/integrations/$other.md"
    [ ! -f "templates/$other-config.yaml" ] || set -- "$@" "templates/$other-config.yaml"
    reject "the $other integration names another tool: $tool" "$(words_of "$tool")" "$@"
  done
done

[ "$FAILED" = 0 ] || exit 1
echo "ok: core and integrations are separate"
