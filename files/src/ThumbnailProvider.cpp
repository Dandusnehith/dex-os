#include "ThumbnailProvider.h"
#include <QImage>
#include <QPixmap>
#include <QPainter>
#include <QFileInfo>
#include <QMimeType>
#include <QIcon>
#include <QStandardPaths>
#include <QDir>
#include <QDebug>

QCache<QString, QImage> ThumbnailProvider::s_cache(CACHE_SIZE);
QMutex ThumbnailProvider::s_mutex;

ThumbnailProvider::ThumbnailProvider()
    : QQuickImageProvider(QQuickImageProvider::Image)
{
}

ThumbnailProvider::~ThumbnailProvider()
{
    s_cache.clear();
}

QString ThumbnailProvider::thumbnailId(const QString &filePath)
{
    QFileInfo fi(filePath);
    QString key = fi.absoluteFilePath() + "_" + QString::number(fi.lastModified().toMSecsSinceEpoch()) + "_" + QString::number(fi.size());
    return key;
}

void ThumbnailProvider::clearCache()
{
    QMutexLocker locker(&s_mutex);
    s_cache.clear();
}

QImage ThumbnailProvider::requestImage(const QString &id, QSize *size, const QSize &requestedSize)
{
    QSize targetSize = requestedSize.isValid() ? requestedSize : QSize(256, 256);
    if (size) *size = targetSize;

    // Check cache first
    {
        QMutexLocker locker(&s_mutex);
        if (s_cache.contains(id)) {
            QImage cached = s_cache.object(id);
            if (!cached.isNull()) {
                return cached.scaled(targetSize, Qt::KeepAspectRatio, Qt::SmoothTransformation);
            }
        }
    }

    // Parse file path from id (format: path_timestamp_size)
    QStringList parts = id.split('_');
    if (parts.size() < 3) {
        return QImage();
    }

    QString filePath = parts[0];
    for (int i = 1; i < parts.size() - 2; ++i) {
        filePath += '_' + parts[i];
    }

    QFileInfo fi(filePath);
    if (!fi.exists()) {
        return QImage();
    }

    QImage thumbnail = generateThumbnail(filePath, targetSize);

    if (!thumbnail.isNull()) {
        QMutexLocker locker(&s_mutex);
        s_cache.insert(id, thumbnail);
    }

    return thumbnail;
}

QImage ThumbnailProvider::generateThumbnail(const QString &filePath, const QSize &requestedSize)
{
    QFileInfo fi(filePath);
    QMimeType mime = m_mimeDb.mimeTypeForFile(fi);

    if (fi.isDir()) {
        return generateFolderThumbnail(requestedSize);
    }

    QString mimeName = mime.name();

    if (mimeName.startsWith("image/")) {
        return generateImageThumbnail(filePath, requestedSize);
    } else if (mimeName.startsWith("video/")) {
        return generateVideoThumbnail(filePath, requestedSize);
    } else if (mimeName.startsWith("audio/")) {
        return generateAudioThumbnail(requestedSize);
    } else if (mimeName.startsWith("application/pdf") ||
               mimeName.startsWith("application/msword") ||
               mimeName.startsWith("application/vnd.openxmlformats") ||
               mimeName.startsWith("text/")) {
        return generateDocumentThumbnail(filePath, requestedSize);
    } else if (mimeName.startsWith("application/zip") ||
               mimeName.startsWith("application/x-tar") ||
               mimeName.startsWith("application/x-gzip") ||
               mimeName.startsWith("application/x-7z") ||
               mimeName.startsWith("application/x-rar")) {
        return generateArchiveThumbnail(requestedSize);
    } else {
        return generateFileTypeThumbnail(mimeName, requestedSize);
    }
}

QImage ThumbnailProvider::generateImageThumbnail(const QString &filePath, const QSize &requestedSize)
{
    QImage image(filePath);
    if (image.isNull()) {
        return generateFileTypeThumbnail("image/x-generic", requestedSize);
    }

    QImage thumb = image.scaled(requestedSize, Qt::KeepAspectRatio, Qt::SmoothTransformation);
    return thumb;
}

QImage ThumbnailProvider::generateVideoThumbnail(const QString &filePath, const QSize &requestedSize)
{
    // For video, we'd ideally use ffmpeg to extract a frame
    // For now, return a video file type icon
    return generateFileTypeThumbnail("video/x-generic", requestedSize);
}

QImage ThumbnailProvider::generateDocumentThumbnail(const QString &filePath, const QSize &requestedSize)
{
    QFileInfo fi(filePath);
    QImage thumb(requestedSize, QImage::Format_ARGB32_Premultiplied);
    thumb.fill(Qt::transparent);

    QPainter painter(&thumb);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.setRenderHint(QPainter::SmoothPixmapTransform);

    // Draw document icon background
    QRect rect = thumb.rect().adjusted(10, 10, -10, -10);
    painter.setBrush(QColor("#ffffff"));
    painter.setPen(QColor("#d0d0d0"));
    painter.drawRoundedRect(rect, 8, 8);

    // Draw document type indicator
    QFileInfo fi(filePath);
    QString suffix = fi.suffix().toLower();

    painter.setFont(QFont("DejaVu Sans", requestedSize.height() / 6, QFont::Bold));
    painter.setPen(QColor("#172332"));

    QString text;
    if (suffix == "pdf") text = "PDF";
    else if (suffix == "txt" || suffix == "md") text = "TXT";
    else if (suffix == "doc" || suffix == "docx") text = "DOC";
    else if (suffix == "odt") text = "ODT";
    else text = suffix.toUpper().left(3);

    painter.drawText(rect, Qt::AlignCenter, text);

    return thumb;
}

QImage ThumbnailProvider::generateAudioThumbnail(const QString &filePath, const QSize &requestedSize)
{
    return generateFileTypeThumbnail("audio/x-generic", requestedSize);
}

QImage ThumbnailProvider::generateArchiveThumbnail(const QString &filePath, const QSize &requestedSize)
{
    return generateFileTypeThumbnail("application/zip", requestedSize);
}

QImage ThumbnailProvider::generateGenericThumbnail(const QString &filePath, const QSize &requestedSize)
{
    return generateFileTypeThumbnail("application/octet-stream", requestedSize);
}

QImage ThumbnailProvider::generateFolderThumbnail(const QSize &requestedSize)
{
    QImage thumb(requestedSize, QImage::Format_ARGB32_Premultiplied);
    thumb.fill(Qt::transparent);

    QPainter painter(&thumb);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.setRenderHint(QPainter::SmoothPixmapTransform);

    QRect rect = thumb.rect().adjusted(10, 10, -10, -10);

    // Folder icon
    QPainterPath path;
    int w = rect.width();
    int h = rect.height();
    int tabW = w * 0.3;
    int tabH = h * 0.2;

    path.moveTo(rect.left(), rect.top() + tabH);
    path.lineTo(rect.left() + tabW, rect.top() + tabH);
    path.lineTo(rect.left() + tabW + tabH * 0.5, rect.top());
    path.lineTo(rect.right(), rect.top());
    path.lineTo(rect.right(), rect.bottom());
    path.lineTo(rect.left(), rect.bottom());
    path.closeSubpath();

    painter.fillPath(path, QColor("#f5c542"));
    painter.setPen(QColor("#d4a83a"));
    painter.drawPath(path);

    return thumb;
}

QImage ThumbnailProvider::generateFileTypeThumbnail(const QString &mimeType, const QSize &requestedSize)
{
    QImage thumb(requestedSize, QImage::Format_ARGB32_Premultiplied);
    thumb.fill(Qt::transparent);

    QPainter painter(&thumb);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.setRenderHint(QPainter::SmoothPixmapTransform);

    QRect rect = thumb.rect().adjusted(10, 10, -10, -10);

    // File icon background
    painter.setBrush(QColor("#e8eef7"));
    painter.setPen(QColor("#85baff"));
    painter.drawRoundedRect(rect, 8, 8);

    // MIME type text
    painter.setFont(QFont("DejaVu Sans", requestedSize.height() / 8, QFont::Medium));
    painter.setPen(QColor("#172332"));

    QString display = mimeType;
    if (display.contains('/')) {
        display = display.split('/').last();
        if (display.length() > 10) display = display.left(10) + "…";
    }
    display = display.toUpper();

    painter.drawText(rect, Qt::AlignCenter, display);

    return thumb;
}