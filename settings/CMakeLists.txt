cmake_minimum_required(VERSION 3.22)
project(dex-settings VERSION 0.2.0 LANGUAGES CXX)
set(CPACK_DEBIAN_PACKAGE_DEPENDS "systemsettings, kde-cli-tools")
include(../cmake/DexApp.cmake)
