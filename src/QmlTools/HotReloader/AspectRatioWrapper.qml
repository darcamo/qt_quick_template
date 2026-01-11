import QtQuick

Item {
    id: root

    implicitWidth: contentParent.implicitWidth
    implicitHeight: contentParent.implicitHeight

    required property Item contentItem

    property bool preserveAspectRatio: false

    Item {
        id: contentParent
        anchors.fill: parent

        implicitWidth: root.contentItem ? root.contentItem.implicitWidth : 0
        implicitHeight: root.contentItem ? root.contentItem.implicitHeight : 0

        property int originalWidth: 0
        property int originalHeight: 0
    }

    onContentItemChanged: {
        if (contentItem) {
            contentItem.parent = contentParent;
            contentItem.anchors.centerIn = contentParent;

            updateOriginalDimensions();

            contentItem.width = Qt.binding(function () {
                return root.preserveAspectRatio ? Math.min(contentParent.width, contentParent.height * (contentParent.originalWidth / contentParent.originalHeight)) : contentParent.width;
            });
            contentItem.height = Qt.binding(function () {
                return root.preserveAspectRatio ? Math.min(contentParent.height, contentParent.width * (contentParent.originalHeight / contentParent.originalWidth)) : contentParent.height;
            });
        }
    }

    function updateOriginalDimensions() {
        contentParent.originalWidth = contentItem.implicitWidth;
        contentParent.originalHeight = contentItem.implicitHeight;
    }

    Component.onCompleted: {
        updateOriginalDimensions();
    }
}
