#include "TerminalBackend.h"
#include <QStandardPaths>
#include <QFontDatabase>
#include <QDir>

TerminalBackend::TerminalBackend(QObject *parent)
    : QObject(parent)
    , m_settings(QSettings::IniFormat, QSettings::UserScope, "DS_DEX_DEV Studios", "DEX Terminal")
{
    load();
}

TerminalBackend::~TerminalBackend() = default;

QString TerminalBackend::defaultShell() const { return m_defaultShell; }
void TerminalBackend::setDefaultShell(const QString &shell) {
    if (m_defaultShell != shell) { m_defaultShell = shell; emit defaultShellChanged(); }
}

QString TerminalBackend::fontFamily() const { return m_fontFamily; }
void TerminalBackend::setFontFamily(const QString &family) {
    if (m_fontFamily != family) { m_fontFamily = family; emit fontFamilyChanged(); }
}

int TerminalBackend::fontSize() const { return m_fontSize; }
void TerminalBackend::setFontSize(int size) {
    if (m_fontSize != size) { m_fontSize = size; emit fontSizeChanged(); }
}

QString TerminalBackend::colorScheme() const { return m_colorScheme; }
void TerminalBackend::setColorScheme(const QString &scheme) {
    if (m_colorScheme != scheme) { m_colorScheme = scheme; emit colorSchemeChanged(); }
}

int TerminalBackend::scrollbackLines() const { return m_scrollbackLines; }
void TerminalBackend::setScrollbackLines(int lines) {
    if (m_scrollbackLines != lines) { m_scrollbackLines = lines; emit scrollbackLinesChanged(); }
}

bool TerminalBackend::bellEnabled() const { return m_bellEnabled; }
void TerminalBackend::setBellEnabled(bool enabled) {
    if (m_bellEnabled != enabled) { m_bellEnabled = enabled; emit bellEnabledChanged(); }
}

bool TerminalBackend::cursorBlink() const { return m_cursorBlink; }
void TerminalBackend::setCursorBlink(bool blink) {
    if (m_cursorBlink != blink) { m_cursorBlink = blink; emit cursorBlinkChanged(); }
}

QString TerminalBackend::cursorShape() const { return m_cursorShape; }
void TerminalBackend::setCursorShape(const QString &shape) {
    if (m_cursorShape != shape) { m_cursorShape = shape; emit cursorShapeChanged(); }
}

void TerminalBackend::save()
{
    m_settings.setValue("defaultShell", m_defaultShell);
    m_settings.setValue("fontFamily", m_fontFamily);
    m_settings.setValue("fontSize", m_fontSize);
    m_settings.setValue("colorScheme", m_colorScheme);
    m_settings.setValue("scrollbackLines", m_scrollbackLines);
    m_settings.setValue("bellEnabled", m_bellEnabled);
    m_settings.setValue("cursorBlink", m_cursorBlink);
    m_settings.setValue("cursorShape", m_cursorShape);
    m_settings.sync();
}

void TerminalBackend::load()
{
    m_defaultShell = m_settings.value("defaultShell", "/bin/bash").toString();
    m_fontFamily = m_settings.value("fontFamily", "JetBrains Mono").toString();
    m_fontSize = m_settings.value("fontSize", 12).toInt();
    m_colorScheme = m_settings.value("colorScheme", "dark").toString();
    m_scrollbackLines = m_settings.value("scrollbackLines", 10000).toInt();
    m_bellEnabled = m_settings.value("bellEnabled", true).toBool();
    m_cursorBlink = m_settings.value("cursorBlink", true).toBool();
    m_cursorShape = m_settings.value("cursorShape", "block").toString();
}

void TerminalBackend::resetToDefaults()
{
    m_defaultShell = "/bin/bash";
    m_fontFamily = "JetBrains Mono";
    m_fontSize = 12;
    m_colorScheme = "dark";
    m_scrollbackLines = 10000;
    m_bellEnabled = true;
    m_cursorBlink = true;
    m_cursorShape = "block";
    emit defaultShellChanged();
    emit fontFamilyChanged();
    emit fontSizeChanged();
    emit colorSchemeChanged();
    emit scrollbackLinesChanged();
    emit bellEnabledChanged();
    emit cursorBlinkChanged();
    emit cursorShapeChanged();
}

QStringList TerminalBackend::availableShells() const
{
    QStringList shells;
    QStringList paths = {"/bin/bash", "/bin/zsh", "/bin/fish", "/bin/sh", "/usr/bin/bash", "/usr/bin/zsh", "/usr/bin/fish"};
    for (const QString &path : paths) {
        if (QFile::exists(path)) shells << path;
    }
    return shells;
}

QStringList TerminalBackend::availableColorSchemes() const
{
    return {"dark", "light", "solarized-dark", "solarized-light", "dracula", "nord", "gruvbox"};
}

QStringList TerminalBackend::availableFonts() const
{
    QFontDatabase db;
    return db.families(QFontDatabase::Monospace);
}