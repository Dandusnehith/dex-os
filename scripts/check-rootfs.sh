#!/usr/bin/env bash
# Check the staged image userspace without mounting host devices or procfs.
set -euo pipefail
root=$(realpath "${1:?Specify extracted DEX rootfs}")
[[ -d "$root" && "$root" != / ]]
guest=(chroot "$root")
if [[ -n ${FAKEROOTKEY:-} ]]; then
    guest=(env -u LD_PRELOAD unshare -Ur chroot "$root")
fi
for app in desktop files settings terminal store calendar text screenshot archive clipboard; do
    package=$(dpkg-query --root="$root" -W -f='${Status}' "dex-$app")
    [[ $package == 'install ok installed' ]]
    [[ $app != desktop ]] || app=monitor
    test -x "$root/usr/bin/dex-$app"
    "${guest[@]}" ldd "/usr/bin/dex-$app" > "$root/tmp/dex-ldd"
    if grep 'not found' "$root/tmp/dex-ldd"; then exit 1; fi
done
rm "$root/tmp/dex-ldd"
grep -Fxq 'PRETTY_NAME="DEX OS 0.2 Coast"' "$root/usr/lib/os-release"
test -x "$root/usr/lib/dex/start-installer"
test -s "$root/usr/share/grub/themes/dex/theme.txt"
grep -Fxq 'GRUB_TIMEOUT_STYLE=menu' "$root/etc/default/grub.d/99-dex.cfg"
config=/etc/skel/.config/kdeglobals
theme=$("${guest[@]}" kreadconfig6 --file "$config" --group KDE --key LookAndFeelPackage)
[[ $theme == studio.dsdex.desktop ]]
test -s "$root/usr/share/plasma/look-and-feel/$theme/contents/layouts/org.kde.plasma.desktop-layout.js"
panel=$("${guest[@]}" kreadconfig6 --file /etc/skel/.config/plasmarc --group Theme --key name)
[[ $panel == dex-coast ]]
for asset in metadata.json widgets/panel-background.svg widgets/tasks.svg; do
    test -s "$root/usr/share/plasma/desktoptheme/$panel/$asset"
done
test -s "$root/usr/share/wallpapers/DexStrata/contents/images/3840x2160.png"
test -x "$root/usr/bin/calamares"
test -s "$root/usr/share/wayland-sessions/plasma.desktop"
"${guest[@]}" env QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software \
    HOME=/tmp XDG_CACHE_HOME=/tmp/dex-validation-cache /usr/bin/dex-monitor --smoke-test
"${guest[@]}" rm -rf -- /tmp/dex-validation-cache
echo "Verified package state, theme selection, wallpaper, installer and session files, and monitor startup."
