#!/bin/sh
# Test install.sh against throwaway projects. The cases are independent and run in parallel.
# shellcheck disable=SC2317,SC2329 # cases and helpers are called by name
set -eu

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
# A copy of the toolkit for each case, so update tests can change theirs.
make_kit() {
  mkdir -p "$KIT"
  cp -R "$ROOT/.canon" "$ROOT/templates" "$ROOT/AGENTS.md" "$ROOT/CLAUDE.md" "$ROOT/install.sh" "$KIT/"
  mkdir -p "$KIT/.claude/commands"
  cp -R "$ROOT/.claude/commands/ai" "$KIT/.claude/commands/"
}

OPENSPEC=.canon/integrations/openspec.md
SUPERPOWERS=.canon/integrations/superpowers.md
HANDOFF=.claude/commands/ai/handoff.md
# The one definition of the address is in install.sh.
REPO_URL="$(sed -n 's/^REPO_URL="\(.*\)"$/\1/p' "$ROOT/install.sh")"

check() {
  what=$1
  shift
  if "$@"; then echo "ok: $what"; else echo "FAIL: $what"; FAILED=1; fi
}
has() { [ -f "$P/$1" ]; }
lacks() { [ ! -e "$P/$1" ]; }
contains() { grep -qF -- "$2" "$P/$1"; }
printed() { grep -qF -- "$1" "$OUT"; }
install() { (cd "$P" && sh "$KIT/install.sh" "$@") >"$OUT" 2>&1; }
refuses() { ! install "$@"; }
# commit <message> [<repository>]
commit() {
  git -C "${2:-$P}" add -A 2>/dev/null
  git -C "${2:-$P}" -c user.name=test -c user.email=test@example.invalid commit -qm "$1"
}

case_core() {
  check "core: installs" install
  check "core: has the canon" has .canon/README.md
  check "core: checks come from the template" cmp -s "$KIT/templates/checks.md" "$P/.canon/checks.md"
  check "core: has the handoff workflow" has .canon/workflows/handoff.md
  check "core: Claude Code's handoff command points to it" contains $HANDOFF "@.canon/workflows/handoff.md"
  check "core: no openspec integration" lacks $OPENSPEC
  check "core: no superpowers integration" lacks $SUPERPOWERS
  check "core: no openspec folder" lacks openspec
}

case_openspec() {
  check "openspec: installs" install --with openspec
  check "openspec: has its integration" has $OPENSPEC
  check "openspec: config comes from the template" cmp -s "$KIT/templates/openspec-config.yaml" "$P/openspec/config.yaml"
  check "openspec: has AGENTS.md" has AGENTS.md
  check "openspec: no superpowers integration" lacks $SUPERPOWERS
}

case_superpowers() {
  check "superpowers: installs" install --with superpowers
  check "superpowers: has its integration" has $SUPERPOWERS
  check "superpowers: no openspec integration" lacks $OPENSPEC
  check "superpowers: no openspec folder" lacks openspec
}

case_both() {
  check "both: installs" install --with openspec,superpowers
  check "both: has openspec" has $OPENSPEC
  check "both: has superpowers" has $SUPERPOWERS
}

case_unknown() {
  check "unknown: refused" refuses --with openspec,nope
  check "unknown: nothing written" lacks .canon
  check "unknown: no AGENTS.md" lacks AGENTS.md
  check "no name: refused" refuses --with
  check "path as a name: refused" refuses --with ../README
}

case_update() {
  install --with superpowers || true
  echo "my own check" >>"$P/.canon/checks.md"
  echo "my own instruction" >>"$P/AGENTS.md"
  echo "my own rule" >"$P/.canon/rules/99-mine.md"
  mkdir -p "$P/.claude/commands/ai"
  echo "old command" >"$P/$HANDOFF"
  echo "my own command" >"$P/.claude/commands/ai/mine.md"
  echo "old rule" >"$P/.canon/rules/11-object-registry.md"
  echo "moved rule" >"$P/.canon/rules/06-validation.md"
  echo "old reference" >"$P/.canon/guidelines.md"
  check "update: refused with uncommitted files" refuses --update
  commit "install"
  for file in .canon/README.md $OPENSPEC $SUPERPOWERS templates/checks.md; do
    echo "toolkit change" >>"$KIT/$file"
  done
  sed 's/^## How to work here/## How to work here, changed/' "$KIT/AGENTS.md" >"$OUT.agents"
  cp "$OUT.agents" "$KIT/AGENTS.md"
  check "update: runs" install --update
  check "update: refreshes the core" contains .canon/README.md "toolkit change"
  check "update: refreshes the installed integration" contains $SUPERPOWERS "toolkit change"
  check "update: adds no other integration" lacks $OPENSPEC
  check "update: refreshes the AGENTS.md block" contains AGENTS.md "here, changed"
  check "update: replaces an old handoff command" cmp -s "$KIT/$HANDOFF" "$P/$HANDOFF"
  check "update: keeps your command" contains .claude/commands/ai/mine.md "my own command"
  check "update: keeps your instructions" contains AGENTS.md "my own instruction"
  check "update: keeps your checks" contains .canon/checks.md "my own check"
  check "update: keeps your rule" contains .canon/rules/99-mine.md "my own rule"
  commit "update"
  check "update: names a retired rule" printed "retired, safe to delete if you don't use it: .canon/rules/11-object-registry.md"
  check "update: names a rule moved to AGENTS.md" printed "retired, safe to delete if you don't use it: .canon/rules/06-validation.md"
  check "update: names the retired reference" printed "retired, safe to delete if you don't use it: .canon/guidelines.md"
  check "update: keeps retired files" has .canon/rules/11-object-registry.md
  check "update: can add an integration" install --update --with openspec
  check "update: added it" has $OPENSPEC
}

case_existing() {
  mkdir "$P/openspec"
  echo "my config" >"$P/openspec/config.yaml"
  commit "existing"
  check "records without integration: runs" install --update
  check "records without integration: prints the command" printed "--with openspec"
  check "records without integration: config kept" contains openspec/config.yaml "my config"
  commit "core"
  check "existing config: integration installs" install --with openspec
  check "existing config: kept" contains openspec/config.yaml "my config"
}

# Piped from curl, the script has no folder of its own. Git is pointed at the test's toolkit, so this
# needs no network.
case_piped() {
  install || true
  echo "echo mine" >"$P/install.sh"
  commit "a project with its own install.sh"
  echo "toolkit change" >>"$KIT/.canon/README.md"
  git -C "$KIT" init -q
  commit "toolkit" "$KIT"
  url="file://$(cd "$KIT" && { pwd -W 2>/dev/null || pwd; })"
  piped() {
    (
      cd "$P"
      export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0="url.$url.insteadOf"
      export GIT_CONFIG_VALUE_0="$REPO_URL"
      sh -s -- "$@" <"$KIT/install.sh"
    ) >"$OUT" 2>&1
  }
  check "piped: updates a project with its own install.sh" piped --update
  check "piped: used the cloned toolkit" contains .canon/README.md "toolkit change"
  check "piped: keeps the project's install.sh" contains install.sh "echo mine"
}

case_version() {
  check "version: installs from a copy without git" install
  check "version: says it is unknown" contains .canon/VERSION "unknown"
  git -C "$KIT" init -q
  commit "toolkit" "$KIT"
  first="$(git -C "$KIT" rev-parse HEAD)"
  commit "installed"
  check "version: update runs" install --update
  check "version: update records the toolkit's commit" contains .canon/VERSION "$first"
  commit "updated"
  echo "toolkit change" >>"$KIT/.canon/README.md"
  commit "newer toolkit" "$KIT"
  check "version: adding an integration runs" install --with openspec
  check "version: stays, because the other files did" contains .canon/VERSION "$first"
  rm "$P/.canon/VERSION"
  check "version: older project, no update" install
  check "version: isn't guessed for older files" lacks .canon/VERSION
  echo "not committed" >>"$KIT/.canon/README.md"
  check "version: update from an edited toolkit" install --update --force
  check "version: says it was edited" contains .canon/VERSION "modified"
}

# The README can't read the address, so its copies are compared.
case_readme() {
  repo="${REPO_URL#https://github.com/}"
  grep -oE 'githubusercontent\.com/[^/]+/[^/]+/main/install\.sh|github\.com/[^/]+/[^/]+/commits' "$ROOT/README.md" >"$OUT"
  check "readme: has the install commands" printed "/install.sh"
  only_ours() { ! grep -vF "/${repo%.git}/" "$OUT"; }
  check "readme: every address matches install.sh" only_ours
}

case_prune() {
  install || true
  echo "old rule" >"$P/.canon/rules/06-validation.md"
  echo "my own rule" >"$P/.canon/rules/99-mine.md"
  echo ".canon/guidelines.md" >"$P/.gitignore"
  echo "not in git" >"$P/.canon/guidelines.md"
  echo "old rule" >"$P/.canon/rules/08-docs.md"
  commit "retired"
  check "prune: refused without update" refuses --prune
  echo "my edit" >>"$P/.canon/rules/08-docs.md"
  check "prune: runs" install --update --prune --force
  check "prune: deletes a retired rule" lacks .canon/rules/06-validation.md
  check "prune: keeps your rule" has .canon/rules/99-mine.md
  check "prune: keeps a file git doesn't have" has .canon/guidelines.md
  check "prune: keeps a file with uncommitted edits" contains .canon/rules/08-docs.md "my edit"
}

# A stand-in for npx prints the files it is given, so this needs no network.
case_format() {
  install || true
  mkdir -p "$P/bin" "$P/docs" "$P/dist"
  # shellcheck disable=SC2016 # the stand-in expands these, not this script
  printf '#!/bin/sh\nfor a in "$@"; do echo "got:$a"; done\n' >"$P/bin/npx"
  chmod +x "$P/bin/npx"
  echo "ignored.md" >"$P/.gitignore"
  echo a >"$P/same.md"
  echo a >"$P/docs/edited one.md"
  echo a >"$P/dist/built.md"
  echo a >"$TMP/format/outside.md"
  commit "files"
  echo b >>"$P/docs/edited one.md"
  echo b >"$P/new.md"
  echo b >"$P/staged.md"
  echo b >"$P/ignored.md"
  git -C "$P" add staged.md
  format() { (cd / && PATH="$P/bin:$PATH" sh "$P/.canon/scripts/format-markdown.sh" "$@") >"$OUT" 2>&1; }
  omitted() { ! printed "$1"; }
  check "format: runs" format
  check "format: takes an edited file" printed "got:docs/edited one.md"
  check "format: takes a new file" printed "got:new.md"
  check "format: takes a staged file" printed "got:staged.md"
  check "format: skips unchanged files" omitted "same.md"
  check "format: skips ignored files" omitted "ignored.md"
  check "format: checks everything" format --all --check
  check "format: skips the toolkit's files" omitted "got:.canon/README.md"
  check "format: takes your checks.md" printed "got:.canon/checks.md"
  check "format: check doesn't write" omitted "got:--write"
  check "format: all takes unchanged files" printed "got:same.md"
  check "format: all skips build output" omitted "built.md"
  check "format: never leaves the project" omitted "outside.md"
  check "format: can include the toolkit's files" format --all --canon
  check "format: included them" printed "got:.canon/README.md"
  check "format: AGENTS.md block opts out of Prettier" contains AGENTS.md "<!-- prettier-ignore-start -->"
}

CASES="format core openspec superpowers both unknown update existing piped prune version readme"

run_case() {
  FAILED=0
  P="$TMP/$1/project"
  KIT="$TMP/$1/kit"
  OUT="$TMP/$1/out"
  mkdir -p "$P"
  make_kit
  git -C "$P" init -q
  "case_$1"
  [ "$FAILED" = 0 ]
}

for name in $CASES; do
  mkdir "$TMP/$name"
  (
    status=0
    (set -e; run_case "$name") || status=$?
    echo "$status" >"$TMP/$name/status"
  ) >"$TMP/$name/log" 2>&1 &
done
wait

BAD=""
for name in $CASES; do
  cat "$TMP/$name/log"
  [ "$(cat "$TMP/$name/status")" = 0 ] || BAD="$BAD $name"
done
[ -z "$BAD" ] || { echo "FAILED cases:$BAD"; exit 1; }
echo "all installer tests passed"
