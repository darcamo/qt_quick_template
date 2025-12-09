set(CMAKE_FOLDER "Reloader QML Module")

add_library(reloader_lib SHARED)
target_sources(reloader_lib
  PRIVATE
    c++/Reloader/Reloader.cpp
  PUBLIC
  FILE_SET HEADERS
  FILES
    c++/Reloader/Reloader.h
  BASE_DIRS
    c++
)

# set(QT_QML_NO_CACHEGEN TRUE)
set(CMAKE_AUTOMOC ON)
include(CMakePackageConfigHelpers)

set(RELOADER_INSTALL_CMAKEDIR "cmake")

qt_add_qml_module(
  reloader_lib # Name of the target that will be created (a
               # "<name>plugin" target will also be created)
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

add_library(Reloader::Reloader ALIAS reloader_lib)
add_library(Reloader::ReloaderPlugin ALIAS reloader_libplugin)
set_target_properties(reloader_lib PROPERTIES EXPORT_NAME Reloader)

install(
  TARGETS
  reloader_lib
  reloader_libplugin
  EXPORT reloader_install
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT reloader
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT reloader
  ARCHIVE
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT reloader
  FILE_SET HEADERS
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
    COMPONENT reloader
)

install(
  EXPORT reloader_install
  COMPONENT reloader
  FILE ReloaderTargets.cmake
  NAMESPACE Reloader::
  DESTINATION "${RELOADER_INSTALL_CMAKEDIR}"
)

configure_package_config_file(
  "${CMAKE_CURRENT_LIST_DIR}/ReloaderConfig.cmake.in"
  "${CMAKE_CURRENT_BINARY_DIR}/ReloaderConfig.cmake"
  INSTALL_DESTINATION "${RELOADER_INSTALL_CMAKEDIR}"
)

write_basic_package_version_file(
  "${CMAKE_CURRENT_BINARY_DIR}/ReloaderConfigVersion.cmake"
  VERSION 1.0
  COMPATIBILITY SameMajorVersion
)

install(
  FILES
    "${CMAKE_CURRENT_BINARY_DIR}/ReloaderConfig.cmake"
    "${CMAKE_CURRENT_BINARY_DIR}/ReloaderConfigVersion.cmake"
  DESTINATION "${RELOADER_INSTALL_CMAKEDIR}"
  COMPONENT reloader
)

# Export targets or packages for outside projects to use them directly
# from the current project's build tree, without installation. This
# will essentially copy the `ReloaderTargets.cmake` to the build
# folder.
export(
  EXPORT reloader_install
  FILE "${CMAKE_CURRENT_BINARY_DIR}/ReloaderTargets.cmake"
  NAMESPACE Reloader::
)
