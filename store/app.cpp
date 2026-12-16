#include "app.h"

void Window::setup() {
    button("Installed","view-list-details",[this]{ launch("plasma-discover",{"--mode","Installed"}); });
    button("Updates","system-software-update",[this]{ launch("plasma-discover",{"--mode","Update"}); });
    auto search = new QLineEdit;
    search->setPlaceholderText("Search the software catalog and press Enter");
    search->setClearButtonEnabled(true);
    body->addWidget(search);
    connect(search,&QLineEdit::returnPressed,this,[=]{
        if (!search->text().trimmed().isEmpty()) launch("plasma-discover",{"--search",search->text().trimmed()});
    });
    body->addWidget(new QLabel("Browse by interest"));
    auto grid = new QGridLayout;
    body->addLayout(grid,1);
    const QStringList topics = {"Photography","Video editing","Music","Office","Programming","Games"};
    const QStringList icons = {"camera-photo","camera-video","audio-headphones","applications-office","applications-development","applications-games"};
    for (int i=0;i<topics.size();++i) {
        auto topic = topics[i];
        auto tile = new QPushButton(QIcon::fromTheme(icons[i]),topic);
        tile->setIconSize({32,32});
        tile->setSizePolicy(QSizePolicy::Expanding,QSizePolicy::Expanding);
        grid->addWidget(tile,i/2,i%2);
        connect(tile,&QPushButton::clicked,this,[this,topic]{ launch("plasma-discover",{"--search",topic}); });
    }
}
