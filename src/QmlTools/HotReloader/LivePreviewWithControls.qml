// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts

import Qt.labs.synchronizer

import QmlTools.Components
import QmlTools.HotReloader.Details

FocusScope {
    id: root

    property alias enableItem: livePreview.enableItem
    property alias showBoundingBox: livePreview.showBoundingBox
    property alias showWrapperBoundingBox: livePreview.showWrapperBoundingBox
    property alias boundingBoxColor: livePreview.boundingBoxColor
    property alias wrapperBoundingBoxColor: livePreview.wrapperBoundingBoxColor
    property alias preserveAspectRatio: livePreview.preserveAspectRatio
    property bool showControls: false
    property alias showBackground: livePreview.showBackground
    property alias backgroundColor: livePreview.backgroundColor

    property alias filePath: livePreview.filePath
    property alias baseFolder: livePreview.baseFolder
    property alias item: livePreview.item

    implicitWidth: topLayout.implicitWidth
    implicitHeight: topLayout.implicitHeight

    signal fitRequested(int optimumWidth, int optimumHeight)
    signal loaded

    FileDialog {
        id: fileDialog
        onAccepted: {
            root.filePath = selectedFile;
            root.baseFolder = "";
        }
    }

    RowLayout {
        id: topLayout
        anchors.fill: parent
        spacing: 15

        LivePreview {
            id: livePreview
            filePath: root.filePath

            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.alignment: Qt.AlignHCenter

            padding: paddingSlider.value

            onLoaded: root.loaded()
        }

        ColumnLayout {
            id: controlsLayout
            spacing: 20
            visible: root.showControls

            CustomButton {
                text: "Open a QML file"
                Layout.alignment: Qt.AlignHCenter
                onClicked: livePreviewControl.openFileDialog()  // qmllint disable unqualified
            }

            ColumnLayout {
                CheckBox {
                    text: "Aspect Ratio"
                    Synchronizer on checked {
                        property alias source: root.preserveAspectRatio
                    }
                }
                BoundingBoxControl {
                    text: "Bounding Box"
                    Synchronizer on showBoundingBox {
                        property alias source: root.showBoundingBox
                    }
                    Synchronizer on boundingBoxColor {
                        property alias source: root.boundingBoxColor
                    }
                }

                BoundingBoxControl {
                    text: "Wrapper Bounding Box"
                    Synchronizer on showBoundingBox {
                        property alias source: root.showWrapperBoundingBox
                    }
                    Synchronizer on boundingBoxColor {
                        property alias source: root.wrapperBoundingBoxColor
                    }
                }

                BackgroundControl {
                    Synchronizer on showBackground {
                        property alias source: root.showBackground
                    }
                    Synchronizer on backgroundColor {
                        property alias source: root.backgroundColor
                    }
                }

                RowLayout {
                    Label {
                        // Layout.fillWidth: true
                        text: "Padding"
                        // horizontalAlignment: Text.AlignHCenter
                    }
                    Slider {
                        id: paddingSlider
                        value: 0
                        from: 0
                        to: 100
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

    function toggleBoundingBox() {
        root.showBoundingBox = !root.showBoundingBox;
    }

    function toggleWrapperBoundingBox() {
        root.showWrapperBoundingBox = !root.showWrapperBoundingBox;
    }

    function toggleAspectRatio() {
        root.preserveAspectRatio = !root.preserveAspectRatio;
    }

    function toggleControls() {
        root.showControls = !root.showControls;
    }

    function toggleBackground() {
        root.showBackground = !root.showBackground;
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
        } else if (event.key === Qt.Key_W) {
            root.toggleWrapperBoundingBox();
        } else if (event.key === Qt.Key_A) {
            root.toggleAspectRatio();
        } else if (event.key === Qt.Key_O) {
            root.openFileDialog();
        } else if (event.key === Qt.Key_C) {
            root.toggleControls();
        } else if (event.key === Qt.Key_G) {
            root.toggleBackground();
        }
    }
}
