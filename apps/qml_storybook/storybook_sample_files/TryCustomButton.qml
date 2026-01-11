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

    filePath: "CustomButton.qml" // qmllint disable unqualified
    // baseFolder: COMPONENTS_FOLDER // qmllint disable unqualified
    baseFolder: StoryBookPaths.componentsFolder
    

    property int numClicked: 0
    property string buttonText: "Button Text"
    property int buttonPadding: root.item ? root.item.padding : 0 // qmllint disable missing-property

    onLoaded: {
        // Modify the property of the loaded component
        if (root.item) {
            item.text = Qt.binding(function () {
                return root.buttonText;
            });
            // We need to use the `connect` method of a signal to connect it with a handler
            item.clicked.connect(() => root.messagesTf.text = "The live button was clicked %1 times (%2)".arg(++root.numClicked).arg(new Date().toTimeString())); // qmllint disable missing-property

            item.padding = Qt.binding(function () {
                return root.buttonPadding;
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
                value: root.item ? root.item.padding : 0  // qmllint disable missing-property
                stepSize: 1
                enabled: root.item
                Synchronizer on value {
                    property alias source: root.buttonPadding
                }
            }
        }
        TextField {
            id: tf
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignBottom
            Synchronizer on text {
                property alias source: root.buttonText
            }
        }
    }
}
