import QtQuick
import QtQuick.Layouts
import qs

Item{
  id: root
  implicitWidth: wifi.implicitWidth
  implicitHeight: wifi.implicitHeight
  Rectangle{
    id: wifi
    implicitHeight:wifiIcon.implicitHeight+2
    implicitWidth:wifiIcon.implicitWidth+10
    color: Theme.surface
    radius: Theme.radius
    Text{
      id:wifiIcon
      color: Theme.text
      anchors.centerIn: parent
      text: "Wifi"
      font.pixelSize: Theme.barFontSize
      font.family: Theme.fontFamily
    }
  }
}
