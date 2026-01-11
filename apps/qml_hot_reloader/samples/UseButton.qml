// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QmlTools.HotReloader
import QtQuick

Item {
    id: root

    implicitWidth: livePreview.implicitWidth
    implicitHeight: livePreview.implicitHeight

    property int numClicked: 0

    LivePreview {
        id: livePreview
        anchors.fill: parent
        filePath: "/home/moreirad/git_files/qml_hot_reloader/src/QmlTools/Components/CustomButton.qml"
        onLoaded: {
            // `item` is the component loaded by the Livepreview
            item.text = Qt.binding(function () {
                return "Click-me\n(you clicked %1 times)".arg(root.numClicked);
            });
            // We need to use the `connect` method of a signal to connect it with a handler
            item.clicked.connect(() => ++root.numClicked); // qmllint disable missing-property
        }
    }
}
