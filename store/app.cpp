#include "app.h"

void Window::setup() {
    resize(545,360);
    button("Installed","view-list-details",[this]{ launch("plasma-discover",{"--mode","Installed"}); });
    button("Updates","system-software-update",[this]{ launch("plasma-discover",{"--mode","Update"}); });
    auto search = new QLineEdit;
    search->setPlaceholderText("Search apps");
    search->setClearButtonEnabled(true);
    tools->setAlignment({});
    tools->insertWidget(0,search,1);
    connect(search,&QLineEdit::returnPressed,this,[=]{
        if (!search->text().trimmed().isEmpty()) launch("plasma-discover",{"--search",search->text().trimmed()});
    });
    auto list = new QListWidget;
    list->setIconSize({22,22});
    list->setCursor(Qt::PointingHandCursor);
    body->addWidget(list);
    const QStringList topics = {"Photography","Video editing","Music","Office","Programming","Games"};
    const QStringList icons = {"camera-photo","camera-video","audio-headphones","applications-office","applications-development","applications-games"};
    for (int i=0;i<topics.size();++i) {
        new QListWidgetItem(QIcon::fromTheme(icons[i]),topics[i],list);
    }
    auto browse = [this](QListWidgetItem *item){
        if (item) launch("plasma-discover",{"--search",item->text()});
    };
    connect(list,&QListWidget::itemClicked,this,browse);
    new QShortcut(QKeySequence(Qt::Key_Return),list,[=]{ browse(list->currentItem()); },Qt::WidgetShortcut);
    search->setFocus();
}
