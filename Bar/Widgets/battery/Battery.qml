import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import "../../services/"
import qs

Item{
  id:root

  implicitWidth:batteryContainer.implicitWidth
  implicitHeight:batteryContainer.implicitHeight
  property var bat: Battery

  visible: Battery.batteryPresent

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

        text: Battery.batteryIconPer
      }

      Text{
        id:batPercentage

        color: Theme.text
        font.pixelSize: Theme.barFontSize
        font.family: Theme.fontFamily

        text: Battery.batPercent+ "%"
      }
    }
  }
}
