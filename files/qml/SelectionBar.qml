import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    property FileOperations fileOps
    property FileModel fileModel

    signal clearSelection()

    readonly property color bgColor: "#1e2a3a"
    readonly property color borderColor: "#85baff"
    readonly property color textColor: "#e8eef7"
    readonly property color accentColor: "#85baff"

    color: root.bgColor
    border.top: 2
    border.color: root.borderColor

    RowLayout {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 12

        Label {
            text: qsTr("%1 items selected", "").arg(selectionCount)
            color: "#e8eef7"
            font.pixelSize: 13
            font.weight: Font.Medium
        }

        Item { Layout.fillWidth: true }

        ToolButton {
            iconSource: "qrc:/files/icons/edit-copy.svg"
            text: qsTr("Copy")
            toolTip: qsTr("Copy (Ctrl+C)")
            onClicked: {
                copySelected()
            }
        }
        ToolButton {
            iconSource: "qrc:/files/icons/edit-cut.svg"
            text: qsTr("Cut")
            toolTip: qsTr("Cut (Ctrl+X)")
            onClicked: {
                cutSelected()
            }
        }
        ToolButton {
            iconSource: "qrc:/files/icons/trash.svg"
            text: qsTr("Trash")
            toolTip: qsTr("Move to Trash (Del)")
            onClicked: {
                trashSelected()
            }
        }
        ToolButton {
            iconSource: "qrc:/files/icons/edit-rename.svg"
            text: qsTr("Rename")
            toolTip: qsTr("Rename (F2)")
            enabled: selectionCount === 1
            onClicked: {
                renameSelected()
            }
        }
        ToolButton {
            iconSource: "qrc:/files/icons/document-properties.svg"
            text: qsTr("Properties")
            toolTip: qsTr("Properties (Alt+Enter)")
            enabled: selectionCount > 0
            onClicked: {
                showProperties()
            }
        }

        Item { Layout.fillWidth: true }

        ToolButton {
            iconSource: "qrc:/files/icons/close.svg"
            toolTip: qsTr("Clear selection")
            onClicked: root.clearSelection()
        }
    }

    property int selectionCount: 0

    function updateCount(count) {
        selectionCount = count
    }

    function getSelectedPaths() {
        var paths = []
        // This would need access to the view's selection
        // For now, return empty - the view should call these functions
        return []
    }

    function copySelected() {
        // Implemented in view
    }
    function cutSelected() {
        // Implemented in view
    }
    function trashSelected() {
        // Implemented in view
    }
    function renameSelected() {
        // Implemented in view
    }
    function showProperties() {
        // Implemented in view
    }
}