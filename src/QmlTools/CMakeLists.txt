# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

set(CMAKE_FOLDER "QmlTools")

# Internal utilities, not intended for users
add_subdirectory(internal_utilities)


add_subdirectory(Components)
add_subdirectory(HotReloader)
add_subdirectory(StoryBook)


# Export targets marked with "EXPORT qmltools_install_set" for outside projects
# to use them directly from the current project's build tree, without
# installation.
#
# However, this file is usually not included directly in consuming projects.
# This file is included in ReloaderConfig.cmake.in, which is used in a consuming
# project with the `find_package` call.
set(_cmake_files_install_dir "cmake")
install(
  EXPORT qmltools_install_set
  FILE QmlToolsTargets.cmake
  NAMESPACE QmlTools::
  DESTINATION "${_cmake_files_install_dir}"
  COMPONENT dev
)

configure_package_config_file(
  "${CMAKE_CURRENT_LIST_DIR}/QmlToolsConfig.cmake.in"
  "${CMAKE_CURRENT_BINARY_DIR}/QmlToolsConfig.cmake"
  INSTALL_DESTINATION "${_cmake_files_install_dir}"
  NO_SET_AND_CHECK_MACRO
  NO_CHECK_REQUIRED_COMPONENTS_MACRO
)

write_basic_package_version_file(
  "${CMAKE_CURRENT_BINARY_DIR}/QmlToolsConfigVersion.cmake"
  # # If not included, CMAKE_PROJECT_VERSION is used by default
  # VERSION ${CMAKE_PROJECT_VERSION}
  COMPATIBILITY SameMajorVersion
)

install(
  FILES
    "${CMAKE_CURRENT_BINARY_DIR}/QmlToolsConfig.cmake"
    "${CMAKE_CURRENT_BINARY_DIR}/QmlToolsConfigVersion.cmake"
  DESTINATION "${_cmake_files_install_dir}"
  COMPONENT dev
)

# if(INSTALL_QT)
#   # The use of "POST_*" ensures that the regular expression processes
#   # resolved libraries, which include their complete file paths. This
#   # allows us to install all Qt-related libraries, including those that
#   # don't have "Qt" in their name, by matching the "Qt/" directory
#   # present in the paths.
#   install(RUNTIME_DEPENDENCY_SET QmlToolsDependencies
#     COMPONENT dev
#     POST_EXCLUDE_REGEXES ".*" # First, exclude everything
#     POST_INCLUDE_REGEXES "Qt/.*" # Then, include only Qt libraries
#   )
# endif()



# We could use the following command to install the Qt libraries we
# are linking with:
#     install(IMPORTED_RUNTIME_ARTIFACTS Qt6::Core ...
#       COMPONENT dev
#     )
# However, this requires manually specifying the libraries to install.
# The benefit of this method is that it does not require computing
# runtime dependencies, unlike the "install(RUNTIME_DEPENDENCY_SET ...
# )" command.
