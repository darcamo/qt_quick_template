
# QmlTools

Some tools to help working with QML code.

The `qml_hot_reloader` application enables you to view and interact with QML files, similar to the `qml` tool provided
by Qt, but with the added benefit of automatic reloading when files are modified on disk. The `qml_storybook`
application allows creating a simple story book for QML components.

However, it's also possible to use the code here build your own hot reloader or storybook applications, where you can
also include C++ code, including linking with your own libraries.

## Installation

To install the package, follow these steps:

1. Clone this repository.
2. Run CMake to configure the project.
3. Build the project using your preferred build system.

Qt is the only dependency. If Qt is installed on your system, CMake should automatically find Qt6. If you installed Qt using the online installer, you may need to set the `CMAKE_PREFIX_PATH` variable to the Qt installation directory. For example, if Qt 6.10.1 is installed in your home directory, set `CMAKE_PREFIX_PATH` to `"~/Qt/6.10.1/gcc_64/"`.

After building, you can install the application and its library using `cmake --install`. Alternatively, use `cpack` to create and install a package.

Here are the steps to build and install the application to a custom location:

```bash
cmake . --preset release
cmake --build --preset release --target qml_hot_reloader
cmake --install <path-with-repo>/build/release/ --prefix <custom-install-prefix>
```

Add the `<custom-install-prefix>/bin` directory to your PATH environment variable to run `qml_hot_reloader` from anywhere. If you omit the `--prefix <custom-install-prefix>` option, you might need to use `sudo` for installation, since it will be installed in the default system folder.

To install a package instead, replace the `cmake --install` command with `cpack . -G=<desired-generator>` and install the generated package from the build directory.


### Installing Qt libraries

The `qml_hot_reloader` executable dynamically links to Qt libraries. To ensure the same Qt libraries are used at runtime as during the build, you may want to install the necessary Qt libraries. Modify the initial CMake command to set the `INSTALL_QT` variable to `ON`:

```bash
cmake . -DINSTALL_QT=ON --preset release
```

Then, build and install the application as previously described.


## Using `qml_hot_reloader`

To use `qml_hot_reloader` as a standalone application, run:

```bash
qml_hot_reloader <path-to-a-qml-file>
```

The QML file will automatically reload upon changes. To add directories to the QML engine path for component discovery, use the `-I <some-folder>` option, which can be specified multiple times for different folders.

For example, consider the following simple `Circle.qml` component:

```qml
import QtQuick

Rectangle {
    implicitWidth: 100
    implicitHeight: 100
    radius: width / 2
    color: "red"
}
```

You can view it using:

```bash
qml_hot_reloader full-path/Circle.qml
```

This command opens a window similar to the one below:

![preview-of-red-circle](screenshots/Circle-preview.png)

Any modifications to your `Circle.qml` file will be reflected immediately upon saving. The application provides several UI controls and keyboard shortcuts for interaction:

- Toggle preserving aspect ratio (shortcut is the `a` key)
- Toggle displaying a bounding boxes (shortcuts are the `b` and `w` keys)
- Toggle displaying a background (shortcut is the `g` key)
- Fit the window to the implicit size of your component (shortcut is the `f` key)
- Opening a different QML file (shortcut is the `o` key)
- Quit the application (shortcut is the `q` key)

You can resize the window to observe how your component adapts to size changes.


### Wrapping your QML component

To modify component properties, you can create a wrapper QML file that includes your custom component, sets the desired properties, and then pass this wrapper to the `qml_hot_reloader` instead of your original QML file. However, changes to your custom component won't trigger a reload., only changes to the wrapper file. To address this, use the `QmlTools.HotReloader` module's `LivePreview` component to load your component instead of including it directly.

For example, consider a `CustomButton` component with the following code:

```qml
import QtQuick.Controls
import QtQuick

AbstractButton {
    id: root
    padding: 10

    readonly property color gray: "#808080"
    readonly property color dimGray: "#696969"
    readonly property color lightGray: "#a9a9a9"

    background: Rectangle {
        color: (root.down || !root.enabled) ? root.lightGray : root.hovered ? root.dimGray : root.gray
        radius: 5
    }

    contentItem: Text {
        id: text
        text: root.text
        color: root.enabled ? "white" : "#eeeeee"

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}
```

The wrapper QML code could look like this:

```qml
import QmlTools.HotReloader
import QtQuick

Item {
    id: root

    implicitWidth: livePreview.implicitWidth
    implicitHeight: livePreview.implicitHeight

    property int numClicked: 0

    LivePreview {
        id: livePreview
        anchors.fill: parent
        filePath: "full-path/CustomButton.qml"
        onLoaded: {
            // `item` is the component loaded by the Livepreview
            item.text = Qt.binding(function () {
                return "Click-me\n(you clicked %1 times)".arg(root.numClicked);
            });;
            // We need to use the `connect` method of a signal to connect it with a handler
            item.clicked.connect(() => ++root.numClicked);
        }
    }
}
```

Ensure the `filePath` property of the `LivePreview` component contains the absolute path to your `CustomButton.qml`. Set component properties using JavaScript within the `onLoaded` handler of `LivePreview`. For simple cases, use:

```javascripta
item.<some-property> = some value;
```

To create a binding, such as between the button text and the `numClicked` property of the wrapper component, use `Qt.binding` (refer to the [Qt documentation](https://doc.qt.io/qt-6/qtqml-syntax-propertybinding.html) for more details). Handle signals using the `connect` method of the signal you wish to manage.



### Creating your own hot loader application

Alternatively, you can bypass the `qml_hot_reloader` application entirely and use the `LivePreview` component directly in your own application. This approach offers maximum flexibility, allowing you to create a custom application to preview components, add controls to modify component properties, and integrate with existing C++ code. You could even develop an application that serves as a storybook for your custom QML components. The `example` application in this repository demonstrates this concept, as shown in the screenshot below.

![preview-of-red-circle](screenshots/Example-application.png)


To use the `LivePreview` component, you must import the `QmlTools.HotReloader` module in your QML files. This can be achieved by linking your executable target with the `QmlTools::HotReloader` target. There are several ways to make this target available in your project. If you have already installed `qml_hot_reloader`, simply add `find_package(QmlHotReloader REQUIRED)` to your `CMakeLists.txt` file. If you installed it in a custom location, you may need to adjust the `CMAKE_PREFIX_PATH`. Alternatively, you can include this repository in your project by adding it as a git submodule or using CMake FetchContent. Then, use `add_subdirectory` to integrate it with your build. In either case, you will be able to link to the `QmlTools::HotReloader` target and import the `QmlTools.HotReloader` module in your QML files.


## Using `qml_storybook`

TODO

