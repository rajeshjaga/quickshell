pragma Singleton
import QtQuick

QtObject{
  id: root
  property int radius: 3
  property int currentIndex: 0
  property int barHeight: 36
  property int heightSpace: 2
  property int spacing: 2
  readonly property var schemes:[
    {
      name: "Catppuccin Mocha",
      bg: "#1e1e2e",
      surface: "transparent",
      text: "#cdd6f4",
      accent: "#cba6f7",
      secondary: "#89b4fa",
      alert: "#f38ba8"
    }
  ]
  readonly property var active:schemes[currentIndex]
  readonly property color bg: active.bg
  readonly property color surface: active.surface
  readonly property color text: active.text
  readonly property color accent: active.accent
  readonly property color secondary: active.secondary
  readonly property color alert: active.alert

  property var fontFamily: "JetBrainsMono Nerd Font"
  readonly property int barFontSize: 16
  readonly property int uIFontSize: 12
  readonly property int systrayIconSize: 22

  function nextTheme() {
        currentIndex = (currentIndex + 1) % schemes.length;
  }
}
