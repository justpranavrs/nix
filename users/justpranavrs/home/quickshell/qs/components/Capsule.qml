// ~/.config/quickshell/components/Capsule.qml

import Quickshell
import QtQuick

PanelWindow { // A capsule shaped window used for widgets
  id: root

  // the child items placed inside "Capsule" become children of "Item".
  default property alias itemData: item.data

  property color backgroundColor: "black" // background color of widget

  color: "transparent" // color set to transparent so the Rectangle takes care of the color.

  // Rectangle is wrapped around Text to get rounded capsule shaped look.
  Rectangle {
    anchors.fill: parent // same geometry as PanelWindow.
    radius: height / 2 // capsule shaped look
    color: root.backgroundColor
  }

  Item { // the item inside the capsule
    id: item
    anchors.fill: parent
  }
}
