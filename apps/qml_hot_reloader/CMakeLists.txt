
qt_add_executable(qml_hot_reloader
  main.cpp
)

target_link_libraries(qml_hot_reloader PRIVATE
  Qt6::Quick
  # components
  # componentsplugin
  Reloader::Reloader
)

qt_add_qml_module(
  qml_hot_reloader
  URI
  app
  VERSION
  1.0
  DEPENDENCIES  # Add modules you import to help with linting and qmlls
  TARGET Reloader::Reloader
  TARGET components
  QML_FILES
  Main.qml
  SOURCES
  AppPaths.h
  AppPaths.cpp
)


install(
  TARGETS qml_hot_reloader
  RUNTIME_DEPENDENCY_SET
    # Create a dependency set we can use later to install dependencies
    QmlViewerDependencies
  BUNDLE DESTINATION .
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT cli
  RUNTIME
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT cli
)

if(INSTALL_QT)
  install(FILES
    qt.conf
    DESTINATION ${CMAKE_INSTALL_BINDIR}
    COMPONENT cli
  )

  install(RUNTIME_DEPENDENCY_SET QmlViewerDependencies
    COMPONENT cli
    POST_EXCLUDE_REGEXES ".*" # First, exclude everything
    POST_INCLUDE_REGEXES "Qt/.*" # Then, include only Qt libraries
  )
endif()
