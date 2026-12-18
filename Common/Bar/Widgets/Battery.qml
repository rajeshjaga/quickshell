import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import qs.Services
import qs

Item{
  id:root

  implicitWidth:    batteryContainer.implicitWidth
  implicitHeight:   batteryContainer.implicitHeight

  visible: Battery.battery && Battery.battery.isPresent

  Rectangle{
    id:             batteryContainer
    implicitWidth:  row.implicitWidth+2
    implicitHeight: row.implicitHeight+Theme.heightSpace
    color:          Theme.surface
    radius:         Theme.radius

    RowLayout{
      id:               row
      anchors.centerIn: parent

      Text{
        id:         batteryIcon
        color:      Theme.text
        font.pixelSize: Theme.barFontSize
        font.family:    Theme.fontFamily
        text:           Battery.batStatus
      }

      Text{
        id:     batPercentage
        color:  Theme.text
        font.pixelSize: Theme.barFontSize
        font.family:    Theme.fontFamily
        text:           Battery.batPercent
      }
    }
  }
}
