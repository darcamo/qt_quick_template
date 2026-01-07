// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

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
        elide: Text.ElideRight
    }
}
