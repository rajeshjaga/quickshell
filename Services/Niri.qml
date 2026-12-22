pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton{
  id:root

  property var workspaces:[]
  property int activeWorkspacesId:1
  property bool refetch: true

  Process {
    id:fetchWs
    command:[ "niri", "msg", "--json", "workspaces" ]
    running: true
    stdout: StdioCollector {
      onStreamFinished: {
        try{
          const line = JSON.parse(text);
          line.sort((a,b) => a.idx - b.idx);
          root.workspaces=line;
        }
        catch(e){
        }
      }
    }
    onExited: if ( root.refetch) {root.refetch = false; running = true }
  }

  // Process {
  //   id:fetchWindow
  //   command:[ "niri", "msg", "--json", "windows" ]
  //   running: true
  //   stdout: StdioCollector {
  //     onStreamFinished: {
  //       try{
  //         const line = JSON.parse(text);
  //         console.log(text)
  //       }
  //       catch(e){
  //         console.log(e)
  //       }
  //     }
  //   }
  // }

  function prefetch(){
    if(fetchWs.running) refetch = true
    else fetchWs.running = true
  }
  Process {
    id: niriStream
    command: ["niri", "msg", "--json", "event-stream"]
    running: true
    stdout: SplitParser{
      onRead: line =>{
        if(!line){return;}
        let ev
        try{
          ev=JSON.parse(line)
        }catch(e){
          console.log(e);
          return;
        }
        if(!ev || typeof ev !== "object") return;
        const name = Object.keys(ev)[0];

        if( (name==="WorkspaceActivated") || (name === "WorkspacesChanged") ){
          root.prefetch()
        }
        // if(name==="WorkspaceActivated") {
        //   root.activeWorkspacesId=ev.WorkspaceActivated.id
        //   if(!fetchWs.running){ fetchWs.running=true}
        // }
        // if( name === "WorkspacesChanged"){
        //   if(!fetchWs.running){ fetchWs.running=true}
        // }
      }
    }
  }

  Component.onCompleted: {
    if(!niriStream.running) niriStream.running=true
  }

  function focusWorkspace(idx){
    Quickshell.execDetached(["niri", "msg", "action", "focus-workspace",idx])
  }
}
