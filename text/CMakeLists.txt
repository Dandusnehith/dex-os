cmake_minimum_required(VERSION 3.22)
project(DexText VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus Widgets Gui)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets ItemViews WidgetsAddons SyntaxHighlighting)

qt_standard_project_setup()

qt_add_resources(dex-text "text" PREFIX "/"
    FILES
    qml/main.qml
    qml/TextWindow.qml
    qml/EditorWidget.qml
    qml/FindReplaceBar.qml
    qml/icons/text.svg
)

qt_add_executable(dex-text
    src/main.cpp
    src/TextBackend.cpp
    src/TextBackend.h
    src/EditorWidget.cpp
    src/EditorWidget.h
    src/SyntaxHighlighter.cpp
    src/SyntaxHighlighter.h
)

target_link_libraries(dex-text PRIVATE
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
    KF6::SyntaxHighlighting
)

configure_file("${CMAKE_CURRENT_SOURCE_DIR}/dex-text.desktop.in" "${CMAKE_CURRENT_BINARY_DIR}/dex-text.desktop" @ONLY)

install(TARGETS dex-text DESTINATION bin)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/dex-text.desktop" DESTINATION share/applications)
install(FILES data/dex-text.svg DESTINATION share/icons/hicolor/scalable/apps RENAME dex-text.svg)
install(FILES data/dex-text.appdata.xml DESTINATION share/metainfo)