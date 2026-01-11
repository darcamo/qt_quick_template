# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

qt_add_executable(qml_hot_reloader
  main.cpp
)

target_link_libraries(qml_hot_reloader PRIVATE
  Qt6::Quick
  # components
  # componentsplugin
  QmlTools::HotReloader
  QmlTools::Utilities
)

qt_add_qml_module(
  qml_hot_reloader
  URI app
  VERSION 1.0
  DEPENDENCIES  # Add modules you import to help with linting and qmlls
    TARGET QmlTools::HotReloader
    TARGET QmlTools::Components
  QML_FILES
    Main.qml
  SOURCES
    AppPaths.h
    AppPaths.cpp
)

# The plugin created with qt_add_qml_module is a module library that is required
# during the runtime of the application. Since module libraries cannot be
# directly linked to an executable target in CMake, we explicitly declare a
# dependency between the executable target and the plugin. This guarantees that
# the plugin is built before the executable, ensuring it is available when the
# executable is run.
# add_dependencies(qml_hot_reloader QmlTools::HotReloaderPlugin)

install(
  TARGETS qml_hot_reloader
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
