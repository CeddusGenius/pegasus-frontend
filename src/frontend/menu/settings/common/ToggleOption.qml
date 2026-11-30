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
    property alias desc: description.text
    property alias checked: toggle.checked

    property int fontSize: isLowRes ? 9 : vpx(22)
    property int horizontalPadding: isLowRes ? 8 : vpx(30)

    width: parent.width
    height: labelContainer.height + (isLowRes ? 10 : fontSize * 1.25)
    opacity: enabled ? 1.0 : 0.25

    Rectangle {
        id: underline

        width: parent.width
        height: isLowRes ? 2 : vpx(3)
        anchors.bottom: parent.bottom

        color: "#3aa"
        visible: parent.focus || mouseArea.containsMouse
    }

    Column {
        id: labelContainer
        anchors {
            left: parent.left; leftMargin: horizontalPadding
            verticalCenter: parent.verticalCenter
        }
        width: parent.width * (root.isLowRes ? 0.78 : 0.75) - horizontalPadding

        spacing: root.isLowRes ? 2 : fontSize * 0.25
        height: label.height + (description.visible ? spacing + description.height : 0)


        Text {
            id: label

            color: "#eee"
            font.pixelSize: fontSize
            font.family: globalFonts.sans
            renderType: root.isLowRes ? Text.NativeRendering : Text.QtRendering
            width: parent.width
            wrapMode: Text.WordWrap
        }

        Text {
            id: description

            visible: text !== ""
            color: "#999"
            font.pixelSize: root.isLowRes ? 8 : fontSize * 0.8
            font.family: globalFonts.sans
            renderType: root.isLowRes ? Text.NativeRendering : Text.QtRendering

            anchors.left: parent.left
            anchors.right: parent.right
            wrapMode: Text.WordWrap
        }
    }

    Switch {
        id: toggle

        focus: true

        anchors.right: parent.right
        anchors.rightMargin: horizontalPadding
        anchors.verticalCenter: parent.verticalCenter

        height: root.isLowRes ? 14 : fontSize * 1.15
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: toggle.checked = !toggle.checked
        cursorShape: Qt.PointingHandCursor
    }
}
