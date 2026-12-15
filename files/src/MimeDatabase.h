#pragma once

#include <QObject>
#include <QMimeDatabase>
#include <QMimeType>
#include <QIcon>

class MimeDatabase : public QObject
{
    Q_OBJECT

public:
    explicit MimeDatabase(QObject *parent = nullptr);

    Q_INVOKABLE QString mimeType(const QString &filePath) const;
    Q_INVOKABLE QString iconName(const QString &filePath) const;
    Q_INVOKABLE QString description(const QString &filePath) const;
    Q_INVOKABLE bool isImage(const QString &filePath) const;
    Q_INVOKABLE bool isVideo(const QString &filePath) const;
    Q_INVOKABLE bool isAudio(const QString &filePath) const;
    Q_INVOKABLE bool isDocument(const QString &filePath) const;
    Q_INVOKABLE bool isArchive(const QString &filePath) const;
    Q_INVOKABLE QStringList globPatterns(const QString &mimeType) const;
    Q_INVOKABLE QString preferredSuffix(const QString &mimeType) const;

private:
    QMimeDatabase m_db;
};