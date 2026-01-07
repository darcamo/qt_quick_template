// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

pragma ComponentBehavior: Bound

import QtQuick.Controls
import QtQml  // For the Qt object

import QmlHotReloader

ApplicationWindow {
    id: root

    width: 800
    height: 550

    minimumWidth: storyBook.implicitWidth
    minimumHeight: storyBook.implicitHeight

    visible: true
    title: qsTr("StoryBook")

    property var model: ["TryCustomButton.qml", "TryIconButton.qml"]

    StoryBook {
        id: storyBook
        model: root.model
        baseFolder: STORYBOOK_FOLDER
    }
}
