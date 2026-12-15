#!/usr/bin/env bash
# Check the staged image userspace without mounting host devices or procfs.
set -euo pipefail
root=$(realpath "${1:?Specify extracted DEX rootfs}")
[[ -d "$root" && "$root" != / ]]
package=$(chroot "$root" dpkg-query -W -f='${Status}' dex-desktop)
[[ $package == 'install ok installed' ]]
grep -Fxq 'PRETTY_NAME="DEX OS Development"' "$root/usr/lib/os-release"
config=/etc/skel/.config/kdeglobals
theme=$(chroot "$root" kreadconfig6 --file "$config" --group KDE --key LookAndFeelPackage)
[[ $theme == studio.dsdex.desktop ]]
test -s "$root/usr/share/plasma/look-and-feel/$theme/contents/layouts/org.kde.plasma.desktop-layout.js"
test -s "$root/usr/share/wallpapers/DexStrata/contents/images/3840x2160.png"
test -x "$root/usr/bin/calamares"
test -s "$root/usr/share/wayland-sessions/plasma.desktop"
chroot "$root" env QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software \
    HOME=/tmp XDG_CACHE_HOME=/tmp/dex-validation-cache /usr/bin/dex-monitor --smoke-test
echo "Verified package state, theme selection, wallpaper, installer and session files, and monitor startup."
