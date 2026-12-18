import Quickshell
import QtQuick
import QtQuick.Layouts
import qs

Item{
  id:root

  implicitWidth:clock.implicitWidth
  implicitHeight:clock.implicitHeight


  SystemClock{
    id: barClock
    precision: SystemClock.Minutes
  }

  Rectangle{
    id: clock

    radius: Theme.radius
    color: Theme.surface

    implicitWidth:row.implicitWidth+2
    implicitHeight:row.implicitHeight+Theme.heightSpace

    RowLayout{
      id: row

      anchors.centerIn:parent
      spacing:2


      Rectangle{
        id: timeContainer

        color: Theme.surface
        radius: Theme.radius

        implicitWidth:clocktime.implicitWidth
        implicitHeight:clocktime.implicitHeight

        Text{
          id: clocktime

          leftPadding:5
          rightPadding:5

          color: Theme.text

          font.pixelSize: Theme.barFontSize
          font.family: Theme.fontFamily
          font.bold: true

          text: Qt.formatDateTime(barClock.date, "ddd dd MMMM hh:mm")
        }
      }
    }
  }
}
