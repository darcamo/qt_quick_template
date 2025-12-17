import QtQuick.Controls
import QtQuick

AbstractButton {
    id: root
    padding: 10

    readonly property color gray: "#808080"
    readonly property color dimGray: "#696969"
    readonly property color lightGray: "#a9a9a9"

    background: Rectangle {
        color: root.down ? root.lightGray : root.hovered ? root.dimGray : root.gray
        radius: 5
    }

    contentItem: Text {
        id: text
        text: root.text
        color: "white"

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}
