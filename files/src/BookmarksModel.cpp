#include "BookmarksModel.h"
#include <QStandardPaths>
#include <QDir>

BookmarksModel::BookmarksModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_settings(QSettings::IniFormat, QSettings::UserScope, "DS_DEX_DEV Studios", "DEX Files")
{
    loadBookmarks();
}

BookmarksModel::~BookmarksModel() = default;

int BookmarksModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid()) return 0;
    return m_bookmarks.size();
}

QVariant BookmarksModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_bookmarks.size())
        return QVariant();

    const Bookmark &bm = m_bookmarks[index.row()];

    switch (role) {
    case NameRole: return bm.name;
    case PathRole: return bm.path;
    case UrlRole: return QUrl::fromLocalFile(bm.path);
    case IconRole: return QStringLiteral("folder");
    default: return QVariant();
    }
}

QHash<int, QByteArray> BookmarksModel::roleNames() const
{
    return {
        {NameRole, "name"},
        {PathRole, "path"},
        {UrlRole, "url"},
        {IconRole, "icon"}
    };
}

void BookmarksModel::addBookmark(const QString &name, const QString &path)
{
    QString cleanPath = QDir::cleanPath(path);
    if (!QDir(cleanPath).exists()) {
        return;
    }

    // Check if already bookmarked
    for (const auto &bm : m_bookmarks) {
        if (bm.path == cleanPath) {
            return;
        }
    }

    beginInsertRows(QModelIndex(), m_bookmarks.size(), m_bookmarks.size());
    m_bookmarks.append({name, cleanPath});
    endInsertRows();

    saveBookmarks();
    emit countChanged();
    emit bookmarkAdded(cleanPath);
}

void BookmarksModel::removeBookmark(int index)
{
    if (index < 0 || index >= m_bookmarks.size())
        return;

    beginRemoveRows(QModelIndex(), index, index);
    m_bookmarks.removeAt(index);
    endRemoveRows();

    saveBookmarks();
    emit countChanged();
    emit bookmarkRemoved(m_bookmarks.value(index).path);
}

void BookmarksModel::removeBookmarkByPath(const QString &path)
{
    QString cleanPath = QDir::cleanPath(path);
    for (int i = 0; i < m_bookmarks.size(); ++i) {
        if (m_bookmarks[i].path == cleanPath) {
            removeBookmark(i);
            break;
        }
    }
}

QVariantMap BookmarksModel::get(int index) const
{
    QVariantMap map;
    if (index >= 0 && index < m_bookmarks.size()) {
        const Bookmark &bm = m_bookmarks[index];
        map["name"] = bm.name;
        map["path"] = bm.path;
        map["url"] = QUrl::fromLocalFile(bm.path);
        map["icon"] = QStringLiteral("folder");
    }
    return map;
}

bool BookmarksModel::hasBookmark(const QString &path) const
{
    QString cleanPath = QDir::cleanPath(path);
    for (const auto &bm : m_bookmarks) {
        if (bm.path == cleanPath) {
            return true;
        }
    }
    return false;
}

void BookmarksModel::loadBookmarks()
{
    m_bookmarks.clear();

    int count = m_settings.beginReadArray("bookmarks");
    for (int i = 0; i < count; ++i) {
        m_settings.setArrayIndex(i);
        QString name = m_settings.value("name").toString();
        QString path = m_settings.value("path").toString();
        if (!name.isEmpty() && !path.isEmpty() && QDir(path).exists()) {
            m_bookmarks.append({name, path});
        }
    }
    m_settings.endArray();
}

void BookmarksModel::saveBookmarks()
{
    m_settings.beginWriteArray("bookmarks");
    for (int i = 0; i < m_bookmarks.size(); ++i) {
        m_settings.setArrayIndex(i);
        m_settings.setValue("name", m_bookmarks[i].name);
        m_settings.setValue("path", m_bookmarks[i].path);
    }
    m_settings.endArray();
    m_settings.sync();
}