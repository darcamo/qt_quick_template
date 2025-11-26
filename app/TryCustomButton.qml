import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import Reloader

ApplicationWindow {
    id: root

    width: 640
    height: 480
    visible: true
    title: "Custom Button"

    ColumnLayout {
        anchors.fill: parent
        LivePreview {
            id: livePreview
            Layout.alignment: Qt.AlignHCenter

            // Note: It needs to be an absolute path
            filePath: "/home/darlan/git_files/qt_quick_template/qml/Components/CustomButton.qml"

            property string text: tf.text

            onLoaded: {
                // Modify the property of the loaded component
                if (livePreview.item) {
                    // livePreview.item.text = "The text";
                    item.text = Qt.binding(function () {
                        return livePreview.text; // This creates a binding to `dynamicText`
                    });
                }
            }
        }

        ColumnLayout {
            // text:
            Layout.fillWidth: true
            Layout.fillHeight: true
            TextField {
                id: tf
                text: "Button Text"
            }
        }
    }
}
