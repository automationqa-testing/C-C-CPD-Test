cmake_minimum_required(VERSION 3.16)
project(C_CPP_CPD_Test LANGUAGES C CXX)

# Declared language standards. C/C++ has no runtime version on this platform:
# the scan records these as toolchain evidence and reports the language version
# as not applicable. The build file makes the project a CMake library.
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(cjson_cpp_bridge SHARED
  integration/cpp/cjson_cpp_bridge.cpp
)
target_include_directories(cjson_cpp_bridge PUBLIC
  integration/cpp
)
