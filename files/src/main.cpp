#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include <QIcon>
#include <QDir>
#include <QStandardPaths>
#include <KLocalizedString>
#include <KAboutData>
#include <KDBusService>
#include <KCmdLineArgs>

#include "FileModel.h"
#include "BookmarksModel.h"
#include "FileOperations.h"
#include "ThumbnailProvider.h"
#include "MimeDatabase.h"

int main(int argc, char *argv[])
{
    QGuiApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QGuiApplication::setAttribute(Qt::AA_UseHighDpiPixmaps);
    QGuiApplication app(argc, argv);
    app.setOrganizationName("DS_DEX_DEV Studios");
    app.setOrganizationDomain("dex-os.org");
    app.setApplicationName("DEX Files");
    app.setApplicationVersion("0.2.0");
    app.setWindowIcon(QIcon::fromTheme("dex-files"));

    KLocalizedString::setApplicationDomain("dex-files");

    KAboutData aboutData(
        QStringLiteral("dex-files"),
        i18n("DEX Files"),
        QStringLiteral("0.2.0"),
        i18n("Professional file manager with tabs, sidebar, previews, search, and bookmarks"),
        KAboutLicense::GPL_V3,
        i18n("© 2026 DS_DEX_DEV Studios")
    );
    aboutData.addAuthor(i18n("Dandusnehith"), i18n("Creator"), QStringLiteral("dandusnehith@dex-os.org"));
    KAboutData::setApplicationData(aboutData);

    KDBusService dbusService(KDBusService::Unique);

    QQuickStyle::setStyle("org.kde.breeze");

    qmlRegisterType<FileModel>("DexFiles", 1, 0, "FileModel");
    qmlRegisterType<BookmarksModel>("DexFiles", 1, 0, "BookmarksModel");
    qmlRegisterType<FileOperations>("DexFiles", 1, 0, "FileOperations");
    qmlRegisterSingletonType<MimeDatabase>("DexFiles", 1, 0, "MimeDatabase", [](QQmlEngine*, QJSEngine*) -> QObject* {
        return new MimeDatabase();
    });

    qmlRegisterUncreatableType<ThumbnailProvider>("DexFiles", 1, 0, "ThumbnailProvider", QStringLiteral("Use ThumbnailProvider via MimeDatabase"));

    QQmlApplicationEngine engine;
    engine.addImageProvider(QStringLiteral("thumbnails"), new ThumbnailProvider());

    const QUrl url(QStringLiteral("qrc:/files/qml/main.qml"));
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