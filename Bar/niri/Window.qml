import QtQuick
import QtQuick.Layouts
import qs

Item{
  id: root

  implicitWidth:windowcontainer.implicitWidth
  implicitHeight:windowcontainer.implicitHeight

  Rectangle{
    id: windowcontainer

    implicitWidth:window.implicitWidth+16
    implicitHeight:window.implicitHeight+Theme.heightSpace

    color: Theme.surface
    radius: Theme.radius
    anchors.centerIn: parent

    Text{
      id: window
      text: "window"
      color: Theme.text
      font.pixelSize: Theme.barFontSize
      font.family: Theme.fontFamily
    }
  }
}
