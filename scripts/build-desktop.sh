#!/usr/bin/env bash
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
base=${DEX_BUILD:-"$HOME/dex-build"}/next
mkdir -p "$base/packages"
apps=(files terminal settings store calendar text screenshot archive clipboard desktop)
if (($#)); then apps=("$@"); fi
for app in "${apps[@]}"; do
    src=$repo/$app
    exe=dex-$app
    if [[ $app == desktop ]]; then src=$repo; exe=dex-monitor; fi
    b=$base/build-$app
    mkdir -p "$b"
    echo "Building dex-$app"
    trap 'tail -40 "$b/build.log" >&2' ERR
    (
        cmake -S "$src" -B "$b" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/usr
        cmake --build "$b" --parallel 3
        ctest --test-dir "$b" --output-on-failure --no-tests=error
        cd "$b"
        cpack -G DEB
        deb=dex-${app}_0.2.0_amd64.deb
        dpkg-deb -I "$deb"
        dpkg-deb -c "$deb" > contents.txt
        grep -F " ./usr/bin/$exe" contents.txt
        test "$(dpkg-deb -f "$deb" Package)" = "dex-$app"
        cp "$deb" "$base/packages/"
    ) >"$b/build.log" 2>&1
    trap - ERR
    echo "Verified dex-$app"
done
