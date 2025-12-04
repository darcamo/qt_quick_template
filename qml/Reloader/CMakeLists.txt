
set(CMAKE_FOLDER "Reloader QML Module")

add_library(reloader STATIC)

# set(QT_QML_NO_CACHEGEN TRUE)
set(CMAKE_AUTOMOC ON)

qt_add_qml_module(
  reloader # Name of the target that will be created (a "<name>plugin" target
           # will also be created)
  URI
    Reloader # Must match the folder name containing this CMakeLists file
  VERSION
    1.0
  SOURCES
    EngineUtils.h
    EngineUtils.cpp
    LiveFileProvider.h
    LiveFileProvider.cpp
  QML_FILES
    LivePreview.qml
)

install(
  TARGETS
  reloader
  BUNDLE DESTINATION .
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
