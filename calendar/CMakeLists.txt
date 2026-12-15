cmake_minimum_required(VERSION 3.22)
project(DexCalendar VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core DBus)
find_package(KF6 REQUIRED COMPONENTS CoreAddons I18n ConfigWidgets ItemViews)

qt_standard_project_setup()

qt_add_resources(dex-calendar "calendar" PREFIX "/"
    FILES
    qml/main.qml
    qml/CalendarWindow.qml
    qml/MonthView.qml
    qml/WeekView.qml
    qml/DayView.qml
    qml/EventEditor.qml
    qml/icons/calendar.svg
)

qt_add_executable(dex-calendar
    src/main.cpp
    src/CalendarBackend.cpp
    src/CalendarBackend.h
    src/EventModel.cpp
    src/EventModel.h
)

target_link_libraries(dex-calendar PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::DBus
    KF6::CoreAddons
    KF6::I18n
    KF6::ConfigWidgets
    KF6::ItemViews
)

configure_file("${CMAKE_CURRENT_SOURCE_DIR}/dex-calendar.desktop.in" "${CMAKE_CURRENT_BINARY_DIR}/dex-calendar.desktop" @ONLY)

install(TARGETS dex-calendar DESTINATION bin)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/dex-calendar.desktop" DESTINATION share/applications)
install(FILES data/dex-calendar.svg DESTINATION share/icons/hicolor/scalable/apps RENAME dex-calendar.svg)
install(FILES data/dex-calendar.appdata.xml DESTINATION share/metainfo)