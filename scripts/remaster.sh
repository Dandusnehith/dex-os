#!/usr/bin/env bash
# Run inside the Linux builder. All writes are to new regular files/directories.
set -euo pipefail
[[ $EUID == 0 ]] || { echo "Root needed to preserve live filesystem ownership." >&2; exit 1; }
build=${1:?Expected absolute Linux build directory}
[[ $build == /* && -d $build/desktop && -d $build/media ]]
image=kubuntu-26.04.1-desktop-amd64.iso
base=$build/media/$image
out=$build/dex-os-development-amd64.iso
[[ ! -e $out ]]
cd "$build/media"
gpgv --keyring /usr/share/keyrings/ubuntu-archive-keyring.gpg SHA256SUMS.gpg SHA256SUMS
grep -F " *$image" SHA256SUMS | sha256sum -c -
work=$(mktemp -d "$build/remaster.XXXXXXXX")
echo "Image staging directory: $work"
cd "$work"
xorriso -osirrox on -indev "$base" -extract /casper/filesystem.squashfs base.squashfs \
    -extract /boot/grub/grub.cfg grub.cfg -extract /boot/grub/loopback.cfg loopback.cfg \
    -extract /md5sum.txt md5sum.txt
unsquashfs -no-progress -d rootfs base.squashfs
root=rootfs
dpkg --root="$work/$root" --no-triggers -i "$build/desktop/dex-desktop_0.1.0_amd64.deb"
# Keep the upstream codename and package origins for package/driver selection.
sed -i -E 's/^PRETTY_NAME=.*/PRETTY_NAME="DEX OS Development"/;s/^NAME=.*/NAME="DEX OS"/;s/^LOGO=.*/LOGO=studio.dsdex.Monitor/' "$root/usr/lib/os-release"
install -d "$root/etc/skel/.config"
kwrite="$root/usr/bin/kwriteconfig6"
[[ -x $kwrite ]]
chroot "$root" /usr/bin/kwriteconfig6 --file /etc/skel/.config/kdeglobals \
    --group KDE --key LookAndFeelPackage studio.dsdex.desktop
chroot "$root" /usr/bin/kwriteconfig6 --file /etc/skel/.config/kdeglobals \
    --group General --key ColorScheme DexGraphite
sed -i 's/Kubuntu/DEX OS/g' grub.cfg loopback.cfg
mksquashfs "$root" filesystem.squashfs -noappend -comp zstd -processors 4 -no-progress
python3 - <<'PY'
from pathlib import Path
import hashlib
paths = {"casper/filesystem.squashfs":"filesystem.squashfs", "boot/grub/grub.cfg":"grub.cfg",
         "boot/grub/loopback.cfg":"loopback.cfg"}
lines = []
for line in Path("md5sum.txt").read_text().splitlines():
    digest, path = line.split(maxsplit=1)
    key = path.lstrip("*").removeprefix("./")
    if key in paths:
        with open(paths[key], "rb") as f:
            digest = hashlib.file_digest(f, "md5").hexdigest()
    lines.append(f"{digest}  {path}")
Path("md5sum.txt").write_text("\n".join(lines) + "\n")
PY
xorriso -indev "$base" -outdev "$work/output.iso" \
    -map filesystem.squashfs /casper/filesystem.squashfs \
    -map grub.cfg /boot/grub/grub.cfg -map loopback.cfg /boot/grub/loopback.cfg \
    -map md5sum.txt /md5sum.txt -boot_image any replay -commit
mv -n "$work/output.iso" "$out"
sha256sum "$out" > "$out.sha256"
chroot "$root" dpkg-query -W -f='${db:Status-Status}\t${binary:Package}\t${Version}\t${Architecture}\n' |
    awk -F '\t' '$1 == "installed" {print $2 "\t" $3 "\t" $4}' |
    LC_ALL=C sort > "${out%.iso}.packages.tsv"
