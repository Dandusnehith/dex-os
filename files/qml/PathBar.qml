import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    property FileModel fileModel

    signal pathEntered(string path)

    readonly property color bgColor: "#1e2a3a"
    readonly property color borderColor: "#2a3a4f"
    readonly property color textColor: "#e8eef7"
    readonly property color textMuted: "#9ab0c8"
    readonly property color accentColor: "#85baff"

    color: root.bgColor
    border.bottom: 1
    border.color: root.borderColor

    Row {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 4

        // Home button
        ToolButton {
            iconSource: "qrc:/files/icons/go-home.svg"
            toolTip: qsTr("Home")
            onClicked: {
                root.pathEntered("/home/" + (Qt.platform.os === "windows" ? "user" : "user"))
            }
        }

        // Path segments
        Repeater {
            model: pathSegments
            delegate: PathSegment {
                text: modelData.name
                isLast: index === pathSegments.length - 1
                onClicked: {
                    root.pathEntered(modelData.path)
                }
            }
        }

        Item { Layout.fillWidth: true }
    }

    property var pathSegments: {
        var segments = []
        var path = fileModel.currentPath
        var parts = path.split("/")
        var current = ""

        for (var i = 1; i < parts.length; i++) {
            current += "/" + parts[i]
            segments.push({
                name: parts[i] === "" ? "/" : parts[i],
                path: current
            })
        }
        return segments
    }
}

// Path segment component
Component {
    id: pathSegmentComponent
    Row {
        spacing: 4
        ToolButton {
            text: modelData.name
            font.pixelSize: 12
            contentItem: Text {
                text: parent.text
                color: parent.hovered ? "#85baff" : "#e8eef7"
                font.pixelSize: 12
                elide: Text.ElideRight
            }
            background: Rectangle {
                color: "transparent"
                radius: 4
                implicitWidth: contentItem.implicitWidth + 16
                implicitHeight: 28
            }
            onClicked: {
                parent.clicked()
            }
        }
        Rectangle {
            visible: !modelData.isLast
            width: 12
            height: 12
            anchors.verticalCenter: parent.verticalCenter
            color: "#9ab0c8"
            // Chevron icon would go here
        }
    }
}