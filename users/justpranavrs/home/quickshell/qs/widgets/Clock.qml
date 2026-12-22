// ~/.config/quickshell/widgets/Clock.qml

import Quickshell
import Quickshell.Wayland
import QtQuick

import qs.components
import qs.config

Scope { // The root Qt object of the clock widget.
  id: root

  readonly property string namespace: "widget:clock" // namespace for wayland compositors to recognize
  readonly property color backgroundColor: "black" // background color of the widget
  readonly property color foregroundColor: "white" // color of the text for the widget
  readonly property string time: Qt.formatDateTime(clock.date, "hh:mm") // computed as clock.date updates

  // SystemClock reads directly from the system clock with precision in minutes.
  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  Variants { // dynamic instances are created as "model" updates
    model: Quickshell.screens // all the available display outputs

    Capsule { // A window attached to screen edges by anchors.
      required property var modelData // screens from the list will be injected into "modelData"
      screen: modelData // set it to the output

      anchors.top: true // anchored to the top
      margins.top: 2 // offset from the top of the window.
      backgroundColor: root.backgroundColor

      implicitWidth: clockText.width + 36
      implicitHeight: clockText.height + 12

      // Wayland specific configurations
      WlrLayershell.namespace: root.namespace

      // text displayed from clock
      Text {
        id: clockText
        anchors.centerIn: parent // center with respect to Capsule
        text: root.time // get text from clock

        // styling and fonts
        color: root.foregroundColor
        font {
          family: Theme.fontFamily
          pixelSize: Theme.fontSize
          bold: true
        }
      }
    }
  }
}
