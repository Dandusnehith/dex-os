#include "FileModel.h"
#include <QDir>
#include <QFileInfo>
#include <QStandardPaths>
#include <QDebug>
#include <QCollator>
#include <QRegularExpression>

FileModel::FileModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_homePath(QStandardPaths::writableLocation(QStandardPaths::HomeLocation))
    , m_mimeDb()
{
    connect(&m_watcher, &QFileSystemWatcher::directoryChanged, this, [this](const QString &path) {
        if (path == m_currentPath) {
            loadDirectory(path);
        }
    });

    loadDirectory(m_homePath);
}

FileModel::~FileModel() = default;

int FileModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid()) return 0;
    return m_filteredIndices.size();
}

QVariant FileModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_filteredIndices.size())
        return QVariant();

    const FileInfo &info = m_files[m_filteredIndices[index.row()]];

    switch (role) {
    case NameRole: return info.name;
    case PathRole: return info.path;
    case AbsolutePathRole: return info.absolutePath;
    case UrlRole: return QUrl::fromLocalFile(info.absolutePath);
    case SizeRole: return info.size;
    case ModifiedRole: return info.modified;
    case IsDirRole: return info.isDir;
    case IsFileRole: return info.isFile;
    case IsSymLinkRole: return info.isSymLink;
    case IconRole: return info.icon;
    case MimeTypeRole: return info.mimeType;
    case PermissionsRole: return info.permissions;
    case OwnerRole: return info.owner;
    case GroupRole: return info.group;
    case IsHiddenRole: return info.isHidden;
    case IsReadableRole: return info.isReadable;
    case IsWritableRole: return info.isWritable;
    case IsExecutableRole: return info.isExecutable;
    default: return QVariant();
    }
}

QHash<int, QByteArray> FileModel::roleNames() const
{
    return {
        {NameRole, "name"},
        {PathRole, "path"},
        {AbsolutePathRole, "absolutePath"},
        {UrlRole, "url"},
        {SizeRole, "size"},
        {ModifiedRole, "modified"},
        {IsDirRole, "isDir"},
        {IsFileRole, "isFile"},
        {IsSymLinkRole, "isSymLink"},
        {IconRole, "icon"},
        {MimeTypeRole, "mimeType"},
        {PermissionsRole, "permissions"},
        {OwnerRole, "owner"},
        {GroupRole, "group"},
        {IsHiddenRole, "isHidden"},
        {IsReadableRole, "isReadable"},
        {IsWritableRole, "isWritable"},
        {IsExecutableRole, "isExecutable"}
    };
}

QVariantMap FileModel::get(int index) const
{
    QVariantMap map;
    if (index >= 0 && index < m_filteredIndices.size()) {
        const FileInfo &info = m_files[m_filteredIndices[index]];
        map["name"] = info.name;
        map["path"] = info.path;
        map["absolutePath"] = info.absolutePath;
        map["url"] = QUrl::fromLocalFile(info.absolutePath);
        map["size"] = info.size;
        map["modified"] = info.modified;
        map["isDir"] = info.isDir;
        map["isFile"] = info.isFile;
        map["isSymLink"] = info.isSymLink;
        map["icon"] = info.icon;
        map["mimeType"] = info.mimeType;
        map["permissions"] = info.permissions;
        map["owner"] = info.owner;
        map["group"] = info.group;
        map["isHidden"] = info.isHidden;
        map["isReadable"] = info.isReadable;
        map["isWritable"] = info.isWritable;
        map["isExecutable"] = info.isExecutable;
    }
    return map;
}

void FileModel::refresh()
{
    loadDirectory(m_currentPath);
}

void FileModel::goUp()
{
    QDir dir(m_currentPath);
    if (dir.cdUp()) {
        setCurrentPath(dir.absolutePath());
    }
}

void FileModel::goHome()
{
    setCurrentPath(m_homePath);
}

void FileModel::enterDirectory(const QString &path)
{
    setCurrentPath(path);
}

void FileModel::setCurrentPath(const QString &path)
{
    QString cleanPath = QDir::cleanPath(path);
    if (!QDir(cleanPath).exists()) {
        emit errorOccurred(tr("Directory does not exist: %1").arg(cleanPath));
        return;
    }

    if (cleanPath == m_currentPath)
        return;

    m_currentPath = cleanPath;

    // Update watcher
    m_watcher.removePaths(m_watcher.directories());
    m_watcher.addPath(m_currentPath);

    emit currentPathChanged();
    loadDirectory(m_currentPath);
}

QString FileModel::currentPath() const
{
    return m_currentPath;
}

void FileModel::setShowHidden(bool show)
{
    if (m_showHidden == show)
        return;
    m_showHidden = show;
    applySortAndFilter();
    emit showHiddenChanged();
}

bool FileModel::showHidden() const
{
    return m_showHidden;
}

void FileModel::setSortRole(const QString &role)
{
    if (m_sortRole == role)
        return;
    m_sortRole = role;
    applySortAndFilter();
    emit sortRoleChanged();
}

QString FileModel::sortRole() const
{
    return m_sortRole;
}

void FileModel::setSortOrder(Qt::SortOrder order)
{
    if (m_sortOrder == order)
        return;
    m_sortOrder = order;
    applySortAndFilter();
    emit sortOrderChanged();
}

Qt::SortOrder FileModel::sortOrder() const
{
    return m_sortOrder;
}

void FileModel::setNameFilter(const QString &filter)
{
    if (m_nameFilter == filter)
        return;
    m_nameFilter = filter;
    applySortAndFilter();
    emit nameFilterChanged();
}

QString FileModel::nameFilter() const
{
    return m_nameFilter;
}

int FileModel::indexOf(const QString &path) const
{
    QString cleanPath = QDir::cleanPath(path);
    for (int i = 0; i < m_filteredIndices.size(); ++i) {
        if (m_files[m_filteredIndices[i]].absolutePath == cleanPath)
            return i;
    }
    return -1;
}

void FileModel::loadDirectory(const QString &path)
{
    beginResetModel();
    m_files.clear();
    m_filteredIndices.clear();

    QDir dir(path);
    QDir::Filters filters = QDir::AllEntries | QDir::NoDot;
    if (m_showHidden) {
        filters |= QDir::Hidden;
    }
    dir.setFilter(filters);
    dir.setSorting(QDir::DirsFirst | QDir::Name | QDir::IgnoreCase);

    QFileInfoList entries = dir.entryInfoList();
    m_files.reserve(entries.size());

    for (const QFileInfo &info : entries) {
        m_files.append(fileInfoFromPath(info.absoluteFilePath()));
    }

    applySortAndFilter();
    endResetModel();

    emit directoryLoaded(path);
    emit countChanged();
}

void FileModel::applySortAndFilter()
{
    m_filteredIndices.clear();
    m_filteredIndices.reserve(m_files.size());

    QRegularExpression filterRegex;
    bool hasFilter = !m_nameFilter.isEmpty();
    if (hasFilter) {
        filterRegex = QRegularExpression(m_nameFilter, QRegularExpression::CaseInsensitiveOption);
    }

    for (int i = 0; i < m_files.size(); ++i) {
        if (hasFilter && !filterRegex.match(m_files[i].name).hasMatch()) {
            continue;
        }
        m_filteredIndices.append(i);
    }

    // Sort
    QCollator collator;
    collator.setNumericMode(true);
    collator.setCaseSensitivity(Qt::CaseInsensitive);

    std::sort(m_filteredIndices.begin(), m_filteredIndices.end(),
        [this, &collator](int a, int b) {
            const FileInfo &fa = m_files[a];
            const FileInfo &fb = m_files[b];

            // Directories first
            if (fa.isDir != fb.isDir) {
                return fa.isDir;
            }

            int result = 0;
            if (m_sortRole == "name") {
                result = collator.compare(fa.name, fb.name);
            } else if (m_sortRole == "size") {
                result = fa.size < fb.size ? -1 : (fa.size > fb.size ? 1 : 0);
            } else if (m_sortRole == "modified") {
                result = fa.modified < fb.modified ? -1 : (fa.modified > fb.modified ? 1 : 0);
            } else if (m_sortRole == "type") {
                result = collator.compare(fa.mimeType, fb.mimeType);
            }

            if (m_sortOrder == Qt::DescendingOrder) {
                result = -result;
            }
            return result < 0;
        });
}

FileModel::FileInfo FileModel::fileInfoFromPath(const QString &path)
{
    FileInfo info;
    QFileInfo fi(path);
    info.name = fi.fileName();
    info.path = fi.filePath();
    info.absolutePath = fi.absoluteFilePath();
    info.size = fi.size();
    info.modified = fi.lastModified();
    info.isDir = fi.isDir();
    info.isFile = fi.isFile();
    info.isSymLink = fi.isSymLink();
    info.isHidden = fi.isHidden();
    info.isReadable = fi.isReadable();
    info.isWritable = fi.isWritable();
    info.isExecutable = fi.isExecutable();
    info.permissions = QString::number(fi.permissions(), 8).right(4);
    info.owner = fi.owner();
    info.group = fi.group();

    QMimeType mime = m_mimeDb.mimeTypeForFile(fi);
    info.mimeType = mime.name();
    info.icon = iconForFile(fi, m_mimeDb);

    return info;
}

QString FileModel::iconForFile(const QFileInfo &info, const QMimeDatabase &mimeDb)
{
    if (info.isDir()) {
        return QStringLiteral("folder");
    }

    QMimeType mime = mimeDb.mimeTypeForFile(info);
    QString genericIcon = mime.iconName();

    // Fallback to common icons
    if (genericIcon.isEmpty() || genericIcon == "application-octet-stream") {
        QString suffix = info.suffix().toLower();
        if (suffix == "txt" || suffix == "md" || suffix == "log") return QStringLiteral("text-plain");
        if (suffix == "pdf") return QStringLiteral("application-pdf");
        if (suffix == "png" || suffix == "jpg" || suffix == "jpeg" || suffix == "gif" || suffix == "webp") return QStringLiteral("image-x-generic");
        if (suffix == "mp3" || suffix == "flac" || suffix == "ogg" || suffix == "wav") return QStringLiteral("audio-x-generic");
        if (suffix == "mp4" || suffix == "mkv" || suffix == "avi" || suffix == "mov") return QStringLiteral("video-x-generic");
        if (suffix == "zip" || suffix == "tar" || suffix == "gz" || suffix == "7z" || suffix == "rar") return QStringLiteral("package-x-generic");
        if (suffix == "cpp" || suffix == "h" || suffix == "hpp" || suffix == "c" || suffix == "py" || suffix == "js" || suffix == "ts") return QStringLiteral("text-x-source");
        return QStringLiteral("text-x-generic");
    }

    return genericIcon;
}