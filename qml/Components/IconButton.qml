import QtQuick.Controls
import QtQuick.VectorImage
import QtQuick

AbstractButton {
    id: root
    padding: 25

    implicitWidth: vi.implicitWidth
    implicitHeight: vi.implicitHeight

    property int size: 0
    property alias source: vi.source

    contentItem: Image {
        id: vi
        sourceSize.width: 150
        sourceSize.height: 150
    }

    background: Rectangle {
        anchors.fill: parent
        color: root.down ? "skyblue" : root.hovered ? "lightblue" : "transparent"
        radius: width / 2
    }
}
