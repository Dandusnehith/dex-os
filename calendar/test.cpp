#include "app.h"

int main(int argc, char **argv) {
    QTemporaryDir home;
    if (!home.isValid()) return 1;
    qputenv("XDG_CONFIG_HOME",home.path().toUtf8());
    QApplication app(argc,argv);
    app.setOrganizationName("DexTests");
    const QDate date(2028,2,29);
    {
        Window w("Calendar");
        w.setup();
        auto calendar = w.findChild<QCalendarWidget *>();
        calendar->setSelectedDate(date);
        w.findChild<QTimeEdit *>()->setTime(QTime(9,30));
        for (auto input : w.findChildren<QLineEdit *>()) {
            if (input->placeholderText().isEmpty()) continue;
            input->setText("Team review");
            emit input->returnPressed();
        }
        auto list = w.findChild<QListWidget *>();
        if (list->count()!=1) return 2;
        calendar->setSelectedDate(date.addDays(1));
        if (list->count()) return 3;
    }
    Window restored("Calendar");
    restored.setup();
    restored.findChild<QCalendarWidget *>()->setSelectedDate(date);
    auto list = restored.findChild<QListWidget *>();
    return list->count()==1 && list->item(0)->text()=="09:30   Team review" ? 0 : 4;
}
