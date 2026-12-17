import QtQuick

Rectangle {
    property int stage
    color: "#101823"
    Image {
        anchors.centerIn: parent
        source: "file:///usr/share/icons/hicolor/scalable/apps/studio.dsdex.Monitor.svg"
        sourceSize: Qt.size(96,96)
        opacity: stage >= 5 ? 0 : 1
        Behavior on opacity { NumberAnimation { duration: 300; easing.type: Easing.InOutQuad } }
    }
    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        y: Math.round(parent.height * 0.62)
        opacity: stage >= 5 ? 0 : 1
        Behavior on opacity { NumberAnimation { duration: 300 } }
        width: 180
        height: 4
        radius: 2
        color: "#293952"
        Rectangle {
            width: parent.width * Math.min(1,stage/5)
            height: parent.height
            color: "#81d9ff"
            radius: 2
            Behavior on width { NumberAnimation { duration: 320; easing.type: Easing.InOutQuad } }
        }
    }
}
