# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

# This will create a library target (since we have not created the
# qml_storybook_lib target yet)
qt_add_qml_module(
  # Name of the target that will be created
  # A "<name>plugin" target will also be created
  qml_hot_reloader_reloader_lib
  URI
    QmlTools.HotReloader # Must match the folder name containing this CMakeLists file
  VERSION
    1.0
  DEPENDENCIES  # Add modules you import to help with linting and qmlls
    TARGET QmlTools::Components
  SOURCES
    EngineUtils.h
    EngineUtils.cpp
    LiveFileProvider.h
    LiveFileProvider.cpp
  QML_FILES
    LivePreview.qml
    LivePreviewWithControls.qml
    AspectRatioWrapper.qml
    PreviewWindow.qml
    Details/BoundingBoxControl.qml
    Details/BackgroundControl.qml
)
target_sources(qml_hot_reloader_reloader_lib
  PRIVATE
    c++/QmlTools/HotReloader/init.cpp
  PUBLIC
  FILE_SET HEADERS
  FILES
    c++/QmlTools/HotReloader/init.h
  BASE_DIRS
    c++
)
target_link_libraries(qml_hot_reloader_reloader_lib
  PRIVATE
  QmlTools::Assets
)

add_library(QmlTools::HotReloader ALIAS qml_hot_reloader_reloader_lib)
add_library(QmlTools::HotReloaderPlugin
  ALIAS qml_hot_reloader_reloader_libplugin
)
set_target_properties(qml_hot_reloader_reloader_lib
  PROPERTIES
  EXPORT_NAME HotReloader
)

# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
install(
  TARGETS
  qml_hot_reloader_reloader_lib
  qml_hot_reloader_reloader_libplugin
  EXPORT qmltools_install_set
  RUNTIME_DEPENDENCY_SET
    # Create a dependency set we can use later to install dependencies
    QmlToolsDependencies
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT dev
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT dev
  ARCHIVE
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT dev
  FILE_SET HEADERS
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
    COMPONENT dev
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
    COMPONENT dev
    PERMISSIONS OWNER_READ
                GROUP_READ
                WORLD_READ
  )

  install(
    DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/"
    DESTINATION ${_qml_sources_destination}
    COMPONENT dev
    FILES_MATCHING REGEX ".*\\.qml$"
    PERMISSIONS OWNER_READ
                GROUP_READ
                WORLD_READ
  )
endif()
