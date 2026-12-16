// Executed by plasmashell when applying DEX's desktop layout.
const bar = new Panel;
bar.location = "top";
bar.height = 36;
const launcher = bar.addWidget("org.kde.plasma.kickoff");
launcher.currentConfigGroup = ["General"];
launcher.writeConfig("icon", "studio.dsdex.Monitor");
launcher.writeConfig("favorites", [
    "dex-files.desktop", "dex-terminal.desktop", "dex-text.desktop",
    "dex-store.desktop", "dex-settings.desktop", "studio.dsdex.Monitor.desktop"
]);
bar.addWidget("org.kde.plasma.pager");
bar.addWidget("org.kde.plasma.panelspacer");
bar.addWidget("org.kde.plasma.systemtray");
bar.addWidget("org.kde.plasma.digitalclock");

const dock = new Panel;
dock.location = "bottom";
dock.alignment = "center";
dock.lengthMode = "fit";
dock.height = 62;
dock.floating = true;
const tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
    "applications:dex-files.desktop",
    "applications:dex-terminal.desktop",
    "applications:dex-text.desktop",
    "applications:dex-calendar.desktop",
    "applications:dex-store.desktop",
    "applications:dex-settings.desktop",
    "applications:studio.dsdex.Monitor.desktop"
]);

for (const desktop of desktops()) {
    desktop.wallpaperPlugin = "org.kde.image";
    desktop.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    desktop.writeConfig("Image", "file:///usr/share/wallpapers/DexStrata/contents/images/3840x2160.png");
}
