#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include <QIcon>
#include <KLocalizedString>
#include <KAboutData>
#include <KDBusService>

#include "TerminalBackend.h"
#include "ProfileManager.h"
#include "SessionManager.h"

int main(int argc, char *argv[])
{
    QGuiApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QGuiApplication::setAttribute(Qt::AA_UseHighDpiPixmaps);
    QGuiApplication app(argc, argv);
    app.setOrganizationName("DS_DEX_DEV Studios");
    app.setOrganizationDomain("dex-os.org");
    app.setApplicationName("DEX Terminal");
    app.setApplicationVersion("0.2.0");
    app.setWindowIcon(QIcon::fromTheme("dex-terminal"));

    KLocalizedString::setApplicationDomain("dex-terminal");

    KAboutData aboutData(
        QStringLiteral("dex-terminal"),
        i18n("DEX Terminal"),
        QStringLiteral("0.2.0"),
        i18n("Modern terminal emulator with tabs, profiles, and GPU acceleration"),
        KAboutLicense::GPL_V3,
        i18n("© 2026 DS_DEX_DEV Studios")
    );
    aboutData.addAuthor(i18n("Dandusnehith"), i18n("Creator"), QStringLiteral("dandusnehith@dex-os.org"));
    KAboutData::setApplicationData(aboutData);

    KDBusService dbusService(KDBusService::Unique);

    QQuickStyle::setStyle("org.kde.breeze");

    qmlRegisterType<TerminalBackend>("DexTerminal", 1, 0, "TerminalBackend");
    qmlRegisterType<ProfileManager>("DexTerminal", 1, 0, "ProfileManager");
    qmlRegisterType<SessionManager>("DexTerminal", 1, 0, "SessionManager");

    QQmlApplicationEngine engine;
    const QUrl url(QStringLiteral("qrc:/terminal/qml/main.qml"));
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