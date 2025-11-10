import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import QtQuick.Effects

Window {
    width: 800
    height: 480
    visible: true
    title: qsTr("NextCzone")
    color: 'black'

    property color tabcolor: "#44403D"

    ColumnLayout{
        anchors.fill: parent
        spacing: 0
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 40
            TabBar {
                id: bar
                width: parent.width
                height: parent.height
                Repeater {
                    model: ["System On", "System Off", "Day Cruise", "Night Cruise"]

                    CustomTabButton {
                        text: modelData
                        width: Math.max(100, bar.width / 4)
                        height: parent.height
                    }
                }
            }
        }
        Rectangle{
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: 'black'
            SystemPage{

            }
        }
    }
}
