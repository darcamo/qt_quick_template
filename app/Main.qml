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

    property bool showBackground: false
    property bool showBox: false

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
                showBox: root.showBox
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignVCenter
                visible: componentCb.currentText === "TryCustomButton"
            }

            TryIconButton {
                id: tryIconButtonComponent
                showBox: root.showBox
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignVCenter
                visible: componentCb.currentText === "TryIconButton"
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignBottom

                // Label {
                //     text: "Main: %1 x %2\n".arg(root.width).arg(root.height) //
                //     + "Content Item: %1 x %2".arg(root.contentItem.width).arg(root.contentItem.height) //
                //     + "\ntryComponent: %1 x %2".arg(tryComponent.width).arg(tryComponent.height) //
                //     // + "\ntryComponent Item: %1 x %2".arg(tryComponent.item.width).arg(tryComponent.item.height) //
                //     // + "\ntryComponent Controls: %1 x %2".arg(tryComponent.controls.width).arg(tryComponent.controls.height)
                //     font.pointSize: 6
                // }

                ComboBox {
                    id: componentCb
                    Layout.preferredWidth: 200
                    Layout.preferredHeight: backgroundButton.height
                    model: ["TryCustomButton", "TryIconButton"]
                }

                Button {
                    id: previousButton
                    text: "Previous"
                    onClicked: root.previousComponent()
                }

                Button {
                    id: nextButton
                    text: "Next"
                    onClicked: root.nextComponent()
                }

                Button {
                    id: backgroundButton
                    text: "Background"
                    onClicked: {
                        root.showBackground = !root.showBackground;
                    }
                }

                Button {
                    id: showBoxBt
                    text: "Toggle box"
                    onClicked: {
                        root.showBox = !root.showBox;
                    }
                }
            }
        }

        // Handle Esc key to quit the application
        Keys.onPressed: event => {
            // console.log(event);
            if (event.key === Qt.Key_Q) {
                Qt.quit();
                //event.accepted = true;
            }
            if (event.key === Qt.Key_Right || event.key === Qt.Key_Up) {
                root.nextComponent();
            }
            if (event.key === Qt.Key_Left || event.key === Qt.Key_Down) {
                root.previousComponent();
            }
        }
    }

    background: Rectangle {
        color: "#11FF0000"
        visible: root.showBackground
    }

    function nextComponent() {
        componentCb.currentIndex = (componentCb.currentIndex + 1) % componentCb.model.length;
    }

    function previousComponent() {
        componentCb.currentIndex = componentCb.currentIndex === 0 ? componentCb.model.length - 1 : componentCb.currentIndex - 1;
    }
}
