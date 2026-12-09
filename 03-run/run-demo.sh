#!/usr/bin/env bash
# Open a disposable copy of the Studio demo vault (password: @dminpw).
set -euo pipefail
source "$(dirname "$0")/../common.sh"

[ -x "$DIST_DIR/oxidevault" ] || { echo "Run 'make build' first." >&2; exit 1; }
mkdir -p "$DEMO_DIR"
cp "$SRC_DIR/fixtures/kdbx/studio.kdbx" "$DEMO_DIR/studio.kdbx"
echo "Demo vault: $DEMO_DIR/studio.kdbx  (password: @dminpw)"
exec "$DIST_DIR/oxidevault" "$DEMO_DIR/studio.kdbx"
