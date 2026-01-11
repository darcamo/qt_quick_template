// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QtQuick
import QtQuick.Window
import QtQuick.Controls

Control {
    id: root

    readonly property bool isFilePathValid: liveFileProvider.isValid
    readonly property alias fileProviderErrorText: liveFileProvider.errorText
    readonly property string loaderStatus: getLoaderStatus()
    readonly property bool isReady: _loader.status === Loader.Ready
    readonly property string fullFilePath: baseFolder.length > 0 ? "%1/%2".arg(baseFolder).arg(filePath) : filePath

    required property string filePath
    property string baseFolder: ""

    property alias preserveAspectRatio: aspectRatioWrapper.preserveAspectRatio

    property alias item: _loader.item
    property bool enableItem: true

    property bool showBoundingBox: false
    property bool showWrapperBoundingBox: false
    property color boundingBoxColor: "red"
    property color wrapperBoundingBoxColor: "blue"

    property bool showBackground: false
    property color backgroundColor: "#110000FF"

    signal loaded

    LiveFileProvider {
        id: liveFileProvider
        filePath: root.fullFilePath

        onFileUriChanged: {
            EngineUtils.clearQmlCache();
        }
    }

    background: Rectangle {
        anchors.fill: parent
        color: root.backgroundColor
        visible: root.showBackground
    }

    contentItem: Item {
        implicitWidth: root.isFilePathValid ? _loader.implicitWidth : invalidIndicator.width
        implicitHeight: root.isFilePathValid ? _loader.implicitHeight : invalidIndicator.height

        Rectangle {
            id: invalidIndicator
            anchors.centerIn: parent
            width: 40
            height: 40
            radius: width / 4
            color: "DarkRed"
            visible: !root.isReady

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
                text: root.getErrorTooltip()
            }
        }

        AspectRatioWrapper {
            id: aspectRatioWrapper
            anchors.fill: parent

            contentItem: Loader {
                id: _loader
                source: liveFileProvider.fileUri

                onLoaded: root.loaded()
                enabled: root.enableItem
                Rectangle {
                    id: box
                    // Make the loaded item a parent, such that the border appears above it
                    parent: _loader.item // qmllint disable incompatible-type
                    anchors.fill: parent
                    color: "transparent"
                    border.color: root.boundingBoxColor
                    border.width: 2
                    visible: root.showBoundingBox
                }
            }
        }

        Rectangle {
            id: wrapperBox
            anchors.fill: parent
            color: "transparent"
            border.color: root.wrapperBoundingBoxColor
            border.width: 2
            visible: root.showWrapperBoundingBox
        }
    }

    function getLoaderStatus() {
        switch (_loader.status) {
        case Loader.Ready:
            return "Ready";
        case Loader.Loading:
            return "Loading";
        case Loader.Null:
            return "Null";
        case Loader.Error:
            return "Error";
        default:
            return "Unknown status: %1".arg(_loader.status);
        }
    }

    function getErrorTooltip() {
        if (!root.isFilePathValid) {
            if (root.filePath === "") {
                return "No file provided";
            }

            // A file name was provided, but not a valid file (wrong path)
            return root.fileProviderErrorText;
        }

        if (!root.isReady) {
            return "Cannot parse file %1".arg(root.fullFilePath);
        }

        return "";
    }

    function refresh() {
        liveFileProvider.refresh();
    }
}
