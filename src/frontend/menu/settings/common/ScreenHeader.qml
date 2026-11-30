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


import QtQuick 2.15
import QtQuick.Window 2.15


Item {
    readonly property bool isLowRes: Window.height <= 300
    property alias text: title.text

    width: parent.width
    height: isLowRes ? 28 : vpx(74)

    Rectangle {
        anchors.fill: parent
        color: "#222"
        opacity: 0.75
    }

    Text {
        id: title

        color: "#eee"
        font.pixelSize: isLowRes ? 16 : vpx(36)
        font.family: globalFonts.sans
        renderType: isLowRes ? Text.NativeRendering : Text.QtRendering

        anchors.left: isLowRes ? parent.left : parent.horizontalCenter
        anchors.leftMargin: isLowRes ? 12 : parent.width * -0.4
        anchors.bottom: parent.bottom
        anchors.bottomMargin: isLowRes ? 4 : vpx(10)
    }

    Rectangle {
        width: parent.width * 0.97
        height: isLowRes ? 1 : vpx(1)
        color: "#555"

        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
    }
}
