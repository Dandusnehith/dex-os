# Verification log

## Coast — x86-64 installer and installed GRUB menu (latest build)

- Local ISO: `~/dex-build/next/dex-os-0.2-amd64.iso`, 5,231,017,984 bytes.
  SHA-256 `fc1a449289b1031982700b9ba0a4263eae4010005b8fee88fa1b08f92f5f8394`
  matched on Linux and Windows. ISO checks passed for boot catalogs, checksums,
  live entry points, matching GRUB assets, microcode and application packages.
- QEMU/KVM with OVMF: **Install DEX OS** opened Calamares automatically.
  **Try DEX OS** opened the live desktop with a manual installer shortcut.
  A separate read-only emulated USB mass-storage boot reached the installer,
  which correctly blocked installation when no target disk was connected.
- Calamares installed to a blank 40 GiB emulated NVMe disk. After ejecting
  the ISO, GRUB displayed the DEX theme, normal boot, advanced options,
  memory tests and firmware settings. The menu booted the default entry
  automatically. Password login succeeded; `uname -m` returned `x86_64`,
  root was `/dev/nvme0n1p2` and the session was Wayland. No failed system
  units or dpkg audit findings. All ten app smoke tests exited 0.
- On the previous Coast VM, applying the theme and GRUB defaults followed
  by `update-grub` and `grub-script-check` restored the visible menu.
- Kernel `7.0.0-30-generic` includes Intel P-state, VMD, NVMe, i915, Xe,
  iwlwifi and Nouveau support. The image contains Intel microcode, signed
  SOF firmware and Intel and NVIDIA firmware packages. This does not verify
  hybrid graphics, Wi-Fi, suspend or audio on a physical laptop.
- DEX Coast desktop theme installed to `/usr/share/plasma/desktoptheme/dex-coast/`
  with metadata, panel-background.svg and tasks.svg. Plasmarc sets
  `name=dex-coast`, KWin buttons left-aligned, window effects disabled.

## Coast — local desktop preview

- Built all ten packages in Release mode; 14 native tests passed.
- Installed the packages on a separate copy of the R2 QEMU disk. Verified the
  46 px floating dock, running indicators, left window controls and global
  app menu. Files → New tab opened a second tab. All ten Wayland startup
  checks returned 0. The layout persisted after a disk-only restart.
- `dist/coast/dex-os-0.2-amd64.iso` passed `scripts/verify-iso.sh`.
  SHA-256: `d2840f015c7c652c3fb0fbd47905de1b290a3ab00baad2a3c08c9ea9a3053b82`.
  The desktop checks above used the upgraded VM, not a fresh Coast install.

## Graphite R2 — UEFI VM preview

- `dist/graphite-r2/dex-os-0.2-amd64.iso` (5,230,952,448 bytes).
  SHA-256 `db6029099b03885b3dd03b8b12f115a105f0baf7f68cca648f9765243da5bd6c`
  matched on Linux, Windows and the concatenated three release parts.
- Independent ISO verification passed. The package inventory matches Graphite.
  Files was rebuilt with a Places model; the other nine application binaries
  are unchanged. Calendar, Clipboard and Text were repackaged with matching
  executable hashes.
- OVMF displayed the [graphical DEX boot menu](docs/assets/images/r2-grub.png).
  In the live session the [Files sidebar](docs/assets/images/r2-home.png)
  navigated from Home to Downloads and back.
- [Calamares completed installation](docs/assets/images/r2-finish.png) to a
  new 40 GiB virtio disk. QMP confirmed an empty optical drive on restart.
- Password login succeeded after disk-only boot. [Installed R2 checks](docs/assets/images/r2-runtime.png)
  showed Wayland on `/dev/vda2`, zero failed system units, no `dpkg --audit`
  findings and all ten application smoke tests exiting 0.
- GitHub's SHA-256 digests matched the local copies of the three ISO parts,
  checksum file and package inventory.

## DEX OS 0.2 Graphite — ten-package image

- ISO: `dist/graphite/dex-os-0.2-amd64.iso`, 5,230,952,448 bytes.
  SHA-256: `5ca7f580a278dd9d01ec636cfd8c144d18bf130abb4873d49ae9c7fa83bcf008`.
- Built in Ubuntu 26.04 WSL2 without host root using fakeroot and a user
  namespace. Package triggers processed. All 2,293 packages reported installed,
  including all ten DEX packages at version 0.2.0.
- `scripts/verify-iso.sh` passed after extracting the completed image: SHA-256,
  media MD5 list, BIOS and UEFI El Torito entries, boot overlay, DEX metadata,
  Calamares branding, desktop defaults, ten package records and executables.
  Privileged file metadata and security capabilities matched the upstream base.
- QEMU/KVM, OVMF, 4 vCPUs, 4 GiB RAM: DEX menu entries in GRUB's text menu,
  DEX Plymouth mark and spinner, live desktop, dock, new icons and installer.
  The first integration build still opened Welcome Center; the Graphite build
  did not. The graphical GRUB theme did not appear on this UEFI VM.
- Calamares completed a full installation on a new 40 GiB virtio disk, GPT
  with 300 MiB EFI and ext4 `dex_root`. Optical drive confirmed empty by QMP.
  SDDM displayed Strata and accepted password login with autologin disabled.
  `findmnt` returned `/dev/vda2`; `XDG_SESSION_TYPE` was `wayland`.
- All ten `/usr/bin/dex-* --smoke-test` runs exited 0 in the installed
  session. No failed system units, no `dpkg --audit` output and the virtual
  Ethernet interface was connected. One boot measured 2.919 s kernel and
  10.145 s userspace. The VM emitted EGL DRI2 warnings; this is not a GPU
  benchmark.
- Interactive checks: Terminal ran Bash, Monitor displayed memory usage,
  Screenshot captured and previewed the desktop, Settings opened display
  controls and Store opened the installed software view. Files showed the
  home directory and opened a second tab, but the Places sidebar was empty.
- A second cold boot with no optical media reached password login. After a
  further reboot, `kreadconfig6` returned the saved `SingleClick=true` value
  and Calendar showed the previously entered 22:20 event. `apt-get -s upgrade`
  listed pending updates; this was a simulation only.
- [Installer](docs/assets/images/graphite-installer.png) ·
  [Completion](docs/assets/images/graphite-installed.png) ·
  [Login](docs/assets/images/graphite-login.png) ·
  [Installed app checks](docs/assets/images/graphite-runtime.png)

## Historical builds

- Host inspection: Windows; Ubuntu 26.04.1 WSL2, x86_64, ext4 build volume,
  16 virtual CPUs, `/dev/kvm` present. KVM device access verified.
- Upstream media inventory: release lists a 5,072,990,208-byte amd64 ISO and
  `/casper/filesystem.squashfs`, kernel, initrd, GRUB and loopback configs.
  HTTP metadata alone does not authenticate or boot the image.
- Native build: `bash scripts/build-desktop.sh` passed with GCC 15.2 and
  Qt 6.10.2. Fixed a missing `QList` include found by compilation. CTest:
  `memory-accounting` passed; `monitor-smoke` loaded QML and exited cleanly
  using software rendering/offscreen. Total CTest time 0.32 s.
- CPack produced a 136,822-byte amd64 Debian package. `dpkg-deb -I` and
  `dpkg-deb -c` verified metadata and content inventory. SHA-256 of this build:
  `02e5781123381355787a781431366bf42e24393377db99f4e63499b3c875521c`.
- `bash scripts/fetch-media.sh`: resumed transfer, good manifest signature
  from `843938DF228D22F7B3742BC0D94AA3F0EFE21092`; base image SHA-256
  `831e4d4bb85098339ba43d3502cd6619b27e76daf37246a084cd68a6413090b8` passed.
- Staged rootfs: package state `install ok installed`; `kreadconfig6` reads
  `studio.dsdex.desktop` from new-user defaults; layout, wallpaper, Calamares
  executable and Plasma Wayland session file found; chroot QML smoke test passed.
  The PowerShell-to-WSL wrapper reported a trailing CR after the check returned.
- Image assembly passed. `xorriso -report_el_torito plain` found UEFI image
  at LBA 2550975. ISO SHA-256:
  `75283684e6df5e5b32d8e4b570f1ed4f6b95e128e895abc399ac74bf63503880`.
- UEFI boot: GRUB menu captured via QMP on an OVMF/q35 VM. Hardware-assisted
  test: `info kvm` reported enabled; selecting the default entry reached Plymouth.
  The splash still uses Kubuntu artwork.
- Windows copy: 5,230,034,944 bytes, matching SHA-256 via `Get-FileHash`.
  Read-only loop mount of the DEX image passed `md5sum --quiet -c md5sum.txt`.
- Calamares summary (`dist/installer-summary.png`): 40 GiB blank `/dev/vda`,
  GPT, 300 MiB FAT32 EFI, ext4 root. The installer reached filesystem unpack.
- Calamares reached Finish and reported a successful installation to the new
  qcow2. No host disks were exposed. Automatic login selected for this test
  account only. OEM, encryption and manual partitioning were not tested.
- Installed reboot passed with QMP `ide2-cd0: [not inserted]`, root
  `/dev/vda2`, `XDG_SESSION_TYPE=wayland`, `dex-desktop 0.1.0`. DEX Monitor
  opened via KRunner, Konsole from the pinned dock. Visible memory sample
  1.96 GiB used of 3.81 GiB while Welcome Center and Monitor were open
  (not an idle-memory benchmark).
- Installed VM: `nmcli device status` reported enp0s2 connected; `wpctl status`
  reported PipeWire 1.6.2 and WirePlumber clients; `systemctl --failed`
  reported no failed system units. This does not test physical audio or Wi-Fi.
- Single installed KVM boot (4 vCPUs, 4096 MiB, qcow2 on WSL2 ext4):
  systemd-analyze reported 3.090 s kernel + 12.226 s userspace = 15.317 s;
  graphical.target after 12.224 s of userspace. No firmware time or
  compositor frame-time measurement included.

## Branded ISO 0.2 verification

- `dex-os-0.2-amd64.iso`: 5,230,428,160 bytes, SHA-256
  `565102e641a4ba8d132a8a01189c129d933e69a3ca6b0b5ad2196725cee14b7b`
- GRUB menu: "Try or Install DEX OS", "DEX OS (safe graphics)" — no Kubuntu references
- Plymouth: DEX spinner + watermark (not Kubuntu logo)
- SDDM: DEX wallpaper (Strata 4K) + DEX logo (studio.dsdex.Monitor.svg)
- Calamares: branded "Install DEX OS", DEX banner/logo, DEX slideshow
- OS identification: `ID=dexos`, `NAME="DEX OS"`, `PRETTY_NAME="DEX OS Development"`, `VERSION="0.2 (Development)"`
- SDDM config: `/etc/sddm.conf.d/90-dex.conf` forces Breeze theme with DEX wallpaper/logo
- Plymouth theme: `/usr/share/plymouth/themes/dex/dex.plymouth` selected via alternatives
- Calamares branding: `/etc/calamares/branding/dex/` with DEX banner, logo, show.qml
- Installed OS verification: loop mount of ISO squashfs confirms `ID=dexos`, `NAME="DEX OS"`, DEX wallpaper, DEX Plymouth theme, DEX SDDM config

## Native application test results

Ubuntu 26.04 WSL2, GCC 15.2, Release, separate build trees:

- `dex-desktop` (Monitor): memory accounting and offscreen QML startup passed.
- Files, Terminal, Settings, Store, Calendar, Text, Screenshot, Archive and
  Clipboard: nine offscreen Qt Widgets startup tests passed. Terminal loaded
  the Konsole part from the extracted runtime using a local KF6 development
  prefix. These checks exercise startup, not every interactive workflow.
- CPack created ten amd64 packages at version 0.2.0. `dpkg-deb -I` and `-c`
  succeeded on each, and the expected executable was present under `/usr/bin`.
- Three Qt workflow tests passed: UTF-8 file edit/save, leap-day event persistence
  across Calendar restarts, and opt-in clipboard history with password-hint
  exclusion, deduplication and search. Total: 14 tests passed.

## VMware Workstation verification

- VM created: `DEX-OS-0.2` (Ubuntu 64-bit, UEFI, Secure Boot off)
- Specs: 4 vCPU, 4 GB RAM, 2 GB VRAM, 40 GB NVMe, NAT networking
- ISO attached: `dex-os-0.2-amd64.iso` (5.2 GB)
- Boot: GRUB → Plymouth (DEX) → Live desktop (Plasma Wayland)
- Install: Calamares "Install DEX OS" → auto-partition → user creation → success
- Post-install: ISO ejected → boots from NVMe → Plasma Wayland → DEX apps launch

## GitHub deployment

- Repository: https://github.com/Dandusnehith/dex-os
- GitHub Pages: https://dandusnehith.github.io/dex-os/ (minima theme, DEX-branded)
- Release workflow: `.github/workflows/release.yml` — tag-triggered ISO build
- Topics: linux, os, ubuntu, plasma, wayland, qt6, cpp, dex-os, operating-system, desktop-environment
- License: GPL-3.0-or-later (code) + CC-BY-SA-4.0 (artwork)

## Known issues

- Installed layout verified on one virtual display. Physical multi-monitor,
  high-DPI and live-session layout behavior still need testing.
- Default VM installation passed. No OEM driver, Secure Boot, upgrade,
  encryption, manual partitioning or physical performance qualification.
- Upstream configuration tools and About dialogs may show their own identities.
- Package versions not pinned — build reproducibility not guaranteed.
