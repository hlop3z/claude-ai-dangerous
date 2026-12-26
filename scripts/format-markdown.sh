#!/usr/bin/env sh

set -eu

# scripts/sh/ -> scripts/ -> repo root. Two levels, not one: with a single '..'
# this formatted only scripts/ and silently skipped every doc in the repo.
REPO_ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)

cd "$REPO_ROOT"

# Two prune classes:
#   build/tooling output — never ours,
#   originals preserved verbatim. Formatting them is churn we'd re-litigate.
#
# -name rather than -path: these occur at any depth (scripts/py/.venv, a nested
# node_modules), and -path only ever matched them at the top level.
find . \
  \( -name node_modules \
     -o -name .git \
     -o -name .venv \
     -o -name dist \
     -o -name .docusaurus \
     -o -name .original-drafts \) -prune \
  -o \( -name '*.md' -o -name '*.mdx' \) -exec \
    npx --yes prettier --write --prose-wrap preserve {} +
