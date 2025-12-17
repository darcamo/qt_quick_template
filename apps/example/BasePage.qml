import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import Reloader

Item {
    id: root

    implicitWidth: topLayout.implicitWidth
    implicitHeight: topLayout.implicitHeight

    visible: true

    // Note: The value set in `filePath` needs to be an absolute path
    required property string filePath

    property bool showBox: false
    property alias messagesTf: messagesTf

    readonly property alias item: livePreview.item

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

                    filePath: root.filePath
                    onLoaded: root.loaded()

                    Rectangle {
                        id: box
                        anchors.fill: parent
                        color: "transparent"
                        border.color: "red"
                        visible: root.showBox
                    }
                }
                Label {
                    // qmllint disable missing-property
                    text: livePreview.item ? "Dimensions: %1x %2".arg(livePreview.item.width).arg(livePreview.item.height) : "Invalid Component"
                    // qmllint enable missing-property

                }
            }

            Item {
                id: controlsParent
                Layout.fillWidth: true
                Layout.fillHeight: true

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
                Layout.preferredHeight: 40
                readOnly: true
            }
        }
    }
}
