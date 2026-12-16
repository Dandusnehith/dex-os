cmake_minimum_required(VERSION 3.22)
project(dex-screenshot VERSION 0.2.0 LANGUAGES CXX)
set(CPACK_DEBIAN_PACKAGE_DEPENDS "kde-spectacle")
include(../cmake/DexApp.cmake)
