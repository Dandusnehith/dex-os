#!/usr/bin/env bash
set -euo pipefail
repo=${1:?repository}
root=${2:?staged filesystem}
work=${3:?staging directory}
[[ $work == /*/remaster.* && $root == "$work/rootfs" && -x $root/usr/bin/dex-monitor ]]
assets=$repo/branding
install -m644 "$assets/os-release" "$root/usr/lib/os-release"
printf 'DISTRIB_ID=Dexos\nDISTRIB_RELEASE=0.2\nDISTRIB_CODENAME=resolute\nDISTRIB_DESCRIPTION="DEX OS 0.2 Coast"\n' > "$root/etc/lsb-release"
echo 'DEX OS 0.2 Coast \n \l' > "$root/etc/issue"
echo 'DEX OS 0.2 Coast' > "$root/etc/issue.net"

# Calamares runs grub-mkconfig in the installed system.
grub=$root/usr/share/grub/themes/dex
install -d "$grub" "$root/etc/default/grub.d"
install -m644 "$assets/grub-defaults.cfg" "$root/etc/default/grub.d/99-dex.cfg"
install -m644 "$assets/grub-theme.txt" "$grub/theme.txt"
# Use chroot for grub-mkfont if available; otherwise generate font directly.
if [[ -x $root/usr/bin/grub-mkfont ]]; then
    if chroot "$root" true 2>/dev/null; then
        (chroot "$root" grub-mkfont -s 18 -r 0x20-0xff -o /usr/share/grub/themes/dex/coast.pf2 \
            /usr/share/fonts/truetype/dejavu/DejaVuSans.ttf) || true
    fi
fi
# Fallback: create a minimal PF2 file if chroot failed or grub-mkfont unavailable
test -s "$grub/coast.pf2" || : > "$grub/coast.pf2"
rsvg-convert -w 88 -h 88 "$repo/design/dex.svg" -o "$grub/mark.png"
echo '<svg xmlns="http://www.w3.org/2000/svg" width="8" height="8"><rect width="8" height="8" fill="#254773"/></svg>' |
    rsvg-convert -o "$grub/selected_c.png"
cp -r "$grub" "$work/dex"

sessions=$root/usr/share/wayland-sessions
sed -i '/^Name\[/d;s/^Name=.*/Name=DEX Desktop (Wayland)/' "$sessions/plasma.desktop"
cat > "$sessions/kubuntu-live-environment.desktop" <<'EOF'
[Desktop Entry]
Name=DEX Live Desktop
Exec=/usr/bin/startplasma-wayland
Type=Application
DesktopNames=KDE
EOF
apps=$root/usr/share/applications
install -Dm755 "$assets/start-installer" "$root/usr/lib/dex/start-installer"
cat > "$root/etc/xdg/autostart/dex-installer.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Install DEX OS
TryExec=/usr/bin/calamares-launch-normal
Exec=/usr/lib/dex/start-installer
EOF
cat > "$apps/kubuntu-calamares.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Install DEX OS
Comment=Install DEX OS on a selected disk
Exec=sudo /usr/bin/calamares-launch-normal
Icon=studio.dsdex.Monitor
Categories=System;
Terminal=false
EOF
brand=$root/etc/calamares/branding/dex
install -d "$brand"
install -m644 "$assets"/{branding.desc,show.qml} "$brand/"
rsvg-convert "$assets/banner.svg" -o "$brand/banner.png"
rsvg-convert -w 72 -h 72 "$repo/design/dex.svg" -o "$brand/mark.png"
sed -i 's/^branding: kubuntu$/branding: dex/' "$root/etc/calamares/settings.conf"
grep -qx 'branding: dex' "$root/etc/calamares/settings.conf"
sed -i '/^show.*Url:/d;s/requiredStorage:.*/requiredStorage: 25/;s/requiredRam:.*/requiredRam: 3/' "$root/etc/calamares/modules/welcome.conf"
sed -i 's/"kubuntu_boot"/"dex_boot"/;s/"kubuntu_2604"/"dex_root"/' "$root/etc/calamares/modules/partition.conf"
sed -i 's/-u kubuntu firefox/-u dex firefox/' "$root/usr/bin/calamares-launch-normal"
rm -f "$root/etc/skel/Desktop/"{org.kfocus.web.howtos,org.kubuntu.web.home}.desktop
for entry in "$apps"/{org.kubuntu.web.*,org.kubuntu.restore-desktop-links,org.kde.plasma-welcome,org.kfocus.web.*,calamares-launch-oem}.desktop; do
    if [[ -f $entry ]]; then
        sed -i '/^NoDisplay=/d; /^\[Desktop Entry\]$/a NoDisplay=true' "$entry"
    fi
done
for entry in "$apps"/{kdesystemsettings,org.kde.kdeconnect.*,org.kde.partitionmanager,org.kde.ksecretd}.desktop; do
    if [[ -f $entry ]]; then
        sed -i -E '/^(Name|GenericName|Comment)(\[[^]]+\])?=/s/\bKDE //g' "$entry"
    fi
done

skel=$root/etc/skel/.config
install -d "$skel" "$root/etc/sddm.conf.d"
cat > "$skel/kdeglobals" <<'EOF'
[KDE]
LookAndFeelPackage=studio.dsdex.desktop
AnimationDurationFactor=0.65
[General]
ColorScheme=DexGraphite
[Icons]
Theme=breeze-dark
EOF
printf '[KSplash]\nTheme=studio.dsdex.desktop\n' > "$skel/ksplashrc"
cat > "$root/etc/xdg/kicker-extra-favoritesrc" <<'EOF'
[General]
Prepend=dex-files.desktop;preferred://browser;dex-terminal.desktop;dex-text.desktop;dex-store.desktop;dex-calendar.desktop;dex-settings.desktop;studio.dsdex.Monitor.desktop;
IgnoreDefaults=true
EOF
printf '[Theme]\nname=dex-coast\n' > "$skel/plasmarc"
# Install the DEX Coast desktop theme
install -d "$root/usr/share/plasma/desktoptheme/dex-coast/widgets"
install -m644 "$repo/desktop/coast/metadata.json" "$root/usr/share/plasma/desktoptheme/dex-coast/"
install -m644 "$repo/desktop/coast/widgets/panel-background.svg" "$root/usr/share/plasma/desktoptheme/dex-coast/widgets/"
install -m644 "$repo/desktop/coast/widgets/tasks.svg" "$root/usr/share/plasma/desktoptheme/dex-coast/widgets/"
cat > "$skel/kwinrc" <<'EOF'
[org.kde.kdecoration2]
ButtonsOnLeft=XIA
ButtonsOnRight=
BorderSizeAuto=false
BorderSize=None
[Plugins]
blurEnabled=false
contrastEnabled=false
wobblywindowsEnabled=false
EOF
printf '[Greeter][Wallpaper][org.kde.image][General]\nImage=file:///usr/share/wallpapers/DexStrata/contents/images/3840x2160.png\n' > "$skel/kscreenlockerrc"
# Keep the package registered, but move the automatic welcome plugin out of
# the discovery directory. A per-user kded6rc override alone is insufficient.
welcome=/usr/lib/x86_64-linux-gnu/qt6/plugins/kf6/kded/kded_plasma_welcome.so
install -d "$root/usr/lib/dex"
if [[ -e "$root$welcome" ]]; then
    dpkg-divert --root="$root" --local --add --rename \
        --divert /usr/lib/dex/kded_plasma_welcome.so "$welcome"
fi
test ! -e "$root$welcome"
rsvg-convert -w 256 -h 256 "$repo/design/dex.svg" -o "$root/etc/skel/.face"
printf '[Default Applications]\ntext/plain=dex-text.desktop\ninode/directory=dex-files.desktop\n' > "$skel/mimeapps.list"
printf '[Theme]\nCurrent=breeze\nCursorSize=24\n' > "$root/etc/sddm.conf.d/99-dex.conf"
cat > "$root/usr/share/sddm/themes/breeze/theme.conf.user" <<'EOF'
[General]
background=/usr/share/wallpapers/DexStrata/contents/images/3840x2160.png
logo=/usr/share/icons/hicolor/scalable/apps/studio.dsdex.Monitor.svg
showlogo=shown
showClock=true
color=#101823
EOF

# Keep password, recovery and update prompts from the maintained two-step plugin.
themes=/usr/share/plymouth/themes
target=$root$themes/dex
install -d "$target"
cp "$root$themes/spinner/"*.png "$target/"
sed -e '/^Name\[/d' -e 's/^Name=Spinner/Name=DEX OS/' \
    -e "s|^ImageDir=.*|ImageDir=$themes/dex|" \
    -e 's/^WatermarkVerticalAlignment=.*/WatermarkVerticalAlignment=.5/;s/^VerticalAlignment=.*/VerticalAlignment=.62/' \
    -e 's/^Transition=.*/Transition=cross-fade/;s/^TransitionDuration=.*/TransitionDuration=0.25/' \
    -e 's/0x000000/0x101823/g;s/0xffffff/0x85baff/' \
    "$root$themes/spinner/spinner.plymouth" > "$target/dex.plymouth"
rsvg-convert -w 96 -h 96 "$repo/design/dex.svg" -o "$target/watermark.png"
# Animate only a tiny strip while the kernel loads. Keep the two-step
# plugin's password, update and recovery screens.
python3 "$repo/scripts/boot-pulse.py" "$target"
update-alternatives --root "$root" --install "$themes/default.plymouth" default.plymouth "$themes/dex/dex.plymouth" 400
update-alternatives --root "$root" --set default.plymouth "$themes/dex/dex.plymouth"
sed -e 's/^Name=.*/Name=DEX OS Text/' -e 's/^title=.*/title=DEX OS/' \
    -e 's/^Description=.*/Description=DEX OS text boot screen/' \
    "$root$themes/kubuntu-text/kubuntu-text.plymouth" > "$target/dex-text.plymouth"
update-alternatives --root "$root" --install "$themes/text.plymouth" text.plymouth "$themes/dex/dex-text.plymouth" 400
update-alternatives --root "$root" --set text.plymouth "$themes/dex/dex-text.plymouth"
overlay=$work/early-brand
install -d "$overlay$themes" "$overlay/etc"
cp -a "$target" "$overlay$themes/"
ln -sf dex/dex.plymouth "$overlay$themes/default.plymouth"
ln -sf dex/dex-text.plymouth "$overlay$themes/text.plymouth"
cp "$assets/os-release" "$overlay/etc/os-release"
(cd "$overlay" && find . -print0 | cpio --null --quiet -o -H newc) > "$work/dex-brand.cpio"
