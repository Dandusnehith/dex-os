# Known issues

- Legacy BIOS has not been boot-tested. Graphite R2 displayed the graphical
  boot menu on OVMF; the first Graphite ISO used a text menu.

- Installed layout verified on one virtual display. Physical multi-monitor,
  high-DPI and live-session layout behavior still need testing.
- Monitor measures memory only. Clipboard recording depends on the Wayland
  compositor allowing clipboard access. Calendar events are local only.
- Native front ends use upstream tools for configuration, software management,
  screenshot capture and extraction. Their own windows and About dialogs may
  still display upstream identities. Updates may replace modified defaults.
- Default VM installation passed. No OEM driver, Secure Boot, upgrade,
  encryption, manual partitioning or physical performance qualification.
- Remastering is not yet proven bit-reproducible; no signed DEX update channel.
- Physical laptop compatibility (Intel Core Ultra 9 285H, RTX 5070, Intel Arc 140T,
  Intel Wi-Fi 6E AX211, Realtek Ethernet, KIOXIA NVMe) remains unverified.
- QEMU fullscreen display on WSLg can stretch the guest; use SDL backend
  with `DEX_DISPLAY=sdl DEX_FULLSCREEN=1` for proper aspect ratio.
- The dpkg-divert for kded_plasma_welcome.so is re-applied on each remaster
  run; this is harmless but produces a warning on subsequent runs.
