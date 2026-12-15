import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    property TerminalWidget terminalWidget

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

        Label {
            id: sessionLabel
            text: qsTr("No session")
            color: "#9ab0c8"
            font.pixelSize: 11
        }

        Item { Layout.fillWidth: true }

        Label {
            text: qsTr("UTF-8")
            color: "#9ab0c8"
            font.pixelSize: 11
        }

        Label {
            text: qsTr("LF")
            color: "#9ab0c8"
            font.pixelSize: 11
        }

        Item { Layout.fillWidth: true }

        // Zoom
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
                onValueChanged: {
                    // Apply zoom to terminal widget
                }
            }
        }
    }
}