import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 500
    height: 236
    minimumWidth: 340
    minimumHeight: 200
    title: qsTr("DEX Monitor")
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 28
        spacing: 12
        Label { text: qsTr("DEX  /  MONITOR"); font.letterSpacing: 2; font.bold: true }
        Label { text: qsTr("System memory"); font.pixelSize: 28 }
        ProgressBar { Layout.fillWidth: true; value: memoryMonitor.fraction; Accessible.name: qsTr("Memory in use") }
        Label { text: memoryMonitor.summary }
        Item { Layout.fillHeight: true }
    }
}
