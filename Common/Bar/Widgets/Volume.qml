import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import qs

Item{
  id: root
  implicitWidth:volumeContainer.implicitWidth
  implicitHeight:volumeContainer.implicitHeight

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
    bus === "usb"){
        return" "
      }else{
        return " "
      }
  }

  readonly property real volume: defaultSink?.audio?.volume ?? 0
  readonly property bool mute: defaultSink?.audio?.muted ?? false

  Rectangle{
    id: volumeContainer
    implicitWidth: row.implicitWidth+16
    implicitHeight: row.implicitHeight+Theme.heightSpace
    radius: Theme.radius
    color: Theme.surface

    Row{
      id: row
      spacing: Theme.spacing
      anchors.centerIn: parent

      Text{
        id:volIcon
        color: Theme.text
        text: sinktracker(defaultSink)
        font.pixelSize: Theme.barFontSize
        font.family: Theme.fontFamily
      }

      Text{
        id:vol
        Layout.alignment: Qt.AlignCenter
        color: Theme.text
        text: (mute?"Muted":Math.round(volume*100) + "%")
        font.pixelSize: Theme.barFontSize
        font.family: Theme.fontFamily
      }
    }
  }
}
