#!/usr/bin/env bash
set -euo pipefail

target_bin=${TARGET_BIN_DIR:-$HOME/.local/bin}
mkdir -p "$target_bin"
export PATH="$target_bin:$PATH"

if ! command -v uv >/dev/null 2>&1; then
    curl -fsSL https://astral.sh/uv/install.sh |
        UV_INSTALL_DIR="$target_bin" UV_NO_MODIFY_PATH=1 sh
fi

UV_TOOL_BIN_DIR="$target_bin" uv tool install ty@latest
"$target_bin/ty" --version
