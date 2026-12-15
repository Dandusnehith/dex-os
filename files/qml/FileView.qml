import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import DexFiles 1.0

Item {
    id: root
    property FileModel fileModel
    property MimeDatabase mimeDb
    property FileOperations fileOps
    property string viewMode: "grid"

    signal itemActivated(int index)
    signal selectionChanged(int count)

    property var selectedIndices: []

    function clearSelection() {
        selectedIndices = []
        selectionChanged(selectedIndices.length)
        gridView.selection.clear()
        listView.selection.clear()
    }

    function selectAll() {
        var count = viewMode === "grid" ? gridView.count : listView.count
        for (var i = 0; i < count; i++) {
            if (viewMode === "grid") gridView.selection.select(i)
            else listView.selection.select(i)
        }
        selectedIndices = []
        for (var i = 0; i < count; i++) selectedIndices.push(i)
        selectionChanged(selectedIndices.length)
    }

    // Grid View
    GridView {
        id: gridView
        anchors.fill: parent
        visible: root.viewMode === "grid"
        model: fileModel
        cellWidth: 160
        cellHeight: 180
        focus: true
        keyNavigationEnabled: true
        selectionMode: MultiSelection
        clip: true

        delegate: GridDelegate {
            fileModel: root.fileModel
            mimeDb: root.mimeDb
            index: index
            selected: GridView.isCurrentItem || GridView.selection.contains(index)
            width: GridView.view.cellWidth
            height: GridView.view.cellHeight
            onClicked: {
                if (mouse.button === Qt.LeftButton) {
                    if (mouse.modifiers & Qt.ControlModifier) {
                        GridView.selection.toggle(index)
                    } else if (mouse.modifiers & Qt.ShiftModifier) {
                        // Range selection would need more logic
                    } else {
                        GridView.selection.clear()
                        GridView.selection.select(index)
                    }
                }
            }
            onDoubleClicked: {
                root.itemActivated(index)
            }
        }

        onSelectionChanged: {
            var count = gridView.selection.count
            root.selectedIndices = []
            for (var i = 0; i < gridView.count; i++) {
                if (gridView.selection.contains(i)) root.selectedIndices.push(i)
            }
            root.selectionChanged(count)
        }
    }

    // List View
    ListView {
        id: listView
        anchors.fill: parent
        visible: root.viewMode === "list"
        model: fileModel
        focus: true
        keyNavigationEnabled: true
        selectionMode: MultiSelection
        clip: true
        spacing: 1

        delegate: ListDelegate {
            fileModel: root.fileModel
            mimeDb: root.mimeDb
            index: index
            selected: ListView.isCurrentItem || ListView.selection.contains(index)
            width: ListView.view.width
            onClicked: {
                if (mouse.button === Qt.LeftButton) {
                    if (mouse.modifiers & Qt.ControlModifier) {
                        ListView.selection.toggle(index)
                    } else {
                        ListView.selection.clear()
                        ListView.selection.select(index)
                    }
                }
            }
            onDoubleClicked: {
                root.itemActivated(index)
            }
        }

        onSelectionChanged: {
            var count = listView.selection.count
            root.selectedIndices = []
            for (var i = 0; i < listView.count; i++) {
                if (listView.selection.contains(i)) root.selectedIndices.push(i)
            }
            root.selectionChanged(count)
        }
    }

    // Context menu
    Menu {
        id: contextMenu
        property int targetIndex: -1

        MenuItem {
            text: qsTr("Open")
            iconSource: "qrc:/files/icons/file.svg"
            enabled: targetIndex >= 0
            onTriggered: {
                if (targetIndex >= 0) root.itemActivated(targetIndex)
            }
        }
        MenuItem {
            text: qsTr("Open With...")
            iconSource: "qrc:/files/icons/settings.svg"
            enabled: targetIndex >= 0
        }
        MenuSeparator {}
        MenuItem {
            text: qsTr("Cut")
            iconSource: "qrc:/files/icons/edit-cut.svg"
            shortcut: StandardKey.Cut
            enabled: targetIndex >= 0
        }
        MenuItem {
            text: qsTr("Copy")
            iconSource: "qrc:/files/icons/edit-copy.svg"
            shortcut: StandardKey.Copy
            enabled: targetIndex >= 0
        }
        MenuItem {
            text: qsTr("Paste")
            iconSource: "qrc:/files/icons/edit-paste.svg"
            shortcut: StandardKey.Paste
        }
        MenuSeparator {}
        MenuItem {
            text: qsTr("Rename")
            iconSource: "qrc:/files/icons/edit-rename.svg"
            shortcut: StandardKey.Rename
            enabled: targetIndex >= 0
            onTriggered: {
                if (targetIndex >= 0) renameDialog.open(targetIndex)
            }
        }
        MenuItem {
            text: qsTr("Move to Trash")
            iconSource: "qrc:/files/icons/trash.svg"
            shortcut: StandardKey.Delete
            enabled: targetIndex >= 0
            onTriggered: {
                if (targetIndex >= 0) {
                    var paths = []
                    for (var i = 0; i < gridView.selection.count; i++) {
                        var idx = gridView.selection[i]
                        paths.push(fileModel.get(idx).absolutePath)
                    }
                    fileOps.trash(paths)
                }
            }
        }
        MenuSeparator {}
        MenuItem {
            text: qsTr("Properties")
            iconSource: "qrc:/files/icons/document-properties.svg"
            shortcut: StandardKey.Properties
            enabled: targetIndex >= 0
        }
    }

    // Rename dialog
    Dialog {
        id: renameDialog
        title: qsTr("Rename")
        standardButtons: Dialog.Ok | Dialog.Cancel
        property int targetIndex: -1

        ColumnLayout {
            Label { text: qsTr("New name:") }
            TextField {
                id: renameField
                Layout.fillWidth: true
            }
        }

        onAccepted: {
            if (targetIndex >= 0) {
                var info = fileModel.get(targetIndex)
                fileOps.rename(info.absolutePath, renameField.text)
            }
        }

        function open(index) {
            targetIndex = index
            var info = fileModel.get(index)
            renameField.text = info.name
            open()
        }
    }

    // Handle right-click for context menu
    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.RightButton
        propagateComposedEvents: true
        onClicked: {
            if (mouse.button === Qt.RightButton) {
                var idx = -1
                if (root.viewMode === "grid") {
                    idx = gridView.indexAt(mouse.x, mouse.y)
                } else {
                    idx = listView.indexAt(mouse.x, mouse.y)
                }
                if (idx >= 0) {
                    contextMenu.targetIndex = idx
                    contextMenu.popup()
                }
            }
        }
    }

    // Keyboard shortcuts
    Shortcut {
        sequence: StandardKey.SelectAll
        onActivated: root.selectAll()
    }
    Shortcut {
        sequence: StandardKey.Delete
        onActivated: {
            var paths = []
            if (root.viewMode === "grid") {
                for (var i = 0; i < gridView.selection.count; i++) {
                    var idx = gridView.selection[i]
                    paths.push(fileModel.get(idx).absolutePath)
                }
            } else {
                for (var i = 0; i < listView.selection.count; i++) {
                    var idx = listView.selection[i]
                    paths.push(fileModel.get(idx).absolutePath)
                }
            }
            if (paths.length > 0) fileOps.trash(paths)
        }
    }
}