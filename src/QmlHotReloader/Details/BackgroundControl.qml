// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs

import Qt.labs.synchronizer

import QmlHotReloaderComponents

Item {
    id: root
    property bool showBackground: false
    property color backgroundColor: "red"
    property string text: "Background"

    implicitWidth: layout.implicitWidth
    implicitHeight: layout.implicitHeight

    RowLayout {
        id: layout
        anchors.fill: parent

        CheckBox {
            id: checkBox
            text: root.text
            Synchronizer on checked {
                property alias source: root.showBackground
            }
        }
        IconButton {
            source: "qrc:/icons/settings.svg"
            padding: 2
            size: 24
            onClicked: colorDialog.open()
            enabled: root.showBackground

            ColorDialog {
                id: colorDialog
                onAccepted: root.backgroundColor = selectedColor
                options: ColorDialog.ShowAlphaChannel
            }
        }
    }
}
