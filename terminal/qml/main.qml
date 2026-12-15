import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import DexTerminal 1.0

ApplicationWindow {
    id: window
    visible: true
    width: 1024
    height: 700
    minimumWidth: 600
    minimumHeight: 400
    title: qsTr("DEX Terminal")
    flags: Qt.Window | Qt.WindowCloseButtonHint | Qt.WindowMinMaxButtonsHint

    TerminalBackend {
        id: terminalBackend
        Component.onCompleted: load()
    }

    ProfileManager {
        id: profileManager
    }

    SessionManager {
        id: sessionManager
        terminalBackend: terminalBackend
        profileManager: profileManager
        onSessionCreated: tabBar.addTab(sessionId)
        onSessionClosed: tabBar.removeTab(sessionId)
        onOutputReceived: tabBar.appendOutput(sessionId, output)
        onSessionTitleChanged: tabBar.updateTitle(sessionId, title)
        onSessionDirChanged: tabBar.updateDir(sessionId, dir)
    }

    readonly property color bgColor: "#172332"
    readonly property color panelColor: "#1e2a3a"
    readonly property color borderColor: "#2a3a4f"
    readonly property color textColor: "#e8eef7"
    readonly property color textMuted: "#9ab0c8"
    readonly property color accentColor: "#85baff"

    Rectangle {
        anchors.fill: parent
        color: window.bgColor
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Tab bar
        TabBar {
            id: tabBar
            Layout.fillWidth: true
            Layout.preferredHeight: 36
            sessionManager: sessionManager
            terminalBackend: terminalBackend
            onNewTabRequested: sessionManager.createSession()
            onCloseTabRequested: sessionManager.closeSession(sessionId)
            onTabActivated: sessionManager.resizeSession(sessionId, terminalWidget.cols, terminalWidget.rows)
        }

        // Terminal area
        TerminalWidget {
            id: terminalWidget
            Layout.fillWidth: true
            Layout.fillHeight: true
            sessionManager: sessionManager
            terminalBackend: terminalBackend
        }

        // Status bar
        StatusBar {
            id: statusBar
            Layout.fillWidth: true
            Layout.preferredHeight: 28
            terminalWidget: terminalWidget
        }

        // Context menu
        Menu {
            id: contextMenu
            property string targetSessionId: ""

            MenuItem {
                text: qsTr("Copy")
                shortcut: StandardKey.Copy
                onTriggered: terminalWidget.copy()
            }
            MenuItem {
                text: qsTr("Paste")
                shortcut: StandardKey.Paste
                onTriggered: terminalWidget.paste()
            }
            MenuSeparator {}
            MenuItem {
                text: qsTr("Copy as HTML")
                onTriggered: terminalWidget.copyAsHtml()
            }
            MenuSeparator {}
            MenuItem {
                text: qsTr("Select All")
                shortcut: StandardKey.SelectAll
                onTriggered: terminalWidget.selectAll()
            }
            MenuItem {
                text: qsTr("Clear Selection")
                onTriggered: terminalWidget.clearSelection()
            }
            MenuSeparator {}
            MenuItem {
                text: qsTr("Clear Scrollback")
                onTriggered: terminalWidget.clearScrollback()
            }
            MenuItem {
                text: qsTr("Reset Terminal")
                onTriggered: terminalWidget.reset()
            }
            MenuSeparator {}
            MenuItem {
                text: qsTr("Profile Preferences...")
                onTriggered: preferencesDialog.open()
            }
        }

        // Context menu handling
        MouseArea {
            anchors.fill: terminalWidget
            acceptedButtons: Qt.RightButton
            onClicked: {
                if (mouse.button === Qt.RightButton) {
                    contextMenu.popup()
                }
            }
        }

        // Preferences dialog
        Dialog {
            id: preferencesDialog
            title: qsTr("Profile Preferences")
            standardButtons: Dialog.Ok | Dialog.Cancel | Dialog.Apply

            ColumnLayout {
                spacing: 16
                SettingsGroup {
                    title: qsTr("Shell")
                    RowLayout {
                        Label { text: qsTr("Default shell"); Layout.preferredWidth: 120 }
                        ComboBox {
                            Layout.fillWidth: true
                            model: terminalBackend.availableShells()
                            currentText: terminalBackend.defaultShell
                            onCurrentTextChanged: terminalBackend.setDefaultShell(currentText)
                        }
                    }
                }

                SettingsGroup {
                    title: qsTr("Appearance")
                    RowLayout {
                        Label { text: qsTr("Font"); Layout.preferredWidth: 100 }
                        FontComboBox {
                            Layout.fillWidth: true
                            model: terminalBackend.availableFonts()
                            currentFont.family: terminalBackend.fontFamily
                            onCurrentFont.familyChanged: terminalBackend.setFontFamily(currentFont.family)
                        }
                    }
                    RowLayout {
                        Label { text: qsTr("Font size"); Layout.preferredWidth: 100 }
                        SpinBox {
                            value: terminalBackend.fontSize
                            from: 8; to: 32
                            onValueChanged: terminalBackend.setFontSize(value)
                        }
                    }
                    RowLayout {
                        Label { text: qsTr("Color scheme"); Layout.preferredWidth: 100 }
                        ComboBox {
                            Layout.fillWidth: true
                            model: terminalBackend.availableColorSchemes()
                            currentText: terminalBackend.colorScheme
                            onCurrentTextChanged: terminalBackend.setColorScheme(currentText)
                        }
                    }
                }

                SettingsGroup {
                    title: qsTr("Behavior")
                    Switch { checked: terminalBackend.bellEnabled; onToggled: terminalBackend.setBellEnabled(checked) }
                    Label { text: qsTr("Bell") }
                    Switch { checked: terminalBackend.cursorBlink; onToggled: terminalBackend.setCursorBlink(checked) }
                    Label { text: qsTr("Cursor blink") }
                    ComboBox {
                        Layout.preferredWidth: 150
                        model: ["block", "underline", "ibeam"]
                        currentText: terminalBackend.cursorShape
                        onCurrentTextChanged: terminalBackend.setCursorShape(currentText)
                    }
                    Label { text: qsTr("Cursor shape") }
                    SpinBox {
                        value: terminalBackend.scrollbackLines
                        from: 1000; to: 100000; stepSize: 1000
                        onValueChanged: terminalBackend.setScrollbackLines(value)
                    }
                    Label { text: qsTr("Scrollback lines") }
                }
            }

            onAccepted: terminalBackend.save()
            onApply: terminalBackend.save()
        }
    }
}

// Reusable settings group
Component {
    id: settingsGroupComponent
    ColumnLayout {
        Layout.fillWidth: true
        spacing: 12

        Text {
            text: title
            color: "#85baff"
            font.pixelSize: 11
            font.weight: Font.Bold
            letterSpacing: 0.5
        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: "#2a3a4f"
        }
    }
}