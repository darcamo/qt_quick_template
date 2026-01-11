# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

# Note: If the "qml_hot_reloader_components" library target is a shared library,
# then a "qml_hot_reloader_componentsplugin" target will also be defined as a
# "module library". The means that the "qml_hot_reloader_componentsplugin"
# library is a plugin that cannot be linked with the application. It will be
# loaded during runtime with dlopen. That is, the executable target MUST LINK
# only with the "qml_hot_reloader_components" shared library.
#
# On the other hand, if "qml_hot_reloader_components" is a static library, then
# the executable target must link with both the "qml_hot_reloader_components"
# and
add_library(qml_hot_reloader_components STATIC)

set(CMAKE_FOLDER "Components QML Module")

qt_add_qml_module(
  # Name of the target that will be created (a "<name>plugin" target will also
  # be created)
  qml_hot_reloader_components
  URI
  QmlHotReloaderComponents
  VERSION
  1.0
  QML_FILES
  CustomButton.qml
  IconButton.qml
)

add_library(QmlHotReloader::Components ALIAS qml_hot_reloader_components)

if(_IS_TOP_LEVEL)
  # Add a compiler definition with the folder that has the `components` target.
  # We can use this later to create a context property with this information,
  # which allow us to specify the absolute paths of the components that we need,
  # without actually hard-coding those paths in the source code.
  #
  # This is only useful in apps targets, which are only included if
  # QMLHotReloader is the top level project (instead of being consumed in some
  # other project)
  target_compile_definitions(qml_hot_reloader_components PUBLIC
    COMPONENTS_FOLDER="${CMAKE_CURRENT_LIST_DIR}"
  )
endif()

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
