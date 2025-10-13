import QtQuick
import QtQuick.Controls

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
                onClicked: Qt.quit();
            }
        }
    }

    Item {
        anchors.fill: parent
        focus: true
        id: theItem

        Rectangle {
            anchors.fill: parent
            color: "#11FF0000"
        }

        Text {
            anchors.centerIn: parent
            text: "日本語"
            font.pixelSize: 40
        }
        
        // Handle Esc key to quit the application
        Keys.onPressed: event => {
            console.log(event);
            if (event.key == Qt.Key_Q) {
                Qt.quit();
                //event.accepted = true;
            }
        }
    }
}
