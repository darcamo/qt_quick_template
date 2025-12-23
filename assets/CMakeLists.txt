
qt_add_library(assets STATIC)

qt_add_resources(
  assets "fonts"
  # PREFIX "/fonts"
  FILES
  fonts/Roboto-Regular.ttf
)

qt_add_resources(
  assets "icons"
  # PREFIX "/icons"
  FILES
  icons/user.svg
  icons/settings.svg
)
