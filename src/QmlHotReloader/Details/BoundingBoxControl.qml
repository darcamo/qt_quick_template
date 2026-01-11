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
    property bool showBoundingBox: false
    property color boundingBoxColor: "red"
    property alias text: checkBox.text

    implicitWidth: layout.implicitWidth
    implicitHeight: layout.implicitHeight

    RowLayout {
        id: layout
        anchors.fill: parent

        CheckBox {
            id: checkBox
            Synchronizer on checked {
                property alias source: root.showBoundingBox
            }
        }
        IconButton {
            source: "qrc:/icons/settings.svg"
            padding: 2
            size: 24
            onClicked: colorDialog.open()
            enabled: root.showBoundingBox

            ColorDialog {
                id: colorDialog
                onAccepted: root.boundingBoxColor = selectedColor
            }
        }
    }
}
