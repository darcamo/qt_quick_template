
# Note: If the "components" library target is a shared library, then a
# "componentsplugin" target will also be defined as a "module
# library". The means that the "componentsplugin" library is a plugin
# that must be not linked with the application and that it will be
# loaded during runtime with dlopen. That is, the executable target
# MUST LINK only with the "components" shared library.
#
# On the other hand, if "components" is a static library, then the executable target must link with both the "components" and 
# add_library(components STATIC)

set(CMAKE_FOLDER "Components QML Module")

qt_add_qml_module(
  components  # Name of the target that will be created (a "<name>plugin" target will also be created)
  URI
  Components  # Must match the folder name containing this CMakeLists file
  VERSION
  1.0
  # RESOURCE_PREFIX  # If you specify a prefix, you will need to add it to QML import path
  # my-modules-prefix
  # IMPORTS
  # OPTIONAL_IMPORTS  # Add here other modules you import helps with linting
  # QtQuick
  QML_FILES
  CustomButton.qml
  IconButton.qml
)

install(
  TARGETS
  components
  BUNDLE DESTINATION .
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
