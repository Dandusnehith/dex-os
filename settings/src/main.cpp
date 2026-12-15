#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include <QIcon>
#include <KLocalizedString>
#include <KAboutData>
#include <KDBusService>

#include "SettingsBackend.h"
#include "DisplayManager.h"
#include "NetworkManager.h"
#include "AudioManager.h"
#include "BluetoothManager.h"
#include "PowerManager.h"
#include "KeyboardManager.h"
#include "MouseManager.h"
#include "UserManager.h"

int main(int argc, char *argv[])
{
    QGuiApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QGuiApplication::setAttribute(Qt::AA_UseHighDpiPixmaps);
    QGuiApplication app(argc, argv);
    app.setOrganizationName("DS_DEX_DEV Studios");
    app.setOrganizationDomain("dex-os.org");
    app.setApplicationName("DEX Settings");
    app.setApplicationVersion("0.2.0");
    app.setWindowIcon(QIcon::fromTheme("dex-settings"));

    KLocalizedString::setApplicationDomain("dex-settings");

    KAboutData aboutData(
        QStringLiteral("dex-settings"),
        i18n("DEX Settings"),
        QStringLiteral("0.2.0"),
        i18n("Complete system configuration for DEX OS"),
        KAboutLicense::GPL_V3,
        i18n("© 2026 DS_DEX_DEV Studios")
    );
    aboutData.addAuthor(i18n("Dandusnehith"), i18n("Creator"), QStringLiteral("dandusnehith@dex-os.org"));
    KAboutData::setApplicationData(aboutData);

    KDBusService dbusService(KDBusService::Unique);

    QQuickStyle::setStyle("org.kde.breeze");

    qmlRegisterType<SettingsBackend>("DexSettings", 1, 0, "SettingsBackend");
    qmlRegisterType<DisplayManager>("DexSettings", 1, 0, "DisplayManager");
    qmlRegisterType<NetworkManager>("DexSettings", 1, 0, "NetworkManager");
    qmlRegisterType<AudioManager>("DexSettings", 1, 0, "AudioManager");
    qmlRegisterType<BluetoothManager>("DexSettings", 1, 0, "BluetoothManager");
    qmlRegisterType<PowerManager>("DexSettings", 1, 0, "PowerManager");
    qmlRegisterType<KeyboardManager>("DexSettings", 1, 0, "KeyboardManager");
    qmlRegisterType<MouseManager>("DexSettings", 1, 0, "MouseManager");
    qmlRegisterType<UserManager>("DexSettings", 1, 0, "UserManager");

    QQmlApplicationEngine engine;
    const QUrl url(QStringLiteral("qrc:/settings/qml/main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
        &app, [url](QObject *obj, const QUrl &objUrl) {
            if (!obj && url == objUrl)
                QCoreApplication::exit(-1);
        }, Qt::QueuedConnection);

    engine.load(url);

    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}