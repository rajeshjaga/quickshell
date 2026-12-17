import Quickshell
import QtQuick
import QtQuick.Layouts

PanelWindow{
  id:lockscreen

  anchors{
    left: true
    right: true
    top: true
    bottom: true
  }

  color: "#ddeedd"
  visible: true

  Clock{
    anchors.centerIn: parent
  }
}
