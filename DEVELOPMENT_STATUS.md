# DEX OS development status

**Installable development ISO. UEFI boot, graphical installation, installed
Wayland desktop and monitor launch verified in one VM. Not a 1.0 release.**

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

The Windows-accessible copy in `dist/` was independently hashed with
PowerShell `Get-FileHash` and matches the builder. The VM reached Calamares;
language, keyboard, blank disk, partition layout and account pages were
exercised. Installation was confirmed for `/dev/vda` in the isolated VM.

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

Next integration target: replace the live chooser, splash, installer artwork
and upstream desktop shortcuts, then repeat the same VM installation gates
on the new artifact. Keep this known-working development image identifiable.
