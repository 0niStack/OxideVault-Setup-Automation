#!/usr/bin/env bash
# Clone (or update) OxideVault at the pinned ref and build a release binary.
set -euo pipefail
source "$(dirname "$0")/../common.sh"

mkdir -p "$(dirname "$SRC_DIR")" "$DIST_DIR"
if [ ! -d "$SRC_DIR/.git" ]; then
  git clone "$OXIDEVAULT_REPO" "$SRC_DIR"
fi
git -C "$SRC_DIR" fetch --tags --force
git -C "$SRC_DIR" checkout "$OXIDEVAULT_REF"

cd "$SRC_DIR"
cargo build --release --locked -p oxidevault-app
BIN="$(find target/release -maxdepth 1 -type f -perm -u+x -name 'oxidevault*' ! -name '*.d' | head -n1)"
[ -n "$BIN" ] || { echo "binary not found" >&2; exit 1; }
cp "$BIN" "$DIST_DIR/oxidevault"
echo "Built: $DIST_DIR/oxidevault"
