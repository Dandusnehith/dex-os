cmake_minimum_required(VERSION 3.22)
project(DexStore VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus Network)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets)

qt_standard_project_setup()

qt_add_resources(dex-store "store" PREFIX "/"
    FILES
    qml/main.qml
    qml/StoreWindow.qml
    qml/CategoryView.qml
    qml/ApplicationCard.qml
    qml/DetailView.qml
    qml/icons/store.svg
)

qt_add_executable(dex-store
    src/main.cpp
    src/StoreBackend.cpp
    src/StoreBackend.h
    src/AppModel.cpp
    src/AppModel.h
    src/FlatpakBackend.cpp
    src/FlatpakBackend.h
    src/AptBackend.cpp
    src/AptBackend.h
)

target_link_libraries(dex-store PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::DBus
    Qt6::Network
    KF6::CoreAddons
    KF6::I18n
    KF6::ConfigWidgets
)

configure_file("${CMAKE_CURRENT_SOURCE_DIR}/dex-store.desktop.in" "${CMAKE_CURRENT_BINARY_DIR}/dex-store.desktop" @ONLY)

install(TARGETS dex-store DESTINATION bin)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/dex-store.desktop" DESTINATION share/applications)
install(FILES data/dex-store.svg DESTINATION share/icons/hicolor/scalable/apps RENAME dex-store.svg)
install(FILES data/dex-store.appdata.xml DESTINATION share/metainfo)