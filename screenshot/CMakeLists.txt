cmake_minimum_required(VERSION 3.22)
project(DexScreenshot VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus Gui)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets WindowSystem)

qt_standard_project_setup()

qt_add_resources(dex-screenshot "screenshot" PREFIX "/"
    FILES
    qml/main.qml
    qml/ScreenshotWindow.qml
    qml/AnnotationToolbar.qml
    qml/icons/screenshot.svg
)

qt_add_executable(dex-screenshot
    src/main.cpp
    src/ScreenshotBackend.cpp
    src/ScreenshotBackend.h
    src/AnnotationEngine.cpp
    src/AnnotationEngine.h
)

target_link_libraries(dex-screenshot PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::DBus
    Qt6::Gui
    KF6::CoreAddons
    KF6::I18n
    KF6::ConfigWidgets
    KF6::WindowSystem
)

configure_file("${CMAKE_CURRENT_SOURCE_DIR}/dex-screenshot.desktop.in" "${CMAKE_CURRENT_BINARY_DIR}/dex-screenshot.desktop" @ONLY)

install(TARGETS dex-screenshot DESTINATION bin)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/dex-screenshot.desktop" DESTINATION share/applications)
install(FILES data/dex-screenshot.svg DESTINATION share/icons/hicolor/scalable/apps RENAME dex-screenshot.svg)
install(FILES data/dex-screenshot.appdata.xml DESTINATION share/metainfo)