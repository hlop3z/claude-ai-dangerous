#!/bin/sh
# Format this project's Markdown with Prettier. By default, only files changed since the last commit.
#
#   --all    every Markdown file git doesn't ignore
#   --canon  include the toolkit's own files in .canon/, which an update would restore
#   --check  report unformatted files and fail, without changing them
set -eu

PRETTIER="prettier@3.10.3"

# .canon/scripts/ -> .canon/ -> project root. Never look above it.
cd "$(dirname "$0")/../.."

ALL=0
CANON=0
MODE=--write
for arg in "$@"; do
  case "$arg" in
    --all) ALL=1 ;;
    --canon) CANON=1 ;;
    --check) MODE=--check ;;
    *) echo "usage: format-markdown.sh [--all] [--canon] [--check]" >&2; exit 2 ;;
  esac
done

git rev-parse --git-dir >/dev/null 2>&1 || { echo "Markdown not formatted: not a git repository" >&2; exit 1; }
command -v npx >/dev/null 2>&1 || { echo "Markdown not formatted: needs Node.js (npx)" >&2; exit 1; }

LIST="$(mktemp)"
trap 'rm -f "$LIST"' EXIT

list() {
  if [ "$ALL" = 1 ]; then
    git -c core.quotepath=off ls-files --cached --others --exclude-standard
  else
    git -c core.quotepath=off ls-files --modified --others --exclude-standard
    git -c core.quotepath=off diff --cached --name-only --relative --diff-filter=d
  fi
}

# Skip build output, originals kept verbatim, deleted files, and links (Prettier rejects them).
list | sort -u | while IFS= read -r file; do
  case "/$file" in
    */node_modules/* | */.venv/* | */dist/* | */.docusaurus/* | */.original-drafts/*) continue ;;
    *.md | *.mdx) ;;
    *) continue ;;
  esac
  case "$file" in
    .canon/checks.md) ;;
    .canon/*) [ "$CANON" = 1 ] || continue ;;
  esac
  [ ! -f "$file" ] || [ -L "$file" ] || printf '%s\n' "$file"
done >"$LIST"

[ -s "$LIST" ] || { echo "no Markdown to format"; exit 0; }

# The project's own Prettier config wins over these options.
tr '\n' '\0' <"$LIST" | xargs -0 -n 100 npx --yes "$PRETTIER" "$MODE" \
  --config-precedence prefer-file --prose-wrap preserve --end-of-line auto
