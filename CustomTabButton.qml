import QtQuick
import QtQuick.Controls.Basic

TabButton {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 6
    spacing: 6
    property color selectedtabcolor: "#4FBDC8"

    icon.width: 24
    icon.height: 24
    icon.color: checked ? control.palette.windowText : control.palette.brightText

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display

        icon: control.icon
        text: control.text
        font{
            capitalization: Font.AllUppercase
            pointSize: 11
        }

        color: control.checked ? "black" : control.palette.brightText
    }

    background: Rectangle {
        implicitHeight: 40
        color: Color.blend(control.checked ? selectedtabcolor: control.palette.dark,
                                             control.palette.mid, control.down ? 0.5 : 0.0)
    }
}
