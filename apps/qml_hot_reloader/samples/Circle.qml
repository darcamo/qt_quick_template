// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick

Rectangle {
    implicitWidth: 100
    implicitHeight: 100
    radius: width / 2
    color: "red"

    Text {
        anchors.centerIn: parent
        text: "%1 x %2".arg(parent.width).arg(parent.height)
    }
}
