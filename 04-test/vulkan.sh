#!/usr/bin/env bash
# GPUI on Linux needs Vulkan. Confirm a device is visible (important on WSL2).
set -euo pipefail
command -v vulkaninfo >/dev/null || { echo "vulkan-tools missing; run make deps" >&2; exit 1; }
vulkaninfo --summary
echo "DISPLAY=${DISPLAY:-} WAYLAND_DISPLAY=${WAYLAND_DISPLAY:-}"
