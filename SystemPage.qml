import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Layouts

ColumnLayout {
    anchors.fill: parent
    property color selectedtabcolor: "#4FBDC8"
    property color pageColor: 'black'

    SwipeView {
        id: swipeView
        Layout.fillWidth: true
        Layout.fillHeight: true
        currentIndex: pageIndicator.currentIndex // Connect SwipeView's current index to PageIndicator

        SystemsOnPage{

        }

        Page {
            background: Rectangle { color: pageColor }
            Text {
                text: "Page 2"
                anchors.centerIn: parent
                font.pixelSize: 30
                color: 'white'
            }
        }
        Page {
            background: Rectangle { color: pageColor }
            Text {
                text: "Page 3"
                anchors.centerIn: parent
                font.pixelSize: 30
                color: 'white'
            }
        }
    }

    PageIndicator {
        id: pageIndicator
        count: swipeView.count // Number of pages in SwipeView
        currentIndex: swipeView.currentIndex // Current active page
        interactive: true // Allow clicking on dots to change page
        // Layout.fillHeight: true
        Layout.alignment: Qt.AlignHCenter
        anchors.bottomMargin: parent.bottomMargin
        delegate: Rectangle {
            implicitWidth: 10
            implicitHeight: 10
            radius: 5
            color: index === pageIndicator.currentIndex ? selectedtabcolor : "gray"
        }
    }
}
