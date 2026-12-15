#pragma once

#include <QAbstractListModel>
#include <QSettings>
#include <QFileInfo>

class BookmarksModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)

public:
    enum Roles {
        NameRole = Qt::UserRole + 1,
        PathRole,
        UrlRole,
        IconRole
    };

    explicit BookmarksModel(QObject *parent = nullptr);
    ~BookmarksModel() override;

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void addBookmark(const QString &name, const QString &path);
    Q_INVOKABLE void removeBookmark(int index);
    Q_INVOKABLE void removeBookmarkByPath(const QString &path);
    Q_INVOKABLE QVariantMap get(int index) const;
    Q_INVOKABLE bool hasBookmark(const QString &path) const;

signals:
    void countChanged();
    void bookmarkAdded(const QString &path);
    void bookmarkRemoved(const QString &path);

private:
    void loadBookmarks();
    void saveBookmarks();

    struct Bookmark {
        QString name;
        QString path;
    };
    QVector<Bookmark> m_bookmarks;
    QSettings m_settings;
};