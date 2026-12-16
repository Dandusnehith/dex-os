#include "app.h"

int main(int argc, char **argv) {
    QApplication app(argc,argv);
    Window w("Clipboard");
    w.setup();
    auto clipboard = app.clipboard();
    auto list = w.findChild<QListWidget *>();
    clipboard->setText("before opt-in");
    if (list->count()) return 1;
    w.findChild<QCheckBox *>()->setChecked(true);
    auto secret = new QMimeData;
    secret->setText("excluded");
    secret->setData("application/x-kde-passwordManagerHint","secret");
    clipboard->setMimeData(secret);
    if (list->count()) return 2;
    clipboard->setText("one");
    clipboard->setText("two");
    clipboard->setText("one");
    if (list->count()!=2 || list->item(0)->text()!="one") return 3;
    w.findChild<QLineEdit *>()->setText("two");
    return list->item(0)->isHidden() && !list->item(1)->isHidden() ? 0 : 4;
}
