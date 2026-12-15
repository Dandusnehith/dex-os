#pragma once

#include <QObject>
#include <QUrl>
#include <QStringList>

class FileOperations : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool busy READ busy NOTIFY busyChanged)

public:
    explicit FileOperations(QObject *parent = nullptr);

    Q_INVOKABLE void copy(const QStringList &sources, const QString &destination);
    Q_INVOKABLE void move(const QStringList &sources, const QString &destination);
    Q_INVOKABLE void remove(const QStringList &paths);
    Q_INVOKABLE void trash(const QStringList &paths);
    Q_INVOKABLE void mkdir(const QString &path, const QString &name);
    Q_INVOKABLE void rename(const QString &path, const QString &newName);
    Q_INVOKABLE void duplicate(const QString &path);
    Q_INVOKABLE void symlink(const QString &target, const QString &linkPath);
    Q_INVOKABLE QStringList getFileInfo(const QString &path) const;

    bool busy() const;

signals:
    void busyChanged();
    void progress(int current, int total, const QString &currentFile);
    void finished(bool success, const QString &message);
    void error(const QString &message);

private:
    bool m_busy = false;
    void setBusy(bool busy);

    bool copyRecursive(const QString &src, const QString &dst);
    bool removeRecursive(const QString &path);
};