
set(CMAKE_FOLDER "Reloader QML Module")

# set(QT_QML_NO_CACHEGEN TRUE)
set(CMAKE_AUTOMOC ON)

# set_source_files_properties(LivePreview.qml Circle.qml
#                             PROPERTIES QT_QML_SKIP_CACHEGEN ON)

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
