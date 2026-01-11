
qt_add_library(qml_hot_reloader_utilities SHARED)
target_sources(qml_hot_reloader_utilities
  PRIVATE
    QmlTools/internal/helper_functions.cpp
  PUBLIC
  FILE_SET HEADERS
  FILES
    QmlTools/internal/helper_functions.h
)
target_link_libraries(qml_hot_reloader_utilities
  PUBLIC
  Qt::Core
)


add_library(QmlTools::Utilities ALIAS qml_hot_reloader_utilities)

install(
  TARGETS
    qml_hot_reloader_utilities
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT dev
)

install(
  TARGETS
    qml_hot_reloader_utilities
  LIBRARY
    DESTINATION ${CMAKE_INSTALL_LIBDIR}
    COMPONENT cli
)

