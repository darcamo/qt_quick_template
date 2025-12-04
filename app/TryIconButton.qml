import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Qt.labs.synchronizer

import Reloader

BasePage {
    id: root

    filePath: "/home/darlan/git_files/qt_quick_template/qml/Components/IconButton.qml"

    property int numClicked: 0

    onLoaded: {
        item.source = "qrc:/icons/user.svg";

        // We need to use the `connect` method of a signal
        item.clicked.connect(() => {
            root.messagesTf.text = "The icon button was clicked %1 times (%2)".arg(++root.numClicked).arg(new Date().toTimeString());
        });
        item.padding = Qt.binding(function () {
            return paddingControl.value;
        });
    }

    controls: ColumnLayout {

        RowLayout {
            Label {
                text: "Padding: %1".arg(paddingControl.value)
            }

            Slider {
                id: paddingControl
                from: 0
                to: 50
                value: root.item ? root.item.padding : 0
                stepSize: 1
                enabled: root.item
            }
        }
    }
}
