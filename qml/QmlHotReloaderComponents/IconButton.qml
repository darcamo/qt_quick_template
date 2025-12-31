// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick.Controls
import QtQuick

AbstractButton {
    id: root
    padding: 8

    implicitWidth: vi.implicitWidth
    implicitHeight: vi.implicitHeight

    property int size: 56
    property alias source: vi.source

    property color hoverColor: "lightblue"
    property color activetedColor: "skyblue"
    property color disabledColor: "gray"

    width: size
    height: size

    contentItem: Image {
        id: vi
        sourceSize.width: root.size
        sourceSize.height: root.size
        opacity: root.enabled ? 1.0 : 0.5
    }

    background: Rectangle {
        anchors.fill: parent
        color: root.enabled ? (root.down ? root.activetedColor : root.hovered ? root.hoverColor : "transparent" ) : "transparent"
        radius: width / 2
    }
}
