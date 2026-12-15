#pragma once

#include <QAbstractListModel>
#include <QFileInfo>
#include <QFileSystemWatcher>
#include <QMimeDatabase>
#include <QIcon>
#include <QDateTime>
#include <QUrl>

class FileModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(QString currentPath READ currentPath WRITE setCurrentPath NOTIFY currentPathChanged)
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)
    Q_PROPERTY(bool showHidden READ showHidden WRITE setShowHidden NOTIFY showHiddenChanged)
    Q_PROPERTY(QString sortRole READ sortRole WRITE setSortRole NOTIFY sortRoleChanged)
    Q_PROPERTY(Qt::SortOrder sortOrder READ sortOrder WRITE setSortOrder NOTIFY sortOrderChanged)
    Q_PROPERTY(QString nameFilter READ nameFilter WRITE setNameFilter NOTIFY nameFilterChanged)

public:
    enum Roles {
        NameRole = Qt::UserRole + 1,
        PathRole,
        AbsolutePathRole,
        UrlRole,
        SizeRole,
        ModifiedRole,
        IsDirRole,
        IsFileRole,
        IsSymLinkRole,
        IconRole,
        MimeTypeRole,
        PermissionsRole,
        OwnerRole,
        GroupRole,
        IsHiddenRole,
        IsReadableRole,
        IsWritableRole,
        IsExecutableRole
    };

    explicit FileModel(QObject *parent = nullptr);
    ~FileModel() override;

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE QVariantMap get(int index) const;
    Q_INVOKABLE void refresh();
    Q_INVOKABLE void goUp();
    Q_INVOKABLE void goHome();
    Q_INVOKABLE void enterDirectory(const QString &path);
    Q_INVOKABLE void setCurrentPath(const QString &path);
    Q_INVOKABLE QString currentPath() const;
    Q_INVOKABLE void setShowHidden(bool show);
    Q_INVOKABLE bool showHidden() const;
    Q_INVOKABLE void setSortRole(const QString &role);
    Q_INVOKABLE QString sortRole() const;
    Q_INVOKABLE void setSortOrder(Qt::SortOrder order);
    Q_INVOKABLE Qt::SortOrder sortOrder() const;
    Q_INVOKABLE void setNameFilter(const QString &filter);
    Q_INVOKABLE QString nameFilter() const;
    Q_INVOKABLE int indexOf(const QString &path) const;

signals:
    void currentPathChanged();
    void countChanged();
    void showHiddenChanged();
    void sortRoleChanged();
    void sortOrderChanged();
    void nameFilterChanged();
    void directoryLoaded(const QString &path);
    void errorOccurred(const QString &message);

private:
    struct FileInfo {
        QString name;
        QString path;
        QString absolutePath;
        qint64 size = 0;
        QDateTime modified;
        bool isDir = false;
        bool isFile = false;
        bool isSymLink = false;
        QString icon;
        QString mimeType;
        QString permissions;
        QString owner;
        QString group;
        bool isHidden = false;
        bool isReadable = false;
        bool isWritable = false;
        bool isExecutable = false;
    };

    void loadDirectory(const QString &path);
    void applySortAndFilter();
    static FileInfo fileInfoFromPath(const QString &path);
    static QString iconForFile(const QFileInfo &info, const QMimeDatabase &mimeDb);

    QString m_currentPath;
    QString m_homePath;
    bool m_showHidden = false;
    QString m_sortRole = "name";
    Qt::SortOrder m_sortOrder = Qt::AscendingOrder;
    QString m_nameFilter;
    QVector<FileInfo> m_files;
    QVector<int> m_filteredIndices;
    QFileSystemWatcher m_watcher;
    QMimeDatabase m_mimeDb;
};