cmake_minimum_required(VERSION 3.22)
project(DexDesktop VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus Widgets Gui)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets ItemViews WidgetsAddons FileMetaData KIOCore KIOWidgets)

qt_standard_project_setup()

# Dex Monitor
add_executable(dex-monitor monitor/main.cpp monitor/memory.h)
qt_add_resources(dex-monitor ui PREFIX "/" FILES monitor/Main.qml)
target_link_libraries(dex-monitor PRIVATE Qt6::Quick)

# Dex Files
add_subdirectory(files)

# Dex Settings
add_subdirectory(settings)

# Dex Terminal
add_subdirectory(terminal)

# Dex Store
add_subdirectory(store)

# Dex Calendar
add_subdirectory(calendar)

# Dex Text
add_subdirectory(text)

# Dex Screenshot
add_subdirectory(screenshot)

# Dex Archive
add_subdirectory(archive)

# Dex Clipboard
add_subdirectory(clipboard)

enable_testing()
add_executable(memory-test monitor/test.cpp)
target_link_libraries(memory-test PRIVATE Qt6::Core)
add_test(NAME memory-accounting COMMAND memory-test)
add_test(NAME monitor-smoke COMMAND dex-monitor --smoke-test)
set_tests_properties(monitor-smoke PROPERTIES ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_QUICK_BACKEND=software")

install(TARGETS dex-monitor DESTINATION bin)
install(FILES monitor/studio.dsdex.Monitor.desktop DESTINATION share/applications)
install(FILES design/dex.svg DESTINATION share/icons/hicolor/scalable/apps RENAME studio.dsdex.Monitor.svg)
install(DIRECTORY desktop/look-and-feel/ DESTINATION share/plasma/look-and-feel/studio.dsdex.desktop)
install(FILES desktop/DexGraphite.colors DESTINATION share/color-schemes)

find_program(RSVG rsvg-convert REQUIRED)
add_custom_command(OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/3840x2160.png"
    COMMAND "${RSVG}" "${CMAKE_CURRENT_SOURCE_DIR}/design/strata.svg" -o "${CMAKE_CURRENT_BINARY_DIR}/3840x2160.png"
    DEPENDS design/strata.svg)
add_custom_target(wallpaper ALL DEPENDS "${CMAKE_CURRENT_BINARY_DIR}/3840x2160.png")
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/3840x2160.png" DESTINATION share/wallpapers/DexStrata/contents/images)
install(FILES desktop/wallpaper.json DESTINATION share/wallpapers/DexStrata RENAME metadata.json)

set(CPACK_GENERATOR DEB)
set(CPACK_PACKAGE_NAME dex-desktop)
set(CPACK_PACKAGE_CONTACT "DS_DEX_DEV Studios")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "DEX desktop profile, artwork and native applications")
set(CPACK_PACKAGING_INSTALL_PREFIX /usr)
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)
set(CPACK_DEBIAN_PACKAGE_DEPENDS "plasma-desktop, qml6-module-qtquick, qml6-module-qtquick-controls, qml6-module-qtquick-layouts, qml6-module-qtquick-window, qml6-module-qtquick-templates, qml6-module-qtqml-workerscript, kio, kio-extras, kio-fuse")
include(CPack)