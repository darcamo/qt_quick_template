import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs

import Reloader
import Components

ApplicationWindow {
    id: root

    readonly property int implicitWidth: topItem.implicitWidth + leftPadding + rightPadding
    readonly property int implicitHeight: topItem.implicitHeight + topPadding + bottomPadding

    property int padding: 5

    width: implicitWidth
    height: implicitHeight

    visible: true
    title: getFileNameWithoutPath(root.filePath)

    leftPadding: padding
    rightPadding: padding
    topPadding: padding
    bottomPadding: padding

    // property string filePath: "/home/darlan/git_files/qt_quick_template/apps/qml_reloader/Circle.qml"
    property string filePath: FILE_PATH
    property bool showBoundingBox: false
    property bool preserveAspectRatio: true
    property bool showControls: false

    FileDialog {
        id: fileDialog
        onAccepted: root.filePath = selectedFile
    }

    Item {
        id: topItem
        focus: true  // We need this to receive the Key events
        anchors.fill: parent
        implicitWidth: topLayout.implicitWidth
        implicitHeight: topLayout.implicitHeight

        RowLayout {
            id: topLayout
            anchors.fill: parent
            spacing: 15

            Item {
                id: previewParent
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignHCenter

                readonly property int originalWidth: livePreview.implicitWidth
                readonly property int originalHeight: livePreview.implicitHeight

                implicitWidth: originalWidth
                implicitHeight: originalHeight

                LivePreview {
                    id: livePreview
                    anchors.centerIn: parent

                    filePath: root.filePath
                    // onLoaded: console.log("Item loaded!")

                    Binding {
                        id: widthBinder
                        target: livePreview
                        property: "width"
                        value: root.preserveAspectRatio ? Math.min(previewParent.width, previewParent.height * (previewParent.originalWidth / previewParent.originalHeight)) : previewParent.width
                    }

                    Binding {
                        id: heightBinder
                        target: livePreview
                        property: "height"
                        value: root.preserveAspectRatio ? Math.min(previewParent.height, previewParent.width * (previewParent.originalHeight / previewParent.originalWidth)) : previewParent.height
                    }

                    Rectangle {
                        id: box
                        anchors.fill: parent
                        color: "transparent"
                        border.color: "red"
                        visible: root.showBoundingBox
                    }
                }
            }

            Item {
                id: controlsParent
                implicitWidth: controlsLayout.implicitWidth
                implicitHeight: controlsLayout.implicitHeight
                visible: root.showControls

                ColumnLayout {
                    id: controlsLayout
                    anchors.fill: parent
                    spacing: 20
                    CustomButton {
                        padding: 10
                        text: "Open a QML file"
                        Layout.alignment: Qt.AlignHCenter
                        Layout.fillWidth: true
                        onClicked: fileDialog.open()
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        Layout.fillHeight: true

                        CheckBox {
                            text: "Aspect Ratio"
                            checked: root.preserveAspectRatio
                            onCheckedChanged: root.preserveAspectRatio = checked
                        }
                        CheckBox {
                            text: "Bounding Box"
                            checked: root.showBoundingBox
                            onCheckStateChanged: root.showBoundingBox = checked
                        }
                        CustomButton {
                            Layout.alignment: Qt.AlignHCenter
                            Layout.minimumWidth: 80
                            text: "Fit"
                            onClicked: root.fit()
                        }
                    }
                }
            }
        }

        Keys.onPressed: event => {
            if (event.key === Qt.Key_Q) {
                Qt.quit();
            } else {
                root.processCommonKeyboardEvents(event);
            }
        }
    }

    function fit() {
        root.width = Qt.binding(function () {
            return root.implicitWidth;
        });
        root.height = Qt.binding(function () {
            return root.implicitHeight;
        });
    }

    function toggleBoundingBox() {
        root.showBoundingBox = !root.showBoundingBox;
    }

    function toggleAspectRatio() {
        root.preserveAspectRatio = !root.preserveAspectRatio;
    }

    function toggleControls() {
        root.showControls = !root.showControls;
    }

    function getFileNameWithoutPath(full_filename) {
        return full_filename.split('/').pop();
    }

    function processCommonKeyboardEvents(event) {
        if (event.key === Qt.Key_F) {
            root.fit();
        } else if (event.key === Qt.Key_B) {
            root.toggleBoundingBox();
        } else if (event.key === Qt.Key_A) {
            root.toggleAspectRatio();
        } else if (event.key === Qt.Key_C) {
            root.toggleControls();
        } else if (event.key === Qt.Key_O) {
            fileDialog.open();
        }
    }

    onWidthChanged: {
        if (root.width < root.implicitWidth) {
            root.width = root.implicitWidth;
        }
    }

    onHeightChanged: {
        if (root.height < root.implicitHeight) {
            root.height = root.implicitHeight;
        }
    }
}
