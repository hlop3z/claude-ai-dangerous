#!/bin/sh
# Install or update the canon, and any integrations asked for, in the current directory.
set -eu

REPO_URL="https://github.com/hlop3z/claude-ai-dangerous.git"

# Owned by the toolkit: refreshed by --update.
MANAGED=".canon/README.md .canon/rules .canon/workflows .canon/scripts
.claude/commands/ai/handoff.md"
# Owned by the project once created: never overwritten.
SEEDED="CLAUDE.md .canon/checks.md"

# Dropped by the toolkit. Deleted only with --prune, because a project may still use them.
RETIRED=".canon/guidelines.md .canon/rules/01-diagrams.md .canon/rules/04-merges.md
.canon/rules/05-cleanup.md .canon/rules/06-validation.md .canon/rules/07-coherence.md
.canon/rules/08-docs.md .canon/rules/09-standards.md .canon/rules/10-system-shape.md
.canon/rules/11-object-registry.md"

START="<!-- canon:start"
END="<!-- canon:end -->"

UPDATE=0
PRUNE=0
FORCE=0
WITH=""
DEST="$PWD"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

log() { echo "[canon] $1"; }
die() { echo "[canon] ERROR: $1" >&2; exit 1; }

usage() {
  cat <<EOF
Usage: sh install.sh [--with <names>] [--update [--prune]] [--force]

Installs the canon into the current directory. Existing files are kept.

  --with <names>  Also add integrations, separated by commas: openspec,superpowers
  --update        Refresh the toolkit's own files, the integrations you have, and its
                  block in AGENTS.md. Your other files are kept.
  --prune         With --update, also delete files the toolkit has retired, if git can
                  restore them.
  --force         Let --update run without a clean git tree.
  -h              Show this help.
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --with)
      if [ $# -lt 2 ] || [ -z "$2" ]; then die "--with needs a name, such as --with openspec"; fi
      WITH="$WITH $(echo "$2" | tr ',' ' ')"
      shift
      ;;
    --update) UPDATE=1 ;;
    --prune) PRUNE=1 ;;
    --force) FORCE=1 ;;
    -h | --help) usage; exit 0 ;;
    *) usage >&2; die "unknown option: $1" ;;
  esac
  shift
done

[ "$PRUNE" = 0 ] || [ "$UPDATE" = 1 ] || die "--prune only works with --update."

# Git is the review and the undo for an update.
if [ "$UPDATE" = 1 ] && [ "$FORCE" = 0 ]; then
  git -C "$DEST" rev-parse --git-dir >/dev/null 2>&1 ||
    die "not a git repository, so an update could not be undone. Use --force to continue."
  [ -z "$(git -C "$DEST" status --porcelain)" ] ||
    die "uncommitted changes. Commit or stash them first, or use --force."
fi

# Use the checkout this script sits in, or clone one when piped from curl. Then $0 is the shell, and
# this is the project's folder, so look for a file that only the toolkit has.
SRC="$(cd "$(dirname "$0")" && pwd)"
if [ ! -f "$SRC/templates/checks.md" ] || [ ! -f "$SRC/.canon/README.md" ]; then
  SRC="$WORK/src"
  git clone --quiet --depth 1 "$REPO_URL" "$SRC"
fi
[ "$SRC" != "$DEST" ] || die "run this from the project you want to install into."

# Check the integration names before writing anything.
for name in $WITH; do
  case "$name" in
    *[!a-z0-9-]*) die "not an integration name: $name" ;;
  esac
  [ -f "$SRC/.canon/integrations/$name.md" ] || die "unknown integration: $name"
done

# An update also refreshes the integrations the project already has.
SELECTED="$WITH"
for file in "$SRC"/.canon/integrations/*.md; do
  name="$(basename "$file" .md)"
  [ ! -f "$DEST/.canon/integrations/$name.md" ] || SELECTED="$SELECTED $name"
done
for name in $SELECTED; do
  MANAGED="$MANAGED .canon/integrations/$name.md"
  [ "$name" != openspec ] || SEEDED="$SEEDED openspec/config.yaml"
done

# Check AGENTS.md before writing anything.
AGENTS="$DEST/AGENTS.md"
HAS_BLOCK=0
if [ -f "$AGENTS" ]; then
  starts="$(grep -cF "$START" "$AGENTS" || true)"
  ends="$(grep -cF "$END" "$AGENTS" || true)"
  case "$starts,$ends" in
    0,0) ;;
    1,1) HAS_BLOCK=1 ;;
    *) die "AGENTS.md has a damaged canon block. Fix its canon:start and canon:end lines first." ;;
  esac
fi

# Record the version only when every toolkit file is about to match it.
RECORD=$UPDATE
[ -e "$DEST/.canon/README.md" ] || RECORD=1

# The toolkit's commit and its date.
version() {
  if [ ! -e "$SRC/.git" ]; then echo "unknown"; return; fi
  edited=""
  [ -z "$(git -C "$SRC" status --porcelain)" ] || edited=" modified"
  echo "$(git -C "$SRC" log -1 --format='%H %cs')$edited"
}

copy() {
  mkdir -p "$(dirname "$DEST/$1")"
  cp "$(source_of "$1")" "$DEST/$1"
}

# These start from a template, because the toolkit's own copy differs or doesn't exist.
source_of() {
  case "$1" in
    .canon/checks.md) echo "$SRC/templates/checks.md" ;;
    openspec/config.yaml) echo "$SRC/templates/openspec-config.yaml" ;;
    *) echo "$SRC/$1" ;;
  esac
}

is_retired() {
  for retired in $RETIRED; do
    [ "$1" != "$retired" ] || return 0
  done
  return 1
}

# True when git has this exact content, so deleting the file can be undone.
in_git() {
  git -C "$DEST" ls-files --error-unmatch -- "$1" >/dev/null 2>&1 &&
    git -C "$DEST" diff --quiet HEAD -- "$1" 2>/dev/null
}

for path in $MANAGED; do
  (cd "$SRC" && find "$path" -type f) >"$WORK/files"
  while IFS= read -r file; do
    if [ ! -e "$DEST/$file" ]; then
      copy "$file"
      log "added $file"
    elif [ "$UPDATE" = 1 ] && ! cmp -s "$SRC/$file" "$DEST/$file"; then
      copy "$file"
      log "updated $file"
    fi
  done <"$WORK/files"
  # Probably the project's own, so only report it.
  (cd "$DEST" && find "$path" -type f) | while IFS= read -r file; do
    [ -e "$SRC/$file" ] || is_retired "$file" || log "not from the toolkit, kept: $file"
  done
done

if [ "$RECORD" = 1 ]; then
  version >"$WORK/version"
  if ! cmp -s "$WORK/version" "$DEST/.canon/VERSION"; then
    cp "$WORK/version" "$DEST/.canon/VERSION"
    log "recorded version $(cat "$WORK/version")"
  fi
fi

RETIRED_LEFT=0
for file in $RETIRED; do
  [ -e "$DEST/$file" ] || continue
  if [ "$PRUNE" = 0 ]; then
    log "retired, safe to delete if you don't use it: $file"
    RETIRED_LEFT=1
  elif in_git "$file"; then
    rm "$DEST/$file"
    log "deleted retired $file"
  else
    log "retired, but kept because git can't restore it: $file"
  fi
done

[ "$RETIRED_LEFT" = 0 ] ||
  log "ACTION: agents still follow retired rules. Delete them, or run --update --prune."

for file in $SEEDED; do
  if [ ! -e "$DEST/$file" ]; then
    copy "$file"
    log "added $file"
  elif ! cmp -s "$(source_of "$file")" "$DEST/$file"; then
    log "kept your $file (differs from the toolkit's)"
  fi
done

if [ ! -f "$AGENTS" ]; then
  copy AGENTS.md
  log "added AGENTS.md"
elif [ "$HAS_BLOCK" = 0 ]; then
  { echo; cat "$SRC/AGENTS.md"; } >>"$AGENTS"
  log "added the canon block to your AGENTS.md"
elif [ "$UPDATE" = 1 ]; then
  awk -v start="$START" -v end="$END" -v block="$SRC/AGENTS.md" '
    index($0, start) { while ((getline line < block) > 0) print line; skip = 1 }
    !skip { print }
    index($0, end) { skip = 0 }
  ' "$AGENTS" >"$WORK/agents"
  if ! cmp -s "$WORK/agents" "$AGENTS"; then
    cp "$WORK/agents" "$AGENTS"
    log "updated the canon block in AGENTS.md"
  fi
fi

grep -qF "@AGENTS.md" "$DEST/CLAUDE.md" ||
  log "ACTION: add the line @AGENTS.md to your CLAUDE.md so Claude Code reads the canon."

if [ -d "$DEST/openspec" ] && [ ! -f "$DEST/.canon/integrations/openspec.md" ]; then
  log "ACTION: this project has an openspec folder. Run install.sh again with --with openspec."
fi

log "done. Next: fill in .canon/checks.md"
