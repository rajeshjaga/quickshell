import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import Quickshell.Services.UPower
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick.Effects
import ".."

Scope{
  id:scope
  property var shell
  property var bat:UPower.displayDevice
  property var batState: (bat.state === UPower.displayDevice.state)? "󰂄 ": "󰁹 "
  property var defaultSink: Pipewire.defaultAudioSink

  PwObjectTracker{
    objects: [defaultSink]
  }
  function sinktracker(sink){
    if(!sink){  return" " }

    const name = (sink.nickname || sink.description ||"").toLowerCase()
    const props = sink.properties || {}
    const bus = (props["device.bus"]||"").toLowerCase()

    if (name.includes("headset") ||
    name.includes("headphone") ||
    name.includes("dac")||
    bus === "usb"
  ){
    return" "
  }else{
    return " "
  }

}

Variants{

  model: Quickshell.screens

  PanelWindow{
    id:barWindow
    required property var modelData

    visible: scope.shell.bar

    screen: modelData

    implicitHeight: 32
    implicitWidth: screen.width - 10

    anchors.top: true
    margins.bottom: 5
    margins.top: 5
    margins.left: 5
    margins.right: 5

    color: Theme.bg

    SystemClock{
      id: barClock
      precision: SystemClock.Seconds
    }

    RowLayout{
      anchors.fill:parent
      spacing: 10

      Rectangle{
        implicitHeight: workspace.implicitHeight+8
        implicitWidth: workspace.implicitWidth+16

        Layout.alignment:Qt.AlignVCenter|Qt.AlignLeft
        color: Theme.surface

        Text {
          id: workspace
          anchors.centerIn: parent
          color: Theme.text
          text: screen.name
          font.pixelSize: Theme.barFontSize
          font.family: Theme.fontFamily
        }
      }
      Item{
        Layout.fillWidth: true
      }
      Rectangle{
        implicitHeight: clock.implicitHeight+10
        implicitWidth: clock.implicitWidth+16
        Layout.alignment: Qt.AlignCenter
        color: Theme.surface
        Text{
          id: clock
          anchors.centerIn: parent
          color: Theme.text
          text: Qt.formatDateTime(barClock.date, "hh:mm - ddd dd MMM")
          font.pixelSize: Theme.barFontSize
          font.family: Theme.fontFamily
        }
      }

      Item{
        Layout.fillWidth: true
      }
      Rectangle{
        id: systemsThings
        implicitHeight: systemsBar.implicitHeight+8
        implicitWidth: systemsBar.implicitWidth+8
        color: Theme.surface
        RowLayout{
          id: systemsBar
          implicitWidth: temp.implicitWidth+wifi.implicitWidth+vol.implicitWidth+battery.implicitWidth

          anchors.fill: parent
          Layout.alignment:Qt.AlignVCenter
          spacing: 10
          layoutDirection: Qt.LeftToRight
          Text{
            id:temp
            color: Theme.text
            text: "CPU"
            font.pixelSize: Theme.barFontSize
            font.family: Theme.fontFamily
          }
          Text{
            id:wifi
            color: Theme.text
            text: "Wifi"
            font.pixelSize: Theme.barFontSize
            font.family: Theme.fontFamily
          }
          Text{
            id:vol
            readonly property real volume: defaultSink?.audio?.volume ?? 0
            readonly property bool mute: defaultSink?.audio?.muted ?? false
            color: Theme.text
            text: sinktracker(defaultSink) + (mute?"Muted":Math.round(volume*100) + "%")
            font.pixelSize: Theme.barFontSize
            font.family: Theme.fontFamily
          }
          Text{
            id:battery
            color: Theme.text
            text: batState + (bat.percentage*100) + "%"
            font.pixelSize: Theme.barFontSize
            font.family: Theme.fontFamily
          }
        }
      }
      Rectangle{
        id:systray
        implicitWidth:sysitems.implicitWidth+10
        implicitHeight:sysitems.implicitHeight+10
        color:Theme.surface
        RowLayout{
          id: sysitems
          anchors.centerIn: parent
          spacing: 10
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
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.MiddleButton
                onClicked: mouse => {
                  if (mouse.button === Qt.LeftButton) sysitem.modelData.activate()
                  else sysitem.modelData.secondaryActivate()
                }
              }
            }
          }
        }
      }
    }
  }
}
}
