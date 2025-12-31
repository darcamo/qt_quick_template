// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick
import QtQuick.Controls
import QmlHotReloader

ApplicationWindow {
    id: root

    readonly property int implicitWidth: topItem.implicitWidth + leftPadding + rightPadding
    readonly property int implicitHeight: topItem.implicitHeight + topPadding + bottomPadding

    property int padding: 5

    visible: true
    title: getFileNameWithoutPath(root.filePath)

    leftPadding: padding
    rightPadding: padding
    topPadding: padding
    bottomPadding: padding

    property string filePath: AppPaths.filePath

    Item {
        id: topItem
        anchors.fill: parent
        implicitWidth: livePreviewControl.implicitWidth
        implicitHeight: livePreviewControl.implicitHeight

        LivePreviewWithControls {
            id: livePreviewControl
            anchors.fill: parent

            filePath: root.filePath
            focus: true

            onFitRequested: (w, h) => {
                root.fit(w, h);
            }

            showControls: true

            onShowControlsChanged: {
                root.adjustSize();
            }
        }

        Keys.onPressed: event => {
            if (event.key === Qt.Key_Q) {
                Qt.quit();
            } else if (event.key === Qt.Key_F) {
                root.fit(topItem.implicitWidth, topItem.implicitHeight);
            }
        }
    }

    function fit(w, h) {
        width = w;
        height = h;
    }

    function getFileNameWithoutPath(full_filename) {
        return full_filename.split('/').pop();
    }

    // Make sure the size of the window is large enough to contain the content
    function adjustSize() {
        if (root.width < root.implicitWidth) {
            root.width = root.implicitWidth;
        }
        if (root.height < root.implicitHeight) {
            root.height = root.implicitHeight;
        }
    }

    onWidthChanged: {
        adjustSize();
    }

    onHeightChanged: {
        adjustSize();
    }

    // Component.onCompleted: {
    //     width = root.implicitWidth;
    //     height = root.implicitHeight;
    // }
}
