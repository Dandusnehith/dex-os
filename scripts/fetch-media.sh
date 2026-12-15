#!/usr/bin/env bash
set -euo pipefail
media=${DEX_MEDIA:-"$HOME/dex-build/media"}
mkdir -p "$media"
cd "$media"
base=https://cdimage.ubuntu.com/kubuntu/releases/26.04/release
image=kubuntu-26.04.1-desktop-amd64.iso
for file in SHA256SUMS SHA256SUMS.gpg; do
    curl --fail --retry 3 -sSL "$base/$file" -o "$file"
done
gpgv --keyring /usr/share/keyrings/ubuntu-archive-keyring.gpg SHA256SUMS.gpg SHA256SUMS
grep -F " *$image" SHA256SUMS > base.sha256
curl --fail --retry 3 -sSL -C - "$base/$image" -o "$image"
sha256sum -c base.sha256
