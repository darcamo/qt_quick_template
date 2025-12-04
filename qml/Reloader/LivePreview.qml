import QtQuick
import QtQuick.Window
import QtQuick.Controls

Item {
    id: root

    readonly property bool isValid: liveFileProvider.isValid
    readonly property alias errorText: liveFileProvider.errorText

    required property string filePath
    property alias item: _loader.item

    implicitWidth: isValid ? _loader.implicitWidth : invalidIndicator.width
    implicitHeight: isValid ? _loader.implicitHeight : invalidIndicator.height

    signal loaded

    LiveFileProvider {
        id: liveFileProvider
        filePath: root.filePath

        onFileUriChanged: {
            EngineUtils.clearQmlCache();
        }
    }

    Rectangle {
        id: invalidIndicator
        width: 40
        height: 40
        radius: width / 4
        color: "DarkRed"
        visible: root.errorText.length > 0

        Text {
            anchors.centerIn: parent
            text: "!"
            font.pointSize: parent.width / 2
            color: "white"
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
        }

        ToolTip {
            visible: mouseArea.containsMouse
            text: liveFileProvider.errorText
        }
    }

    Loader {
        id: _loader
        anchors.fill: parent
        source: liveFileProvider.fileUri

        onLoaded: root.loaded()
    }
}
