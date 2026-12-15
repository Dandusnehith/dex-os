import QtQuick
import QtQuick.Controls

Item {
    id: root
    visible: false

    property int current: 0
    property int total: 1
    property string currentFile: ""

    function show(current, total, file) {
        root.current = current
        root.total = total
        root.currentFile = file
        root.visible = true
    }

    function hide() {
        root.visible = false
    }

    Rectangle {
        anchors.centerIn: parent
        width: Math.min(parent.width * 0.8, 400)
        height: 160
        radius: 12
        color: "#1e2a3a"
        border.color: "#85baff"
        border.width: 2

        Column {
            anchors.centerIn: parent
            spacing: 16

            Label {
                anchors.horizontalCenter: parent.horizontalCenter
                text: qsTr("Processing...")
                color: "#e8eef7"
                font.pixelSize: 16
                font.weight: Font.Medium
            }

            Label {
                anchors.horizontalCenter: parent.horizontalCenter
                text: currentFile
                color: "#9ab0c8"
                font.pixelSize: 12
                elide: Text.ElideMiddle
                width: parent.width - 40
            }

            ProgressBar {
                width: parent.width - 40
                from: 0
                to: total
                value: current
            }

            Label {
                anchors.horizontalCenter: parent.horizontalCenter
                text: qsTr("%1 of %2 (%3%)").arg(current).arg(total).arg(total > 0 ? Math.round((current / total) * 100) : 0)
                color: "#9ab0c8"
                font.pixelSize: 12
            }

            Button {
                text: qsTr("Cancel")
                onClicked: {
                    // Would need to signal cancellation to fileOps
                    hide()
                }
            }
        }
    }
}