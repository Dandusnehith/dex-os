import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    property SessionManager sessionManager
    property TerminalBackend terminalBackend

    signal newTabRequested()
    signal closeTabRequested(string sessionId)
    signal tabActivated(string sessionId)

    readonly property color bgColor: "#1e2a3a"
    readonly property color borderColor: "#2a3a4f"
    readonly property color textColor: "#e8eef7"
    readonly property color textMuted: "#9ab0c8"
    readonly property color accentColor: "#85baff"
    readonly property color selectionColor: "rgba(133, 186, 255, 0.15)"

    color: root.bgColor
    border.bottom: 1
    border.color: root.borderColor

    RowLayout {
        anchors.fill: parent
        anchors.margins: 4
        spacing: 2

        // Tabs
        Repeater {
            model: sessionManager.sessions()
            delegate: TabButton {
                Layout.fillHeight: true
                sessionId: modelData
                sessionManager: root.sessionManager
                terminalBackend: root.terminalBackend
                active: sessionManager.sessions().indexOf(modelData) === currentTabIndex
                onClicked: root.tabActivated(modelData)
                onCloseClicked: root.closeTabRequested(modelData)
            }
        }

        Item { Layout.fillWidth: true }

        // New tab button
        ToolButton {
            iconSource: "qrc:/terminal/icons/tab-new.svg"
            toolTip: qsTr("New tab (Ctrl+Shift+T)")
            onClicked: root.newTabRequested()
        }
    }

    property int currentTabIndex: 0

    Component.onCompleted: {
        sessionManager.sessionCreated.connect(function(sessionId) {
            currentTabIndex = sessionManager.sessions().indexOf(sessionId)
        })
        sessionManager.sessionClosed.connect(function(sessionId) {
            var idx = sessionManager.sessions().indexOf(sessionId)
            if (idx >= 0 && idx < currentTabIndex) currentTabIndex--
        })
    }
}

// Tab button component
Component {
    id: tabButtonComponent
    Item {
        property string sessionId: ""
        property SessionManager sessionManager
        property TerminalBackend terminalBackend
        property bool active: false

        signal clicked
        signal closeClicked(string sessionId)

        width: 180
        height: parent.height

        Rectangle {
            anchors.fill: parent
            anchors.margins: 2
            radius: 4
            color: root.active ? "#85baff" : "transparent"
            border.color: root.active ? "#85baff" : "#2a3a4f"
            border.width: 1

            Row {
                anchors.fill: parent
                anchors.margins: 8
                spacing: 8

                Image {
                    width: 16
                    height: 16
                    source: "qrc:/terminal/icons/terminal.svg"
                    color: root.active ? "#172332" : "#e8eef7"
                }

                Text {
                    id: titleLabel
                    text: sessionId.substring(0, 8)
                    elide: Text.ElideRight
                    font.pixelSize: 12
                    font.weight: root.active ? Font.Medium : Font.Normal
                    color: root.active ? "#172332" : "#e8eef7"
                    Layout.fillWidth: true
                }

                ToolButton {
                    iconSource: "qrc:/terminal/icons/close.svg"
                    visible: mouseArea.hovered
                    onClicked: {
                        root.closeClicked(sessionId)
                    }
                }
            }

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: root.clicked()
            }
        }

        Connections {
            target: sessionManager
            function onSessionTitleChanged(sid, title) {
                if (sid === sessionId) {
                    titleLabel.text = title.length > 20 ? title.substring(0, 17) + "..." : title
                }
            }
        }
    }
}