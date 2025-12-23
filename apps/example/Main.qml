import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root

    width: 600
    height: 350

    visible: true
    title: qsTr("Hello World")

    property bool showBackground: false
    property bool showBox: false
    property bool expandItem: false
    property bool enableItem: true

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
                expandItem: root.expandItem
                enableItem: root.enableItem
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignVCenter
                visible: componentCb.currentText === "TryCustomButton"
            }

            TryIconButton {
                id: tryIconButtonComponent
                showBox: root.showBox
                expandItem: root.expandItem
                enableItem: root.enableItem
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignVCenter
                visible: componentCb.currentText === "TryIconButton"
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignBottom

                RowLayout {
                    Layout.fillWidth: true
                    ComboBox {
                        id: componentCb
                        Layout.preferredWidth: 200
                        Layout.preferredHeight: previousButton.height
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
                }
                RowLayout {
                    Layout.fillWidth: true
                    CheckBox {
                        text: "Enabled"
                        checked: root.enableItem
                        onCheckedChanged: root.enableItem = checked
                    }
                    CheckBox {
                        text: "Background"
                        checked: root.showBackground
                        onCheckedChanged: root.showBackground = checked
                    }

                    CheckBox {
                        id: showBoxBt
                        text: "Bounding Box"
                        checked: root.showBox
                        onCheckedChanged: {
                            root.showBox = checked;
                        }
                    }
                    CheckBox {
                        id: expandItemBt
                        text: "Fill"
                        checked: root.expandItem
                        onCheckedChanged: {
                            root.expandItem = checked;
                        }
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
            } else if (event.key === Qt.Key_Right || event.key === Qt.Key_Up) {
                root.nextComponent();
            } else if (event.key === Qt.Key_Left || event.key === Qt.Key_Down) {
                root.previousComponent();
            } else if (event.key === Qt.Key_B) {
                root.showBox = !root.showBox;
            } else if (event.key === Qt.Key_F) {
                root.expandItem = !root.expandItem;
            } else if (event.key === Qt.Key_G) {
                root.showBackground = !root.showBackground;
            } else if (event.key === Qt.Key_E) {
                root.enableItem = !root.enableItem;
            }
        }
    }

    background: Rectangle {
        color: "#11FF0000"
        visible: root.showBackground
    }

    function nextComponent() {
        componentCb.currentIndex = (componentCb.currentIndex + 1) % componentCb.model.length;
        timer.restart();
    }

    function previousComponent() {
        componentCb.currentIndex = componentCb.currentIndex === 0 ? componentCb.model.length - 1 : componentCb.currentIndex - 1;
        timer.restart();
    }

    function adjustSize() {
        const optimumWidth = theItem.implicitWidth + root.leftPadding + root.rightPadding;
        if (root.width < optimumWidth) {
            root.width = optimumWidth;
        }
        const optimumHeight = theItem.implicitHeight + root.topPadding + root.bottomPadding;
        if (root.height < optimumHeight) {
            root.height = optimumHeight;
        }
    }

    Timer {
        id: timer
        interval: 10
        running: true
        repeat: false
        onTriggered: root.adjustSize()
    }

    onWidthChanged: {
        adjustSize();
    }

    onHeightChanged: {
        adjustSize();
    }
}
