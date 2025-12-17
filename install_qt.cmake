
# Install Qt components
message(STATUS "Qt files will be included in QML Reloader installation")
get_target_property(_Qt6CoreLibPath Qt6::Core IMPORTED_LOCATION)
# get_filename_component(QT_LIB_FOLDER ${_Qt6CoreLibPath} DIRECTORY)
# get_filename_component(QT_BASE_FOLDER ${QT_LIB_FOLDER}../ DIRECTORY)
# set(QT_PLUGIN_FOLDER ${QT_BASE_FOLDER}/plugins)
# set(QT_QML_FOLDER ${QT_BASE_FOLDER}/qml)


# Note: These "QT6_INSTALL_*" variables are populated after find_package for Qt
# succeed
set(QT_PLUGIN_FOLDER ${QT6_INSTALL_PREFIX}/${QT6_INSTALL_PLUGINS})
set(QT_QML_FOLDER ${QT6_INSTALL_PREFIX}/${QT6_INSTALL_QML})



# message(STATUS "Qt6_DIR: ${Qt6_DIR}")
# message(STATUS "_Qt6CoreLibPath: ${_Qt6CoreLibPath}")
# message(STATUS "QT_BASE_FOLDER: ${QT_BASE_FOLDER}")
# message(STATUS "QT_LIB_FOLDER: ${QT_LIB_FOLDER}")
# message(STATUS "QT_PLUGIN_FOLDER: ${QT_PLUGIN_FOLDER}")
# message(STATUS "QT_QML_FOLDER: ${QT_QML_FOLDER}")

# message(STATUS "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx")
# message(STATUS "QT6_INSTALL_PREFIX: ${QT6_INSTALL_PREFIX}")
# message(STATUS "QT6_INSTALL_QML: ${QT6_INSTALL_QML}")
# message(STATUS "QT6_INSTALL_PLUGINS: ${QT6_INSTALL_PLUGINS}")
# message(STATUS "QT6_INSTALL_LIBS: ${QT6_INSTALL_LIBS}")
# message(STATUS "QT6_INSTALL_BINS: ${QT6_INSTALL_BINS}")

install(DIRECTORY
  ${QT_PLUGIN_FOLDER}/platforms
  ${QT_PLUGIN_FOLDER}/platformthemes
  ${QT_PLUGIN_FOLDER}/xcbglintegrations
  ${QT_PLUGIN_FOLDER}/wayland-decoration-client
  ${QT_PLUGIN_FOLDER}/wayland-shell-integration
  ${QT_PLUGIN_FOLDER}/wayland-graphics-integration-client
  ${QT_PLUGIN_FOLDER}/imageformats
  DESTINATION "${CMAKE_INSTALL_LIBDIR}/qt6/plugins"
  COMPONENT cli
)
# install(DIRECTORY
#   ${QT_PLUGIN_FOLDER}
#   DESTINATION "."
# )
install(DIRECTORY
  ${QT_QML_FOLDER}/QtQuick
  DESTINATION "${CMAKE_INSTALL_LIBDIR}/qt6/qml"
  COMPONENT cli
)

