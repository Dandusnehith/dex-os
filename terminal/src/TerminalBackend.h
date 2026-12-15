#pragma once

#include <QObject>
#include <QSettings>
#include <QProcess>
#include <QStringList>

class TerminalBackend : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString defaultShell READ defaultShell WRITE setDefaultShell NOTIFY defaultShellChanged)
    Q_PROPERTY(QString fontFamily READ fontFamily WRITE setFontFamily NOTIFY fontFamilyChanged)
    Q_PROPERTY(int fontSize READ fontSize WRITE setFontSize NOTIFY fontSizeChanged)
    Q_PROPERTY(QString colorScheme READ colorScheme WRITE setColorScheme NOTIFY colorSchemeChanged)
    Q_PROPERTY(int scrollbackLines READ scrollbackLines WRITE setScrollbackLines NOTIFY scrollbackLinesChanged)
    Q_PROPERTY(bool bellEnabled READ bellEnabled WRITE setBellEnabled NOTIFY bellEnabledChanged)
    Q_PROPERTY(bool cursorBlink READ cursorBlink WRITE setCursorBlink NOTIFY cursorBlinkChanged)
    Q_PROPERTY(QString cursorShape READ cursorShape WRITE setCursorShape NOTIFY cursorShapeChanged)

public:
    explicit TerminalBackend(QObject *parent = nullptr);
    ~TerminalBackend() override;

    QString defaultShell() const;
    void setDefaultShell(const QString &shell);

    QString fontFamily() const;
    void setFontFamily(const QString &family);

    int fontSize() const;
    void setFontSize(int size);

    QString colorScheme() const;
    void setColorScheme(const QString &scheme);

    int scrollbackLines() const;
    void setScrollbackLines(int lines);

    bool bellEnabled() const;
    void setBellEnabled(bool enabled);

    bool cursorBlink() const;
    void setCursorBlink(bool blink);

    QString cursorShape() const;
    void setCursorShape(const QString &shape);

    Q_INVOKABLE void save();
    Q_INVOKABLE void load();
    Q_INVOKABLE void resetToDefaults();

    Q_INVOKABLE QStringList availableShells() const;
    Q_INVOKABLE QStringList availableColorSchemes() const;
    Q_INVOKABLE QStringList availableFonts() const;

signals:
    void defaultShellChanged();
    void fontFamilyChanged();
    void fontSizeChanged();
    void colorSchemeChanged();
    void scrollbackLinesChanged();
    void bellEnabledChanged();
    void cursorBlinkChanged();
    void cursorShapeChanged();

private:
    QSettings m_settings;
    QString m_defaultShell = "/bin/bash";
    QString m_fontFamily = "JetBrains Mono";
    int m_fontSize = 12;
    QString m_colorScheme = "dark";
    int m_scrollbackLines = 10000;
    bool m_bellEnabled = true;
    bool m_cursorBlink = true;
    QString m_cursorShape = "block";
};