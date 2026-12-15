#pragma once

#include <QObject>
#include <QSettings>
#include <QString>

class SettingsBackend : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString theme READ theme WRITE setTheme NOTIFY themeChanged)
    Q_PROPERTY(bool animationsEnabled READ animationsEnabled WRITE setAnimationsEnabled NOTIFY animationsEnabledChanged)
    Q_PROPERTY(QString accentColor READ accentColor WRITE setAccentColor NOTIFY accentColorChanged)
    Q_PROPERTY(int fontSize READ fontSize WRITE setFontSize NOTIFY fontSizeChanged)

public:
    explicit SettingsBackend(QObject *parent = nullptr);
    ~SettingsBackend() override;

    QString theme() const;
    void setTheme(const QString &theme);

    bool animationsEnabled() const;
    void setAnimationsEnabled(bool enabled);

    QString accentColor() const;
    void setAccentColor(const QString &color);

    int fontSize() const;
    void setFontSize(int size);

    Q_INVOKABLE void resetToDefaults();
    Q_INVOKABLE void save();
    Q_INVOKABLE void load();

signals:
    void themeChanged();
    void animationsEnabledChanged();
    void accentColorChanged();
    void fontSizeChanged();

private:
    QSettings m_settings;
    QString m_theme = "dark";
    bool m_animationsEnabled = true;
    QString m_accentColor = "#85baff";
    int m_fontSize = 13;
};