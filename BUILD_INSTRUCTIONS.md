# Build a development image

Use Ubuntu 26.04 amd64. Keep `~/dex-build` on a Linux filesystem, not NTFS.
Reserve 50 GiB free on both the builder and its backing disk. Build inputs
come from the signed Ubuntu archive; exact package versions are not locked yet.

```sh
sudo apt-get update
sudo apt-get install g++ cmake make dpkg-dev qt6-base-dev qt6-declarative-dev \
  libkf6kio-dev libkf6parts-dev libkf6archive-dev konsole-kpart fakeroot cpio \
  qml6-module-qtquick qml6-module-qtquick-controls qml6-module-qtquick-window \
  qml6-module-qtqml-workerscript qml6-module-qtquick-layouts qml6-module-qtquick-templates \
  librsvg2-bin curl ubuntu-keyring gpgv squashfs-tools xorriso python3 \
  qemu-system-x86 qemu-system-gui qemu-utils ovmf
bash scripts/build-desktop.sh
bash scripts/fetch-media.sh
bash scripts/remaster.sh "$HOME/dex-build"
bash scripts/verify-iso.sh "$HOME/dex-build/next/dex-os-0.2-amd64.iso"
bash scripts/live-vm.sh "$HOME/dex-build/next/dex-os-0.2-amd64.iso"
```

`build-desktop.sh` uses `next/build-<name>` per Release project. For one
project use `bash scripts/build-desktop.sh terminal` (or `desktop` for Monitor).
Read `build.log` in that project's directory for configure, CTest and packaging
output. All ten packages in `next/packages/` are required for remastering.
The unprivileged image build needs user namespaces and fakeroot. On a builder
with user namespaces disabled, run only the remaster step with sudo.

The build leaves staging data in a newly named `remaster.*` directory for
diagnostics. The VM command attaches the ISO and private firmware variables
only. It does not exercise installation. Install tests require a **new blank
virtual disk** attached to a separate VM. Never pass physical drives.

To test installation, set `export DEX_VM_DIR=$(mktemp -d)` and run the VM
command with the additional argument `install`. It creates a new 40 GiB
sparse qcow2. Set `DEX_DISK_BUS=nvme` on the install command to emulate
NVMe instead of virtio. The launcher remembers the disk bus. After guest
shutdown, use `bash scripts/live-vm.sh - reboot` with
the same directory to test the installed system without optical media.
To reopen the ISO after cancelling an installation, use `setup` with the
same VM directory. This boots the media with the existing disk attached;
`install` still refuses an existing disk.

## Recovery

For a failed image build, keep the failure log and staging directory; the
source ISO can be reverified and used again. For installed VM tests, take
a powered-off snapshot before updates; revert that VM snapshot if startup
fails. Bare-metal recovery and dual-boot procedures are not validated.

The `dex-os-0.2-amd64.packages.tsv` inventory alongside the ISO lists every
installed dpkg package in the live rootfs, with version and architecture
(2,293 entries for Graphite). This captures the built
package set; reproducing every byte also requires locking build timestamps,
repository snapshots and image-tool versions.
