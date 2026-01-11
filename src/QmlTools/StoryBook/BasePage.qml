// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import QmlTools.HotReloader

Item {
    id: root

    implicitWidth: topLayout.implicitWidth
    implicitHeight: topLayout.implicitHeight

    // Make the item size expand with the available space
    property bool expandItem: false

    visible: true

    // Note: The value set in `filePath` needs to be an absolute path
    required property string filePath
    property string baseFolder: ""

    property alias enableItem: livePreview.enableItem
    property alias showBox: livePreview.showBoundingBox
    property alias messagesTf: messagesTf
    property alias preserveAspectRatio: livePreview.preserveAspectRatio
    property alias showBackground: livePreview.showBackground
    property alias backgroundColor: livePreview.backgroundColor

    readonly property alias item: livePreview.item
    property alias livePreview: livePreview

    property Item controls: null

    signal loaded

    ColumnLayout {
        id: topLayout
        anchors.fill: parent
        RowLayout {
            id: rowLayout
            Layout.fillWidth: true

            ColumnLayout {
                Layout.alignment: Qt.AlignHCenter
                LivePreview {
                    id: livePreview
                    Layout.alignment: Qt.AlignHCenter
                    Layout.fillWidth: root.expandItem
                    Layout.fillHeight: root.expandItem

                    Layout.maximumWidth: root.width - controlsParent.implicitWidth - rowLayout.spacing

                    enabled: root.enableItem

                    filePath: root.filePath
                    baseFolder: root.baseFolder

                    onLoaded: root.loaded()
                }
                Label {
                    // qmllint disable missing-property
                    text: livePreview.item ? "Dimensions: %1x %2".arg(livePreview.item.width).arg(livePreview.item.height) : "Invalid Component"
                    // qmllint enable missing-property
                }
            }

            Item {
                id: controlsParent
                Layout.fillWidth: !root.expandItem
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignRight

                implicitHeight: childrenRect.height
                implicitWidth: childrenRect.width
            }

            Component.onCompleted: {
                if (root.controls) {
                    root.controls.parent = controlsParent;
                    root.controls.anchors.right = controlsParent.right;
                    root.controls.anchors.verticalCenter = controlsParent.verticalCenter;
                }
            }
        }

        Item {
            Layout.preferredWidth: 10
            Layout.preferredHeight: 10
            Layout.fillHeight: true
        }

        RowLayout {
            Layout.fillWidth: true
            Label {
                text: "Messages"
            }
            TextArea {
                id: messagesTf
                Layout.fillWidth: true
                readOnly: true
            }
        }
    }
}
