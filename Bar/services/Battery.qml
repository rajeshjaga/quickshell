pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Services.UPower

Singleton{
  id: root

  property var battery: UPower.displayDevice
  readonly property bool batteryPresent: battery.isPresent
  readonly property int batPercent: Math.round(battery.percentage*100)
  readonly property var batteryIconPer: batPercent? batteryIconStyle(batPercent): "󰂃"

  function batteryIconStyle(percent){
    if(battery.isPresent){
      if(battery.state === UPowerDeviceState.Charging){
        console.log("chargin")
        return "󰂄"
      }
      else{
        if( percent >= 90){
          return "󰂂"
        }
        else if(percent >= 80){
          return "󰂁"
        }
        else if(percent >= 70){
          return "󰂀"
        }
        else if(percent >= 60){
          return "󰁿"
        }
        else if(percent >= 50){
          return "󰁾"
        }
        else if(percent >= 40){
          return "󰁽"
        }
        else if(percent >= 30){
          return "󰁼"
        }
        else if(percent >= 20){
          return "󰁻"
        }
        else if(percent >= 10){
          return "󰁺"
        }
      }
    }
  }
}
