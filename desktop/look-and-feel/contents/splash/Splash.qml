import QtQuick

Rectangle {
    property int stage
    color: "#101823"
    Image {
        anchors.centerIn: parent
        source: "file:///usr/share/icons/hicolor/scalable/apps/studio.dsdex.Monitor.svg"
        sourceSize: Qt.size(112,112)
        opacity: stage >= 5 ? 0 : 1
        Behavior on opacity { NumberAnimation { duration: 180 } }
    }
    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        y: parent.height / 2 + 94
        width: 180
        height: 3
        radius: 2
        color: "#293952"
        Rectangle {
            width: parent.width * Math.min(1,stage/5)
            height: parent.height
            color: "#81d9ff"
            radius: 2
            Behavior on width { NumberAnimation { duration: 180 } }
        }
    }
}
