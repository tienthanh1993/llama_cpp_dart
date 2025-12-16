# The Flutter tooling requires that developers have CMake 3.10 or later
# installed. You should not increase this version, as doing so will cause
# the plugin to fail to compile for some customers of the plugin.
cmake_minimum_required(VERSION 3.10)

# Project-level configuration.
set(PROJECT_NAME "llama_cpp_dart")
project(${PROJECT_NAME} LANGUAGES CXX)

include(GNUInstallDirs)
set(CMAKE_INSTALL_LIBDIR lib)

if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/prebuilt/libllama_cpp_dart.so")
  message(STATUS "Using prebuilt library from ${CMAKE_CURRENT_SOURCE_DIR}/prebuilt/libllama_cpp_dart.so")
  add_library(llama_cpp_dart SHARED IMPORTED)
  set_property(TARGET llama_cpp_dart PROPERTY IMPORTED_LOCATION "${CMAKE_CURRENT_SOURCE_DIR}/prebuilt/libllama_cpp_dart.so")
  install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/prebuilt/libllama_cpp_dart.so" DESTINATION "${CMAKE_INSTALL_LIBDIR}")
else()
  add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/../src" src)
endif()