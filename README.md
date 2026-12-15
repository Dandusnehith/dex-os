# DEX OS

![GitHub release](https://img.shields.io/github/v/release/Dandusnehith/dex-os?label=Release&style=flat-square)
![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-Live-brightgreen?style=flat-square&logo=githubpages)
![License](https://img.shields.io/badge/License-GPL--3.0--or--later-blue?style=flat-square)
![Build](https://img.shields.io/github/actions/workflow/status/Dandusnehith/dex-os/release.yml?label=ISO%20Build&style=flat-square)

**Premium minimalist Linux desktop operating system**  
Based on Ubuntu 26.04 LTS • Plasma 6 / Wayland • Qt 6 • Original DEX Design System

**Project Page**: https://dandusnehith.github.io/dex-os/  
**Releases**: https://github.com/Dandusnehith/dex-os/releases

---

## Overview

DEX OS is a from-scratch Linux desktop distribution built on the Ubuntu 26.04 LTS foundation. It replaces the default Kubuntu branding and user experience with an original, cohesive **DEX Design System** — deep graphite surfaces, midnight blacks, refined silver accents, and subtle cool-blue highlights — across the entire desktop shell, installer, and first-party applications.

| Property | Value |
|---|---|
| **Base** | Ubuntu 26.04.1 LTS (Resolute Raccoon) |
| **Desktop** | Plasma 6 on Wayland (KWin) |
| **Framework** | Qt 6.10, QML |
| **Architecture** | x86_64 (UEFI only) |
| **Installer** | Calamares (DEX-branded) |
| **Bootloader** | GRUB 2 + systemd-boot (EFI) |
| **Display Server** | Wayland (XWayland for legacy) |

---

## Design Language — DEX Design System

- **Palette**: Graphite (`#172332`), Midnight (`#101720`), Silver (`#dae4f0`), Accent Blue (`#85baff`)
- **Typography**: System UI, DejaVu Sans — clean, readable, consistent spacing
- **Iconography**: Original SVG mark + cohesive icon family (no emoji, no borrowed assets)
- **Wallpaper**: *Strata* — 4K SVG → rasterized at build time
- **Motion**: Subtle, purposeful transitions; no gratuitous glassmorphism

---

## First-Party Application Suite (native C++/Qt 6)

| App | Purpose |
|---|---|
| **DEX Monitor** | Real-time memory visualization (reads `/proc/meminfo`) |
| **DEX Files** | Professional file manager (tabs, sidebar, previews, search) |
| **DEX Settings** | Complete system configuration (display, network, sound, power, accounts, privacy) |
| **DEX Terminal** | Tabbed terminal, profiles, shortcuts |
| **DEX Store** | Application discovery, install, update, remove |
| **DEX Calendar** | Local event management |
| **DEX Text** | Syntax-highlighted editor, tabs, search |
| **DEX Screenshot** | Region/window/screen capture |
| **DEX Archive** | Browse, extract, create archives |
| **DEX Clipboard** | History with privacy controls |

> **Status**: DEX Monitor is implemented and tested. Remaining apps are in active development.

---

## Verified Capabilities (Development Build 0.2)

- ✅ Signed Ubuntu base media verification (gpgv + sha256)
- ✅ Native `dex-monitor` compiles and runs (CTest: 2/2 pass)
- ✅ DEX-branded live ISO assembled (xorriso, UEFI + BIOS El Torito)
- ✅ UEFI boot → GRUB → Plymouth (DEX spinner/watermark) → Plasma Wayland
- ✅ Calamares graphical install to blank 40 GiB virtio disk (GPT, EFI + ext4)
- ✅ Installed reboot → Wayland desktop → DEX Monitor launch → Konsole launch
- ✅ NetworkManager (virtio NIC), PipeWire audio, systemd services healthy
- ✅ VMware Workstation (UEFI, Secure Boot off) + QEMU/KVM (OVMF, KVM accel)

---

## Quick Start (VMware Workstation / Fusion / Player)

```bash
# 1. Download the ISO from Releases
# 2. Create VM:
#    Guest OS: Ubuntu 64-bit
#    Firmware: UEFI (Secure Boot: DISABLED)
#    4 vCPU, 4 GB RAM, 2 GB VRAM, 3D on
#    40 GB NVMe disk
#    Attach ISO as CD/DVD (Connect at power on)
# 3. Boot → "Try or Install DEX OS" → Install DEX OS shortcut
# 4. After install: Power off → disconnect ISO → Power on
```

[Full VMware guide](VMWARE_INSTALL.md) • [QEMU launch script](scripts/qemu-launch-10g.sh)

---

## Build from Source

```bash
# On Ubuntu 26.04 amd64 (WSL2 or bare metal)
sudo apt-get update
sudo apt-get install g++ cmake make dpkg-dev qt6-base-dev qt6-declarative-dev \
  qml6-module-qtquick qml6-module-qtquick-controls qml6-module-qtquick-window \
  qml6-module-qtqml-workerscript qml6-module-qtquick-layouts qml6-module-qtquick-templates \
  librsvg2-bin curl ubuntu-keyring gpgv squashfs-tools xorriso python3 \
  qemu-system-x86 qemu-system-gui qemu-utils ovmf cpio

bash scripts/build-desktop.sh      # Compile dex-monitor, run CTest
bash scripts/fetch-media.sh        # Download & verify Kubuntu 26.04.1 ISO
sudo bash scripts/remaster.sh ~/dex-build  # Assemble DEX ISO
```

Outputs:
- `~/dex-build/dex-os-0.2-amd64.iso` — bootable UEFI ISO
- `~/dex-build/dex-os-0.2-amd64.iso.sha256` — checksum
- `~/dex-build/dex-os-0.2-amd64.packages.tsv` — full package inventory

---

## Repository Structure

```
├── branding/              # DEX Design System assets (OS release, Calamares, Plymouth, SDDM)
├── design/                # Source SVGs (Strata wallpaper, DEX mark)
├── desktop/               # Plasma LookAndFeel package, color scheme, wallpaper metadata
├── monitor/               # dex-monitor native app (C++, QML, CTest)
├── scripts/
│   ├── build-desktop.sh   # CMake build + CTest + CPack (dex-desktop.deb)
│   ├── fetch-media.sh     # Signed ISO download + verification
│   ├── remaster.sh        # ISO assembly (xorriso, squashfs, branding injection)
│   ├── brand-image.sh     # Rootfs branding (os-release, Calamares, Plymouth, SDDM, GRUB)
│   ├── live-vm.sh         # QEMU/OVMF launcher (live/install/reboot modes)
│   ├── qemu-launch-10g.sh # 10 GB preallocated disk QEMU wrapper
│   ├── vm-console.py      # QMP control (screendump, keys, clicks)
│   └── check-rootfs.sh    # Staged rootfs verification
├── VMWARE_INSTALL.md      # VMware setup guide
├── INSTALLATION.md        # Calamares install walkthrough
├── ARCHITECTURE.md        # System design doc
├── BUILD_INSTRUCTIONS.md  # Build prerequisites & steps
├── SECURITY.md            # Threat model & boundaries
├── ROADMAP.md             # Release gates in dependency order
├── CONTRIBUTING.md        # Contribution guidelines
├── CHANGELOG.md           # Version history
├── KNOWN_ISSUES.md        # Open gaps & limitations
├── TEST_RESULTS.md        # Verification log with evidence
└── DEVELOPMENT_STATUS.md  # Milestone tracker (resume point)
```

---

## Current Development Status

> **Not a 1.0 release.** This is a development build (`0.2`) for validation.
> - Installer, boot splash, and some desktop shortcuts still show upstream branding
> - First-party app suite incomplete (only Monitor works end-to-end)
> - No Secure Boot, OEM driver, upgrade, or physical hardware qualification
> - Single VM install path tested (auto-partition, English, no encryption)

See [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) for milestone tracker and [KNOWN_ISSUES.md](KNOWN_ISSUES.md) for open gaps.

---

## License

- **Code**: GPL-3.0-or-later (matching Plasma/Ubuntu base)
- **Artwork**: CC-BY-SA-4.0 (original DEX Design System)
- **Base OS**: Ubuntu licensing applies (see `/usr/share/doc/*/copyright` in the live image)

---

## Credits

**Studio**: DS_DEX_DEV Studios  
**Creator**: Dandusnehith  
**Upstream**: Ubuntu, KDE Plasma, Qt, Calamares, GRUB, systemd, and the entire FOSS ecosystem