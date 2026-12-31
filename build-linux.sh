#!/usr/bin/env bash
set -euo pipefail
src="$(mktemp -d)"
git clone --branch v0.13.0 --depth 1 https://github.com/neovim/neovim.git "$src/neovim"
cd "$src/neovim"
test "$(git rev-parse HEAD)" = 16d7f0183c8213197910de9c444f7e918d30cf30
make CMAKE_BUILD_TYPE=Release CMAKE_INSTALL_PREFIX="$HOME/.local"
make install CMAKE_BUILD_TYPE=Release CMAKE_INSTALL_PREFIX="$HOME/.local"
"$HOME/.local/bin/nvim" --version
echo "Build directory: $src"
