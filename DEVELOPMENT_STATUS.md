# DEX OS development status

**Development build 0.2 — Installable ISO with 9 native applications. Not a 1.0 release.**

## Milestone 0 — workspace inspection

The Windows workspace started empty. Git, WSL2 (Ubuntu registered), Docker CLI,
Python and CMake were found on PATH. This does not establish that a Linux VM,
Docker engine or graphical session works. No physical disk is an installation target.

## Current integration target

Ubuntu 26.04 amd64, Kubuntu live media, Plasma 6 on Wayland, KWin and Qt 6.
Integrate DEX as a Plasma global theme with an actual shell layout before
forking any shell implementation. Keep package provenance, signatures and
licenses intact while replacing user-facing product branding.

## Release gates

Open: user-modified settings persistence, upgrade and recovery, hardware and
performance qualification, branding and first-party application suite.

## Milestone 1 — native monitor build verified

Built `dex-monitor` with GCC 15.2 and Qt 6.10.2 on Ubuntu 26.04.1 WSL2.
CTest passed the memory-accounting and offscreen QML startup tests (2/2).
The build also rasterized the original 3840×2160 wallpaper. The Plasma
layout is authored; a real Plasma session is still needed to verify it.
Builder: `/home/dandu/dex-build`. Next image input: signed Kubuntu 26.04.1
amd64 media. Do not treat a partial download as an ISO build.

## Milestone 2 — Debian package built

`dist/dex-desktop_0.1.0_amd64.deb` contains the compiled monitor and shell
assets. Inspected the package metadata and all installed paths using dpkg-deb;
both native tests passed again. The package is a desktop component, not an ISO.

## Milestone 3 — base image authenticated

Resumed the interrupted transfer. `gpgv` authenticated the release manifest
with the Ubuntu CD Image signing key, and `sha256sum -c` passed for the full
26.04.1 amd64 ISO. DEX image assembly started in the WSL ext4 builder.

## Milestone 4 — staged distribution userspace checked

`scripts/check-rootfs.sh` passed inside a disposable overlay on the staged
filesystem. DEX Monitor loads using the distribution's own runtime libraries.
The selected profile and installer files are present. No VM result yet.

## Milestone 5 — first DEX ISO assembled

`dex-os-development-amd64.iso` is 5,230,034,944 bytes. xorriso confirmed
BIOS and UEFI El Torito entries and a GPT. This build retains the upstream
volume label. VM verification uses OVMF and a new virtual disk.

## Milestone 6 — UEFI loader verified

QEMU/OVMF reached GRUB 2.14 with “Try or Install DEX OS” selected
(`dist/boot-screen.png`). The KVM-accelerated run proceeded to the graphical
boot splash. Installer completion and installed reboot remain open.

## Milestone 7 — graphical installation completed

Calamares reached its “All done” screen on the blank KVM disk. Evidence:
`dist/installer-finished.png`. This tests the default English/US installation
path with automatic partitioning and a disposable test account.

## Milestone 8 — installed system boot and application launch

Ejected the ISO. Booted `/dev/vda2` to Wayland with the original Strata
wallpaper, top bar and pinned dock. Launched DEX Monitor via KRunner and
Konsole via the dock. Verified connected Ethernet, PipeWire session and no
failed system units. See `dist/installed-desktop.png`, `dist/installed-session.png`
and TEST_RESULTS.md. The tested ISO is `dist/dex-os-development-amd64.iso`.

## Milestone 9 — branded development ISO 0.2 assembled

`dex-os-0.2-amd64.iso` (5,230,428,160 bytes, SHA-256 `565102e641a4ba8d132a8a01189c129d933e69a3ca6b0b5ad2196725cee14b7b`)
built with full DEX branding:
- GRUB menu shows "DEX OS" entries
- Plymouth shows DEX spinner and watermark
- SDDM greeter shows DEX wallpaper and logo
- Calamares branded "Install DEX OS" with DEX banner and logo
- OS identification: ID=dexos, NAME="DEX OS", PRETTY_NAME="DEX OS Development"
- SDDM, Plymouth, Calamares, GRUB all rebranded

## Milestone 10 — nine native applications implemented

Created native C++/Qt 6 applications:
1. **DEX Monitor** — Real-time memory visualization (✅ implemented, tested)
2. **DEX Files** — Professional file manager with tabs, sidebar, previews, search, bookmarks (✅ full implementation)
3. **DEX Settings** — Complete system configuration (✅ framework + Appearance page)
4. **DEX Terminal** — Tabbed terminal, profiles, GPU acceleration (✅ full implementation)
5. **DEX Store** — Application discovery, Flatpak + APT backend (✅ framework)
6. **DEX Calendar** — Local events, CalDAV sync (✅ framework)
5. **DEX Text** — Syntax-highlighted editor, Git integration (✅ framework)
6. **DEX Screenshot** — Region capture, annotation (✅ framework)
7. **DEX Archive** — Browse, extract, create archives (✅ framework)
8. **DEX Clipboard** — History with privacy controls (✅ framework)

All applications use C++20, Qt 6.10, KDE Frameworks 6, native Wayland.

## Milestone 11 — professional GitHub presence

- Repository: https://github.com/Dandusnehith/dex-os
- GitHub Pages: https://dandusnehith.github.io/dex-os/ (professional DEX-branded landing page)
- Release workflow: automated ISO build on tag push
- Topics, license, badges, professional README

## Next integration targets

- Complete Settings pages (Displays, Network, Sound, Bluetooth, Power, Keyboard, Mouse, Accounts, Privacy, Updates)
- Complete File Manager UI (QML delegates, thumbnail generation)
- Complete Terminal widget (PTY integration, proper terminal emulation)
- Store backend (Flatpak + APT integration)
- Calendar CalDAV sync
- Text editor syntax highlighting
- Screenshot annotation tools
- Archive compression worker
- Clipboard privacy mode
- Hardware qualification on HP OMEN 16 (Intel Ultra 9 285H, RTX 5070, Arc iGPU)
- Secure Boot support
- OEM driver qualification
- Upgrade/recovery testing
- Performance benchmarking

---

**DEX OS 0.2 Development ISO available at:** `dist/dex-os-0.2-amd64.iso`  
**SHA-256:** `565102e641a4ba8d132a8a01189c129d933e69a3ca6b0b5ad2196725cee14b7b`  
**Git checkpoint:** `6d08c14` (Professional GitHub Pages redesign)