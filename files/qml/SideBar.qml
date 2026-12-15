import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import DexFiles 1.0

Rectangle {
    id: root
    property FileModel fileModel
    property BookmarksModel bookmarksModel
    Layout.fillHeight: true

    signal pathSelected(string path)

    readonly property color bgColor: "#172332"
    readonly property color panelColor: "#1e2a3a"
    readonly property color borderColor: "#2a3a4f"
    readonly property color textColor: "#e8eef7"
    readonly property color textMuted: "#9ab0c8"
    readonly property color accentColor: "#85baff"

    color: root.bgColor
    border.right: 1
    border.color: root.borderColor

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Places section
        SectionHeader {
            Layout.fillWidth: true
            text: qsTr("PLACES")
        }

        ListView {
            Layout.fillWidth: true
            Layout.preferredHeight: 200
            model: placesModel
            delegate: PlaceItem {
                width: ListView.view.width
                onClicked: root.pathSelected(path)
            }
        }

        // Divider
        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: borderColor
            Layout.margins: 12
        }

        // Bookmarks section
        RowLayout {
            Layout.fillWidth: true
            SectionHeader {
                Layout.fillWidth: true
                text: qsTr("BOOKMARKS")
            }
            ToolButton {
                iconSource: "qrc:/files/icons/bookmark.svg"
                toolTip: qsTr("Add current folder to bookmarks")
                onClicked: {
                    bookmarksModel.addBookmark(fileModel.get(0).name, fileModel.currentPath)
                }
            }
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            model: bookmarksModel
            delegate: BookmarkItem {
                width: ListView.view.width
                onClicked: root.pathSelected(path)
                onRemoveClicked: bookmarksModel.removeBookmark(index)
            }
        }
    }

    ListModel {
        id: placesModel
        ListElement { name: qsTr("Home"); path: Qt.resolvedUrl("file://") + "/home/" + Qt.platform.os === "windows" ? "user" : "user"; icon: "folder-home" }
        ListElement { name: qsTr("Desktop"); path: Qt.resolvedUrl("file://") + "/home/" + Qt.platform.os === "windows" ? "user" : "user" + "/Desktop"; icon: "folder-desktop" }
        ListElement { name: qsTr("Documents"); path: Qt.resolvedUrl("file://") + "/home/" + Qt.platform.os === "windows" ? "user" : "user" + "/Documents"; icon: "folder-documents" }
        ListElement { name: qsTr("Downloads"); path: Qt.resolvedUrl("file://") + "/home/" + Qt.platform.os === "windows" ? "user" : "user" + "/Downloads"; icon: "folder-downloads" }
        ListElement { name: qsTr("Pictures"); path: Qt.resolvedUrl("file://") + "/home/" + Qt.platform.os === "windows" ? "user" : "user" + "/Pictures"; icon: "folder-pictures" }
        ListElement { name: qsTr("Music"); path: Qt.resolvedUrl("file://") + "/home/" + Qt.platform.os === "windows" ? "user" : "user" + "/Music"; icon: "folder-music" }
        ListElement { name: qsTr("Videos"); path: Qt.resolvedUrl("file://") + "/home/" + Qt.platform.os === "windows" ? "user" : "user" + "/Videos"; icon: "folder-videos" }
        ListElement { name: qsTr("Computer"); path: "/"; icon: "computer" }
        ListElement { name: qsTr("Trash"); path: "trash:/"; icon: "user-trash" }
    }

    Component {
        id: placeItemComponent
        Item {
            width: parent.width
            height: 36
            Row {
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: 12
                spacing: 12
                Image {
                    width: 20
                    height: 20
                    source: "qrc:/files/icons/" + icon + ".svg"
                    color: "#85baff"
                }
                Text {
                    text: name
                    color: "#e8eef7"
                    font.pixelSize: 13
                    verticalAlignment: Text.AlignVCenter
                }
            }
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onClicked: root.pathSelected(path)
            }
            Rectangle {
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                height: 1
                color: "#2a3a4f"
            }
        }
    }
}

// Section header
Component {
    id: sectionHeaderComponent
    Text {
        text: qsTr("PLACES")
        color: "#85baff"
        font.pixelSize: 11
        font.weight: Font.Bold
        letterSpacing: 1
        Layout.leftMargin: 12
        Layout.topMargin: 16
        Layout.bottomMargin: 8
    }
}

// Bookmark item
Component {
    id: bookmarkItemComponent
    Item {
        width: parent.width
        height: 36
        Row {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 12
            spacing: 12
            Image {
                width: 20
                height: 20
                source: "qrc:/files/icons/folder.svg"
                color: "#85baff"
            }
            Text {
                text: name
                color: "#e8eef7"
                font.pixelSize: 13
                verticalAlignment: Text.AlignVCenter
                elide: Text.ElideRight
            }
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked: root.pathSelected(path)
        }
        ToolButton {
            anchors.right: parent.right
            anchors.rightMargin: 8
            anchors.verticalCenter: parent.verticalCenter
            iconSource: "qrc:/files/icons/close.svg"
            visible: mouseArea.hovered
            onClicked: removeClicked(index)
        }
        Rectangle {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            height: 1
            color: "#2a3a4f"
        }
    }
}