import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Components
import Reloader

ApplicationWindow {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    property bool someCondition: false

    function dobra(x) {
        return 2 * x;
    }

    menuBar: MenuBar {
        Menu {
            id: contextMenu

            title: "My Menu$"
            MenuItem {
                id: cutItem
                text: "Cut"
            }
            MenuItem {
                id: copyItem
                text: "Copy"
            }
            MenuItem {
                text: "Paste"
            }
            MenuSeparator {}
            MenuItem {
                text: "Exit"
                onClicked: Qt.quit()
            }
        }
    }

    Item {
        id: theItem
        anchors.fill: parent
        focus: true

        Rectangle {
            anchors.fill: parent
            color: "#11FF0000"
        }

        ColumnLayout {
            anchors.fill: parent
            LivePreview {
                id: livePreview
                Layout.alignment: Qt.AlignHCenter

                filePath: "file://home/darlan/git_files/qt_quick_template/app/Circle.qml"
            }

            TryCustomButton {
                id: tryCustomButton
                // Layout.preferredWidth: 300
                // Layout.preferredHeight: 80
            }

            CustomButton {
                text: "Click me!"
                Layout.alignment: Qt.AlignHCenter
                onClicked: {
                    console.log("You clicked me!");
                    Qt.quit();
                }
            }
            Text {
                text: "Dimension: %1 x %2".arg(livePreview.width).arg(livePreview.height)
            }
        }

        // Handle Esc key to quit the application
        Keys.onPressed: event => {
            console.log(event);
            if (event.key === Qt.Key_Q) {
                Qt.quit();
                //event.accepted = true;
            }
        }
    }
}
