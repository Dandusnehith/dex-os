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
        anchors.margins: 8
        radius: 8
        color: root.selected ? root.selectionColor : (root.hovered ? root.hoverColor : "transparent")
        border.color: root.selected ? root.accentColor : root.borderColor
        border.width: root.selected ? 2 : 1

        // Hover effect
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

    Column {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 8

        // Icon/Thumbnail
        Item {
            width: parent.width
            height: 96
            Image {
                id: thumb
                anchors.centerIn: parent
                width: 64
                height: 64
                fillMode: Image.PreserveAspectFit
                source: isDir ? "" : "image://thumbnails/" + itemData.absolutePath + "_" + itemData.modified + "_" + itemData.size
                asynchronous: true
                cache: false
                sourceSize: Qt.size(128, 128)

                // Fallback icon
                Image {
                    anchors.centerIn: parent
                    width: 48
                    height: 48
                    visible: thumb.status === Image.Error || thumb.status === Image.Null
                    source: Qt.resolvedUrl("qrc:/files/icons/" + (isDir ? "folder.svg" : icon + ".svg"))
                    fillMode: Image.Pad
                }
            }
        }

        // Name
        Text {
            width: parent.width
            wrapMode: Text.WordWrap
            elide: Text.ElideRight
            horizontalAlignment: Text.AlignHCenter
            font.pixelSize: 13
            font.weight: root.selected ? Font.Medium : Font.Normal
            color: root.textColor
            text: name
            maximumLineCount: 2
        }

        // Details
        Row {
            spacing: 8
            Text {
                font.pixelSize: 11
                color: textMuted
                text: isDir ? qsTr("%1 items", "").arg(0) : formatSize(itemData.size)
            }
            Text {
                font.pixelSize: 11
                color: textMuted
                text: formatDate(itemData.modified)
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