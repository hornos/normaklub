#!/usr/bin/env bash
# Rebuild the self-contained HTML output (build/index.html).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

make html

printf '\nHTML ready: %s\n' "$ROOT/build/index.html"
