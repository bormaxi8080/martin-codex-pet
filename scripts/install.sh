#!/usr/bin/env sh
set -eu

PROJECT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CODEX_ROOT=${CODEX_HOME:-"$HOME/.codex"}
TARGET_DIR="$CODEX_ROOT/pets/martin"

mkdir -p "$TARGET_DIR"
cp "$PROJECT_DIR/pet/pet.json" "$TARGET_DIR/pet.json"
cp "$PROJECT_DIR/pet/spritesheet.webp" "$TARGET_DIR/spritesheet.webp"

printf 'Martin installed to %s\n' "$TARGET_DIR"
printf 'Restart Codex Desktop if the pet does not appear immediately.\n'

