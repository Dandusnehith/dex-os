# Development changes

## 0.2.0 development

- Build ten independent amd64 packages with CMake, Qt 6 and individual KF6 components.
- Add the DEX dock, favorites, splash, app icons, updated Strata artwork and memory graph.
- Require all ten packages for the remaster and compare privileged filesystem metadata.
- Add an unprivileged build path and an independent ISO verification script.

## 0.1.0 development

- Added Plasma desktop layout, graphite palette, Strata artwork and DEX mark.
- Added native memory monitor, procfs parsing tests and QML startup test.
- Added signed-media fetch, image assembly and diskless UEFI VM launch scripts.
- Packaged the native application and Plasma assets as `dex-desktop` for amd64.
- Built the first development ISO and verified UEFI installation, disk-only
  boot, Wayland session, dock and DEX Monitor in a clean QEMU/KVM guest.
