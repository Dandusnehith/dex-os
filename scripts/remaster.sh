#!/usr/bin/env bash
# Run inside the Linux builder. All writes are to new regular files/directories.
set -euo pipefail
if (( EUID != 0 )); then
    unshare -Ur true
    exec fakeroot bash "$0" "$@"
fi
repo=$(cd "$(dirname "$0")/.." && pwd)
build=${1:?Expected absolute Linux build directory}
[[ $build == /* && -d $build/next/packages && -d $build/media ]]
image=kubuntu-26.04.1-desktop-amd64.iso
base=$build/media/$image
out=$build/next/dex-os-0.2-amd64.iso
[[ ! -e $out ]] || { echo "Already exists: $out" >&2; exit 1; }
packages=()
for app in desktop files settings terminal store calendar text screenshot archive clipboard; do
    deb=$build/next/packages/dex-${app}_0.2.0_amd64.deb
    [[ $(dpkg-deb -f "$deb" Package) == dex-$app ]]
    [[ $(dpkg-deb -f "$deb" Architecture) == amd64 ]]
    packages+=("$deb")
done
cd "$build/media"
gpgv --keyring /usr/share/keyrings/ubuntu-archive-keyring.gpg SHA256SUMS.gpg SHA256SUMS
grep -F " *$image" SHA256SUMS | sha256sum -c -
work=$(mktemp -d "$build/remaster.XXXXXXXX")
echo "Image staging directory: $work"
cd "$work"
xorriso -osirrox on -indev "$base" -extract /casper/filesystem.squashfs base.squashfs \
    -extract /md5sum.txt md5sum.txt
unsquashfs -no-progress -d rootfs base.squashfs
root=$work/rootfs
dpkg --root="$root" --log="$work/dpkg.log" --no-triggers -i "${packages[@]}"
export FAKEROOTKEY
echo "Running brand-image.sh..."
bash "$repo/scripts/brand-image.sh" "$repo" "$root" "$work"
echo "brand-image.sh completed with exit code: $?"
if [[ -n ${FAKEROOTKEY:-} ]]; then
    echo "Running dpkg triggers with unshare..."
    env -u LD_PRELOAD unshare -Ur chroot "$root" dpkg --triggers-only --pending
else
    echo "Running dpkg triggers with chroot..."
    chroot "$root" dpkg --triggers-only --pending
fi
echo "dpkg triggers completed with exit code: $?"
echo "Running check-rootfs.sh..."
bash "$repo/scripts/check-rootfs.sh" "$root"
echo "check-rootfs.sh completed with exit code: $?"

# Update GRUB config
cp "$repo/branding/live-menu.cfg" grub.cfg
sed 's|linux /casper/vmlinuz |linux /casper/vmlinuz iso-scan/filename=${iso_path} |' grub.cfg > loopback.cfg
printf 'DEX OS 0.2 Coast amd64\n' > disk-info

# Rebuild squashfs
mksquashfs "$root" filesystem.squashfs -noappend -comp zstd -processors 8 -no-progress
for image in base filesystem; do
    unsquashfs -lln "$image.squashfs" | awk '$2!="0/0" || $1~/^[bc]/ || $1~/[sS]/ {print $1,$2,$NF}' | LC_ALL=C sort > "$image.owners"
    unsquashfs -pf /dev/stdout "$image.squashfs" | python3 -c '
import sys
for line in sys.stdin.buffer:
    if line.startswith(b"# START"): break
    if b" x security." in line: sys.stdout.buffer.write(line)
while sys.stdin.buffer.read(1024*1024): pass' > "$image.capabilities"
done
diff -u base.owners filesystem.owners
diff -u base.capabilities filesystem.capabilities

# Update md5sums
python3 - <<'PY'
from pathlib import Path
import hashlib
paths = {"casper/filesystem.squashfs":"filesystem.squashfs", "boot/grub/grub.cfg":"grub.cfg",
         "boot/grub/loopback.cfg":"loopback.cfg", ".disk/info":"disk-info"}
lines = []
for line in Path("md5sum.txt").read_text().splitlines():
    digest, path = line.split(maxsplit=1)
    key = path.lstrip("*").removeprefix("./")
    if key in paths:
        with open(paths[key], "rb") as f:
            digest = hashlib.file_digest(f, "md5").hexdigest()
    lines.append(f"{digest}  {path}")
lines.append(hashlib.md5(Path("dex-brand.cpio").read_bytes()).hexdigest() + "  ./casper/dex-brand.cpio")
for f in sorted(Path("dex").iterdir()):
    lines.append(hashlib.md5(f.read_bytes()).hexdigest() + f"  ./boot/grub/{f}")
Path("md5sum.txt").write_text("\n".join(lines) + "\n")
PY

xorriso -indev "$base" -outdev "$work/output.iso" \
    -map filesystem.squashfs /casper/filesystem.squashfs \
    -map grub.cfg /boot/grub/grub.cfg -map loopback.cfg /boot/grub/loopback.cfg \
    -map dex /boot/grub/dex \
    -map dex-brand.cpio /casper/dex-brand.cpio -map disk-info /.disk/info \
    -map md5sum.txt /md5sum.txt -boot_image any replay -volid DEX_OS_02_AMD64 -commit
mv -n "$work/output.iso" "$out"
sha256sum "$out" > "$out.sha256"
dpkg-query --root="$root" -W -f='${db:Status-Status}\t${binary:Package}\t${Version}\t${Architecture}\n' |
    awk -F '\t' '$1 == "installed" {print $2 "\t" $3 "\t" $4}' |
    LC_ALL=C sort > "${out%.iso}.packages.tsv"
