# DEX OS architecture

Product: DEX OS · Studio: DS_DEX_DEV Studios · Creator: Dandusnehith.

The first distribution target is Kubuntu 26.04.1 live media: it already
assembles a matched kernel, Mesa, KWin, Plasma 6, installer and EFI loader.
DEX supplies a Plasma LookAndFeel package rather than a second compositor
or an overlay window painted to resemble a desktop. The panel layout calls
the Plasma shell scripting API. Plasma owns persisted panel configuration.
KWin owns surfaces, outputs and input. Plasma's task manager and system tray
consume actual session state. No simulated tray data is used.

DEX Design System: `desktop/DexGraphite.colors` defines semantic KDE color
roles; Controls use the session palette. `design/strata.svg` is the wallpaper
source and `design/dex.svg` the original mark. The wallpaper is rasterized
at build time. Light palette development is pending.

## Application interface

`dex-monitor` is an unprivileged C++/Qt Quick application. It reads Linux
`/proc/meminfo` every two seconds. Used memory is MemTotal minus MemAvailable;
kernel kB are converted to bytes. The read-only QML properties `summary` and
`fraction` are updated together. Malformed or missing data yields an explicit
unavailable state. No D-Bus services or network listeners are introduced.

The other nine programs use the shared `apps/main.cpp` window and a per-project
`app.cpp`. Files embeds KIO widgets; Terminal hosts the Konsole KPart; Archive
uses KF6Archive for ZIP and Ark for extraction. Settings and Store delegate
changes to system modules and Discover. Screenshot uses Spectacle's Wayland
capture service. Calendar uses per-user settings, Text saves through QSaveFile
and Clipboard retains up to 100 entries in process memory after opt-in.

## Distribution integration

Remaster only a signature- and digest-checked amd64 base. Replay its boot
equipment with xorriso. Preserve APT archive identity and upstream legal
notices. CPack builds `dex-desktop` with shared library dependencies detected
by dpkg-shlibdeps and explicit QML runtime dependencies. The remaster installs
this package and the other nine into the live rootfs. No DEX update repository is published.
