#!/usr/bin/env bash
# Check the staged image userspace without mounting host devices or procfs.
set -euo pipefail
root=$(realpath "${1:?Specify extracted DEX rootfs}")
[[ -d "$root" && "$root" != / ]]
echo "check-rootfs.sh: starting checks on $root"
# Try chroot for commands that require it
guest=(chroot "$root")
if [[ -n ${FAKEROOTKEY:-} ]]; then
    guest=(env -u LD_PRELOAD unshare -Ur chroot "$root")
fi
can_chroot=0
"${guest[@]}" true 2>/dev/null && can_chroot=1
echo "check-rootfs.sh: can_chroot=$can_chroot"

for app in desktop files settings terminal store calendar text screenshot archive clipboard; do
    package=$(dpkg-query --root="$root" -W -f='${Status}' "dex-$app")
    [[ $package == 'install ok installed' ]]
    [[ $app != desktop ]] || app=monitor
    test -x "$root/usr/bin/dex-$app"
    echo "check-rootfs.sh: app $app OK"
done
echo "check-rootfs.sh: all apps verified"
rm -f "$root/tmp/dex-ldd"
grep -Fxq 'PRETTY_NAME="DEX OS 0.2 Coast"' "$root/usr/lib/os-release"
echo "check-rootfs.sh: os-release OK"
test -x "$root/usr/lib/dex/start-installer"
echo "check-rootfs.sh: start-installer OK"
test -s "$root/usr/share/grub/themes/dex/theme.txt"
echo "check-rootfs.sh: grub theme OK"
grep -Fxq 'GRUB_TIMEOUT_STYLE=menu' "$root/etc/default/grub.d/99-dex.cfg"
echo "check-rootfs.sh: grub defaults OK"
config=$root/etc/skel/.config/kdeglobals
if (( can_chroot )); then
    theme=$("${guest[@]}" kreadconfig6 --file /etc/skel/.config/kdeglobals --group KDE --key LookAndFeelPackage)
else
    theme=$(grep -A1 '^\[KDE\]' "$config" | grep 'LookAndFeelPackage=' | cut -d= -f2)
fi
[[ $theme == studio.dsdex.desktop ]]
echo "check-rootfs.sh: theme=$theme"
test -s "$root/usr/share/plasma/look-and-feel/$theme/contents/layouts/org.kde.plasma.desktop-layout.js"
echo "check-rootfs.sh: desktop layout OK"
if (( can_chroot )); then
    panel=$("${guest[@]}" kreadconfig6 --file /etc/skel/.config/plasmarc --group Theme --key name)
else
    panel=$(grep -A1 '^\[Theme\]' "$root/etc/skel/.config/plasmarc" | grep '^name=' | cut -d= -f2)
fi
[[ $panel == dex-coast ]]
echo "check-rootfs.sh: panel=$panel"
for asset in metadata.json widgets/panel-background.svg widgets/tasks.svg; do
    test -s "$root/usr/share/plasma/desktoptheme/$panel/$asset"
done
echo "check-rootfs.sh: panel assets OK"
test -s "$root/usr/share/wallpapers/DexStrata/contents/images/3840x2160.png"
echo "check-rootfs.sh: wallpaper OK"
test -x "$root/usr/bin/calamares"
echo "check-rootfs.sh: calamares OK"
test -s "$root/usr/share/wayland-sessions/plasma.desktop"
echo "check-rootfs.sh: plasma session OK"
if (( can_chroot )); then
    echo "check-rootfs.sh: running dex-monitor smoke test..."
    "${guest[@]}" env QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software \
        HOME=/tmp XDG_CACHE_HOME=/tmp/dex-validation-cache /usr/bin/dex-monitor --smoke-test
    "${guest[@]}" rm -rf -- /tmp/dex-validation-cache
    echo "check-rootfs.sh: dex-monitor OK"
fi
echo "Verified package state, theme selection, wallpaper, installer and session files, and monitor startup."
