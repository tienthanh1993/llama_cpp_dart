# The Flutter tooling requires that developers have a version of Visual Studio
# installed that includes CMake 3.14 or later. You should not increase this
# version, as doing so will cause the plugin to fail to compile for some
# customers of the plugin.
cmake_minimum_required(VERSION 3.14)

# Project-level configuration.
set(PROJECT_NAME "llama_cpp_dart")
project(${PROJECT_NAME} LANGUAGES CXX)

if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/prebuilt/llama_cpp_dart.dll")
  message(STATUS "Using prebuilt library from ${CMAKE_CURRENT_SOURCE_DIR}/prebuilt/llama_cpp_dart.dll")
  add_library(llama_cpp_dart SHARED IMPORTED)
  set_property(TARGET llama_cpp_dart PROPERTY IMPORTED_LOCATION "${CMAKE_CURRENT_SOURCE_DIR}/prebuilt/llama_cpp_dart.dll")
  # Installation on Windows might need adjustments depending on how Flutter handles dlls,
  # but linking against it is the main step.
else()
  add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/../src" src)
endif()