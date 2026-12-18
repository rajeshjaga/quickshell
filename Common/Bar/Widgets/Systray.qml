import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import qs

Item{
  id:root

  implicitWidth:systray.implicitWidth
  implicitHeight:systray.implicitHeight

  Rectangle{
    id:systray

    implicitWidth:sysitems.implicitWidth+10
    implicitHeight:sysitems.implicitHeight+2

    color:Theme.surface
    radius: Theme.radius

    RowLayout{
      id: sysitems
      anchors.centerIn: parent
      spacing:5

      Repeater{
        model:SystemTray.items

        IconImage{
          id:sysitem
          required property SystemTrayItem modelData
          implicitSize: Theme.systrayIconSize
          source: modelData.icon
          layer.enabled: sysitem.modelData.icon.toString().includes("symbolic")
          layer.effect: MultiEffect{
            brightness: 1.0
            colorization: 1.0
            colorizationColor:Theme.text
          }
          MouseArea {
            id: mshover
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
            onClicked: mouse => {
              const item = sysitem.modelData
              if (mouse.button === Qt.LeftButton) {
                item.activate()
              } else if (mouse.button === Qt.RightButton && item.hasMenu) {
                menuAnchor.open()
              } else if (mouse.button === Qt.MiddleButton) {
                item.secondaryActivate()
              }
            }
          }
        }
      }
    }
  }
}
