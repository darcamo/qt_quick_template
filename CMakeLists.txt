cmake_minimum_required(VERSION 4.0)

project(
  QtQuickTemplate
  VERSION 0.1
  LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)
set(QT_FORCE_CMP0156_TO_VALUE NEW)

qt_standard_project_setup(REQUIRES 6.10)

include(GNUInstallDirs)

option(INSTALL_QT "Install Qt alongside QML reloader" OFF)

# Add the assets resources
add_subdirectory(assets)

# Custom QML Modules
add_subdirectory(qml)

# An app with module and using the custom qml modules
add_subdirectory(apps)

if(INSTALL_QT)
  include(install_qt.cmake)
endif()
