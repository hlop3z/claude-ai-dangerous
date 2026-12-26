#!/bin/sh
# Lint the shell scripts with ShellCheck. A missing one is reported, or fails with REQUIRE_SHELLCHECK=1.
set -eu
cd "$(dirname "$0")/.."

if ! command -v shellcheck >/dev/null 2>&1; then
  echo "unverified: shell scripts not linted, because shellcheck is not installed"
  [ -z "${REQUIRE_SHELLCHECK:-}" ] || exit 1
  exit 0
fi
shellcheck install.sh scripts/*.sh .canon/scripts/*.sh
echo "ok: shell scripts pass ShellCheck"
