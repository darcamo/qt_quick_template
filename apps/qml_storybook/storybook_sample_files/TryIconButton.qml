// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Qt.labs.synchronizer

import QmlTools.HotReloader
import QmlTools.StoryBook

BasePage {
    id: root

    filePath:  "IconButton.qml"  // qmllint disable unqualified
    // baseFolder: COMPONENTS_FOLDER  // qmllint disable unqualified
    baseFolder: StoryBookPaths.componentsFolder  // qmllint disable unqualified

    property int numClicked: 0
    property int padding: root.item ? root.item.padding : 0 // qmllint disable missing-property
    property int size: root.item ? root.item.size : 0 // qmllint disable missing-property
    property string iconLabel: "User"

    onLoaded: {
        item.source = Qt.binding(function () {
            return root.getIconPath(iconLabel);
        });

        // We need to use the `connect` method of a signal to connect it with a handler
        item.clicked.connect(() => {  // qmllint disable missing-property
            root.messagesTf.text = "The icon button was clicked %1 times (%2)".arg(++root.numClicked).arg(new Date().toTimeString());
        });

        item.padding = Qt.binding(function () {
            return root.padding;
        });
        item.size = Qt.binding(function () {
            return root.size;
        });
    }

    controls: ColumnLayout {

        RowLayout {
            Layout.fillWidth: true
            Label {
                text: "Padding: %1".arg(paddingControl.value)
            }

            Slider {
                id: paddingControl
                from: 0
                to: 50
                stepSize: 1
                enabled: root.item
                Layout.fillWidth: true
                Synchronizer on value {
                    property alias source: root.padding
                }
            }
        }
        RowLayout {
            Layout.fillWidth: true
            Label {
                text: "Size: %1".arg(sizeControl.value)
            }
            Slider {
                id: sizeControl
                from: 8
                to: 200
                stepSize: 1
                enabled: root.item
                Layout.fillWidth: true
                Synchronizer on value {
                    property alias source: root.size
                }
            }
        }
        ComboBox {
            Layout.fillWidth: true
            model: ["User", "Cog"]
            onActivated: root.iconLabel = currentText
        }
    }

    function getIconPath(label) {
        switch (label) {
        case "User":
            return "qrc:/icons/user.svg";
        case "Cog":
            return "qrc:/icons/settings.svg";
        }
        return "";
    }
}
