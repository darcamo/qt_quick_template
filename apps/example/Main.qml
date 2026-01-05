// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import QmlHotReloader

ApplicationWindow {
    id: root

    width: 600
    height: 350

    visible: true
    title: qsTr("StoryBook")

    property var model: [Qt.resolvedUrl("TryCustomButton.qml"), Qt.resolvedUrl("TryIconButton.qml")]

    StoryBook {
        id: storyBook
        model: root.model
        onPageChanged: timer.restart()
    }

    function adjustSize() {
        const optimumWidth = storyBook.implicitWidth + root.leftPadding + root.rightPadding;
        if (root.width < optimumWidth) {
            root.width = optimumWidth;
        }
        const optimumHeight = storyBook.implicitHeight + root.topPadding + root.bottomPadding;
        if (root.height < optimumHeight) {
            root.height = optimumHeight;
        }
    }

    Timer {
        id: timer
        interval: 10
        running: true
        repeat: false
        onTriggered: root.adjustSize()
    }

    onWidthChanged: {
        adjustSize();
    }

    onHeightChanged: {
        adjustSize();
    }
}
