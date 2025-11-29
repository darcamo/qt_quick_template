import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Components
import Reloader

ApplicationWindow {
    id: root

    // width: theItem.implicitWidth + leftPadding + rightPadding
    // height: theItem.implicitHeight + topPadding + bottomPadding
    // height: theItem.implicitHeight + topPadding + bottomPadding + menuBar.height
    width: 640
    height: 480

    visible: true
    title: qsTr("Hello World")

    property bool showBackground: true

    leftPadding: 10
    rightPadding: 10
    topPadding: 10
    bottomPadding: 10

    // menuBar: MenuBar {
    //     Menu {
    //         id: contextMenu

    //         title: "My Menu$"
    //         MenuItem {
    //             id: cutItem
    //             text: "Cut"
    //         }
    //         MenuItem {
    //             id: copyItem
    //             text: "Copy"
    //         }
    //         MenuItem {
    //             text: "Paste"
    //         }
    //         MenuSeparator {}
    //         MenuItem {
    //             text: "Exit"
    //             onClicked: Qt.quit()
    //         }
    //     }
    // }

    Item {
        id: theItem

        implicitWidth: mainLayout.implicitWidth
        implicitHeight: mainLayout.implicitHeight

        anchors.fill: parent
        focus: true

        ColumnLayout {
            id: mainLayout
            anchors.fill: parent

            TryCustomButton {
                id: tryCustomButton
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignVCenter
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignBottom

                Text {
                    text: "Main: %1 x %2\n".arg(root.width).arg(root.height) //
                    + "Content Item: %1 x %2".arg(root.contentItem.width).arg(root.contentItem.height) //
                    + "\ntryCustomButton: %1 x %2".arg(tryCustomButton.width).arg(tryCustomButton.height) //
                    + "\ntryCustomButton Item: %1 x %2".arg(tryCustomButton.item.width).arg(tryCustomButton.item.height) //
                    + "\ntryCustomButton Controls: %1 x %2".arg(tryCustomButton.controls.width).arg(tryCustomButton.controls.height)
                    font.pointSize: 6
                }

                Button {
                    text: "Background"
                    onClicked: {
                        root.showBackground = !root.showBackground;
                    }
                }
            }

            // CustomButton {
            //     text: "Click me!"
            //     Layout.alignment: Qt.AlignHCenter
            //     onClicked: {
            //         console.log("You clicked me!");
            //         Qt.quit();
            //     }
            // }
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

    background: Rectangle {
        // color: "blue"
        color: "#11FF0000"
        visible: root.showBackground
    }
}
