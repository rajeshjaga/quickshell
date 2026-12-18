pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.UPower

Singleton{
  id:root
  //main battery
  //validate and then pick values
  property var battery:       UPower.displayDevice
  property int percent:       battery&&battery.isPresent?Math.round(battery.percentage*100):0
  property string batPercent: battery&&battery.isPresent?percent+ "%": "NoBattery"
  property string batStatus:  battery&&battery.isPresent?getStatus(battery,percent):"No Power Battery"

  //TODO: need a better implementation
  function getStatus(bat,percentage){
    if(!bat.isLaptopBattery) return "󱟨"

    if(bat.state===UPowerDeviceState.Charging){
      return "󰂄"
    }
    else{
      if( percentage >= 95){
        return "󰁹"
      }
      else if( percentage >= 90){
        return "󰂂"
      }
      else if(percentage >= 80){
        return "󰂁"
      }
      else if(percentage >= 70){
        return "󰂀"
      }
      else if(percentage >= 60){
        return "󰁿"
      }
      else if(percentage >= 50){
        return "󰁾"
      }
      else if(percentage >= 40){
        return "󰁽"
      }
      else if(percentage >= 30){
        return "󰁼"
      }
      else if(percentage >= 20){
        return "󰁻"
      }
      else if(percentage >= 10){
        return "󰁺"
      }
      else{
        return "󱟨"
      }
    }
  }
}
