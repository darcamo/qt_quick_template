
# Note: If the "components" library target is a shared library, then a
# "componentsplugin" target will also be defined as a "module
# library". The means that the "componentsplugin" library is a plugin
# that must be not linked with the application and that it will be
# loaded during runtime with dlopen. That is, the executable target
# MUST LINK only with the "components" shared library.
#
# On the other hand, if "components" is a static library, then the executable
# target must link with both the "components" and
add_library(components STATIC)

set(CMAKE_FOLDER "Components QML Module")

qt_add_qml_module(
  # Name of the target that will be created (a "<name>plugin" target will also
  # be created)
  components
  URI
  Components  # Must match the folder name containing this CMakeLists file
  VERSION
  1.0
  # # If you specify a prefix, you will need to add it to QML import path
  # RESOURCE_PREFIX
  # my-modules-prefix
  # IMPORTS
  # OPTIONAL_IMPORTS  # Add here other modules you import helps with linting
  # QtQuick
  QML_FILES
  CustomButton.qml
  IconButton.qml
)

# Adds this folder as a compiler definition in the `components`
# target. We can use this later to create a context property with this
# information, which allow us to specify the absolute paths of the
# components that we need, without actually hard-coding those paths in
# the source code.
target_compile_definitions(components PUBLIC
    COMPONENTS_FOLDER="${CMAKE_CURRENT_SOURCE_DIR}"
)

install(
  TARGETS
  components
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT componentspackage
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT componentspackage
)
