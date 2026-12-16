cmake_minimum_required(VERSION 3.22)
project(dex-store VERSION 0.2.0 LANGUAGES CXX)
set(CPACK_DEBIAN_PACKAGE_DEPENDS "plasma-discover")
include(../cmake/DexApp.cmake)
