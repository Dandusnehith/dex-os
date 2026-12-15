#include "MimeDatabase.h"
#include <QFileInfo>

MimeDatabase::MimeDatabase(QObject *parent)
    : QObject(parent)
{
}

QString MimeDatabase::mimeType(const QString &filePath) const
{
    QFileInfo fi(filePath);
    return m_db.mimeTypeForFile(fi).name();
}

QString MimeDatabase::iconName(const QString &filePath) const
{
    QFileInfo fi(filePath);
    return m_db.mimeTypeForFile(fi).iconName();
}

QString MimeDatabase::description(const QString &filePath) const
{
    QFileInfo fi(filePath);
    return m_db.mimeTypeForFile(fi).comment();
}

bool MimeDatabase::isImage(const QString &filePath) const
{
    QFileInfo fi(filePath);
    return m_db.mimeTypeForFile(fi).name().startsWith("image/");
}

bool MimeDatabase::isVideo(const QString &filePath) const
{
    QFileInfo fi(filePath);
    return m_db.mimeTypeForFile(fi).name().startsWith("video/");
}

bool MimeDatabase::isAudio(const QString &filePath) const
{
    QFileInfo fi(filePath);
    return m_db.mimeTypeForFile(fi).name().startsWith("audio/");
}

bool MimeDatabase::isDocument(const QString &filePath) const
{
    QString mime = mimeType(filePath);
    return mime.startsWith("application/pdf") ||
           mime.startsWith("application/msword") ||
           mime.startsWith("application/vnd.openxmlformats") ||
           mime.startsWith("text/");
}

bool MimeDatabase::isArchive(const QString &filePath) const
{
    QString mime = mimeType(filePath);
    return mime.startsWith("application/zip") ||
           mime.startsWith("application/x-tar") ||
           mime.startsWith("application/x-gzip") ||
           mime.startsWith("application/x-7z") ||
           mime.startsWith("application/x-rar") ||
           mime.startsWith("application/x-bzip2");
}

QStringList MimeDatabase::globPatterns(const QString &mimeType) const
{
    QMimeType mime = m_db.mimeTypeForName(mimeType);
    return mime.globPatterns();
}

QString MimeDatabase::preferredSuffix(const QString &mimeType) const
{
    QMimeType mime = m_db.mimeTypeForName(mimeType);
    return mime.preferredSuffix();
}