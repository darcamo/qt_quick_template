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
  # Name of the target that will be created
  # A "<name>plugin" target will also be created
  reloader_lib
  URI
    Reloader # Must match the folder name containing this CMakeLists file
  VERSION
    1.0
  DEPENDENCIES  # Add modules you import to help with linting and qmlls
    TARGET components
  SOURCES
    EngineUtils.h
    EngineUtils.cpp
    LiveFileProvider.h
    LiveFileProvider.cpp
  QML_FILES
    LivePreview.qml
    LivePreviewWithControls.qml
)
target_link_libraries(reloader_lib PRIVATE assets)


add_library(Reloader::Reloader ALIAS reloader_lib)
add_library(Reloader::ReloaderPlugin ALIAS reloader_libplugin)
set_target_properties(reloader_lib PROPERTIES EXPORT_NAME Reloader)

install(
  TARGETS
  reloader_lib
  reloader_libplugin
  EXPORT reloader_install
  RUNTIME_DEPENDENCY_SET
    # Create a dependency set we can use later to install dependencies
    ReloaderDependencies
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
  TARGETS
  reloader_lib
  reloader_libplugin
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT cli
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT cli
  ARCHIVE
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT cli
  FILE_SET HEADERS
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
    COMPONENT cli
)

# Export targets or packages for outside projects to use them directly
# from the current project's build tree, without installation.
# However, this file is usually not included directly in consuming
# projects. This file is included in ReloaderConfig.cmake.in, which is
# used in a consuming project with `find_package` call.
install(
  EXPORT reloader_install
  FILE ReloaderTargets.cmake
  NAMESPACE Reloader::
  DESTINATION "${RELOADER_INSTALL_CMAKEDIR}"
  COMPONENT reloader
)

configure_package_config_file(
  "${CMAKE_CURRENT_LIST_DIR}/ReloaderConfig.cmake.in"
  "${CMAKE_CURRENT_BINARY_DIR}/ReloaderConfig.cmake"
  INSTALL_DESTINATION "${RELOADER_INSTALL_CMAKEDIR}"
  NO_SET_AND_CHECK_MACRO
  NO_CHECK_REQUIRED_COMPONENTS_MACRO
)

write_basic_package_version_file(
  "${CMAKE_CURRENT_BINARY_DIR}/ReloaderConfigVersion.cmake"
  # # If not included, CMAKE_PROJECT_VERSION is used by default
  # VERSION ${CMAKE_PROJECT_VERSION}
  COMPATIBILITY SameMajorVersion
)

install(
  FILES
    "${CMAKE_CURRENT_BINARY_DIR}/ReloaderConfig.cmake"
    "${CMAKE_CURRENT_BINARY_DIR}/ReloaderConfigVersion.cmake"
  DESTINATION "${RELOADER_INSTALL_CMAKEDIR}"
  COMPONENT reloader
)

# if(INSTALL_QT)
#   # The use of "POST_*" ensures that the regular expression processes
#   # resolved libraries, which include their complete file paths. This
#   # allows us to install all Qt-related libraries, including those that
#   # don't have "Qt" in their name, by matching the "Qt/" directory
#   # present in the paths.
#   install(RUNTIME_DEPENDENCY_SET ReloaderDependencies
#     COMPONENT reloader
#     POST_EXCLUDE_REGEXES ".*" # First, exclude everything
#     POST_INCLUDE_REGEXES "Qt/.*" # Then, include only Qt libraries
#   )
# endif()



# We could use the following command to install the Qt libraries we
# are linking with:
#     install(IMPORTED_RUNTIME_ARTIFACTS Qt6::Core ...
#       COMPONENT reloader
#     )
# However, this requires manually specifying the libraries to install.
# The benefit of this method is that it does not require computing
# runtime dependencies, unlike the "install(RUNTIME_DEPENDENCY_SET ...
# )" command.
