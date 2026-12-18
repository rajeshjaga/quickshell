import Quickshell
import Quickshell.Io
import QtQuick
import qs.Common.launcher
import qs.Common.Bar

ShellRoot{
  id: root
  property bool launcherOpen: false
  property bool barVisible: true


  IpcHandler {
    target:"shell"
    function launcher():void{ root.launcherOpen=!root.launcherOpen}
    function bar():void{ root.bar=!root.bar}
  }

  Launcher{shell:root}
  Bar{shell:root }
}
