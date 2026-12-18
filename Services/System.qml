pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton{
  id: root

  property int coretemp: 0

  Process{
    id: cputemp
    command: [ "sh", "-c",
    "for i in /sys/class/hwmon/hwmon*; do "+
    "case $(cat $i/name) in coretemp|k10temp) cat $i/temp1_input; break;; esac; done"]
    running: true
    stdout: StdioCollector{
      onStreamFinished:  {
        const v = parseInt(text)
        if(!isNaN(v)) root.coretemp=Math.round(v/1000)
      }
    }
  }

  Timer{
    interval: 2000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: if(!cputemp.running){ cputemp.running = !cputemp.running}
  }
  function getIcon(temp){
    if(!isNaN(temp)){
      if(temp>=78){
        return ""
      }
      else if(temp>=68){
        return ""
      }
      else if(temp>=61){
        return ""
      }
      else if(temp>=50){
        return ""
      }
      else if(temp>=40){
        return ""
      }
      else{
        return ""
      }
    }
    else{
      return "󱔱 "
    }
  }
    property string tempIcon:coretemp?getIcon(coretemp):"󱔱 "
}

