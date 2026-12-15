#include "SessionManager.h"
#include "TerminalBackend.h"
#include "ProfileManager.h"
#include <QProcess>
#include <QDateTime>

SessionManager::SessionManager(TerminalBackend *backend, ProfileManager *profileManager, QObject *parent)
    : QObject(parent)
    , m_backend(backend)
    , m_profileManager(profileManager)
{
}

SessionManager::~SessionManager()
{
    for (auto it = m_sessions.begin(); it != m_sessions.end(); ++it) {
        if (it->process) {
            it->process->terminate();
            it->process->waitForFinished(1000);
            delete it->process;
        }
    }
}

QString SessionManager::createSession(const QString &profileId)
{
    QString sessionId = QUuid::createUuid().toString(QUuid::WithoutBraces);

    QProcess *process = new QProcess(this);
    Session session;
    session.id = sessionId;
    session.process = process;
    session.profileId = profileId.isEmpty() ? "default" : profileId;
    session.cols = 80;
    session.rows = 24;

    setupProcess(process, session.profileId);

    connect(process, &QProcess::readyReadStandardOutput, this, [this, sessionId]() {
        handleReadyRead(sessionId);
    });
    connect(process, &QProcess::readyReadStandardError, this, [this, sessionId]() {
        handleReadyRead(sessionId);
    });
    connect(process, QOverload<int, QProcess::ExitStatus>::of(&QProcess::finished),
            this, [this, sessionId](int exitCode, QProcess::ExitStatus exitStatus) {
        handleProcessFinished(sessionId);
    });

    if (!process->start()) {
        delete process;
        return QString();
    }

    m_sessions[sessionId] = session;
    emit sessionCreated(sessionId);
    return sessionId;
}

void SessionManager::closeSession(const QString &sessionId)
{
    auto it = m_sessions.find(sessionId);
    if (it == m_sessions.end()) return;

    if (it->process) {
        it->process->terminate();
        if (!it->process->waitForFinished(1000)) {
            it->process->kill();
            it->process->waitForFinished();
        }
        delete it->process;
    }
    m_sessions.erase(it);
    emit sessionClosed(sessionId);
}

void SessionManager::sendInput(const QString &sessionId, const QString &input)
{
    auto it = m_sessions.find(sessionId);
    if (it == m_sessions.end() || !it->process) return;

    it->process->write(input.toUtf8());
}

void SessionManager::resizeSession(const QString &sessionId, int cols, int rows)
{
    auto it = m_sessions.find(sessionId);
    if (it == m_sessions.end()) return;

    it->cols = cols;
    it->rows = rows;

    // Send resize escape sequence
    QString resizeSeq = QString("\033[8;%1;%2t").arg(rows).arg(cols);
    sendInput(sessionId, resizeSeq);
}

QStringList SessionManager::sessions() const
{
    return m_sessions.keys();
}

void SessionManager::setupProcess(QProcess *process, const QString &profileId)
{
    QProcessEnvironment env = QProcessEnvironment::systemEnvironment();
    env.insert("TERM", "xterm-256color");
    env.insert("COLORTERM", "truecolor");
    process->setProcessEnvironment(env);
}

void SessionManager::handleReadyRead(const QString &sessionId)
{
    auto it = m_sessions.find(sessionId);
    if (it == m_sessions.end() || !it->process) return;

    QByteArray data = it->process->readAllStandardOutput();
    data += it->process->readAllStandardError();
    if (!data.isEmpty()) {
        emit outputReceived(sessionId, QString::fromUtf8(data));
    }
}

void SessionManager::handleProcessFinished(const QString &sessionId)
{
    auto it = m_sessions.find(sessionId);
    if (it == m_sessions.end()) return;

    if (it->process) {
        delete it->process;
        it->process = nullptr;
    }
    m_sessions.erase(it);
    emit sessionClosed(sessionId);
}