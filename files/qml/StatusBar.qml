import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    readonly property color bgColor: "#172332"
    readonly property color borderColor: "#2a3a4f"
    readonly property color textColor: "#e8eef7"
    readonly property color textMuted: "#9ab0c8"

    color: root.bgColor
    border.top: 1
    border.color: root.borderColor

    RowLayout {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 16

        // Status message
        Label {
            id: messageLabel
            text: ""
            color: "#9ab0c8"
            font.pixelSize: 11
            Layout.fillWidth: true
        }

        // Spacer
        Item { Layout.fillWidth: true }

        // Item count
        Label {
            id: countLabel
            text: qsTr("0 items")
            color: "#9ab0c8"
            font.pixelSize: 11
        }

        // Free space
        Label {
            id: spaceLabel
            text: ""
            color: "#9ab0c8"
            font.pixelSize: 11
        }

        // Zoom slider
        RowLayout {
            spacing: 8
            Label {
                text: qsTr("Zoom")
                color: "#9ab0c8"
                font.pixelSize: 11
            }
            Slider {
                id: zoomSlider
                from: 0.5
                to: 3.0
                value: 1.0
                stepSize: 0.1
                Layout.preferredWidth: 100
            }
        }
    }

    property string message: ""

    function showMessage(text, timeout) {
        messageLabel.text = text
        if (timeout) {
            clearTimer.restart()
        }
    }

    function showError(text, timeout) {
        messageLabel.text = text
        messageLabel.color = "#f5a623"
        if (timeout) {
            clearTimer.restart()
        }
    }

    Timer {
        id: clearTimer
        interval: timeout || 3000
        repeat: false
        onTriggered: {
            messageLabel.text = ""
            messageLabel.color = "#9ab0c8"
        }
    }

    property int timeout: 3000

    function setItemCount(count) {
        countLabel.text = qsTr("%1 items", "").arg(count)
    }

    function setFreeSpace(bytes) {
        if (bytes < 1024 * 1024 * 1024) {
            spaceLabel.text = qsTr("Free: %1 MB").arg((bytes / (1024 * 1024)).toFixed(0))
        } else {
            spaceLabel.text = qsTr("Free: %1 GB").arg((bytes / (1024 * 1024 * 1024)).toFixed(1))
        }
    }
}