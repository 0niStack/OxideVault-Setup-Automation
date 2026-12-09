#!/usr/bin/env bash
# Format, lint and test (upstream scripts/check.sh). Add INTEROP=1 for the KeePassXC round trip.
set -euo pipefail
source "$(dirname "$0")/../common.sh"
cd "$SRC_DIR"
if [ "${INTEROP:-0}" = "1" ]; then
  command -v keepassxc-cli >/dev/null || { echo "keepassxc-cli required for INTEROP=1" >&2; exit 1; }
  scripts/check.sh --interop
else
  scripts/check.sh
fi
