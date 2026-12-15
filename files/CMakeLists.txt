cmake_minimum_required(VERSION 3.22)
project(DexFiles VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus Widgets Gui)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets ItemViews WidgetsAddons FileMetaData)

qt_standard_project_setup()

# Resources
qt_add_resources(dex-files "files" PREFIX "/"
    FILES
    qml/main.qml
    qml/FileView.qml
    qml/SideBar.qml
    qml/ToolBar.qml
    qml/PreviewPane.qml
    qml/BookmarksModel.qml
    qml/SearchBar.qml
    qml/TabsBar.qml
    qml/icons/file.svg
    qml/icons/folder.svg
    qml/icons/drive.svg
    qml/icons/bookmark.svg
    qml/icons/search.svg
    qml/icons/view-grid.svg
    qml/icons/view-list.svg
    qml/icons/sort.svg
    qml/icons/settings.svg
    qml/icons/go-up.svg
    qml/icons/go-home.svg
    qml/icons/trash.svg
)

# Main executable
qt_add_executable(dex-files
    src/main.cpp
    src/FileModel.cpp
    src/FileModel.h
    src/BookmarksModel.cpp
    src/BookmarksModel.h
    src/FileOperations.cpp
    src/FileOperations.h
    src/ThumbnailProvider.cpp
    src/ThumbnailProvider.h
    src/MimeDatabase.cpp
    src/MimeDatabase.h
)

target_link_libraries(dex-files PRIVATE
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
    KF6::FileMetaData
)

# Desktop file
set(DESKTOP_FILE_CONTENT "[Desktop Entry]
Type=Application
Name=DEX Files
GenericName=File Manager
Comment=Browse and manage files
Exec=dex-files %U
Icon=dex-files
Terminal=false
Categories=System;FileManager;Utility;
MimeType=inode/directory;
StartupNotify=true
DBusActivatable=true
")

configure_file("${CMAKE_CURRENT_SOURCE_DIR}/dex-files.desktop.in" "${CMAKE_CURRENT_BINARY_DIR}/dex-files.desktop" @ONLY)

install(TARGETS dex-files DESTINATION bin)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/dex-files.desktop" DESTINATION share/applications)
install(FILES data/dex-files.svg DESTINATION share/icons/hicolor/scalable/apps RENAME dex-files.svg)
install(FILES data/dex-files.appdata.xml DESTINATION share/metainfo)