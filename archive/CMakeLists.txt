cmake_minimum_required(VERSION 3.22)
project(DexArchive VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets Archive)

qt_standard_project_setup()

qt_add_resources(dex-archive "archive" PREFIX "/"
    FILES
    qml/main.qml
    qml/ArchiveWindow.qml
    qml/ArchiveBrowser.qml
    qml/CompressionDialog.qml
    qml/icons/archive.svg
)

qt_add_executable(dex-archive
    src/main.cpp
    src/ArchiveBackend.cpp
    src/ArchiveBackend.h
    src/CompressionWorker.cpp
    src/CompressionWorker.h
)

target_link_libraries(dex-archive PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::DBus
    KF6::CoreAddons
    KF6::I18n
    KF6::ConfigWidgets
    KF6::Archive
)

configure_file("${CMAKE_CURRENT_SOURCE_DIR}/dex-archive.desktop.in" "${CMAKE_CURRENT_BINARY_DIR}/dex-archive.desktop" @ONLY)

install(TARGETS dex-archive DESTINATION bin)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/dex-archive.desktop" DESTINATION share/applications)
install(FILES data/dex-archive.svg DESTINATION share/icons/hicolor/scalable/apps RENAME dex-archive.svg)
install(FILES data/dex-archive.appdata.xml DESTINATION share/metainfo)