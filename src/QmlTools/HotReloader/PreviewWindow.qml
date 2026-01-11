// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick
import QtQuick.Controls

import QmlTools.HotReloader

ApplicationWindow {
    id: root

    readonly property int implicitWidth: topItem.implicitWidth + leftPadding + rightPadding
    readonly property int implicitHeight: topItem.implicitHeight + topPadding + bottomPadding

    minimumWidth: implicitWidth
    minimumHeight: implicitHeight

    property int padding: 5

    title: getFileNameWithoutPath(root.filePath)

    leftPadding: padding
    rightPadding: padding
    topPadding: padding
    bottomPadding: padding

    property string filePath
    property string baseFolder
    property alias item: livePreviewControl.item

    signal loaded

    Item {
        id: topItem
        anchors.fill: parent
        implicitWidth: livePreviewControl.implicitWidth
        implicitHeight: livePreviewControl.implicitHeight

        LivePreviewWithControls {
            id: livePreviewControl
            anchors.fill: parent

            filePath: root.filePath
            baseFolder: root.baseFolder
            preserveAspectRatio: true

            focus: true

            onFitRequested: root.fit()

            showControls: true

            onLoaded: {
                root.loaded();
            }
        }

        Keys.onPressed: event => {
            if (event.key === Qt.Key_Q) {
                Qt.quit();
            } else if (event.key === Qt.Key_F) {
                root.fit();
            }
        }
    }

    function fit() {
        root.width = root.implicitWidth;
        root.height = root.implicitHeight;
    }

    function getFileNameWithoutPath(full_filename) {
        return full_filename.split('/').pop();
    }
}
