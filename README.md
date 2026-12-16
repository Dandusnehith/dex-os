# DEX OS

DEX OS is a Linux desktop for x86-64 UEFI systems. It combines the DEX Graphite
desktop, a floating dock, the Strata wallpaper and ten Qt 6 applications with
the Ubuntu 26.04.1 package archive and Plasma 6 on Wayland.

**0.2 Graphite R2 VM preview** · [Download and verify](https://dandusnehith.github.io/dex-os/download/) ·
[Verification log](TEST_RESULTS.md) · [Known issues](KNOWN_ISSUES.md)

![DEX OS Graphite live desktop in QEMU](docs/assets/images/desktop.png)

## Build and try it

Install [the Ubuntu build dependencies](BUILD_INSTRUCTIONS.md), then run:

```bash
bash scripts/build-desktop.sh
bash scripts/fetch-media.sh
bash scripts/remaster.sh "$HOME/dex-build"
bash scripts/live-vm.sh "$HOME/dex-build/next/dex-os-0.2-amd64.iso"
```

For installation testing, use a blank virtual disk. See the
[VMware guide](VMWARE_INSTALL.md) and [installation notes](INSTALLATION.md).
Image hashes identify specific builds; earlier 0.2 images do not contain the
complete set of packages.

## Applications

| App | What it does |
|---|---|
| Monitor | Samples system memory every two seconds and plots recent usage |
| Files | Browses folders and places in tabs, filters names and creates folders |
| Terminal | Hosts interactive shell tabs with the Konsole terminal component |
| Settings | Searches and opens desktop configuration modules |
| Store | Opens software searches, installed applications and updates in Discover |
| Calendar | Stores events by date and time locally |
| Text | Opens, searches and saves UTF-8 documents |
| Screenshot | Configures delayed desktop, window or region capture with Spectacle |
| Archive | Browses and creates ZIP files and opens Ark for extraction |
| Clipboard | Keeps a searchable, opt-in history of copied text in memory |

Monitor and the desktop profile ship in `dex-desktop`. Each other application
has an independent CMake project and Debian package. The shared Qt Widgets
window lives in `apps/`; the desktop layout and session splash live in `desktop/`.

## Credits and licenses

Created by Dandusnehith, DS_DEX_DEV Studios. DEX code: GPL-3.0-or-later.
Original artwork: CC-BY-SA-4.0. Upstream components include Ubuntu, KDE,
Qt, Calamares, GRUB and systemd. Individual package licenses are available
under `/usr/share/doc/*/copyright` in the image.
