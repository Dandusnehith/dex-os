#include "app.h"

void Window::setup() {
    auto history = new QListWidget;
    auto capture = new QCheckBox("Record copied text while open");
    tools->addWidget(capture);
    auto copy = [history]{
        if (auto item = history->currentItem()) QGuiApplication::clipboard()->setText(item->text());
    };
    button("Copy","edit-copy",copy);
    button("Clear history","edit-clear-history",[history]{ history->clear(); });
    auto filter = new QLineEdit;
    filter->setPlaceholderText("Search this session");
    filter->setClearButtonEnabled(true);
    body->addWidget(filter);
    body->addWidget(history);
    auto search = [=]{
        for (int i=0;i<history->count();++i)
            history->item(i)->setHidden(!history->item(i)->text().contains(filter->text(),Qt::CaseInsensitive));
    };
    connect(filter,&QLineEdit::textChanged,this,search);
    connect(history,&QListWidget::itemActivated,this,copy);
    connect(QGuiApplication::clipboard(),&QClipboard::dataChanged,this,[=]{
        if (!capture->isChecked()) return;
        auto data = QGuiApplication::clipboard()->mimeData();
        if (!data || !data->hasText() || data->hasFormat("application/x-kde-passwordManagerHint")) return;
        auto text = data->text();
        if (text.isEmpty() || text.size()>65536) return;
        qDeleteAll(history->findItems(text,Qt::MatchExactly));
        history->insertItem(0,text);
        if (history->count()>100) delete history->takeItem(100);
        search();
    });
}
