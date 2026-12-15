#include "FileOperations.h"
#include <QFile>
#include <QDir>
#include <QFileInfo>
#include <QDateTime>
#include <QStandardPaths>
#include <QDebug>

FileOperations::FileOperations(QObject *parent)
    : QObject(parent)
{
}

bool FileOperations::busy() const
{
    return m_busy;
}

void FileOperations::setBusy(bool busy)
{
    if (m_busy != busy) {
        m_busy = busy;
        emit busyChanged();
    }
}

void FileOperations::copy(const QStringList &sources, const QString &destination)
{
    setBusy(true);
    int total = sources.size();
    int current = 0;
    bool allSuccess = true;
    QString errorMsg;

    for (const QString &src : sources) {
        current++;
        emit progress(current, total, QFileInfo(src).fileName());

        QFileInfo srcInfo(src);
        QString destPath = QDir(destination).filePath(srcInfo.fileName());

        if (!copyRecursive(src, destPath)) {
            allSuccess = false;
            errorMsg = tr("Failed to copy: %1").arg(srcInfo.fileName());
            break;
        }
    }

    setBusy(false);
    emit finished(allSuccess, allSuccess ? tr("Copy completed") : errorMsg);
}

void FileOperations::move(const QStringList &sources, const QString &destination)
{
    setBusy(true);
    int total = sources.size();
    int current = 0;
    bool allSuccess = true;
    QString errorMsg;

    for (const QString &src : sources) {
        current++;
        emit progress(current, total, QFileInfo(src).fileName());

        QFileInfo srcInfo(src);
        QString destPath = QDir(destination).filePath(srcInfo.fileName());

        if (QFile::rename(src, destPath)) {
            continue;
        }

        // Cross-device move: copy then remove
        if (copyRecursive(src, destPath)) {
            if (!removeRecursive(src)) {
                allSuccess = false;
                errorMsg = tr("Moved but failed to remove source: %1").arg(srcInfo.fileName());
                break;
            }
        } else {
            allSuccess = false;
            errorMsg = tr("Failed to move: %1").arg(srcInfo.fileName());
            break;
        }
    }

    setBusy(false);
    emit finished(allSuccess, allSuccess ? tr("Move completed") : errorMsg);
}

void FileOperations::remove(const QStringList &paths)
{
    setBusy(true);
    int total = paths.size();
    int current = 0;
    bool allSuccess = true;
    QString errorMsg;

    for (const QString &path : paths) {
        current++;
        emit progress(current, total, QFileInfo(path).fileName());

        if (!removeRecursive(path)) {
            allSuccess = false;
            errorMsg = tr("Failed to remove: %1").arg(QFileInfo(path).fileName());
            break;
        }
    }

    setBusy(false);
    emit finished(allSuccess, allSuccess ? tr("Remove completed") : errorMsg);
}

void FileOperations::trash(const QStringList &paths)
{
    // For now, just remove. In a full implementation, use KIO::trash
    remove(paths);
}

void FileOperations::mkdir(const QString &path, const QString &name)
{
    QDir dir(path);
    QString newPath = dir.filePath(name);

    if (dir.exists(name)) {
        emit error(tr("Directory already exists: %1").arg(name));
        return;
    }

    if (dir.mkdir(name)) {
        emit finished(true, tr("Directory created: %1").arg(name));
    } else {
        emit error(tr("Failed to create directory: %1").arg(name));
    }
}

void FileOperations::rename(const QString &path, const QString &newName)
{
    QFileInfo info(path);
    QString newPath = QDir(info.absolutePath()).filePath(newName);

    if (QFile::rename(path, newPath)) {
        emit finished(true, tr("Renamed to: %1").arg(newName));
    } else {
        emit error(tr("Failed to rename: %1").arg(info.fileName()));
    }
}

void FileOperations::duplicate(const QString &path)
{
    QFileInfo info(path);
    QString baseName = info.completeBaseName();
    QString suffix = info.suffix();
    QString newName = baseName + " copy";
    if (!suffix.isEmpty()) newName += "." + suffix;

    QString newPath = QDir(info.absolutePath()).filePath(newName);
    int counter = 1;
    while (QFile::exists(newPath)) {
        newName = QString("%1 copy %2").arg(baseName).arg(counter);
        if (!suffix.isEmpty()) newName += "." + suffix;
        newPath = QDir(info.absolutePath()).filePath(newName);
        counter++;
    }

    if (copyRecursive(path, newPath)) {
        emit finished(true, tr("Duplicated as: %1").arg(newName));
    } else {
        emit error(tr("Failed to duplicate: %1").arg(info.fileName()));
    }
}

void FileOperations::symlink(const QString &target, const QString &linkPath)
{
    if (QFile::link(target, linkPath)) {
        emit finished(true, tr("Link created"));
    } else {
        emit error(tr("Failed to create link"));
    }
}

QStringList FileOperations::getFileInfo(const QString &path) const
{
    QStringList info;
    QFileInfo fi(path);
    info << fi.fileName()
         << fi.absoluteFilePath()
         << QString::number(fi.size())
         << fi.lastModified().toString(Qt::ISODate)
         << fi.isDir() ? "Directory" : "File"
         << fi.isSymLink() ? "Yes" : "No"
         << fi.isHidden() ? "Yes" : "No"
         << fi.isReadable() ? "Yes" : "No"
         << fi.isWritable() ? "Yes" : "No"
         << fi.isExecutable() ? "Yes" : "No"
         << QString::number(fi.permissions(), 8).right(4)
         << fi.owner()
         << fi.group();
    return info;
}

bool FileOperations::copyRecursive(const QString &src, const QString &dst)
{
    QFileInfo srcInfo(src);

    if (srcInfo.isDir()) {
        QDir dstDir(dst);
        if (!dstDir.exists()) {
            if (!dstDir.mkpath(".")) {
                return false;
            }
        }

        QDir srcDir(src);
        QStringList entries = srcDir.entryList(QDir::AllEntries | QDir::NoDotAndDotDot | QDir::Hidden);

        for (const QString &entry : entries) {
            QString srcPath = srcDir.filePath(entry);
            QString dstPath = QDir(dst).filePath(entry);

            if (!copyRecursive(srcPath, dstPath)) {
                return false;
            }
        }
        return true;
    } else if (srcInfo.isSymLink()) {
        QString target = QFile::readLink(src);
        return QFile::link(target, dst);
    } else {
        // Copy file with metadata
        if (!QFile::copy(src, dst)) {
            return false;
        }
        // Preserve permissions and timestamps
        QFile dstFile(dst);
        dstFile.setPermissions(srcInfo.permissions());
        QFile::setFileTime(dst, srcInfo.lastModified(), QFile::FileModificationTime);
        QFile::setFileTime(dst, srcInfo.lastRead(), QFile::FileAccessTime);
        return true;
    }
}

bool FileOperations::removeRecursive(const QString &path)
{
    QFileInfo info(path);

    if (info.isDir()) {
        QDir dir(path);
        QStringList entries = dir.entryList(QDir::AllEntries | QDir::NoDotAndDotDot | QDir::Hidden);

        for (const QString &entry : entries) {
            QString entryPath = dir.filePath(entry);
            if (!removeRecursive(entryPath)) {
                return false;
            }
        }
        return dir.rmdir(path);
    } else {
        return QFile::remove(path);
    }
}