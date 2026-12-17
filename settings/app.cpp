#include "app.h"

void Window::setup() {
    resize(460,540);
    button("All settings", "configure", [this]{ launch("systemsettings"); });
    auto filter = new QLineEdit;
    filter->setPlaceholderText("Find a setting");
    filter->setClearButtonEnabled(true);
    tools->setAlignment({});
    tools->insertWidget(0,filter,1);
    auto list = new QListWidget;
    list->setIconSize({20,20});
    body->addWidget(list);
    struct Module { QString name, icon, id; };
    const Module modules[] = {
        {"Wallpaper", "preferences-desktop-wallpaper", "wallpaper"},
        {"Colors", "preferences-desktop-color", "colors"},
        {"Fonts", "preferences-desktop-font", "fonts"},
        {"Display & scaling", "video-display", "kscreen"},
        {"Sound", "audio-volume-high", "pulseaudio"},
        {"Network connections", "network-wireless", "networkmanagement"},
        {"Bluetooth", "preferences-system-bluetooth", "bluetooth"},
        {"Keyboard", "input-keyboard", "keyboard"},
        {"Mouse", "input-mouse", "mouse"},
        {"Power management", "battery", "powerdevilprofilesconfig"},
        {"Users", "system-users", "users"},
        {"Screen lock", "system-lock-screen", "screenlocker"},
        {"Accessibility", "preferences-desktop-accessibility", "access"},
        {"Software updates", "system-software-update", "updates"}
    };
    for (auto m : modules) {
        auto item = new QListWidgetItem(QIcon::fromTheme(m.icon), m.name, list);
        item->setData(Qt::UserRole, "kcm_" + m.id);
    }
    connect(filter,&QLineEdit::textChanged,list,[list](QString text) {
        for (int i=0; i<list->count(); ++i)
            list->item(i)->setHidden(!list->item(i)->text().contains(text,Qt::CaseInsensitive));
    });
    connect(list,&QListWidget::itemActivated,this,[this](QListWidgetItem *item) {
        launch("kcmshell6",{item->data(Qt::UserRole).toString()});
    });
}
