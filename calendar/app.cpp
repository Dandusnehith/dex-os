#include "app.h"

void Window::setup() {
    resize(790,410);
    auto calendar = new QCalendarWidget;
    calendar->setStyleSheet(R"(
        QWidget#qt_calendar_navigationbar {background: transparent}
        QCalendarWidget QToolButton {color: palette(window-text); padding: 4px}
        QCalendarWidget QAbstractItemView {border: none; border-radius: 8px; padding: 5px}
    )");
    QTextCharFormat weekend;
    weekend.setForeground(palette().placeholderText());
    calendar->setWeekdayTextFormat(Qt::Saturday,weekend);
    calendar->setWeekdayTextFormat(Qt::Sunday,weekend);
    calendar->setVerticalHeaderFormat(QCalendarWidget::NoVerticalHeader);
    auto date = new QLabel;
    date->setStyleSheet("font-size: 16px; font-weight: 600");
    tools->setAlignment({});
    tools->addWidget(date,1);
    button("Today","go-jump-today",[calendar]{ calendar->setSelectedDate(QDate::currentDate()); calendar->showToday(); });
    auto panes = new QHBoxLayout;
    body->addLayout(panes,1);
    panes->addWidget(calendar,3);
    auto agenda = new QVBoxLayout;
    panes->addLayout(agenda,2);
    auto events = new QListWidget;
    agenda->addWidget(events);
    auto empty = new QLabel("No events",events->viewport());
    empty->setAlignment(Qt::AlignCenter);
    empty->setStyleSheet("color: palette(placeholder-text)");
    (new QVBoxLayout(events->viewport()))->addWidget(empty);
    auto storage = new QSettings(this);
    auto key = [calendar]{ return "events/" + calendar->selectedDate().toString(Qt::ISODate); };
    auto refresh = [=]{
        events->clear();
        events->addItems(storage->value(key()).toStringList());
        empty->setVisible(!events->count());
        date->setText(QLocale().toString(calendar->selectedDate(),QLocale::LongFormat));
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
    title->setPlaceholderText("New event");
    auto add = new QPushButton("Add event");
    auto remove = new QPushButton("Remove selected");
    row->addWidget(time);
    row->addWidget(title);
    row->addWidget(add);
    agenda->addWidget(remove);
    remove->setFlat(true);
    remove->setEnabled(false);
    connect(events,&QListWidget::currentRowChanged,remove,[remove](int row){remove->setEnabled(row>=0);});
    body->addLayout(row);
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
