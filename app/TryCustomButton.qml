import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import Reloader

BasePage {
    id: root

    filePath: "/home/darlan/git_files/qt_quick_template/qml/Components/CustomButton.qml"

    property int numClicked: 0

    onLoaded: {
        // Modify the property of the loaded component
        if (root.item) {
            item.text = Qt.binding(function () {
                return tf.text;
            });
            // We need to use the `connect` method of a signal
            item.clicked.connect(() => root.messagesTf.text = "The live button was clicked %1 times (%2)".arg(++root.numClicked).arg(new Date().toTimeString()));

            item.padding = Qt.binding(function () {
                return paddingControl.value;
            });
        }
    }

    controls: ColumnLayout {
        RowLayout {
            Label {
                text: "Padding: %1".arg(paddingControl.value)
            }
            Slider {
                id: paddingControl
                from: 0
                to: 30
                value: root.item ? item.padding : 0
                stepSize: 1
                enabled: root.item
            }
        }
        TextField {
            id: tf
            text: "Button Text"
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignBottom
        }
    }
}
