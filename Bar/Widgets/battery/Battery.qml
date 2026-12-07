import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import qs

Item{
  id:root

  implicitWidth:batteryContainer.implicitWidth
  implicitHeight:batteryContainer.implicitHeight

  property var bat:UPower.displayDevice
  property var batState: (bat.state === UPower.displayDevice.state)? "󰂄": "󰁹 "
  visible: bat.isPresent

  Rectangle{
    id: batteryContainer

    implicitWidth: row.implicitWidth+16
    implicitHeight: row.implicitHeight+Theme.heightSpace

    color:Theme.surface
    radius: Theme.radius

    RowLayout{
      id:row
      anchors.centerIn:parent

      Text{
        id:batteryIcon

        color: Theme.text

        font.pixelSize: Theme.barFontSize
        font.family: Theme.fontFamily

        text: batState
      }

      Text{
        id:batPercentage

        color: Theme.text
        font.pixelSize: Theme.barFontSize
        font.family: Theme.fontFamily

        text: Math.round(bat.percentage*100) + "%"
      }
    }
  }
}
