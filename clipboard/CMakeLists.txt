cmake_minimum_required(VERSION 3.22)
project(DexClipboard VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus Gui)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets)

qt_standard_project_setup()

qt_add_resources(dex-clipboard "clipboard" PREFIX "/"
    FILES
    qml/main.qml
    qml/ClipboardWindow.qml
    qml/HistoryList.qml
    qml/icons/clipboard.svg
)

qt_add_executable(dex-clipboard
    src/main.cpp
    src/ClipboardBackend.cpp
    src/ClipboardBackend.h
    src/HistoryModel.cpp
    src/HistoryModel.h
)

target_link_libraries(dex-clipboard PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::DBus
    Qt6::Gui
    KF6::CoreAddons
    KF6::I18n
    KF6::ConfigWidgets
)

configure_file("${CMAKE_CURRENT_SOURCE_DIR}/dex-clipboard.desktop.in" "${CMAKE_CURRENT_BINARY_DIR}/dex-clipboard.desktop" @ONLY)

install(TARGETS dex-clipboard DESTINATION bin)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/dex-clipboard.desktop" DESTINATION share/applications)
install(FILES data/dex-clipboard.svg DESTINATION share/icons/hicolor/scalable/apps RENAME dex-clipboard.svg)
install(FILES data/dex-clipboard.appdata.xml DESTINATION share/metainfo)