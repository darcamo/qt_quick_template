# Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
# SPDX-License-Identifier: MIT

# Find Qt6 Test module
find_package(Qt6 REQUIRED COMPONENTS Test)

# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
# Create the Settings test executable
qt_add_executable(qml_storybook_settings_test
  SettingsTest.h
  SettingsTest.cpp
)
target_link_libraries(qml_storybook_settings_test
  PRIVATE
    qml_storybook_app_lib
    Qt6::Test
)
# Add the test to CTest
add_test(NAME SettingsTest COMMAND qml_storybook_settings_test)

# Set test properties
set_target_properties(qml_storybook_settings_test PROPERTIES
  FOLDER "tests"
)
# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
# Create the CommandLineParser test executable
qt_add_executable(qml_storybook_commandlineparser_test
  CommandLineParserTest.h
  CommandLineParserTest.cpp
)

# Link against Qt6::Test and other required libraries
target_link_libraries(qml_storybook_commandlineparser_test
  PRIVATE
    qml_storybook_app_lib
    Qt6::Test
)

# Add the test to CTest
add_test(NAME CommandLineParserTest COMMAND qml_storybook_commandlineparser_test)

# Set test properties
set_target_properties(qml_storybook_commandlineparser_test PROPERTIES
  FOLDER "tests"
)
# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
