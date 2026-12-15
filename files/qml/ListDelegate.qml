import QtQuick
import QtQuick.Controls

Item {
    id: root
    property FileModel fileModel
    property MimeDatabase mimeDb
    property int index
    property bool selected: false

    signal clicked(var mouse)
    signal doubleClicked(var mouse)

    property var itemData: fileModel.get(index)
    property bool isDir: itemData.isDir
    property bool isFile: itemData.isFile
    property string name: itemData.name
    property string icon: itemData.icon
    property string mimeType: itemData.mimeType
    property int height: 48

    readonly property color bgColor: "#1e2a3a"
    readonly property color hoverColor: "rgba(133, 186, 255, 0.1)"
    readonly property color selectionColor: "rgba(133, 186, 255, 0.2)"
    readonly property color borderColor: "#2a3a4f"
    readonly property color textColor: "#e8eef7"
    readonly property color textMuted: "#9ab0c8"
    readonly property color accentColor: "#85baff"

    Rectangle {
        id: bg
        anchors.fill: parent
        radius: 4
        color: root.selected ? root.selectionColor : (root.hovered ? root.hoverColor : "transparent")
        border.color: root.selected ? root.accentColor : "transparent"
        border.width: root.selected ? 1 : 0

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
            onEntered: root.hovered = true
            onExited: root.hovered = false
            onClicked: root.clicked(mouse)
            onDoubleClicked: root.doubleClicked(mouse)
        }

        property bool hovered: false
    }

    Row {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 12

        // Icon
        Image {
            id: iconImg
            width: 24
            height: 24
            fillMode: Image.Pad
            source: isDir ? "qrc:/files/icons/folder.svg" : "qrc:/files/icons/" + icon + ".svg"
            sourceSize: Qt.size(24, 24)
        }

        // Name and details
        Column {
            spacing: 2
            Layout.fillWidth: true

            Text {
                font.pixelSize: 13
                font.weight: root.selected ? Font.Medium : Font.Normal
                color: textColor
                text: name
                elide: Text.ElideRight
            }

            Text {
                font.pixelSize: 11
                color: textMuted
                text: isDir ? qsTr("Folder") : (formatSize(itemData.size) + " • " + formatDate(itemData.modified))
            }
        }

        // Size and date
        Column {
            spacing: 2
            Text {
                font.pixelSize: 11
                color: textMuted
                text: isDir ? "" : formatSize(itemData.size)
                horizontalAlignment: Text.AlignRight
            }
            Text {
                font.pixelSize: 11
                color: textMuted
                text: formatDate(itemData.modified)
                horizontalAlignment: Text.AlignRight
            }
        }
    }

    function formatSize(bytes) {
        if (bytes < 1024) return bytes + " B"
        if (bytes < 1024 * 1024) return (bytes / 1024).toFixed(1) + " KB"
        if (bytes < 1024 * 1024 * 1024) return (bytes / (1024 * 1024)).toFixed(1) + " MB"
        return (bytes / (1024 * 1024 * 1024)).toFixed(1) + " GB"
    }

    function formatDate(date) {
        var d = new Date(date)
        return d.toLocaleDateString() + " " + d.toLocaleTimeString([], {hour: '2-digit', minute:'2-digit'})
    }
}