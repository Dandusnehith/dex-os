#!/usr/bin/env bash
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
build=${DEX_BUILD:-"$HOME/dex-build"}/desktop
cmake -S "$repo" -B "$build" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/usr
cmake --build "$build" --parallel 4
ctest --test-dir "$build" --output-on-failure
(cd "$build" && cpack -G DEB)
