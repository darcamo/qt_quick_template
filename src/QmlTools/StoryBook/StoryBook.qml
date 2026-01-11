// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Qt.labs.synchronizer

import QmlTools.HotReloader

Item {
    id: root

    implicitWidth: mainLayout.implicitWidth + leftPadding + rightPadding
    implicitHeight: mainLayout.implicitHeight + topPadding + bottomPadding

    anchors.fill: parent
    focus: true

    required property var model
    property string baseFolder: ""

    property bool showBackground: false
    property color backgroundColor: "#11FF0000"
    property bool showBox: false
    property bool expandItem: false
    property bool preserveAspectRatio: false
    property bool enableItem: true

    property int padding: 10
    property int leftPadding: padding
    property int rightPadding: padding
    property int topPadding: padding
    property int bottomPadding: padding

    property int livePreviewPadding: 0

    // Signal emitted whenever the current page in the story book changes
    signal pageChanged

    // Any child element added directly to the StoryBook is added to the "controls" layout. This is useful to allow
    // easily adding more global controls (like theme settings, which are independent of the loaded page) to the
    // StoryBook.
    default property alias data: controls.children

    component BasePageLoader: LivePreview {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.alignment: Qt.AlignVCenter
        onLoaded: {
            item.showBox = Qt.binding(function () {
                return root.showBox;
            });
            item.expandItem = Qt.binding(function () {
                return root.expandItem;
            });
            item.enableItem = Qt.binding(function () {
                return root.enableItem;
            });
            item.preserveAspectRatio = Qt.binding(function () {
                return root.preserveAspectRatio;
            });
            item.showBackground = Qt.binding(function () {
                return root.showBackground;
            });
            item.backgroundColor = Qt.binding(function () {
                return root.backgroundColor;
            });
            item.livePreview.padding = Qt.binding(function () { // qmllint disable missing-property
                return root.livePreviewPadding;
            });
        }
    }

    ColumnLayout {
        id: mainLayout
        anchors.fill: parent
        anchors.topMargin: root.topPadding
        anchors.bottomMargin: root.bottomPadding
        anchors.rightMargin: root.rightPadding
        anchors.leftMargin: root.leftPadding

        BasePageLoader {
            id: basePageLoader
            filePath: componentCb.currentText
            baseFolder: root.baseFolder

            visible: isReady
        }

        Label {
            text: root.model.length === 0 ? "StoryBook has no pages" : "Invalid StoryBook page"
            visible: !basePageLoader.isReady
            Layout.fillWidth: true
            Layout.fillHeight: true
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            font.pixelSize: 30
        }

        ColumnLayout {
            id: controls
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignBottom

            RowLayout {
                Layout.fillWidth: true
                spacing: 10
                ComboBox {
                    id: componentCb
                    Layout.fillWidth: true
                    Layout.preferredWidth: 200
                    Layout.preferredHeight: previousButton.height
                    model: root.model
                    onCurrentIndexChanged: root.pageChanged()
                }

                Button {
                    id: previousButton
                    text: "Previous"
                    onClicked: root.previousComponent()
                }

                Button {
                    id: nextButton
                    text: "Next"
                    Layout.rightMargin: 20
                    onClicked: root.nextComponent()
                }
                Button {
                    id: refreshButton
                    text: "Refresh"
                    onClicked: basePageLoader.refresh()
                }
            }
            RowLayout {
                Layout.fillWidth: true
                CheckBox {
                    text: "Enabled"
                    checked: root.enableItem
                    onCheckedChanged: root.enableItem = checked
                }
                CheckBox {
                    text: "Background"
                    checked: root.showBackground
                    onCheckedChanged: root.showBackground = checked
                }

                CheckBox {
                    id: showBoxBt
                    text: "Bounding Box"
                    Synchronizer on checked {
                        property alias source: root.showBox
                    }
                }
                CheckBox {
                    id: expandItemBt
                    text: "Fill"
                    Synchronizer on checked {
                        property alias source: root.expandItem
                    }
                }

                CheckBox {
                    id: aspectRatioCb
                    text: "Aspect Ratio"
                    enabled: root.expandItem
                    Synchronizer on checked {
                        property alias source: root.preserveAspectRatio
                    }
                }
            }
            RowLayout {
                Label {
                    text: "Padding"
                }
                Slider {
                    Layout.fillWidth: true
                    from: 0
                    to: 100
                    Synchronizer on value {
                        property alias source: root.livePreviewPadding
                    }
                }
            }
        }
    }

    // Handle Esc key to quit the application
    Keys.onPressed: event => {
        // console.log(event);
        if (event.key === Qt.Key_Q) {
            Qt.quit();
            //event.accepted = true;
        } else if (event.key === Qt.Key_Right || event.key === Qt.Key_Up) {
            root.nextComponent();
        } else if (event.key === Qt.Key_Left || event.key === Qt.Key_Down) {
            root.previousComponent();
        } else if (event.key === Qt.Key_B) {
            root.showBox = !root.showBox;
        } else if (event.key === Qt.Key_F) {
            root.expandItem = !root.expandItem;
        } else if (event.key === Qt.Key_A) {
            if (root.expandItem) {
                root.preserveAspectRatio = !root.preserveAspectRatio;
            }
        } else if (event.key === Qt.Key_G) {
            root.showBackground = !root.showBackground;
        } else if (event.key === Qt.Key_E) {
            root.enableItem = !root.enableItem;
        }
    }

    function nextComponent() {
        componentCb.currentIndex = (componentCb.currentIndex + 1) % componentCb.model.length;
    }

    function previousComponent() {
        componentCb.currentIndex = componentCb.currentIndex === 0 ? componentCb.model.length - 1 : componentCb.currentIndex - 1;
    }
}
