# DEX OS 0.2 integration

The native suite builds as ten independent Release packages. Monitor ships
with the desktop profile. The other nine projects use `app.cpp` and the
shared Qt Widgets window; the older QML prototypes are not packaged.

The image builder verifies the signed upstream image, installs all ten
packages, checks their linked libraries and the new-user profile, then
compares privileged file metadata before assembling an ISO. See
[build instructions](BUILD_INSTRUCTIONS.md) and [test evidence](TEST_RESULTS.md).

Coast passed a clean UEFI installation to an emulated NVMe disk, a disk-only
GRUB boot and ten installed application launches. The separate live USB
emulation reached Calamares. Physical hardware testing remains pending.

Graphite passed a clean VM installation, password login and ten Wayland app
startup checks. A desktop preference and Calendar event survived reboot.
Ongoing release gates include update
and recovery tests, hardware coverage and signed distribution artifacts.
