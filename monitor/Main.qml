import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 520
    height: 320
    minimumWidth: 400
    minimumHeight: 300
    title: qsTr("DEX Monitor")
    color: "#292a2e"
    property var history: [memoryMonitor.fraction]
    Connections {
        target: memoryMonitor
        function onChanged() {
            history = history.slice(-59).concat(memoryMonitor.fraction)
            graph.requestPaint()
        }
    }
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 8
        RowLayout {
            Layout.fillWidth: true
            Label { text: qsTr("Memory"); font.pixelSize: 17; font.weight: Font.DemiBold; color: "#f2f2f4"; Layout.fillWidth: true }
            Label { text: Math.round(100 * memoryMonitor.fraction) + "%"; font.pixelSize: 21; font.weight: Font.Medium; color: "#f2f2f4" }
        }
        Label { text: memoryMonitor.summary; color: "#bcbcc3"; font.pixelSize: 13 }
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 7
            color: "#202125"
            Canvas {
                id: graph
                anchors.fill: parent
                anchors.margins: 14
                onPaint: {
                    const c = getContext("2d")
                    c.clearRect(0,0,width,height)
                    c.strokeStyle = "#34353b"
                    c.lineWidth = 1
                    for (let i=0;i<=4;i++) {
                        c.beginPath()
                        c.moveTo(0,height*i/4)
                        c.lineTo(width,height*i/4)
                        c.stroke()
                    }
                    const x = width * (60-history.length)/59
                    c.beginPath()
                    for (let j=0;j<history.length;j++)
                        c.lineTo(x+j*width/59,height*(1-history[j]))
                    c.lineWidth = 2
                    c.strokeStyle = "#7db5ff"
                    c.stroke()
                    c.lineTo(width,height)
                    c.lineTo(x,height)
                    const fill = c.createLinearGradient(0,0,0,height)
                    fill.addColorStop(0,"#8064cfff")
                    fill.addColorStop(1,"#103684f7")
                    c.fillStyle = fill
                    c.fill()
                }
            }
            Rectangle {
                width: 6; height: 6; radius: 3; color: "#7db5ff"
                x: graph.x + graph.width - 3
                y: graph.y + graph.height * (1-memoryMonitor.fraction) - 3
            }
        }
        RowLayout {
            Label { text: qsTr("Last 2 minutes"); color: "#9bb1cc"; Layout.fillWidth: true }
            Label { text: qsTr("Now"); color: "#9bb1cc" }
        }
    }
}
