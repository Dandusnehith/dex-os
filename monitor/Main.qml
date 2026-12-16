import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 610
    height: 360
    minimumWidth: 400
    minimumHeight: 300
    title: qsTr("DEX Monitor")
    color: "#101823"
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
        anchors.margins: 26
        spacing: 12
        RowLayout {
            Layout.fillWidth: true
            Label { text: qsTr("System memory"); font.pixelSize: 23; color: "#f1f6ff"; Layout.fillWidth: true }
            Label { text: Math.round(100 * memoryMonitor.fraction) + "%"; font.pixelSize: 32; font.bold: true; color: "#89dcff" }
        }
        Label { text: memoryMonitor.summary; color: "#b6c9de"; font.pixelSize: 15 }
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 14
            color: "#182638"
            Canvas {
                id: graph
                anchors.fill: parent
                anchors.margins: 14
                onPaint: {
                    const c = getContext("2d")
                    c.clearRect(0,0,width,height)
                    c.strokeStyle = "#314359"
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
                    c.lineWidth = 3
                    c.strokeStyle = "#83dbff"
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
                width: 10; height: 10; radius: 5; color: "#98e7ff"
                x: graph.x + graph.width - 5
                y: graph.y + graph.height * (1-memoryMonitor.fraction) - 5
            }
        }
        RowLayout {
            Label { text: qsTr("Last 2 minutes"); color: "#9bb1cc"; Layout.fillWidth: true }
            Label { text: qsTr("Now"); color: "#9bb1cc" }
        }
    }
}
