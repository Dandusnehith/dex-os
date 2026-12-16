# Known issues

- The tested OVMF firmware displayed the branded text menu instead of the
  optional graphical GRUB theme. Legacy BIOS has not been boot-tested.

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
