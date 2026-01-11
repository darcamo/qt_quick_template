# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

add_subdirectory(qml_hot_reloader)
add_subdirectory(qml_storybook)


# Install dependencies for running the cli apps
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
