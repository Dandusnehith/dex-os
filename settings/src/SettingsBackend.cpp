#include "SettingsBackend.h"

SettingsBackend::SettingsBackend(QObject *parent)
    : QObject(parent)
    , m_settings(QSettings::IniFormat, QSettings::UserScope, "DS_DEX_DEV Studios", "DEX Settings")
{
    load();
}

SettingsBackend::~SettingsBackend() = default;

QString SettingsBackend::theme() const
{
    return m_theme;
}

void SettingsBackend::setTheme(const QString &theme)
{
    if (m_theme != theme) {
        m_theme = theme;
        emit themeChanged();
    }
}

bool SettingsBackend::animationsEnabled() const
{
    return m_animationsEnabled;
}

void SettingsBackend::setAnimationsEnabled(bool enabled)
{
    if (m_animationsEnabled != enabled) {
        m_animationsEnabled = enabled;
        emit animationsEnabledChanged();
    }
}

QString SettingsBackend::accentColor() const
{
    return m_accentColor;
}

void SettingsBackend::setAccentColor(const QString &color)
{
    if (m_accentColor != color) {
        m_accentColor = color;
        emit accentColorChanged();
    }
}

int SettingsBackend::fontSize() const
{
    return m_fontSize;
}

void SettingsBackend::setFontSize(int size)
{
    if (m_fontSize != size) {
        m_fontSize = size;
        emit fontSizeChanged();
    }
}

void SettingsBackend::resetToDefaults()
{
    m_theme = "dark";
    m_animationsEnabled = true;
    m_accentColor = "#85baff";
    m_fontSize = 13;
    emit themeChanged();
    emit animationsEnabledChanged();
    emit accentColorChanged();
    emit fontSizeChanged();
}

void SettingsBackend::save()
{
    m_settings.setValue("theme", m_theme);
    m_settings.setValue("animationsEnabled", m_animationsEnabled);
    m_settings.setValue("accentColor", m_accentColor);
    m_settings.setValue("fontSize", m_fontSize);
    m_settings.sync();
}

void SettingsBackend::load()
{
    m_theme = m_settings.value("theme", "dark").toString();
    m_animationsEnabled = m_settings.value("animationsEnabled", true).toBool();
    m_accentColor = m_settings.value("accentColor", "#85baff").toString();
    m_fontSize = m_settings.value("fontSize", 13).toInt();
}