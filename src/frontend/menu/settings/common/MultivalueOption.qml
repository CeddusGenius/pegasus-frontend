// Pegasus Frontend
// Copyright (C) 2017  Mátyás Mustoha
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


import QtQuick 2.15
import QtQuick.Window 2.15


FocusScope {
    id: root

    readonly property bool isLowRes: Window.height <= 300

    property alias label: label.text
    property alias value: value.text

    property int fontSize: isLowRes ? 9 : vpx(22)
    property int horizontalPadding: isLowRes ? 8 : vpx(30)

    signal activate()


    width: parent.width
    height: isLowRes ? 22 : fontSize * 2.5

    Keys.onPressed: {
        if (api.keys.isAccept(event) && !event.isAutoRepeat) {
            event.accepted = true;
            root.activate();
        }
    }


    Rectangle {
        id: underline

        width: parent.width
        height: isLowRes ? 2 : vpx(3)
        anchors.bottom: parent.bottom

        color: "#3aa"
        visible: parent.focus || mouseArea.containsMouse
    }

    Text {
        id: label

        anchors.left: parent.left
        anchors.leftMargin: horizontalPadding
        anchors.right: value.visible && value.text !== "" ? value.left : parent.right
        anchors.rightMargin: horizontalPadding
        anchors.verticalCenter: parent.verticalCenter

        color: "#eee"
        font.pixelSize: fontSize
        font.family: globalFonts.sans
        renderType: root.isLowRes ? Text.NativeRendering : Text.QtRendering
        elide: Text.ElideRight
    }

    Text {
        id: value

        anchors.right: parent.right
        anchors.rightMargin: horizontalPadding
        anchors.verticalCenter: parent.verticalCenter

        color: "#c0c0c0"
        font.pixelSize: fontSize
        font.family: globalFonts.sans
        renderType: root.isLowRes ? Text.NativeRendering : Text.QtRendering
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: activate()
        cursorShape: Qt.PointingHandCursor
    }
}
