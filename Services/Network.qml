pragma Singleton
import Quickshell
import QtQml
import Quickshell.Networking

Singleton{
  id: root

  function getactive(type){
    return Networking.devices.values.find(e=> e.type ===type && e.connected) ?? null
  }

  readonly property var wifidevice :  getactive(DeviceType.Wifi)
  readonly property var wiredevice :  getactive(DeviceType.Wired)

  readonly property var activeDevice: wiredevice??wifidevice
  readonly property bool isActive:    activeDevice !== null
  readonly property bool isWired:     wiredevice !== null
  readonly property bool hasInternet: Networking.connectivity === NetworkConnectivity.Full
  readonly property string connectivityText: {
    switch (Networking.connectivity){
      case NetworkConnectivity.Full:    return "Online"
      case NetworkConnectivity.Limited: return "No Internet"
      case NetworkConnectivity.Portal:  return "Captive Portal"
      case NetworkConnectivity.None:    return "Offline"
      default:                          return "Unknown"
    }
  }
  Timer{
    interval:5000
    running: Networking.canCheckConnectivity
    repeat: true
    onTriggered: Networking.checkConnectivity()
  }
}
