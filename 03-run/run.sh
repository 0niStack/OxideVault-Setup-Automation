#!/usr/bin/env bash
# Start at the unlock screen, or pass a .kdbx path (use a COPY while testing).
set -euo pipefail
source "$(dirname "$0")/../common.sh"
[ -x "$DIST_DIR/oxidevault" ] || { echo "Run 'make build' first." >&2; exit 1; }
exec "$DIST_DIR/oxidevault" "$@"
