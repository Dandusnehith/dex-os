#!/usr/bin/env bash
# Sourced by remaster.sh in the new private image staging directory.
# $repo, $root, $work are set by the caller.
assets=$repo/branding

# System identification files - overwrite directly for remastered ISO.
install -m644 "$assets/os-release" "$root/usr/lib/os-release"
printf 'DISTRIB_ID=Dexos\nDISTRIB_RELEASE=0.2\nDISTRIB_CODENAME=resolute\nDISTRIB_DESCRIPTION="DEX OS Development"\n' > "$root/etc/lsb-release"
printf 'DEX OS Development \n \l\n\n' > "$root/etc/issue"
printf 'DEX OS Development\n' > "$root/etc/issue.net"

# Start Plasma directly on the live medium. Casper selects this desktop ID.
cat > "$root/usr/share/wayland-sessions/kubuntu-live-environment.desktop" <<'EOF'
[Desktop Entry]
Name=DEX Live Desktop
Exec=/usr/bin/startplasma-wayland
Type=Application
DesktopNames=KDE
EOF
cat > "$root/usr/share/applications/kubuntu-calamares.desktop" <<'EOF'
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
rsvg-convert -w 128 -h 128 "$repo/design/dex.svg" -o "$brand/mark.png"
sed -i 's/^branding: kubuntu$/branding: dex/' "$root/etc/calamares/settings.conf"
grep -qx 'branding: dex' "$root/etc/calamares/settings.conf"
sed -i '/^show.*Url:/d' "$root/etc/calamares/modules/welcome.conf"

# Remove Kubuntu desktop shortcuts from live user's desktop.
rm -f "$root/etc/skel/Desktop/org.kfocus.web.howtos.desktop" \
       "$root/etc/skel/Desktop/org.kubuntu.web.home.desktop"

# Keep the maintained Breeze greeter, with the DEX wallpaper and mark.
install -d "$root/etc/sddm.conf.d"
cat > "$root/etc/sddm.conf.d/90-dex.conf" <<'EOF'
[Theme]
Current=breeze
EOF
install -d "$root/usr/share/sddm/themes/breeze"
cat > "$root/usr/share/sddm/themes/breeze/theme.conf.user" <<'EOF'
[General]
background=/usr/share/wallpapers/DexStrata/contents/images/3840x2160.png
logo=/usr/share/icons/hicolor/scalable/apps/studio.dsdex.Monitor.svg
showlogo=shown
EOF

# Reuse Plymouth's maintained two-step password, recovery and progress UI.
themes=/usr/share/plymouth/themes
target=$root$themes/dex
install -d "$target"
cp "$root$themes/spinner/"*.png "$target/"
sed -e '/^Name\[/d' -e 's/^Name=Spinner/Name=DEX OS/' \
    -e "s|^ImageDir=.*|ImageDir=$themes/dex|" \
    -e 's/WatermarkVerticalAlignment=.96/WatermarkVerticalAlignment=.43/' \
    "$root$themes/spinner/spinner.plymouth" > "$target/dex.plymouth"
rsvg-convert -w 100 -h 100 "$repo/design/dex.svg" -o "$target/watermark.png"
chroot "$root" update-alternatives --install "$themes/default.plymouth" default.plymouth "$themes/dex/dex.plymouth" 400
chroot "$root" update-alternatives --set default.plymouth "$themes/dex/dex.plymouth"

# GRUB concatenates initrds: preserve the upstream early microcode and Casper
# UUID; apply the DEX Plymouth files in a final, uncompressed newc archive.
overlay=$work/early-brand
install -d "$overlay$themes" "$overlay/etc"
cp -a "$target" "$overlay$themes/"
ln -sf dex/dex.plymouth "$overlay$themes/default.plymouth"
cp "$assets/os-release" "$overlay/etc/os-release"
(cd "$overlay" && find . -print0 | cpio --null --quiet -o -H newc) > dex-brand.cpio