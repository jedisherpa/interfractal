#!/bin/sh
set -eu
PROJ=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
LT="${LINKED_TOWER_ROOT:-/Users/paulcooper/Documents/Codex 2/outputs/linked-tower-lean-2026-11-13}"
LEAN_BIN="${LINKED_TOWER_LEAN_BIN:-$LT/tooling/lean-4.35.0-darwin_aarch64/bin}"
BUILD="$PROJ/.lake/build/lib/lean"
mkdir -p "$BUILD/F02NavierStokes" "$BUILD/LinkedTower" "$BUILD/reports"

export LEAN_PATH="$BUILD:$LT/.lake/packages/Cli/.lake/build/lib/lean:$LT/.lake/packages/batteries/.lake/build/lib/lean:$LT/.lake/packages/Qq/.lake/build/lib/lean:$LT/.lake/packages/aesop/.lake/build/lib/lean:$LT/.lake/packages/proofwidgets/.lake/build/lib/lean:$LT/.lake/packages/importGraph/.lake/build/lib/lean:$LT/.lake/packages/LeanSearchClient/.lake/build/lib/lean:$LT/.lake/packages/plausible/.lake/build/lib/lean:$LT/tooling/mathlib4/.lake/build/lib/lean:$LT/.lake/build/lib/lean:$LT/tooling/lean-4.35.0-darwin_aarch64/lib/lean"

for mod in "$@"; do
  rel=$(echo "$mod" | tr '.' '/')
  src="$PROJ/$rel.lean"
  out="$BUILD/$rel.olean"
  mkdir -p "$(dirname "$out")"
  echo "=== Checking $mod ==="
  "$LEAN_BIN/lean" --root="$PROJ" -DautoImplicit=false -o "$out" "$src"
done
