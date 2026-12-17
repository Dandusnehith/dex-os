#include "app.h"

Window::Window(const QString &title) {
    setWindowTitle(title);
    resize(820, 540);
    auto page = new QWidget;
    setCentralWidget(page);
    body = new QVBoxLayout(page);
    body->setContentsMargins(12, 9, 12, 12);
    body->setSpacing(9);
    tools = new QHBoxLayout;
    tools->setSpacing(5);
    tools->setAlignment(Qt::AlignLeft);
    body->addLayout(tools);
}

QPushButton *Window::button(const QString &label, const QString &icon, std::function<void()> run) {
    auto b = new QPushButton(QIcon::fromTheme(icon), label);
    b->setFlat(true);
    b->setIconSize({16,16});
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
        auto p = app.palette();
        p.setColor(QPalette::Window, QColor("#292a2e"));
        p.setColor(QPalette::Button, QColor("#3b3c41"));
        p.setColor(QPalette::WindowText, QColor("#f2f2f4"));
        p.setColor(QPalette::Text, QColor("#ececef"));
        p.setColor(QPalette::Base, QColor("#202125"));
        p.setColor(QPalette::AlternateBase, QColor("#25262a"));
        p.setColor(QPalette::Midlight, QColor("#44454b"));
        p.setColor(QPalette::Highlight, QColor("#2864c7"));
        p.setColor(QPalette::HighlightedText, Qt::white);
        p.setColor(QPalette::ButtonText, QColor("#ececef"));
        p.setColor(QPalette::PlaceholderText, QColor("#a4a5ad"));
        p.setColor(QPalette::Disabled, QPalette::ButtonText, QColor("#85858b"));
        app.setPalette(p);
    }
    app.setStyleSheet(R"(
        QPushButton, QLineEdit {
            padding: 4px 9px; min-height: 19px; border: 1px solid transparent; border-radius: 6px;
        }
        QLineEdit { background: palette(base); border-color: palette(midlight) }
        QPushButton {background: palette(button)}
        QPushButton:flat { background: transparent }
        QPushButton:hover { background: palette(midlight) }
        QPushButton:focus, QLineEdit:focus {border-color: palette(highlight)}
        QPushButton:pressed {color: palette(highlighted-text); background: palette(highlight)}
        QListWidget, QPlainTextEdit {border: none; border-radius: 7px; padding: 5px}
        QListWidget::item {padding: 6px; border-radius: 5px}
        QListWidget::item:hover:!selected {background: palette(button)}
        QTabWidget::pane {border: none}
    )");
    Window w(app.applicationDisplayName());
    w.setup();
    // Export real commands to the desktop menu; on other desktops Qt places
    // the same menu inside the window. Keep shortcuts owned by the controls.
    auto commands = w.menuBar()->addMenu(name);
    for (auto action : w.actions()) commands->addAction(action);
    for (int i=0; i<w.tools->count(); ++i) {
        auto control = qobject_cast<QPushButton *>(w.tools->itemAt(i)->widget());
        if (!control) continue;
        auto action = commands->addAction(control->icon(),control->text(),control,&QPushButton::click);
        QObject::connect(commands,&QMenu::aboutToShow,control,[control,action]{
            action->setEnabled(control->isEnabled());
        });
    }
    commands->addSeparator();
    commands->addAction(QObject::tr("Quit %1").arg(name),QKeySequence::Quit,&w,&QWidget::close);
    auto windowMenu = w.menuBar()->addMenu(QObject::tr("Window"));
    windowMenu->addAction(QObject::tr("Minimize"),&w,&QWidget::showMinimized);
    windowMenu->addAction(QObject::tr("Zoom"),&w,[&w]{
        if (w.isMaximized()) w.showNormal(); else w.showMaximized();
    });
    windowMenu->addAction(QObject::tr("Close"),&w,&QWidget::close);
    w.show();
    if (app.arguments().contains("--smoke-test"))
        QTimer::singleShot(300, &app, &QApplication::quit);
    return app.exec();
}
#endif
