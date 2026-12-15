cmake_minimum_required(VERSION 3.22)
project(DexTerminal VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus Widgets Gui)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets ItemViews WidgetsAddons KIOCore KIOWidgets)

qt_standard_project_setup()

qt_add_resources(dex-terminal "terminal" PREFIX "/"
    FILES
    qml/main.qml
    qml/TerminalWindow.qml
    qml/TabBar.qml
    qml/TerminalWidget.qml
    qml/ProfileManager.qml
    qml/icons/terminal.svg
)

qt_add_executable(dex-terminal
    src/main.cpp
    src/TerminalBackend.cpp
    src/TerminalBackend.h
    src/ProfileManager.cpp
    src/ProfileManager.h
    src/SessionManager.cpp
    src/SessionManager.h
)

target_link_libraries(dex-terminal PRIVATE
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
    KF6::KIOCore
    KF6::KIOWidgets
)

configure_file("${CMAKE_CURRENT_SOURCE_DIR}/dex-terminal.desktop.in" "${CMAKE_CURRENT_BINARY_DIR}/dex-terminal.desktop" @ONLY)

install(TARGETS dex-terminal DESTINATION bin)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/dex-terminal.desktop" DESTINATION share/applications)
install(FILES data/dex-terminal.svg DESTINATION share/icons/hicolor/scalable/apps RENAME dex-terminal.svg)
install(FILES data/dex-terminal.appdata.xml DESTINATION share/metainfo)