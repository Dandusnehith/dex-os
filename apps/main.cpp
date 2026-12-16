#include "app.h"

Window::Window(const QString &title) {
    setWindowTitle(title);
    resize(820, 540);
    auto page = new QWidget;
    setCentralWidget(page);
    body = new QVBoxLayout(page);
    body->setContentsMargins(22, 18, 22, 22);
    body->setSpacing(16);
    tools = new QHBoxLayout;
    auto heading = new QLabel(title);
    heading->setStyleSheet("font-size:21px; font-weight:600");
    tools->addWidget(heading);
    tools->addStretch();
    body->addLayout(tools);
}

QPushButton *Window::button(const QString &label, const QString &icon, std::function<void()> run) {
    auto b = new QPushButton(QIcon::fromTheme(icon), label);
    connect(b, &QPushButton::clicked, this, std::move(run));
    tools->addWidget(b);
    return b;
}

void Window::launch(const QString &program, const QStringList &args) {
    if (!QProcess::startDetached(program, args))
        QMessageBox::warning(this, windowTitle(), tr("Could not start %1.").arg(program));
}

#ifndef DEX_WIDGET_TEST
int main(int argc, char **argv) {
    QApplication app(argc, argv);
    auto id = QFileInfo(app.applicationFilePath()).fileName();
    app.setDesktopFileName(id);
    app.setOrganizationName("DEX");
    app.setWindowIcon(QIcon::fromTheme(id));
    auto name = id.mid(4);
    name[0] = name[0].toUpper();
    app.setApplicationDisplayName("DEX " + name);
    if (app.styleHints()->colorScheme() != Qt::ColorScheme::Light) {
        QPalette p(QColor("#253348"), QColor("#182333"));
        p.setColor(QPalette::WindowText, QColor("#ecf3ff"));
        p.setColor(QPalette::Text, QColor("#ecf3ff"));
        p.setColor(QPalette::Base, QColor("#101823"));
        p.setColor(QPalette::Midlight, QColor("#354764"));
        p.setColor(QPalette::Highlight, QColor("#88caff"));
        p.setColor(QPalette::HighlightedText, QColor("#091423"));
        p.setColor(QPalette::ButtonText, QColor("#ecf3ff"));
        p.setColor(QPalette::PlaceholderText, QColor("#97aac4"));
        app.setPalette(p);
    }
    app.setStyleSheet(R"(
        QPushButton, QLineEdit, QComboBox, QSpinBox {
            padding: 8px 12px; border: 1px solid palette(midlight); border-radius: 8px;
        }
        QPushButton {background: palette(button)}
        QPushButton:hover, QLineEdit:focus {border-color: palette(highlight)}
        QPushButton:pressed {color: palette(highlighted-text); background: palette(highlight)}
        QListWidget, QPlainTextEdit {border: none; border-radius: 10px; padding: 8px}
        QListWidget::item {padding: 10px; border-radius: 6px}
    )");
    Window w(app.applicationDisplayName());
    w.setup();
    w.show();
    if (app.arguments().contains("--smoke-test"))
        QTimer::singleShot(300, &app, &QApplication::quit);
    return app.exec();
}
#endif
