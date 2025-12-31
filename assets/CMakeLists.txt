# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

qt_add_library(qml_hot_reloader_assets STATIC)

qt_add_resources(
  qml_hot_reloader_assets "fonts"
  FILES
  fonts/Roboto-Regular.ttf
)

qt_add_resources(
  qml_hot_reloader_assets "icons"
  FILES
  icons/user.svg
  icons/settings.svg
)

add_library(QmlHotReloader::Assets ALIAS qml_hot_reloader_assets)
