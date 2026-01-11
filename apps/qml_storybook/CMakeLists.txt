# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

add_library(qml_storybook_app_lib)

target_sources(qml_storybook_app_lib
  PRIVATE
    CommandLineParser.cpp
    Settings.cpp
    StoryBookApp.cpp
  PUBLIC
  FILE_SET HEADERS
  FILES
    Configuration.h
    CommandLineParser.h
    Settings.h
    StoryBookApp.h
)

target_link_libraries(qml_storybook_app_lib
  PUBLIC
  QmlTools::Components
  QmlTools::HotReloader
  QmlTools::StoryBook
  QmlTools::Assets
  QmlTools::Utilities
  Qt6::Quick
)

qt_add_executable(qml_storybook
  main.cpp
)
target_link_libraries(qml_storybook
  PRIVATE
  qml_storybook_app_lib
)

# The plugin created with qt_add_qml_module is a module library that is required
# during the runtime of the application. Since module libraries cannot be
# directly linked to an executable target in CMake, we explicitly declare a
# dependency between the executable target and the plugin. This guarantees that
# the plugin is built before the executable, ensuring it is available when the
# executable is run.
# add_dependencies(qml_storybook QmlTools::HotReloaderPlugin)

set_target_properties(qml_storybook PROPERTIES FOLDER "app")

qt_add_qml_module(
  qml_storybook
  URI app
  VERSION 1.0
  # IMPORTS  # Add modules you import to help with linting
  # Components
  # QtQuick
  # QtQuick.Controls
  # QtQuick.Layouts
  DEPENDENCIES  # Add modules you import to help with linting and qmlls
    TARGET QmlTools::Components
    TARGET QmlTools::HotReloader
  QML_FILES
    Main.qml
  # SOURCES
  #   StoryBookPaths.h
  #   StoryBookPaths.cpp
)

# target_compile_definitions(qml_storybook PUBLIC
#   STORYBOOK_FOLDER="${CMAKE_CURRENT_LIST_DIR}/storybook_files/"
# )

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1. If
# you are developing for iOS or macOS you should consider setting an explicit,
# fixed bundle identifier manually though.
set_target_properties(
  qml_storybook
  PROPERTIES
    # MACOSX_BUNDLE_GUI_IDENTIFIER com.example.example
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING
    ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)


# # https://doc.qt.io/qt-6/qtqml-tooling-qmlpreview.html
# # Need to add the "QT_QML_DEBUG" compiler definition to enable QML
# # debug for the "qmlpreview" feature in Qt creator to work.
# #
# # You also need to pass the command line option
# # "--qmljsdebugger=port:<some-port-number>"
# target_compile_definitions(example PUBLIC
#     $<$<CONFIG:Debug>:QT_QML_DEBUG>
# )


install(
  TARGETS qml_storybook
  RUNTIME_DEPENDENCY_SET
    # Create a dependency set we can use later to install dependencies
    QmlViewerDependencies
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT cli
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT cli
)

# Add tests subdirectory
add_subdirectory(tests)
