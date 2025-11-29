import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import Reloader

BasePage {
    id: root

    filePath: "/home/darlan/git_files/qt_quick_template/qml/Components/CustomButton.qml"

    onLoaded: {
        // Modify the property of the loaded component
        if (root.item) {
            item.text = Qt.binding(function () {
                return tf.text;
            });
            // We need to use the `connect` method of a signal
            item.clicked.connect(() => console.log("The live button was clicked"));

            item.padding = Qt.binding(function () {
                return paddingControl.value;
            });
        }
    }

    controls: ColumnLayout {
        anchors.right: parent.right

        RowLayout {
            Text {
                text: "Padding: %1".arg(paddingControl.value)
            }
            Slider {
                id: paddingControl
                from: 0
                to: 30
                value: 10
                stepSize: 1
            }
        }
        TextField {
            id: tf
            text: "Button Text"
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignBottom
        }
        Button {
            text: "Toggle Theme"
            onClicked: console.log("Theme was toggled")
            Layout.fillWidth: true
            // Layout.alignment: Qt.AlignTop
        }
        Text {
            text: "Item Dimensions: %1 x %2".arg(root.item.width).arg(root.item.height)
            Layout.alignment: Qt.AlignTop
        }
    }
}
