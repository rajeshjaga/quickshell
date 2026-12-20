import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Wayland
import qs
import qs.Common.Bar.Widgets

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
      implicitWidth: screen.width
      anchors.top: true
      margins.left: 5
      margins.right: 5
      color: "transparent"

      Rectangle{
        anchors.fill:parent
        color: Theme.bg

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

            NiriWorkspace{screen:barWindow.modelData.name}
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
            Network{}
            Volume{}
            Battery{}
            Systray{}

          }
        }
      }
    }
  }
}
