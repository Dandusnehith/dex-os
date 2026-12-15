import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import DexSettings 1.0

Rectangle {
    id: root
    property SettingsBackend settingsBackend: SettingsBackend {}
    color: "#172332"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 24

        // Header
        Column {
            Layout.fillWidth: true
            spacing: 8
            Text {
                text: qsTr("Appearance")
                color: "#e8eef7"
                font.pixelSize: 28
                font.weight: Font.Bold
            }
            Text {
                text: qsTr("Customize the look and feel of your desktop")
                color: "#9ab0c8"
                font.pixelSize: 14
            }
        }

        // Theme section
        SettingsSection {
            Layout.fillWidth: true
            title: qsTr("Theme")
            ColumnLayout {
                spacing: 16
                // Theme selector
                RowLayout {
                    Label {
                        text: qsTr("Color theme")
                        color: "#e8eef7"
                        font.pixelSize: 13
                        Layout.preferredWidth: 150
                    }
                    ComboBox {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 300
                        model: ["dark", "light", "auto"]
                        currentText: settingsBackend.theme
                        onCurrentTextChanged: settingsBackend.setTheme(currentText)
                    }
                }
                // Accent color
                RowLayout {
                    Label {
                        text: qsTr("Accent color")
                        color: "#e8eef7"
                        font.pixelSize: 13
                        Layout.preferredWidth: 150
                    }
                    ColorPicker {
                        id: accentPicker
                        color: settingsBackend.accentColor
                        onColorChanged: settingsBackend.setAccentColor(color)
                    }
                    Rectangle {
                        width: 48
                        height: 32
                        radius: 4
                        color: settingsBackend.accentColor
                        border.color: "#2a3a4f"
                        border.width: 1
                    }
                }
            }
        }

        // Animations
        SettingsSection {
            Layout.fillWidth: true
            title: qsTr("Animations")
            RowLayout {
                Switch {
                    checked: settingsBackend.animationsEnabled
                    onToggled: settingsBackend.setAnimationsEnabled(checked)
                }
                Label {
                    text: qsTr("Enable animations")
                    color: "#e8eef7"
                    font.pixelSize: 13
                }
            }
        }

        // Font size
        SettingsSection {
            Layout.fillWidth: true
            title: qsTr("Font")
            RowLayout {
                Label {
                    text: qsTr("Base font size")
                    color: "#e8eef7"
                    font.pixelSize: 13
                    Layout.preferredWidth: 150
                }
                SpinBox {
                    value: settingsBackend.fontSize
                    from: 10
                    to: 24
                    stepSize: 1
                    Layout.preferredWidth: 100
                    onValueChanged: settingsBackend.setFontSize(value)
                }
                Label {
                    text: qsTr("pt")
                    color: "#9ab0c8"
                    font.pixelSize: 12
                }
            }
        }

        // Wallpaper
        SettingsSection {
            Layout.fillWidth: true
            title: qsTr("Wallpaper")
            RowLayout {
                Button {
                    text: qsTr("Choose wallpaper...")
                    onClicked: {
                        // Open file dialog
                    }
                }
                Button {
                    text: qsTr("Reset to default")
                    flat: true
                }
            }
        }

        Item { Layout.fillHeight: true }
    }
}

// Reusable settings section
Component {
    id: settingsSectionComponent
    Column {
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

        ColumnLayout {
            spacing: 12
        }
    }
}

// Color picker component
Component {
    id: colorPickerComponent
    Button {
        Layout.preferredWidth: 48
        Layout.preferredHeight: 32
        background: Rectangle {
            color: color
            radius: 4
            border.color: "#2a3a4f"
            border.width: 1
        }
        onClicked: {
            colorDialog.open()
        }
    }
}