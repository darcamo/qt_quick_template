

qt_add_library(assets)
qt_add_resources(ASSETS
    assets.qrc
)
target_sources(assets
    PRIVATE
    ${ASSETS}
)

# qt_add_resources(
#     appqt_quick_template "fonts"
#     PREFIX "/fonts"
#     FILES
#     fonts/Roboto-Regular.ttf
# )
