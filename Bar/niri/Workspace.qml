import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import "../services/"
import qs

Item{
  id:root
  property string screen:""
  property var workspaces: Niri.workspaces

  implicitWidth:workspacecontainer.implicitWidth
  implicitHeight:workspacecontainer.implicitHeight

  Rectangle{
    id: workspacecontainer
    implicitWidth:workspacerepeat.implicitWidth+10
    implicitHeight:workspacerepeat.implicitHeight+Theme.heightSpace
    color: Theme.surface
    anchors.centerIn: parent
    radius: Theme.radius

    RowLayout{
      id: workspacerepeat
      anchors.centerIn: parent
      spacing:2

      Repeater{
        model:workspaces.filter(w=>w.output === root.screen)

          Rectangle{

            implicitWidth:workspace.implicitWidth+Theme.spacing+10
            implicitHeight:workspace.implicitHeight+Theme.spacing
            color: Niri.activeWorkspacesId===modelData.id?Theme.accent:Theme.surface
            radius:Theme.radius
            Text{
              id:workspace
              text: modelData.idx
              anchors.centerIn: parent
              color: Niri.activeWorkspacesId===modelData.id?Theme.surface:Theme.text
              font.pixelSize: Theme.barFontSize
              font.family: Theme.fontFamily
              font.bold: true
            }
            MouseArea {
              Layout.fillWidth: true
              Layout.fillHeight: true
              acceptedButtons: Qt.LeftButton | Qt.RightButton
              onClicked: mouse =>{
                if(mouse.button === Qt.LeftButton) Niri.focusWorkspace(modelData.id)
                console.log(modelData.id)
              }
            }
          }
        }
      }
    }
  }
