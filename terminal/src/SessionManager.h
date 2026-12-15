#pragma once

#include <QObject>
#include <QProcess>
#include <QMap>
#include <QUuid>

class TerminalBackend;
class ProfileManager;

class SessionManager : public QObject
{
    Q_OBJECT

public:
    explicit SessionManager(TerminalBackend *backend, ProfileManager *profileManager, QObject *parent = nullptr);
    ~SessionManager() override;

    Q_INVOKABLE QString createSession(const QString &profileId = "");
    Q_INVOKABLE void closeSession(const QString &sessionId);
    Q_INVOKABLE void sendInput(const QString &sessionId, const QString &input);
    Q_INVOKABLE void resizeSession(const QString &sessionId, int cols, int rows);
    Q_INVOKABLE QStringList sessions() const;

signals:
    void sessionCreated(const QString &sessionId);
    void sessionClosed(const QString &sessionId);
    void outputReceived(const QString &sessionId, const QString &output);
    void sessionTitleChanged(const QString &sessionId, const QString &title);
    void sessionDirChanged(const QString &sessionId, const QString &dir);

private:
    struct Session {
        QString id;
        QProcess *process = nullptr;
        QString profileId;
        int cols = 80;
        int rows = 24;
        QString title;
        QString workingDir;
    };

    TerminalBackend *m_backend = nullptr;
    ProfileManager *m_profileManager = nullptr;
    QMap<QString, Session> m_sessions;

    void setupProcess(QProcess *process, const QString &profileId);
    void handleReadyRead(const QString &sessionId);
    void handleProcessFinished(const QString &sessionId);
};