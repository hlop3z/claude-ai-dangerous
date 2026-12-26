#!/bin/sh
# Fail if any Markdown in this repository is unformatted.
set -eu
cd "$(dirname "$0")/.."
sh .canon/scripts/format-markdown.sh --all --canon --check
