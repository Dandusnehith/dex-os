#include "app.h"

void Window::setup() {
    auto calendar = new QCalendarWidget;
    calendar->setVerticalHeaderFormat(QCalendarWidget::NoVerticalHeader);
    button("Today","go-jump-today",[calendar]{ calendar->setSelectedDate(QDate::currentDate()); calendar->showToday(); });
    body->addWidget(calendar);
    auto events = new QListWidget;
    auto storage = new QSettings(this);
    auto key = [calendar]{ return "events/" + calendar->selectedDate().toString(Qt::ISODate); };
    auto refresh = [=]{
        events->clear();
        events->addItems(storage->value(key()).toStringList());
        setWindowTitle("DEX Calendar · " + QLocale().toString(calendar->selectedDate(),QLocale::LongFormat));
    };
    auto save = [=]{
        QStringList values;
        for (int i=0;i<events->count();++i) values << events->item(i)->text();
        values.sort();
        storage->setValue(key(),values);
        storage->sync();
        if (storage->status()!=QSettings::NoError) QMessageBox::warning(this,"Calendar","Could not save events.");
        refresh();
    };
    auto row = new QHBoxLayout;
    auto time = new QTimeEdit(QTime::currentTime());
    time->setDisplayFormat("HH:mm");
    auto title = new QLineEdit;
    title->setPlaceholderText("Event for selected day");
    auto add = new QPushButton("Add event");
    auto remove = new QPushButton("Remove selected");
    row->addWidget(time);
    row->addWidget(title);
    row->addWidget(add);
    row->addWidget(remove);
    body->addLayout(row);
    body->addWidget(events);
    connect(calendar,&QCalendarWidget::selectionChanged,this,refresh);
    connect(title,&QLineEdit::returnPressed,add,&QPushButton::click);
    connect(add,&QPushButton::clicked,this,[=]{
        if (title->text().trimmed().isEmpty()) return;
        events->addItem(time->text()+"   "+title->text().trimmed());
        title->clear();
        save();
    });
    connect(remove,&QPushButton::clicked,this,[=]{
        if (events->currentItem()) { delete events->takeItem(events->currentRow()); save(); }
    });
    refresh();
}
