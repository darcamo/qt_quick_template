import QtQuick 2.9
import QtQuick.Window 2.2

Item {
    id: root

    readonly property bool isValid: liveFileProvider.isValid
    required property string filePath
    property alias item: _loader.item
    
    implicitWidth: isValid ? _loader.implicitWidth : errorText.implicitWidth
    implicitHeight: isValid ? _loader.implicitHeight : errorText.implicitHeight

    signal loaded
    
    LiveFileProvider {
        id: liveFileProvider
        filePath: root.filePath

        onFilePathChanged: {
            EngineUtils.clearQmlCache();
        }
    }

    Text {
        id: errorText
        text: liveFileProvider.errorText
        visible: !liveFileProvider.isValid
    }
    
    Loader {
        id: _loader
        anchors.fill: parent
        // anchors.centerIn: parent
        source: liveFileProvider.filePath

        onLoaded: root.loaded()
    }
}
