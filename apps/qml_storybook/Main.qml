// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

pragma ComponentBehavior: Bound

import QtQuick.Controls
import QtQml  // For the Qt object

import QmlTools.StoryBook

ApplicationWindow {
    id: root

    width: 800
    height: 550

    minimumWidth: Math.min(storyBook.implicitWidth, 1000)
    minimumHeight: Math.min(storyBook.implicitHeight, 600)

    visible: true
    title: qsTr("StoryBook")

    property var model: StoryBookPaths.storyBookFiles

    StoryBook {
        id: storyBook
        model: root.model
        baseFolder: StoryBookPaths.storyBookFolder
    }
}
