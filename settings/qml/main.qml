import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import DexSettings 1.0

ApplicationWindow {
    id: window
    visible: true
    width: 900
    height: 600
    minimumWidth: 700
    minimumHeight: 500
    title: qsTr("DEX Settings")

    property SettingsBackend settingsBackend: settingsBackend

    SettingsBackend {
        id: settingsBackend
        Component.onCompleted: load()
    }

    readonly property color bgColor: "#172332"
    readonly property color panelColor: "#1e2a3a"
    readonly property color borderColor: "#2a3a4f"
    readonly property color textColor: "#e8eef7"
    readonly property color textMuted: "#9ab0c8"
    readonly property color accentColor: "#85baff"
    readonly property int spacing: 16

    Rectangle {
        anchors.fill: parent
        color: window.bgColor
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // Sidebar
        Rectangle {
            Layout.preferredWidth: 240
            Layout.fillHeight: true
            color: window.panelColor
            border.right: 1
            border.color: window.borderColor

            Column {
                anchors.fill: parent
                spacing: 0

                // Header
                Rectangle {
                    width: parent.width
                    height: 64
                    color: window.bgColor
                    border.bottom: 1
                    border.color: window.borderColor

                    Row {
                        anchors.centerIn: parent
                        spacing: 12
                        Image {
                            width: 32
                            height: 32
                            source: "qrc:/settings/icons/settings.svg"
                            color: window.accentColor
                        }
                        Text {
                            text: qsTr("DEX Settings")
                            color: window.textColor
                            font.pixelSize: 16
                            font.weight: Font.Medium
                        }
                    }
                }

                // Navigation
                ListView {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    model: navigationModel
                    delegate: NavItem {
                        width: ListView.view.width
                        onClicked: {
                            stackView.push(page)
                        }
                    }
                }

                // Footer
                Rectangle {
                    width: parent.width
                    height: 60
                    color: window.bgColor
                    border.top: 1
                    border.color: window.borderColor

                    Row {
                        anchors.centerIn: parent
                        spacing: 16
                        ToolButton {
                            iconSource: "qrc:/settings/icons/settings.svg"
                            toolTip: qsTr("Reset to defaults")
                            onClicked: settingsBackend.resetToDefaults()
                        }
                        ToolButton {
                            iconSource: "qrc:/settings/icons/document-properties.svg"
                            toolTip: qsTr("About")
                            onClicked: stackView.push("qrc:/settings/qml/pages/AboutPage.qml")
                        }
                    }
                }
            }
        }

        // Main content area
        StackView {
            id: stackView
            Layout.fillWidth: true
            Layout.fillHeight: true

            initialItem: "qrc:/settings/qml/pages/AppearancePage.qml"
        }
    }

    ListModel {
        id: navigationModel
        ListElement { title: qsTr("Appearance"); icon: "preferences-desktop-theme"; page: "qrc:/settings/qml/pages/AppearancePage.qml" }
        ListElement { title: qsTr("Displays"); icon: "video-display"; page: "qrc:/settings/qml/pages/DisplayPage.qml" }
        ListElement { title: qsTr("Network"); icon: "preferences-system-network"; page: "qrc:/settings/qml/pages/NetworkPage.qml" }
        ListElement { title: qsTr("Sound"); icon: "preferences-sound"; page: "qrc:/settings/qml/pages/SoundPage.qml" }
        ListElement { title: qsTr("Bluetooth"); icon: "preferences-system-bluetooth"; page: "qrc:/settings/qml/pages/BluetoothPage.qml" }
        ListElement { title: qsTr("Power"); icon: "preferences-system-power"; page: "qrc:/settings/qml/pages/PowerPage.qml" }
        ListElement { title: qsTr("Keyboard"); icon: "preferences-desktop-keyboard"; page: "qrc:/settings/qml/pages/KeyboardPage.qml" }
        ListElement { title: qsTr("Mouse & Touchpad"); icon: "preferences-desktop-mouse"; page: "qrc:/settings/qml/pages/MousePage.qml" }
        ListElement { title: qsTr("Accounts"); icon: "preferences-desktop-user"; page: "qrc:/settings/qml/pages/AccountsPage.qml" }
        ListElement { title: qsTr("Privacy"); icon: "preferences-system-privacy"; page: "qrc:/settings/qml/pages/PrivacyPage.qml" }
        ListElement { title: qsTr("Updates"); icon: "system-software-update"; page: "qrc:/settings/qml/pages/UpdatesPage.qml" }
        ListElement { title: qsTr("About"); icon: "help-about"; page: "qrc:/settings/qml/pages/AboutPage.qml" }
    }

    Component {
        id: navItemComponent
        Item {
            width: parent.width
            height: 44
            property bool isCurrent: false

            Rectangle {
                anchors.fill: parent
                color: root.isCurrent ? "rgba(133, 186, 255, 0.15)" : "transparent"
                border.left: root.isCurrent ? 3 : 0
                border.color: window.accentColor

                Row {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 16
                    spacing: 12
                    Image {
                        width: 20
                        height: 20
                        source: "qrc:/settings/icons/" + icon + ".svg"
                        color: root.isCurrent ? window.accentColor : window.textMuted
                    }
                    Text {
                        text: title
                        color: root.isCurrent ? window.accentColor : window.textColor
                        font.pixelSize: 13
                        font.weight: root.isCurrent ? Font.Medium : Font.Normal
                    }
                }
            }

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    // Navigate
                }
            }
        }
    }
}