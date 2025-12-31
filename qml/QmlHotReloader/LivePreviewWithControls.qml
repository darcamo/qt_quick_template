// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts

import QmlHotReloaderComponents

FocusScope {
    id: root

    property alias showBoundingBox: livePreview.showBoundingBox
    property alias boundingBoxColor: livePreview.boundingBoxColor
    property bool preserveAspectRatio: true
    property bool showControls: false
    property alias filePath: livePreview.filePath
    property alias item: livePreview.item

    implicitWidth: topLayout.implicitWidth
    implicitHeight: topLayout.implicitHeight

    signal fitRequested(int optimumWidth, int optimumHeight)
    signal loaded

    FileDialog {
        id: fileDialog
        onAccepted: root.filePath = selectedFile
    }

    RowLayout {
        id: topLayout
        anchors.fill: parent
        spacing: 15

        Item {
            id: previewParent

            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.alignment: Qt.AlignHCenter

            readonly property int originalWidth: livePreview.implicitWidth
            readonly property int originalHeight: livePreview.implicitHeight

            implicitWidth: originalWidth
            implicitHeight: originalHeight

            focus: true

            LivePreview {
                id: livePreview
                anchors.centerIn: parent

                filePath: root.filePath
                Binding {
                    id: widthBinder
                    target: livePreview
                    property: "width"
                    value: root.preserveAspectRatio ? Math.min(previewParent.width, previewParent.height * (previewParent.originalWidth / previewParent.originalHeight)) : previewParent.width
                }

                Binding {
                    id: heightBinder
                    target: livePreview
                    property: "height"
                    value: root.preserveAspectRatio ? Math.min(previewParent.height, previewParent.width * (previewParent.originalHeight / previewParent.originalWidth)) : previewParent.height
                }

                onLoaded: root.loaded()
            }
        }

        ColumnLayout {
            id: controlsLayout
            spacing: 20
            visible: root.showControls

            CustomButton {
                padding: 10
                text: "Open a QML file"
                Layout.alignment: Qt.AlignHCenter
                onClicked: livePreviewControl.openFileDialog()  // qmllint disable unqualified
            }

            ColumnLayout {
                CheckBox {
                    text: "Aspect Ratio"
                    checked: root.preserveAspectRatio
                    onCheckedChanged: root.preserveAspectRatio = checked
                }
                RowLayout {
                    CheckBox {
                        text: "Bounding Box"
                        checked: root.showBoundingBox
                        onCheckStateChanged: root.showBoundingBox = checked
                    }
                    IconButton {
                        source: "qrc:/icons/settings.svg"
                        padding: 2
                        size: 24
                        onClicked: colorDialog.open()
                        enabled: root.showBoundingBox
                    }
                }
                RowLayout {
                    Layout.alignment: Qt.AlignHCenter
                    CustomButton {
                        Layout.minimumWidth: 80
                        text: "Fit"
                        onClicked: root.fit()
                    }
                    CustomButton {
                        text: "Refresh"
                        onClicked: livePreview.refresh()
                    }
                }
            }
        }
    }

    ColorDialog {
        id: colorDialog
        onAccepted: root.boundingBoxColor = selectedColor
    }

    function toggleBoundingBox() {
        root.showBoundingBox = !root.showBoundingBox;
    }

    function toggleAspectRatio() {
        root.preserveAspectRatio = !root.preserveAspectRatio;
    }

    function toggleControls() {
        root.showControls = !root.showControls;
    }

    function openFileDialog() {
        fileDialog.open();
    }

    function fit() {
        fitRequested(root.implicitWidth, root.implicitHeight);
    }

    Keys.onPressed: event => {
        if (event.key === Qt.Key_B) {
            root.toggleBoundingBox();
        } else if (event.key === Qt.Key_A) {
            root.toggleAspectRatio();
        } else if (event.key === Qt.Key_O) {
            root.openFileDialog();
        } else if (event.key === Qt.Key_C) {
            root.toggleControls();
        }
    }
}
