// Pegasus Frontend
// Copyright (C) 2017-2018  Mátyás Mustoha
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program. If not, see <http://www.gnu.org/licenses/>.


import QtQuick 2.8
import Pegasus.FolderListModel 1.0


FocusScope {
    id: root

    readonly property bool isLowRes: appWindow.height <= 300

    signal cancel
    signal pick(string dir_path)

    anchors.fill: parent

    Keys.onPressed: {
        if (api.keys.isCancel(event) && !event.isAutoRepeat) {
            event.accepted = true;
            root.cancel();
        }
    }


    FolderListModel {
        id: folderModel
        files: [
            "metadata.pegasus.txt",
            "metadata.txt",
        ]
        extensions: [
            ".metadata.pegasus.txt",
            ".metadata.txt",
        ]
    }


    Rectangle {
        id: shade
        anchors.fill: parent
        color: "#000"

        opacity: 0.3

        MouseArea {
            anchors.fill: parent
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            onClicked: root.cancel()
        }
    }


    Rectangle {
        height: parent.height * (root.isLowRes ? 0.94 : 0.9)
        width: root.isLowRes ? parent.width * 0.96 : height * 1.5
        color: "#444"
        radius: root.isLowRes ? 4 : vpx(8)

        anchors.centerIn: parent


        MouseArea {
            anchors.fill: parent
        }

        Text {
            id: info
            text: qsTr("Select a collection file below (metadata.pegasus.txt or metadata.txt).\n"
                     + "The directory of the file will then be added to the list.") + api.tr
            color: "#ee4"
            font.family: globalFonts.sans
            font.pixelSize: root.isLowRes ? 8 : vpx(18)
            lineHeight: 1.15

            anchors.top: parent.top
            width: parent.width
            padding: root.isLowRes ? 6 : font.pixelSize

            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            wrapMode: Text.WordWrap
        }
        Item {
            anchors.top: info.bottom
            anchors.bottom: parent.bottom
            width: parent.width - (root.isLowRes ? 12 : vpx(30))
            anchors.bottomMargin: root.isLowRes ? 6 : vpx(15)
            anchors.horizontalCenter: parent.horizontalCenter

            Rectangle {
                id: path
                width: parent.width
                height: pathText.height
                color: "#222"

                Text {
                    id: pathText
                    text: folderModel.folder
                    width: parent.width

                    color: "#bbb"
                    font.family: globalFonts.sans
                    font.pixelSize: root.isLowRes ? 8 : vpx(18)

                    lineHeight: root.isLowRes ? 2.0 : 2.5
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: root.isLowRes ? 8 : font.pixelSize; rightPadding: leftPadding
                    elide: Text.ElideMiddle
                }
            }
            Rectangle {
                width: parent.width
                anchors.top: path.bottom
                anchors.bottom: parent.bottom
                color: "#333"

                ListView {
                    id: list
                    anchors.fill: parent
                    clip: true

                    model: folderModel
                    delegate: fileDelegate

                    focus: true
                    highlightRangeMode: ListView.ApplyRange
                    preferredHighlightBegin: height * 0.5 - (root.isLowRes ? 10 : vpx(18) * 1.25)
                    preferredHighlightEnd: height * 0.5 + (root.isLowRes ? 10 : vpx(18) * 1.25)
                    highlightMoveDuration: 0
                }
            }
        }
    }

    Component {
        id: fileDelegate

        Rectangle {
            readonly property bool highlighted: ListView.isCurrentItem || mouseArea.containsMouse

            color: highlighted ? "#566" : "transparent"
            width: ListView.view.width
            height: label.height

            function pickItem() {
                if (!isDir) {
                    root.pick(folderModel.folder);
                    return;
                }

                folderModel.cd(name);
            }

            Keys.onPressed: {
                if (api.keys.isAccept(event) && !event.isAutoRepeat) {
                    event.accepted = true;
                    pickItem();
                }
            }


            Image {
                id: icon
                source: isDir ? "qrc:/frontend/assets/dir-icon.png" : "";

                fillMode: Image.PreserveAspectFit
                height: root.isLowRes ? 12 : parent.height * 0.75
                width: height

                anchors.left: parent.left
                anchors.leftMargin: root.isLowRes ? 6 : parent.height * 0.5
                anchors.verticalCenter: parent.verticalCenter
            }

            Text {
                id: label
                text: name
                verticalAlignment: Text.AlignVCenter
                lineHeight: root.isLowRes ? 2.2 : 2.5

                color: "#eee"
                font.bold: !isDir
                font.family: globalFonts.sans
                font.pixelSize: root.isLowRes ? 8 : vpx(18)

                anchors.left: icon.right
                anchors.right: parent.right
                leftPadding: root.isLowRes ? 6 : parent.height * 0.25
                rightPadding: root.isLowRes ? 6 : parent.height * 0.5
                elide: Text.ElideRight
            }

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: pickItem()
                cursorShape: Qt.PointingHandCursor
            }
        }
    }
}
