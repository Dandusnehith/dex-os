cmake_minimum_required(VERSION 3.22)
project(DexSettings VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus Widgets Gui)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets ItemViews WidgetsAddons)

qt_standard_project_setup()

qt_add_resources(dex-settings "settings" PREFIX "/"
    FILES
    qml/main.qml
    qml/SettingsWindow.qml
    qml/pages/AppearancePage.qml
    qml/pages/DisplayPage.qml
    qml/pages/NetworkPage.qml
    qml/pages/SoundPage.qml
    qml/pages/BluetoothPage.qml
    qml/pages/PowerPage.qml
    qml/pages/KeyboardPage.qml
    qml/pages/MousePage.qml
    qml/pages/AccountsPage.qml
    qml/pages/PrivacyPage.qml
    qml/pages/UpdatesPage.qml
    qml/pages/AboutPage.qml
    qml/icons/settings.svg
)

qt_add_executable(dex-settings
    src/main.cpp
    src/SettingsBackend.cpp
    src/SettingsBackend.h
    src/DisplayManager.cpp
    src/DisplayManager.h
    src/NetworkManager.cpp
    src/NetworkManager.h
    src/AudioManager.cpp
    src/AudioManager.h
    src/BluetoothManager.cpp
    src/BluetoothManager.h
    src/PowerManager.cpp
    src/PowerManager.h
    src/KeyboardManager.cpp
    src/KeyboardManager.h
    src/MouseManager.cpp
    src/MouseManager.h
    src/UserManager.cpp
    src/UserManager.h
)

target_link_libraries(dex-settings PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::DBus
    Qt6::Widgets
    Qt6::Gui
    KF6::CoreAddons
    KF6::I18n
    KF6::ConfigWidgets
    KF6::ItemViews
    KF6::WidgetsAddons
)

# Desktop file
configure_file("${CMAKE_CURRENT_SOURCE_DIR}/dex-settings.desktop.in" "${CMAKE_CURRENT_BINARY_DIR}/dex-settings.desktop" @ONLY)

install(TARGETS dex-settings DESTINATION bin)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/dex-settings.desktop" DESTINATION share/applications)
install(FILES data/dex-settings.svg DESTINATION share/icons/hicolor/scalable/apps RENAME dex-settings.svg)
install(FILES data/dex-settings.appdata.xml DESTINATION share/metainfo)