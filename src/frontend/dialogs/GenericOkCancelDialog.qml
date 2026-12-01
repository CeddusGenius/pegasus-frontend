// Pegasus Frontend
// Copyright (C) 2017-2019  Mátyás Mustoha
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


import QtQuick 2.0


FocusScope {
    id: root

    readonly property bool isLowRes: appWindow.height <= 300

    property alias title: titleText.text
    property alias message: messageText.text
    property alias symbol: symbolText.text

    property int textSize: isLowRes ? 8 : vpx(20)
    property int titleTextSize: isLowRes ? 8 : vpx(22)

    signal accept()
    signal cancel()

    anchors.fill: parent
    visible: shade.opacity > 0

    onActiveFocusChanged: {
        state = activeFocus ? "open" : "";
        if (activeFocus)
            cancelButton.focus = true;
    }

    Keys.onPressed: {
        if (api.keys.isCancel(event) && !event.isAutoRepeat) {
            event.accepted = true;
            root.cancel();
        }
    }



    Shade {
        id: shade
        onCancel: root.cancel()
    }

    // actual dialog
    MouseArea {
        anchors.centerIn: parent
        width: dialogBox.width
        height: dialogBox.height
    }
    Column {
        id: dialogBox

        width: isLowRes ? Math.min(260, parent.width - 24) : parent.height * 0.66
        anchors.centerIn: parent
        scale: 0.5

        Behavior on scale { NumberAnimation { duration: 125 } }

        // title bar
        Rectangle {
            id: titleBar
            width: parent.width
            height: isLowRes ? 20 : root.titleTextSize * 2.25
            color: "#333"

            Text {
                id: titleText

                anchors {
                    verticalCenter: parent.verticalCenter
                    left: parent.left
                    leftMargin: isLowRes ? 8 : root.titleTextSize * 0.75
                    right: symbolText.visible ? symbolText.left : parent.right
                    rightMargin: isLowRes ? 8 : root.titleTextSize * 0.5
                }

                elide: Text.ElideRight
                color: "#eee"
                font {
                    bold: true
                    pixelSize: root.titleTextSize
                    family: globalFonts.sans
                }
            }

            Text {
                id: symbolText

                visible: !root.isLowRes && text !== ""

                anchors {
                    verticalCenter: parent.verticalCenter
                    right: parent.right
                    rightMargin: isLowRes ? 8 : root.titleTextSize * 0.75
                }

                color: "#6ff"
                font {
                    bold: true
                    pixelSize: root.titleTextSize
                    family: globalFonts.sans
                }
            }

        }


        // text area
        Rectangle {
            width: parent.width
            height: messageText.height + (isLowRes ? 20 : 3 * root.textSize)
            color: "#555"

            Text {
                id: messageText

                anchors.centerIn: parent
                width: parent.width - (isLowRes ? 16 : 2 * root.textSize)

                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter

                color: "#eee"
                font {
                    pixelSize: root.textSize
                    family: globalFonts.sans
                }
            }
        }

        // button row
        Row {
            width: parent.width
            height: isLowRes ? 20 : root.textSize * 2

            Rectangle {
                id: okButton

                width: parent.width * 0.5
                height: isLowRes ? 20 : root.textSize * 2.25
                color: (focus || okMouseArea.containsMouse) ? "#3c4" : "#666"

                Keys.onPressed: {
                    if (api.keys.isAccept(event) && !event.isAutoRepeat) {
                        event.accepted = true;
                        root.accept();
                    }
                }

                Text {
                    anchors.centerIn: parent

                    text: qsTr("Ok") + api.tr
                    color: "#eee"
                    font {
                        pixelSize: root.textSize
                        family: globalFonts.sans
                    }
                }

                MouseArea {
                    id: okMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: root.accept()
                }
            }

            Rectangle {
                id: cancelButton

                focus: true

                width: parent.width * 0.5
                height: isLowRes ? 20 : root.textSize * 2.25
                color: (focus || cancelMouseArea.containsMouse) ? "#f43" : "#666"

                KeyNavigation.left: okButton
                Keys.onPressed: {
                    if (api.keys.isAccept(event) && !event.isAutoRepeat) {
                        event.accepted = true;
                        root.cancel();
                    }
                }

                Text {
                    anchors.centerIn: parent

                    text: qsTr("Cancel") + api.tr
                    color: "#eee"
                    font {
                        pixelSize: root.textSize
                        family: globalFonts.sans
                    }
                }

                MouseArea {
                    id: cancelMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: root.cancel()
                }
            }
        }
    }

    states: [
        State {
            name: "open"
            PropertyChanges { target: shade; opacity: 0.8 }
            PropertyChanges { target: dialogBox; scale: 1 }
        }
    ]
}
