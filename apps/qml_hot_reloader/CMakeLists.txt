# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

qt_add_executable(qml_hot_reloader
  main.cpp
)

target_link_libraries(qml_hot_reloader PRIVATE
  Qt6::Quick
  # components
  # componentsplugin
  QmlHotReloader::QmlHotReloader
)

qt_add_qml_module(
  qml_hot_reloader
  URI
  app
  VERSION
  1.0
  DEPENDENCIES  # Add modules you import to help with linting and qmlls
  TARGET QmlHotReloader::QmlHotReloader
  TARGET QmlHotReloader::Components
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
add_dependencies(qml_hot_reloader QmlHotReloader::QmlHotReloaderPlugin)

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

if(INSTALL_QT)
  # Note that qt.conf specifies a custom Prefix for Qt, but we only need this
  # custom prefix when we are installing Qt alongside the qml_hot_reloader
  # application
  install(FILES
    qt.conf
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT cli
  )

  install(RUNTIME_DEPENDENCY_SET QmlViewerDependencies
    COMPONENT cli
    POST_EXCLUDE_REGEXES ".*" # First, exclude everything
    POST_INCLUDE_REGEXES "Qt/.*" # Then, include only Qt libraries
  )
endif()
