import QtQuick
import QtQuick.Layouts
import qs
import qs.Services

Item{
  id: root
  implicitWidth: wifi.implicitWidth
  implicitHeight: wifi.implicitHeight

  Rectangle{
    id: wifi
    implicitHeight:networkIcon.implicitHeight+2
    implicitWidth:networkIcon.implicitWidth+networkStat.implicitWidth+2
    color: Theme.surface
    RowLayout{
      anchors.fill: parent
      Text{
        id: networkIcon
        font.pixelSize: Theme.barFontSize
        font.family: Theme.fontFamily
        color: Theme.text

        text:{
          if (!Network.isActive) return "󰤮 "
          if (Network.isWired) return "󰈀 "
          return "󰤨 "
        }
      }
      Text{
        id: networkStat
        font.pixelSize: Theme.barFontSize
        font.family: Theme.fontFamily
        color: Theme.text
        text: Network.connectivityText
      }
    }
  }
}
