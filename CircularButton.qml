import QtQuick 2.15
import QtQuick.Controls.Basic
import Qt5Compat.GraphicalEffects

Item{
    id: control
    width: 100
    height: 100
    //color: "#21241F"
    property int circleMargin: control.width * 0.15  //30
    property int cicleWidth: control.width * 0.06 //15
    property bool switchStatus: true
    property color selectedtabcolor: "#3FAAA7"      //"#4FBDC8"
    property color unselectedtabcolor: "grey"      //"#4FBDC8"
    property string iconSourceImage: "light_mode.svg"


    Rectangle{
        id: outerCir
        width: parent.width - circleMargin
        height: parent.height - circleMargin
        radius: width / 2
        anchors.centerIn: parent
        color: 'black'

        Rectangle{
            width: outerCir.width - cicleWidth
            height: outerCir.height - cicleWidth
            radius: width / 2
            color: "#21241F"
            anchors.centerIn: parent

            gradient: Gradient{
                GradientStop{
                    position: 0.0
                    color: "#262923"
                }
                GradientStop{
                    position: 1
                    color: "#4E534D"
                }
            }

            Rectangle{
                id: innerCir
                width: parent.width - circleMargin
                height: parent.height - circleMargin
                radius: width / 2
                color: switchStatus? selectedtabcolor: unselectedtabcolor
                anchors.centerIn: parent

                Rectangle{
                    id: inner
                    width: parent.width - cicleWidth
                    height: parent.height - cicleWidth
                    radius: width / 2
                    color: "#21241F"
                    anchors.centerIn: parent

                    gradient: Gradient{
                        GradientStop{
                            position: 0.0
                            color: "#4E534D"
                        }
                        GradientStop{
                            position: 1
                            color: "#262923"
                        }
                    }

                    Image {
                        id: myImage
                        source: iconSourceImage
                        fillMode: Image.PreserveAspectFit
                        sourceSize.width: parent.width*3/4
                        sourceSize.height: parent.height*3/4
                        anchors.centerIn: parent
                        ColorOverlay {
                            anchors.fill: parent
                            source: myImage
                            color: switchStatus? selectedtabcolor: unselectedtabcolor
                        }
                    }
                }
            }
        }
    }
}
