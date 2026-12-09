#!/usr/bin/env bash
# Export the Godot project to a .pck Flutter can load on Android.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT="${GODOT_PATH:-${GODOT_EXE:-/Applications/Godot.app/Contents/MacOS/Godot}}"

if [[ -z "${GODOT}" || ! -x "${GODOT}" ]]; then
  echo "Set GODOT_PATH to the local Godot 4.7 binary." >&2
  exit 1
fi

OUT="${ROOT}/app/assets/godot"
mkdir -p "${OUT}"

"${GODOT}" --headless --path "${ROOT}/godot" --import --quit
"${GODOT}" --headless --path "${ROOT}/godot" --export-pack "pck" "${OUT}/game.pck"
test -s "${OUT}/game.pck"
echo "Wrote ${OUT}/game.pck"
