import QtQuick.Controls
import QtQuick

AbstractButton {
    id: root
    padding: 10

    background: Rectangle {
        color: root.down ? "blue" : root.hovered ? "red" : "gray"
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
