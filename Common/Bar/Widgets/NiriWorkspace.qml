import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import qs.Services
import qs

Item{
  id:root
  property string screen:""
  property var workspaces: Niri.workspaces
  property int minworkspaces: 2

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
        model:workspaces?workspaces.filter(w=>w.output === root.screen):minworkspaces

        Rectangle{
          id: workspacebtn
          required property var modelData
          readonly property bool active: modelData.is_focused

          implicitWidth:workspaceid.implicitWidth+Theme.spacing+10
          implicitHeight:workspaceid.implicitHeight+Theme.spacing
          //color: Niri.activeWorkspacesId===modelData.id?Theme.accent:Theme.surface
          color: active?Theme.accent:Theme.surface
          radius:Theme.radius

          Text{
            id:workspaceid
            anchors.centerIn: parent
            text: modelData.idx
            color: active?Theme.accent:Theme.text
            font.pixelSize: Theme.barFontSize
            font.family: Theme.fontFamily
          }
          MouseArea{
            id:workspaceaction
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
            onPressed: function(mouse){
              if(mouse.button === Qt.LeftButton){
                Niri.focusWorkspace(modelData.idx)
              }
            }
            onClicked: function(mouse){
              if(mouse.button === Qt.LeftButton){
                Niri.focusWorkspace(modelData.idx)
              }
            }
          }
        }
      }
    }
  }
}
