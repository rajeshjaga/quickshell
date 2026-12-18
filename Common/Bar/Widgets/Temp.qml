import QtQuick
import QtQuick.Layouts
import qs
import qs.Services

Item{
  id:root
  implicitWidth: cpu.implicitWidth
  implicitHeight: cpu.implicitHeight
  Rectangle{
    id: cpu
    color: Theme.surface
    implicitWidth: temp.implicitWidth+10
    implicitHeight: temp.implicitHeight+2
    radius: Theme.radius
    Text{
      id:temp
      anchors.centerIn: parent
      color: Theme.text
      text:System.tempIcon+ System.coretemp
      font.pixelSize: Theme.barFontSize
      font.family: Theme.fontFamily
    }
  }
}
