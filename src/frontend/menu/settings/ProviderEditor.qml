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


import "common"
import QtQuick 2.6


FocusScope {
    id: root

    readonly property bool isLowRes: appWindow.height <= 300

    property bool mSettingsChanged: false

    signal close

    anchors.fill: parent

    enabled: focus
    visible: opacity > 0.001
    opacity: focus ? 1.0 : 0.0
    Behavior on opacity { PropertyAnimation { duration: 150 } }

    function closeMaybe() {
        if (mSettingsChanged)
            reloadDialog.focus = true;
        else
            root.close();
    }

    Keys.onPressed: {
        if (api.keys.isCancel(event) && !event.isAutoRepeat) {
            event.accepted = true;
            root.closeMaybe();
        }
    }


    Rectangle {
        id: shade

        anchors.fill: parent
        color: "#000"
        opacity: 0.3

        MouseArea {
            anchors.fill: parent
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            onClicked: root.closeMaybe()
        }
    }


    Rectangle {
        height: root.isLowRes ? parent.height * 0.85 : parent.height * 0.7
        width: root.isLowRes ? parent.width * 0.85 : height
        color: "#444"

        radius: root.isLowRes ? 4 : vpx(8)

        anchors.centerIn: parent


        MouseArea {
            anchors.fill: parent
        }

        Text {
            id: info

            text: qsTr("When looking for games, Pegasus can use the following data sources, if enabled:") + api.tr
            color: "#eee"
            font.family: globalFonts.sans
            font.pixelSize: root.isLowRes ? 8 : vpx(18)
            renderType: root.isLowRes ? Text.NativeRendering : Text.QtRendering
            lineHeight: 1.15

            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width * 0.9
            padding: root.isLowRes ? 8 : font.pixelSize * lineHeight

            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            wrapMode: Text.WordWrap
        }

        Rectangle {
            anchors.top: info.bottom
            anchors.bottom: footer.top
            width: parent.width - (root.isLowRes ? 16 : vpx(30))
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#333"

            Text {
                text: qsTr("(nothing on this platform)") + api.tr
                font.family: globalFonts.sans
                font.pixelSize: root.isLowRes ? 8 : vpx(18)
                renderType: root.isLowRes ? Text.NativeRendering : Text.QtRendering
                color: "#ccc"

                width: parent.width * 0.88
                anchors.centerIn: parent
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter

                visible: Internal.settings.providers.count === 0
            }

            ListView {
                id: list
                anchors.fill: parent
                clip: true

                model: Internal.settings.providers
                delegate: listEntry

                focus: true
                highlightRangeMode: ListView.ApplyRange
                preferredHighlightBegin: height * 0.5 - (root.isLowRes ? 10 : vpx(18) * 1.25)
                preferredHighlightEnd: height * 0.5 + (root.isLowRes ? 10 : vpx(18) * 1.25)
                highlightMoveDuration: 0
            }
        }

        Item {
            id: footer

            width: parent.width
            height: root.isLowRes ? 8 : vpx(15)
            anchors.bottom: parent.bottom
        }
    }

    Component {
        id: listEntry

        FocusScope {
            readonly property int myIndex: index
            readonly property bool highlighted: ListView.view.focus
                                                && (ListView.isCurrentItem || mouseArea.containsMouse)

            width: parent.width
            height: root.isLowRes ? 18 : label.height

            Rectangle {
                anchors.fill: parent
                color: "#555"
                visible: parent.highlighted
            }

            Text {
                id: label
                text: model.name
                verticalAlignment: Text.AlignVCenter
                lineHeight: root.isLowRes ? 1.0 : 2.5

                color: "#eee"
                font.family: globalFonts.sans
                font.pixelSize: root.isLowRes ? 8 : vpx(18)
                renderType: root.isLowRes ? Text.NativeRendering : Text.QtRendering

                anchors.left: parent.left
                anchors.right: onoff.left
                anchors.rightMargin: root.isLowRes ? 6 : parent.height * 0.25
                height: parent.height
                leftPadding: root.isLowRes ? 6 : parent.height * 0.5
                elide: Text.ElideRight
            }

            Switch {
                id: onoff
                anchors.right: parent.right
                anchors.rightMargin: root.isLowRes ? 6 : label.height * 0.5
                anchors.verticalCenter: parent.verticalCenter

                height: root.isLowRes ? 12 : label.font.pixelSize * 1.25

                focus: true
                checked: model.enabled
                onCheckedChanged: {
                    model.enabled = checked;
                    if (isComplete)
                        root.mSettingsChanged = true;
                }

                property bool isComplete: false
                Component.onCompleted: isComplete = true
            }

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true

                onClicked: {
                    list.currentIndex = myIndex;
                    onoff.checked = !onoff.checked;
                }
            }
        }
    }

    ReloadQuestion {
        id: reloadDialog
        onAccept: {
            list.focus = true;
            root.mSettingsChanged = false;
            Internal.settings.reloadProviders();
        }
        onCancel: {
            list.focus = true;
            root.mSettingsChanged = false;
            root.close();
        }
    }
}

