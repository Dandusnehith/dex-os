# Release gates in dependency order

1. Compile native monitor, test real procfs, load QML, stage desktop assets.
2. Build image and boot under OVMF. Verify layout, icons, launch, tray and Wayland.
3. Complete Calamares installation to a blank qcow2; reboot without optical media.
4. Validate persisted settings, package updates, locking and recovery.
5. Extend native applications; validate each real file or service operation.
6. Complete product branding, light mode, accessibility and localization.
7. Profile VM and physical OMEN separately (boot, idle, frame times, GPU routing).
8. Package, sign, reproduce and publish only after release gates pass.
