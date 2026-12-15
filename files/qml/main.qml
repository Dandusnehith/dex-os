import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window
import DexFiles 1.0

ApplicationWindow {
    id: window
    visible: true
    width: 1280
    height: 800
    minimumWidth: 800
    minimumHeight: 600
    title: qsTr("DEX Files")
    flags: Qt.Window | Qt.WindowCloseButtonHint | Qt.WindowMinMaxButtonsHint

    property string currentPath: fileModel.currentPath
    property bool showHidden: fileModel.showHidden
    property string sortRole: fileModel.sortRole
    property int sortOrder: fileModel.sortOrder
    property string viewMode: "grid"  // "grid" or "list"

    FileModel {
        id: fileModel
        onCurrentPathChanged: {
            pathBar.updatePath(currentPath)
            window.title = qsTr("DEX Files — ") + currentPath
        }
        onErrorOccurred: {
            statusBar.showMessage(message, 5000)
        }
    }

    BookmarksModel {
        id: bookmarksModel
    }

    FileOperations {
        id: fileOps
        onProgress: progressBar.show(current, total, currentFile)
        onFinished: {
            progressBar.hide()
            if (success) {
                fileModel.refresh()
                statusBar.showMessage(message, 3000)
            } else {
                statusBar.showError(message, 5000)
            }
        }
        onError: statusBar.showError(message, 5000)
    }

    MimeDatabase {
        id: mimeDb
    }

    // Styles
    readonly property color bgColor: "#172332"
    readonly property color panelColor: "#1e2a3a"
    readonly property color borderColor: "#2a3a4f"
    readonly property color textColor: "#e8eef7"
    readonly property color textMuted: "#9ab0c8"
    readonly property color accentColor: "#85baff"
    readonly property color accentHover: "#5a9ce8"
    readonly property color selectionColor: "rgba(133, 186, 255, 0.2)"
    readonly property color hoverColor: "rgba(133, 186, 255, 0.1)"
    readonly property int spacing: 8
    readonly property int radius: 6

    // Background
    Rectangle {
        anchors.fill: parent
        color: window.bgColor
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Toolbar
        ToolBar {
            id: toolBar
            Layout.fillWidth: true
            Layout.preferredHeight: 48
            fileModel: fileModel
            bookmarksModel: bookmarksModel
            fileOps: fileOps
            mimeDb: mimeDb
            onViewModeChanged: window.viewMode = viewMode
            onShowHiddenChanged: fileModel.setShowHidden(showHidden)
            onSortChanged: {
                fileModel.setSortRole(sortRole)
                fileModel.setSortOrder(sortOrder)
            }
        }

        // Main content area
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            // Sidebar
            SideBar {
                id: sideBar
                Layout.preferredWidth: 280
                Layout.fillHeight: true
                Layout.minimumWidth: 200
                Layout.maximumWidth: 400
                fileModel: fileModel
                bookmarksModel: bookmarksModel
                onPathSelected: fileModel.setCurrentPath(path)
            }

            // Splitter handle
            Rectangle {
                Layout.preferredWidth: 1
                Layout.fillHeight: true
                color: window.borderColor
            }

            // Main file view area
            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 0

                // Path bar
                PathBar {
                    id: pathBar
                    Layout.fillWidth: true
                    Layout.preferredHeight: 40
                    fileModel: fileModel
                    onPathEntered: fileModel.setCurrentPath(path)
                }

                // File view
                FileView {
                    id: fileView
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    fileModel: fileModel
                    mimeDb: mimeDb
                    fileOps: fileOps
                    viewMode: window.viewMode
                    onItemActivated: {
                        if (fileModel.get(index).isDir) {
                            fileModel.setCurrentPath(fileModel.get(index).absolutePath)
                        }
                    }
                    onSelectionChanged: {
                        selectionBar.visible = selectionCount > 0
                        selectionBar.updateCount(selectionCount)
                    }
                }

                // Selection bar (appears when items selected)
                SelectionBar {
                    id: selectionBar
                    Layout.fillWidth: true
                    Layout.preferredHeight: 48
                    visible: false
                    fileOps: fileOps
                    fileModel: fileModel
                    onClearSelection: fileView.clearSelection()
                }
            }
        }

        // Status bar
        StatusBar {
            id: statusBar
            Layout.fillWidth: true
            Layout.preferredHeight: 28
        }

        // Progress bar overlay
        ProgressOverlay {
            id: progressBar
            visible: false
        }
    }
}