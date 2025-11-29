import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import Reloader

Item {
    id: root

    implicitWidth: rowLayout.implicitWidth
    implicitHeight: rowLayout.implicitHeight

    visible: true

    // Note: It needs to be an absolute path
    required property string filePath

    readonly property alias item: livePreview.item

    property Item controls: null

    signal loaded

    RowLayout {
        id: rowLayout
        anchors.fill: parent
        LivePreview {
            id: livePreview
            Layout.alignment: Qt.AlignHCenter

            filePath: root.filePath
            onLoaded: root.loaded()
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
                console.log("DARLAN CONTROLS CHANGED");
                root.controls.parent = controlsParent;
            }
        }
    }

    // Text {
    //     text: "BasePage: %1 x %2\ncontrolsParent: %3 x %4".arg(root.width).arg(root.height).arg(controlsParent.width).arg(controlsParent.height)
    //     font.pointSize: 6

    //     anchors.right: parent.right
    //     anchors.bottom: parent.bottom
    // }
}
