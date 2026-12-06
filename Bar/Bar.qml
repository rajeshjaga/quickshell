import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Wayland
import qs
import "Widgets/audio"
import "Widgets/battery"
import "Widgets/clock"
import "Widgets/cpu"
import "Widgets/network"
import "Widgets/systray"
import qs.Bar.niri

Scope{
  id:scope
  property var shell

  Variants{
    model: Quickshell.screens

    PanelWindow{
      id:barWindow
      required property var modelData
      visible: scope.shell.barVisible
      screen: modelData
      implicitHeight: Theme.barHeight
      implicitWidth: screen.width - 10
      anchors.top: true
      margins.bottom: 5
      margins.top: 5
      margins.left: 5
      margins.right: 5
      color: "transparent"

      Rectangle{
        anchors.fill:parent
        color: Theme.bg
        radius:Theme.radius
        RowLayout{
          anchors.fill:parent
          anchors.leftMargin: 5
          anchors.rightMargin: 5
          spacing: 10

          RowLayout{
            id: windowmanager
            Layout.fillWidth:true
            Layout.preferredWidth: 1
            spacing: 5
            Workspace{screen:barWindow.modelData.name}
            Window{}
            Item{ Layout.fillWidth:true }
          }

          Clock{}
          RowLayout{
            id: systemsBar
            Layout.fillWidth:true
            Layout.preferredWidth: 1
            spacing: 5

            Item{ Layout.fillWidth:true }
            Temp{}
            Wifi{}
            Volume{}
            Battery{}
            Systray{}
          }
        }
      }
    }
  }
}
