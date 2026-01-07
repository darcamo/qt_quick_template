# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

qt_add_executable(storybook_example main.cpp)
target_link_libraries(storybook_example
  PRIVATE
  QmlHotReloader::Components
  QmlHotReloader::QmlHotReloader
  QmlHotReloader::Assets
  Qt6::Quick
)

# The plugin created with qt_add_qml_module is a module library that is required
# during the runtime of the application. Since module libraries cannot be
# directly linked to an executable target in CMake, we explicitly declare a
# dependency between the executable target and the plugin. This guarantees that
# the plugin is built before the executable, ensuring it is available when the
# executable is run.
add_dependencies(storybook_example QmlHotReloader::QmlHotReloaderPlugin)

set_target_properties(storybook_example PROPERTIES FOLDER "app")

qt_add_qml_module(
  storybook_example
  URI
  app
  VERSION
  1.0
  # IMPORTS  # Add modules you import to help with linting
  # Components
  # QtQuick
  # QtQuick.Controls
  # QtQuick.Layouts
  DEPENDENCIES  # Add modules you import to help with linting and qmlls
  TARGET QmlHotReloader::Components
  TARGET QmlHotReloader::QmlHotReloader
  QML_FILES
  Main.qml
  TryCustomButton.qml
  TryIconButton.qml
)

# Add a compiler definition with the folder that has the `components` target. We
# can use this later to create a context property with this information, which
# allow us to specify the absolute paths of the components that we need, without
# actually hard-coding those paths in the source code.
#
# NOTE: This is getting the folder during build time.
target_compile_definitions(storybook_example PUBLIC
  COMPONENTS_FOLDER="${CMAKE_CURRENT_LIST_DIR}/../../qml/QmlHotReloaderComponents/"
)
target_compile_definitions(storybook_example PUBLIC
  STORYBOOK_FOLDER="${CMAKE_CURRENT_LIST_DIR}"
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1. If
# you are developing for iOS or macOS you should consider setting an explicit,
# fixed bundle identifier manually though.
set_target_properties(
  storybook_example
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
  TARGETS storybook_example
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT example
    EXCLUDE_FROM_ALL
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT example
    EXCLUDE_FROM_ALL
)
