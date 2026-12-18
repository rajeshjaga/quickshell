import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Scope {
  id: scope
  property var shell

  PanelWindow {
    id: win
    implicitWidth: 480
    implicitHeight: 500
    visible: scope.shell.launcherOpen
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    WlrLayershell.namespace: "launcher"

    property var results: {
      const q = input.text.toLowerCase()
      return DesktopEntries.applications.values
      .filter(a => !a.noDisplay && a.name.toLowerCase().includes(q))
      .sort((a, b) =>
      (b.name.toLowerCase().startsWith(q) - a.name.toLowerCase().startsWith(q))
      || a.name.localeCompare(b.name))

    }

    onVisibleChanged: if (visible) { input.text = ""; input.forceActiveFocus() }

    MouseArea { anchors.fill: parent; onClicked: scope.shell.launcherOpen = false }

    ColumnLayout{
      anchors.fill:parent
      spacing:2 
      Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 50
        radius: 1
        color: "#1e1e2e"
        border.color: "#45475a"

        MouseArea { anchors.fill: parent }

        TextInput {
          id: input
          width: parent.width
          padding: 8
          color: "#cdd6f4"
          font.pixelSize: 24
          focus: true
          onTextChanged: list.currentIndex = 0
          Keys.onEscapePressed: scope.shell.launcherOpen = false
          Keys.onDownPressed: list.currentIndex = Math.min(list.currentIndex + 1, list.count - 1)
          Keys.onUpPressed: list.currentIndex = Math.max(list.currentIndex - 1, 0)
          Keys.onReturnPressed: {
            const a = win.results[list.currentIndex]
            if (a) { a.execute(); scope.shell.launcherOpen = false }
          }
          Text {
            padding: 8
            visible: input.text === ""
            text: "Search applications"
            color: "#6c7086"
            font.pixelSize: 24
          }
        }
      }
      Rectangle{
        color: "#1e1e2e"
        height: parent.height
        ScrollView{
          id:scrollview
          ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
          ListView {
            id: list
            width: parent.width - 16
            height:parent.height 
            spacing: 10
            model: win.results
            interactive: false
            delegate: Rectangle {
              required property var modelData
              required property int index
              width: list.width
              height: 34
              radius: 1
              color: ListView.isCurrentItem ? "#313244" : "transparent"
              Row {
                anchors {
                  left: parent.left
                  leftMargin: 8
                  verticalCenter: parent.verticalCenter
                }
                spacing: 8
                Image {
                  width: 36; height: 36
                  source: Quickshell.iconPath(modelData.icon, true)
                  sourceSize: Qt.size(36, 36)
                }
                Text { text: modelData.name; color: "#cdd6f4"; font.pixelSize: 24 }
              }
              MouseArea {
                anchors.fill: parent
                onClicked: { modelData.execute(); scope.shell.launcherOpen = false }
              }
            }
          }
        }
      }
    }
  }
}
