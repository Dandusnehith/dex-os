import QtQuick
import QtQuick.Controls

Item {
    id: root
    property SessionManager sessionManager
    property TerminalBackend terminalBackend

    property int cols: 80
    property int rows: 24

    readonly property color bgColor: "#172332"
    readonly property color textColor: "#e8eef7"
    readonly property color cursorColor: "#85baff"

    Rectangle {
        anchors.fill: parent
        color: root.bgColor

        // Terminal display area
        TextArea {
            id: terminalDisplay
            anchors.fill: parent
            anchors.margins: 8
            readOnly: true
            wrapMode: TextArea.Wrap
            font.family: terminalBackend.fontFamily
            font.pixelSize: terminalBackend.fontSize
            background: Rectangle { color: root.bgColor; border.color: "#2a3a4f"; border.width: 1; radius: 4 }
            textColor: root.textColor
            selectionColor: "rgba(133, 186, 255, 0.3)"
            cursorVisible: terminalBackend.cursorBlink
            selectByMouse: true
            textFormat: TextArea.RichText
        }

        // Input line (for simple interaction - in real implementation would use a proper terminal emulator)
        Rectangle {
            id: inputLine
            width: parent.width
            height: 32
            anchors.bottom: parent.bottom
            anchors.margins: 8
            radius: 4
            color: "#1e2a3a"
            border.color: "#2a3a4f"
            border.width: 1
            visible: false

            TextInput {
                id: inputField
                anchors.fill: parent
                anchors.margins: 8
                font.family: terminalBackend.fontFamily
                font.pixelSize: terminalBackend.fontSize
                color: "#e8eef7"
                onAccepted: {
                    if (text) {
                        sessionManager.sendInput(currentSessionId, text + "\n")
                        text = ""
                    }
                }
            }
        }
    }

    property string currentSessionId: ""

    function appendOutput(sessionId, output) {
        if (sessionId === currentSessionId) {
            terminalDisplay.append(output)
        }
    }

    function copy() {
        terminalDisplay.copy()
    }

    function paste() {
        terminalDisplay.paste()
    }

    function copyAsHtml() {
        // Copy as HTML with formatting
    }

    function selectAll() {
        terminalDisplay.selectAll()
    }

    function clearSelection() {
        terminalDisplay.selectAll()
        terminalDisplay.selectedText = ""
    }

    function clearScrollback() {
        terminalDisplay.text = ""
    }

    function reset() {
        terminalDisplay.text = ""
    }

    property string currentSessionId: ""

    Connections {
        target: sessionManager
        function onSessionCreated(sessionId) {
            if (currentSessionId === "") {
                currentSessionId = sessionId
            }
        }
        function onSessionClosed(sessionId) {
            if (sessionId === currentSessionId) {
                var sessions = sessionManager.sessions()
                currentSessionId = sessions.length > 0 ? sessions[0] : ""
            }
        }
    }
}