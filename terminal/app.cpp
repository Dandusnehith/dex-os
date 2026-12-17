#include "app.h"
#include <KParts/ReadOnlyPart>
#include <KPluginFactory>
#include <kde_terminal_interface.h>

void Window::setup() {
    auto tabs = new QTabWidget;
    body->setContentsMargins(0,0,0,0);
    body->setSpacing(0);
    tabs->setDocumentMode(true);
    tabs->setTabsClosable(true);
    body->addWidget(tabs);
    auto add = [this,tabs] {
        auto plugin = KPluginMetaData::findPluginById("kf6/parts", "konsolepart");
        auto result = KPluginFactory::instantiatePlugin<KParts::ReadOnlyPart>(plugin, tabs);
        auto terminal = qobject_cast<TerminalInterface *>(result.plugin);
        if (!terminal) {
            qCritical() << "Terminal engine unavailable" << result.errorString;
            body->addWidget(new QLabel("Could not load the terminal engine."));
            QTimer::singleShot(0, this, [] { QCoreApplication::exit(1); });
            return;
        }
        auto view = result.plugin->widget();
        tabs->setCurrentIndex(tabs->addTab(view, tr("Shell %1").arg(tabs->count()+1)));
        connect(result.plugin,&KParts::ReadOnlyPart::setWindowCaption,tabs,[tabs,view](QString text) {
            if (!text.isEmpty()) tabs->setTabText(tabs->indexOf(view),text);
        });
        connect(view,&QObject::destroyed,this,[this,tabs] {
            QTimer::singleShot(0,this,[this,tabs]{ if (!tabs->count()) close(); });
        });
        terminal->showShellInDir(QDir::currentPath());
        view->setFocus();
    };
    connect(tabs,&QTabWidget::tabCloseRequested,tabs,[tabs](int i){ tabs->widget(i)->deleteLater(); });
    auto newTab = new QAction(tr("New tab"),this);
    newTab->setShortcut(QKeySequence("Ctrl+Shift+T"));
    connect(newTab,&QAction::triggered,this,add);
    addAction(newTab);
    auto plus = new QToolButton;
    plus->setDefaultAction(newTab);
    plus->setIcon(QIcon::fromTheme("list-add"));
    plus->setAutoRaise(true);
    tabs->setCornerWidget(plus);
    tabs->setTabBarAutoHide(false);
    add();
}
