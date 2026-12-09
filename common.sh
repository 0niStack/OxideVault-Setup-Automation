#!/usr/bin/env bash
# Shared settings, sourced by every script.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
[ -f "$ROOT/.env" ] && set -a && . "$ROOT/.env" && set +a
OXIDEVAULT_REPO="${OXIDEVAULT_REPO:-https://github.com/rixrix/oxidevault.git}"
OXIDEVAULT_REF="${OXIDEVAULT_REF:-v0.2.0}"
SRC_DIR="$ROOT/src/oxidevault"
DEMO_DIR="$ROOT/.demo"
DIST_DIR="$ROOT/dist"
export PATH="$HOME/.cargo/bin:$PATH"
