import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    property FileModel fileModel
    property BookmarksModel bookmarksModel
    property FileOperations fileOps
    property MimeDatabase mimeDb

    signal viewModeChanged(string viewMode)
    signal showHiddenChanged(bool showHidden)
    signal sortChanged(string sortRole, int sortOrder)

    readonly property color bgColor: "#1e2a3a"
    readonly property color borderColor: "#2a3a4f"
    readonly property color textColor: "#e8eef7"
    readonly property color textMuted: "#9ab0c8"
    readonly property color accentColor: "#85baff"

    color: root.bgColor
    border.bottom: 1
    border.color: root.borderColor

    RowLayout {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 8

        // Navigation
        ToolButton {
            iconSource: "qrc:/files/icons/go-previous.svg"
            toolTip: qsTr("Back")
            enabled: false // Would need history stack
        }
        ToolButton {
            iconSource: "qrc:/files/icons/go-next.svg"
            toolTip: qsTr("Forward")
            enabled: false
        }
        ToolButton {
            iconSource: "qrc:/files/icons/go-up.svg"
            toolTip: qsTr("Up")
            onClicked: fileModel.goUp()
        }
        ToolButton {
            iconSource: "qrc:/files/icons/go-home.svg"
            toolTip: qsTr("Home")
            onClicked: fileModel.goHome()
        }
        ToolButton {
            iconSource: "qrc:/files/icons/view-refresh.svg"
            toolTip: qsTr("Refresh")
            onClicked: fileModel.refresh()
        }

        Item { Layout.fillWidth: true }

        // Path display (compact)
        Label {
            text: fileModel.currentPath
            color: "#9ab0c8"
            font.pixelSize: 12
            elide: Text.ElideLeft
            Layout.fillWidth: true
            Layout.maximumWidth: 300
        }

        Item { Layout.fillWidth: true }

        // Search
        SearchField {
            Layout.preferredWidth: 200
            placeholderText: qsTr("Search...")
            onTextChanged: fileModel.setNameFilter(text)
        }

        // View mode
        ButtonGroup {
            id: viewModeGroup
            buttons: [gridBtn, listBtn]
            exclusive: true
        }

        ToolButton {
            id: gridBtn
            checkable: true
            checked: true
            iconSource: "qrc:/files/icons/view-grid.svg"
            toolTip: qsTr("Grid view")
            onClicked: root.viewModeChanged("grid")
        }
        ToolButton {
            id: listBtn
            checkable: true
            iconSource: "qrc:/files/icons/view-list.svg"
            toolTip: qsTr("List view")
            onClicked: root.viewModeChanged("list")
        }

        // Sort
        MenuButton {
            text: qsTr("Sort")
            iconSource: "qrc:/files/icons/sort.svg"
            menu: Menu {
                MenuItem { text: qsTr("Name"); checkable: true; checked: fileModel.sortRole === "name"; onTriggered: root.sortChanged("name", fileModel.sortOrder) }
                MenuItem { text: qsTr("Size"); checkable: true; checked: fileModel.sortRole === "size"; onTriggered: root.sortChanged("size", fileModel.sortOrder) }
                MenuItem { text: qsTr("Modified"); checkable: true; checked: fileModel.sortRole === "modified"; onTriggered: root.sortChanged("modified", fileModel.sortOrder) }
                MenuItem { text: qsTr("Type"); checkable: true; checked: fileModel.sortRole === "type"; onTriggered: root.sortChanged("type", fileModel.sortOrder) }
                MenuSeparator {}
                MenuItem { text: qsTr("Ascending"); checkable: true; checked: fileModel.sortOrder === 0; onTriggered: root.sortChanged(fileModel.sortRole, 0) }
                MenuItem { text: qsTr("Descending"); checkable: true; checked: fileModel.sortOrder === 1; onTriggered: root.sortChanged(fileModel.sortRole, 1) }
            }
        }

        // Show hidden
        ToolButton {
            checkable: true
            checked: fileModel.showHidden
            iconSource: "qrc:/files/icons/view-hidden.svg"
            toolTip: qsTr("Show hidden files")
            onToggled: root.showHiddenChanged(checked)
        }

        // New folder
        ToolButton {
            iconSource: "qrc:/files/icons/folder-new.svg"
            toolTip: qsTr("New folder")
            onClicked: newFolderDialog.open()
        }

        // Settings
        ToolButton {
            iconSource: "qrc:/files/icons/settings.svg"
            toolTip: qsTr("Settings")
        }
    }

    // New folder dialog
    Dialog {
        id: newFolderDialog
        title: qsTr("New Folder")
        standardButtons: Dialog.Ok | Dialog.Cancel

        ColumnLayout {
            Label { text: qsTr("Folder name:") }
            TextField {
                id: folderNameField
                Layout.fillWidth: true
            }
        }

        onAccepted: {
            if (folderNameField.text) {
                fileOps.mkdir(fileModel.currentPath, folderNameField.text)
            }
        }

        function open() {
            folderNameField.text = ""
            open()
        }
    }
}