import Quickshell
import Quickshell.Io
import QtQuick
import "launcher"
import "bar"

ShellRoot{
  id: root
  property bool launcherOpen: false
  property bool bar: true

  IpcHandler {
    target:"shell"
    function launcher():void{ root.launcherOpen=!root.launcherOpen}
    function bar():void{ root.bar=!root.bar}
  }

  Launcher{shell:root}
  Bar{shell:root}
}
