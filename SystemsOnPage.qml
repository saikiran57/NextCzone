import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Layouts

Page {
    background: Rectangle { color: "black" }

    GridLayout {
        id: layout
        anchors.centerIn: parent
        columns: 4
        columnSpacing: 80
        rowSpacing: 50
        Rectangle {
            id: anchorLight
            Layout.minimumWidth: 50
            Layout.preferredWidth: 100
            Layout.preferredHeight: 120
            color: 'black'
            Text {
                id: tealText
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Anchor Light"
                color: 'white'
                font.pointSize: 11
                font.bold: true
            }
            CircularButton{
                id: anchorLightButton
                switchStatus: true
                anchors.top: tealText.top
                anchors.topMargin: 20
            }
        }
        Rectangle {
            id: cabinLight
            Layout.minimumWidth: 50
            Layout.preferredWidth: 100
            Layout.preferredHeight: 120
            color: 'black'
            Text {
                id: cabinLightText
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Cabin Light"
                color: 'white'
                font.pointSize: 11
                font.bold: true
            }
            CircularButton{
                id: cabinLightButton
                switchStatus: true
                anchors.top: cabinLightText.top
                anchors.topMargin: 20
            }
        }
        Rectangle {
            id: cockpitLight
            Layout.minimumWidth: 50
            Layout.preferredWidth: 100
            Layout.preferredHeight: 120
            color: 'black'
            Text {
                id: cockpitLightText
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Cockpit Light"
                color: 'white'
                font.pointSize: 11
                font.bold: true
            }
            CircularButton{
                id: cockpitLightButton
                switchStatus: false
                anchors.top: cockpitLightText.top
                anchors.topMargin: 20
            }
        }
        Rectangle {
            id: gallaryLight
            Layout.minimumWidth: 50
            Layout.preferredWidth: 100
            Layout.preferredHeight: 120
            color: 'black'
            Text {
                id: gallaryLightText
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Gallary Light"
                color: 'white'
                font.pointSize: 11
                font.bold: true
            }
            CircularButton{
                id: gallaryLightButton
                switchStatus: false
                anchors.top: gallaryLightText.top
                anchors.topMargin: 20
            }
        }
        Rectangle {
            id: navigationLight
            Layout.minimumWidth: 50
            Layout.preferredWidth: 100
            Layout.preferredHeight: 120
            color: 'black'
            Text {
                id: navigationLightText
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Navigation Light"
                color: 'white'
                font.pointSize: 11
                font.bold: true
            }
            CircularButton{
                id: navigationLightButton
                switchStatus: false
                anchors.top: navigationLightText.top
                anchors.topMargin: 20
            }
        }
        Rectangle {
            id: saloonLight
            Layout.minimumWidth: 50
            Layout.preferredWidth: 100
            Layout.preferredHeight: 120
            color: 'black'
            Text {
                id: saloonLightText
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Saloon Light"
                color: 'white'
                font.pointSize: 11
                font.bold: true
            }
            CircularButton{
                id: saloonLightButton
                switchStatus: false
                anchors.top: saloonLightText.top
                anchors.topMargin: 20
            }
        }
        Rectangle {
            id: engineRoomFan
            Layout.minimumWidth: 50
            Layout.preferredWidth: 100
            Layout.preferredHeight: 120
            color: 'black'
            Text {
                id: engineRoomFanText
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Engine Room Fan"
                color: 'white'
                font.pointSize: 11
                font.bold: true
            }
            CircularButton{
                id: engineRoomFanButton
                switchStatus: false
                anchors.top: engineRoomFanText.top
                anchors.topMargin: 20
                iconSourceImage: "motor.png"
            }
        }
        Rectangle {
            id: waterPump
            Layout.minimumWidth: 50
            Layout.preferredWidth: 100
            Layout.preferredHeight: 120
            color: 'black'
            Text {
                id: waterPumpText
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Water Pump"
                color: 'white'
                font.pointSize: 11
                font.bold: true
            }
            CircularButton{
                id: waterPumpButton
                switchStatus: false
                anchors.top: waterPumpText.top
                anchors.topMargin: 20
                iconSourceImage: "pump.png"
            }
        }
    }

}
