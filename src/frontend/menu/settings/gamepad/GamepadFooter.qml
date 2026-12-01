// Pegasus Frontend
// Copyright (C) 2017-2021  Mátyás Mustoha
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

Item {
    id: footer

    readonly property bool isLowRes: appWindow.height <= 300

    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    height: isLowRes ? 20 : vpx(50)

    Rectangle {
        width: parent.width * 0.97
        height: isLowRes ? 1 : vpx(1)
        color: "#777"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
    }

    Row {
        anchors.right: parent.right
        anchors.rightMargin: footer.isLowRes ? 8 : parent.width * 0.08
        anchors.verticalCenter: parent.verticalCenter
        spacing: footer.isLowRes ? 4 : 0

        Item {
            height: footer.isLowRes ? 12 : label.height
            width: height
            anchors.verticalCenter: parent.verticalCenter

            Image {
                source: "qrc:/frontend/assets/gamepad/x360/b.png"

                anchors.fill: parent
                anchors.margins: footer.isLowRes ? 0 : parent.height * 0.1
                anchors.verticalCenter: parent.verticalCenter
                fillMode: Image.PreserveAspectFit
            }
        }

        Text {
            id: label

            text: qsTr("Back") + api.tr
            color: "#777"

            font.family: global.fonts.condensed
            font.pixelSize: footer.isLowRes ? 8 : vpx(22)
            font.capitalization: Font.AllUppercase
            renderType: footer.isLowRes ? Text.NativeRendering : Text.QtRendering

            lineHeight: footer.isLowRes ? 1.0 : 1.5
            verticalAlignment: Text.AlignVCenter
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
