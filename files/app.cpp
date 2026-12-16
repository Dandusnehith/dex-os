#include "app.h"
#include <KDirOperator>
#include <KFileItem>
#include <KFilePlacesView>
#include <KFilePlacesModel>

void Window::setup() {
    resize(1000, 640);
    auto tabs = new QTabWidget;
    tabs->setTabsClosable(true);
    body->addWidget(tabs);
    auto open = [this,tabs](QUrl url) {
        auto page = new QWidget;
        auto layout = new QVBoxLayout(page);
        auto row = new QHBoxLayout;
        layout->addLayout(row);
        auto split = new QSplitter;
        layout->addWidget(split);
        auto places = new KFilePlacesView(split);
        places->setModel(new KFilePlacesModel(places));
        auto dir = new KDirOperator(url, split);
        split->setStretchFactor(1, 1);
        split->setSizes({180, 700});
        auto nav = [row,dir](QString icon, QString tip, void (KDirOperator::*slot)()) {
            auto b = new QToolButton;
            b->setIcon(QIcon::fromTheme(icon));
            b->setToolTip(tip);
            row->addWidget(b);
            connect(b, &QToolButton::clicked, dir, slot);
        };
        nav("go-previous", "Back", &KDirOperator::back);
        nav("go-next", "Forward", &KDirOperator::forward);
        nav("go-up", "Parent folder", &KDirOperator::cdUp);
        auto path = new QLineEdit(url.toDisplayString(QUrl::PreferLocalFile));
        row->addWidget(path, 3);
        auto filter = new QLineEdit;
        filter->setPlaceholderText("Filter files");
        filter->setClearButtonEnabled(true);
        row->addWidget(filter, 1);
        nav("folder-new", "Create folder", &KDirOperator::mkdir);
        connect(filter, &QLineEdit::textChanged, dir, [dir](QString text) {
            dir->setNameFilter("*" + text + "*");
            dir->updateDir();
        });
        connect(path, &QLineEdit::returnPressed, dir, [dir,path] {
            dir->setUrl(QUrl::fromUserInput(path->text()), true);
        });
        connect(places, &KFilePlacesView::urlChanged, dir, [dir](const QUrl &u){ dir->setUrl(u,true); });
        auto title = [](QUrl u) { return u.fileName().isEmpty() ? u.toDisplayString() : u.fileName(); };
        tabs->setCurrentIndex(tabs->addTab(page, title(url)));
        connect(dir, &KDirOperator::urlEntered, page, [=](QUrl u) {
            tabs->setTabText(tabs->indexOf(page), title(u));
            path->setText(u.toDisplayString(QUrl::PreferLocalFile));
            places->setUrl(u);
        });
        connect(dir, &KDirOperator::fileSelected, dir, [](const KFileItem &item) {
            QDesktopServices::openUrl(item.url());
        });
        dir->setMode(KFile::Files | KFile::Directory | KFile::ExistingOnly);
        dir->setViewMode(KFile::Detail);
        places->setUrl(url);
    };
    button("New tab","tab-new",[open]{ open(QUrl::fromLocalFile(QDir::homePath())); })->setShortcut(QKeySequence::AddTab);
    connect(tabs,&QTabWidget::tabCloseRequested,this,[this,tabs](int i){
        if (tabs->count()==1) close();
        else tabs->widget(i)->deleteLater();
    });
    auto arg = qApp->arguments().value(1);
    open(QUrl::fromUserInput(arg.isEmpty() || arg.startsWith("--") ? QDir::homePath() : arg, QDir::currentPath()));
}
