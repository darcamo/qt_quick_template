# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

cmake_minimum_required(VERSION 4.0)

project(
  QmlTools
  VERSION 0.1
  LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)
set(QT_FORCE_CMP0156_TO_VALUE NEW)

qt_standard_project_setup(REQUIRES 6.10)

include(GNUInstallDirs)

option(INSTALL_QT "Install Qt alongside QML reloader" OFF)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
  set(_IS_TOP_LEVEL TRUE)
else()
  # This is the case if this project is include inside another project using
  # add_subdirectory of fetch content
  set(_IS_TOP_LEVEL FALSE)
endif()

include(CTest)

# We will need this for creating the install rules
include(CMakePackageConfigHelpers)

# Add the assets resources
add_subdirectory(assets)

# Custom QML Modules
add_subdirectory(src)

if(_IS_TOP_LEVEL)
  # An app with module and using the custom qml modules
  add_subdirectory(apps)

  if(INSTALL_QT)
    include(install_qt.cmake)
  endif()

  include(CPack)
endif()
