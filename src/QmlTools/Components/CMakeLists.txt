# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

add_library(qml_hot_reloader_components STATIC)
qt_add_qml_module(
  # Name of the target that will be created (a "<name>plugin" target will also
  # be created)
  qml_hot_reloader_components
  URI
    QmlTools.Components
  VERSION
    1.0
  QML_FILES
    CustomButton.qml
    IconButton.qml
)

add_library(QmlTools::Components ALIAS qml_hot_reloader_components)

if(_IS_TOP_LEVEL)
  # Add a compiler definition with the folder that has the `components` target.
  # We can use this later to create a context property with this information,
  # which allow us to specify the absolute paths of the components that we need,
  # without actually hard-coding those paths in the source code.
  #
  # This is only useful in apps targets, which are only included if QmlTools is
  # the top level project (instead of being consumed in some other project)
  target_compile_definitions(qml_hot_reloader_components PUBLIC
    COMPONENTS_FOLDER="${CMAKE_CURRENT_LIST_DIR}"
  )
endif()

# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
install(
  TARGETS
    qml_hot_reloader_components
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT componentspackage
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT componentspackage
)
