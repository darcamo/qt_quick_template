# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

# This will create a library target (since we have not created the
# qml_storybook_lib target yet)
qt_add_qml_module(
    # Name of the target that will be created (a "<name>plugin" target will also
  # be created)
  qml_storybook_lib
  URI
    QmlTools.StoryBook
  VERSION
    1.0
  DEPENDENCIES
    TARGET QmlTools::HotReloader
  SOURCES
    StoryBookPaths.h
    StoryBookPaths.cpp
  QML_FILES
    StoryBook.qml
    BasePage.qml
)
# We add C++ sources that we can use on the C++ side separated with
# target_sources to benefit from the FILE_SET feature
target_sources(qml_storybook_lib
  PRIVATE
    c++/QmlTools/StoryBook/Context.cpp
  PUBLIC
  FILE_SET HEADERS
  FILES
    c++/QmlTools/StoryBook/Context.h
  BASE_DIRS
    c++
)
# target_link_libraries(qml_storybook_lib
#   PRIVATE
#     Qt::Core
#     Qt::Qml
# )

add_library(QmlTools::StoryBook ALIAS qml_storybook_lib)
add_library(QmlTools::StoryBookPlugin ALIAS qml_storybook_libplugin)
set_target_properties(qml_storybook_lib
  PROPERTIES
    EXPORT_NAME StoryBook
)

# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
install(
  TARGETS
    qml_storybook_lib
    qml_storybook_libplugin
  EXPORT qmltools_install_set
  RUNTIME_DEPENDENCY_SET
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
    qml_storybook_lib
    qml_storybook_libplugin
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

if(INSTALL_QML_SOURCE)
  set(_qml_sources_destination "qml/QmlStoryBook")

  install(
    FILES
      "${CMAKE_CURRENT_BINARY_DIR}/qmldir"
      "${CMAKE_CURRENT_BINARY_DIR}/qml_storybook_lib.qmltypes"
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
