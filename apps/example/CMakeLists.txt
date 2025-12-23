qt_add_executable(example main.cpp)
target_link_libraries(example
  PRIVATE
  components
  Reloader::Reloader
  assets
  Qt6::Quick
)
# Note that the plugin is needed during runtime. Because it is a
# module library, which cannot link the executable target directly
# with the plugin. We add this dependency here to make sure the
# pluginis is built before we try to (build and) run the executable
add_dependencies(example Reloader::ReloaderPlugin)

set_target_properties(example PROPERTIES FOLDER "app")

qt_add_qml_module(
  example
  URI
  app
  VERSION
  1.0
  # IMPORTS  # Add modules you import to help with linting
  # Components
  # QtQuick
  # QtQuick.Controls
  # QtQuick.Layouts
  DEPENDENCIES  # Add modules you import to help with linting and qmlls
  TARGET components
  TARGET Reloader::Reloader
  QML_FILES
  Main.qml
  BasePage.qml
  TryCustomButton.qml
  TryIconButton.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1. If
# you are developing for iOS or macOS you should consider setting an explicit,
# fixed bundle identifier manually though.
set_target_properties(
  example
  PROPERTIES
    # MACOSX_BUNDLE_GUI_IDENTIFIER com.example.example
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING
    ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)


# # https://doc.qt.io/qt-6/qtqml-tooling-qmlpreview.html
# # Need to add the "QT_QML_DEBUG" compiler definition to enable QML
# # debug for the "qmlpreview" feature in Qt creator to work.
# #
# # You also need to pass the command line option
# # "--qmljsdebugger=port:<some-port-number>"
# target_compile_definitions(example PUBLIC
#     $<$<CONFIG:Debug>:QT_QML_DEBUG>
# )


install(
  TARGETS example
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT apppackage
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT apppackage
)
