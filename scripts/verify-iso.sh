#!/usr/bin/env bash
# Verify the actual ISO, independently of its original staging directory.
set -euo pipefail
iso=$(realpath "${1:?Specify a DEX ISO}")
work=$(mktemp -d)
trap 'chmod -R u+w "$work"; rm -rf -- "$work"' EXIT
cd "$(dirname "$iso")"
sha256sum -c "$iso.sha256"
xorriso -indev "$iso" -report_el_torito plain > "$work/boot.txt"
grep 'El Torito boot img.*UEFI  *y' "$work/boot.txt"
grep 'El Torito boot img.*BIOS  *y' "$work/boot.txt"
xorriso -osirrox on -indev "$iso" -extract / "$work/tree"
cd "$work/tree"
md5sum --quiet -c md5sum.txt
grep -F 'Try or Install DEX OS' boot/grub/grub.cfg
grep -F 'dex-brand.cpio' boot/grub/loopback.cfg
cpio -it < casper/dex-brand.cpio > "$work/initrd.txt"
grep -F 'themes/dex/watermark.png' "$work/initrd.txt"
fs=casper/filesystem.squashfs
unsquashfs -cat "$fs" usr/lib/os-release | grep '^ID=dexos$'
unsquashfs -cat "$fs" etc/calamares/settings.conf | grep '^branding: dex$'
unsquashfs -cat "$fs" etc/skel/.config/kdeglobals | grep '^ColorScheme=DexGraphite$'
unsquashfs -cat "$fs" etc/xdg/kicker-extra-favoritesrc | grep dex-files
unsquashfs -cat "$fs" var/lib/dpkg/status > "$work/status"
unsquashfs -lln "$fs" > "$work/files"
for app in desktop files settings terminal store calendar text screenshot archive clipboard; do
    grep -FxA1 "Package: dex-$app" "$work/status" | grep -Fx 'Status: install ok installed'
    [[ $app != desktop ]] || app=monitor
    grep -E "^-rwxr-xr-x +0/0 +.* squashfs-root/usr/bin/dex-$app$" "$work/files"
done
echo "Verified ISO contents, boot catalog, branding and application packages."
