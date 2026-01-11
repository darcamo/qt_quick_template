# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

set(CMAKE_FOLDER "Reloader QML Module")

add_library(qml_hot_reloader_reloader_lib SHARED)
target_sources(qml_hot_reloader_reloader_lib
  PRIVATE
    c++/QmlHotReloader/Reloader.cpp
  PUBLIC
  FILE_SET HEADERS
  FILES
    c++/QmlHotReloader/Reloader.h
  BASE_DIRS
    c++
)

# set(QT_QML_NO_CACHEGEN TRUE)
set(CMAKE_AUTOMOC ON)
include(CMakePackageConfigHelpers)

set(RELOADER_INSTALL_CMAKEDIR "cmake")

qt_add_qml_module(
  # Name of the target that will be created
  # A "<name>plugin" target will also be created
  qml_hot_reloader_reloader_lib
  URI
    QmlHotReloader # Must match the folder name containing this CMakeLists file
  VERSION
    1.0
  DEPENDENCIES  # Add modules you import to help with linting and qmlls
    TARGET QmlHotReloader::Components
  SOURCES
    EngineUtils.h
    EngineUtils.cpp
    LiveFileProvider.h
    LiveFileProvider.cpp
  QML_FILES
    LivePreview.qml
    LivePreviewWithControls.qml
    AspectRatioWrapper.qml
    StoryBook.qml
    BasePage.qml
    PreviewWindow.qml
    Details/BoundingBoxControl.qml
    Details/BackgroundControl.qml
)
target_link_libraries(qml_hot_reloader_reloader_lib
  PRIVATE
  QmlHotReloader::Assets
)


add_library(QmlHotReloader::QmlHotReloader ALIAS qml_hot_reloader_reloader_lib)
add_library(QmlHotReloader::QmlHotReloaderPlugin
  ALIAS qml_hot_reloader_reloader_libplugin
)
set_target_properties(qml_hot_reloader_reloader_lib
  PROPERTIES
  EXPORT_NAME QmlHotReloader
)

install(
  TARGETS
  qml_hot_reloader_reloader_lib
  qml_hot_reloader_reloader_libplugin
  EXPORT reloader_install
  RUNTIME_DEPENDENCY_SET
    # Create a dependency set we can use later to install dependencies
    ReloaderDependencies
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT reloader
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT reloader
  ARCHIVE
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT reloader
  FILE_SET HEADERS
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
    COMPONENT reloader
)

install(
  TARGETS
  qml_hot_reloader_reloader_lib
  qml_hot_reloader_reloader_libplugin
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT cli
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT cli
  ARCHIVE
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT cli
  FILE_SET HEADERS
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
    COMPONENT cli
)

# Export targets or packages for outside projects to use them directly
# from the current project's build tree, without installation.
# However, this file is usually not included directly in consuming
# projects. This file is included in ReloaderConfig.cmake.in, which is
# used in a consuming project with `find_package` call.
install(
  EXPORT reloader_install
  FILE QmlHotReloaderTargets.cmake
  NAMESPACE QmlHotReloader::
  DESTINATION "${RELOADER_INSTALL_CMAKEDIR}"
  COMPONENT reloader
)

configure_package_config_file(
  "${CMAKE_CURRENT_LIST_DIR}/QmlHotReloaderConfig.cmake.in"
  "${CMAKE_CURRENT_BINARY_DIR}/QmlHotReloaderConfig.cmake"
  INSTALL_DESTINATION "${RELOADER_INSTALL_CMAKEDIR}"
  NO_SET_AND_CHECK_MACRO
  NO_CHECK_REQUIRED_COMPONENTS_MACRO
)

write_basic_package_version_file(
  "${CMAKE_CURRENT_BINARY_DIR}/QmlHotReloaderConfigVersion.cmake"
  # # If not included, CMAKE_PROJECT_VERSION is used by default
  # VERSION ${CMAKE_PROJECT_VERSION}
  COMPATIBILITY SameMajorVersion
)

install(
  FILES
    "${CMAKE_CURRENT_BINARY_DIR}/QmlHotReloaderConfig.cmake"
    "${CMAKE_CURRENT_BINARY_DIR}/QmlHotReloaderConfigVersion.cmake"
  DESTINATION "${RELOADER_INSTALL_CMAKEDIR}"
  COMPONENT reloader
)

# if(INSTALL_QT)
#   # The use of "POST_*" ensures that the regular expression processes
#   # resolved libraries, which include their complete file paths. This
#   # allows us to install all Qt-related libraries, including those that
#   # don't have "Qt" in their name, by matching the "Qt/" directory
#   # present in the paths.
#   install(RUNTIME_DEPENDENCY_SET ReloaderDependencies
#     COMPONENT reloader
#     POST_EXCLUDE_REGEXES ".*" # First, exclude everything
#     POST_INCLUDE_REGEXES "Qt/.*" # Then, include only Qt libraries
#   )
# endif()



# We could use the following command to install the Qt libraries we
# are linking with:
#     install(IMPORTED_RUNTIME_ARTIFACTS Qt6::Core ...
#       COMPONENT reloader
#     )
# However, this requires manually specifying the libraries to install.
# The benefit of this method is that it does not require computing
# runtime dependencies, unlike the "install(RUNTIME_DEPENDENCY_SET ...
# )" command.



# Note: You do not need to install the QML sources to use QmlHotReloader, since
# everything is inside the library binary (using the Qt resource system). The
# only reason you might want to install the sources is to help the QML language
# server when you are developing in a project using QmlHotReloader.
#
# However, for this to actually work you will need a manual step in your
# consuming project. Just create a `.qmlls.ini` file at the root of your project
# with the content below
#
#     [General]
#     no-cmake-calls=false
#     buildDir="<path-to-your-build-folder>"
#     importPaths="<path-where-QmlHotReloader-was-installed>/qml/"
#
# With this, the QML language server will have all the necessary information for
# completions to work correctly.
# Note: This was tested with Qt 6.10.1. See this interesting ticket in Qt Bug Tracker
# https://qt-project.atlassian.net/browse/QTBUG-137199
# Other interesting tickets
# https://qt-project.atlassian.net/browse/QTBUG-141705
option(INSTALL_QML_SOURCES "Install QML source code to help the QML languiage server on consuming projects" ON)
if(INSTALL_QML_SOURCE)
  # Destination where the soruces will be installed (relative to CMAKE_INSTALL_PREFIX)
  set(_qml_sources_destination "qml/QmlHotReloader")

  install(
    FILES
      "${CMAKE_CURRENT_BINARY_DIR}/qmldir"
      "${CMAKE_CURRENT_BINARY_DIR}/qml_hot_reloader_reloader_lib.qmltypes"
    DESTINATION ${_qml_sources_destination}
    COMPONENT reloader
    PERMISSIONS OWNER_READ
                GROUP_READ
                WORLD_READ
  )

  install(
    DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/"
    DESTINATION ${_qml_sources_destination}
    COMPONENT reloader
    FILES_MATCHING REGEX ".*\\.qml$"
    PERMISSIONS OWNER_READ
                GROUP_READ
                WORLD_READ
  )
endif()
