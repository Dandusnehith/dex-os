#pragma once

#include <QQuickImageProvider>
#include <QImage>
#include <QPixmap>
#include <QMimeDatabase>
#include <QFileInfo>
#include <QCache>
#include <QMutex>

class ThumbnailProvider : public QQuickImageProvider
{
    Q_OBJECT

public:
    explicit ThumbnailProvider();
    ~ThumbnailProvider() override;

    QImage requestImage(const QString &id, QSize *size, const QSize &requestedSize) override;

    static QString thumbnailId(const QString &filePath);
    static void clearCache();

signals:
    void thumbnailReady(const QString &filePath, const QImage &image);

private:
    QImage generateThumbnail(const QString &filePath, const QSize &requestedSize);
    QImage generateImageThumbnail(const QString &filePath, const QSize &requestedSize);
    QImage generateVideoThumbnail(const QString &filePath, const QSize &requestedSize);
    QImage generateDocumentThumbnail(const QString &filePath, const QSize &requestedSize);
    QImage generateAudioThumbnail(const QString &filePath, const QSize &requestedSize);
    QImage generateArchiveThumbnail(const QString &filePath, const QSize &requestedSize);
    QImage generateGenericThumbnail(const QString &filePath, const QSize &requestedSize);
    QImage generateFolderThumbnail(const QSize &requestedSize);
    QImage generateFileTypeThumbnail(const QString &mimeType, const QSize &requestedSize);

    static const int CACHE_SIZE = 200;
    static QCache<QString, QImage> s_cache;
    static QMutex s_mutex;
    QMimeDatabase m_mimeDb;
};