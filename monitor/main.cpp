#include "memory.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QFile>
#include <QLocale>
#include <QTimer>

class Monitor : public QObject {
    Q_OBJECT
    Q_PROPERTY(QString summary READ summary NOTIFY changed)
    Q_PROPERTY(double fraction READ fraction NOTIFY changed)
public:
    void sample() {
        QFile file("/proc/meminfo");
        memory = file.open(QIODevice::ReadOnly) ? parseMemory(file.readAll()) : std::nullopt;
        emit changed();
    }
    double fraction() const {
        return memory ? double(memory->total - memory->available) / memory->total : 0;
    }
    QString summary() const {
        if (!memory) return tr("Memory data unavailable");
        const QLocale locale;
        return tr("%1 used of %2").arg(locale.formattedDataSize(memory->total - memory->available),
                                       locale.formattedDataSize(memory->total));
    }
signals:
    void changed();
private:
    std::optional<Memory> memory;
};

int main(int argc, char **argv) {
    QGuiApplication app(argc, argv);
    app.setDesktopFileName("studio.dsdex.Monitor");
    Monitor monitor;
    monitor.sample();
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("memoryMonitor", &monitor);
    engine.load(QUrl("qrc:/monitor/Main.qml"));
    if (engine.rootObjects().isEmpty()) return 1;
    QTimer timer;
    QObject::connect(&timer, &QTimer::timeout, &monitor, &Monitor::sample);
    timer.start(2000);
    if (app.arguments().contains("--smoke-test"))
        QTimer::singleShot(250, &app, &QCoreApplication::quit);
    return app.exec();
}
#include "main.moc"
