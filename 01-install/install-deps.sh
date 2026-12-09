#!/usr/bin/env bash
# Install system packages + Rust toolchain (Ubuntu/Debian or Arch).
set -euo pipefail
source "$(dirname "$0")/../common.sh"

if [ -r /etc/os-release ]; then . /etc/os-release; fi
SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"

case "${ID:-}${ID_LIKE:-}" in
  *debian*|*ubuntu*)
    $SUDO apt-get update
    $SUDO apt-get install -y --no-install-recommends \
      git curl ca-certificates build-essential pkg-config cmake clang \
      libssl-dev libfontconfig1-dev libfreetype6-dev \
      libxkbcommon-dev libxkbcommon-x11-dev libwayland-dev \
      libx11-dev libxcb1-dev libxcb-xkb-dev libx11-xcb-dev \
      libasound2-dev libvulkan1 mesa-vulkan-drivers vulkan-tools
    ;;
  *arch*)
    $SUDO pacman -Sy --needed --noconfirm \
      git curl base-devel pkgconf cmake clang openssl fontconfig freetype2 \
      libxkbcommon libxkbcommon-x11 wayland libx11 libxcb alsa-lib \
      vulkan-icd-loader vulkan-tools mesa vulkan-mesa-layers
    ;;
  *)
    echo "Unsupported distro. Install: git, clang, cmake, pkg-config, openssl, fontconfig, xkbcommon, wayland, xcb, alsa, vulkan." >&2
    exit 1
    ;;
esac

if ! command -v cargo >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
fi
rustup update stable
rustc --version
cargo --version
echo "Deps installed. Next: make build"
