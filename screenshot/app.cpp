#include "app.h"

void Window::setup() {
    resize(680,500);
    auto mode = new QComboBox;
    mode->addItem("Entire desktop","--fullscreen");
    mode->addItem("Active window","--activewindow");
    mode->addItem("Select a region","--region");
    auto delay = new QSpinBox;
    delay->setRange(0,60);
    delay->setSuffix(" seconds");
    auto pointer = new QCheckBox("Include pointer");
    auto form = new QFormLayout;
    form->addRow("Capture",mode);
    form->addRow("Delay",delay);
    form->addRow(pointer);
    body->addLayout(form);
    auto preview = new QLabel("Choose what to capture, then review it here.");
    preview->setAlignment(Qt::AlignCenter);
    preview->setMinimumHeight(130);
    body->addWidget(preview,1);
    auto save = button("Save PNG","document-save-as",[=]{
        auto name = QFileDialog::getSaveFileName(this,"Save capture","Screenshot.png","PNG (*.png)");
        if (name.isEmpty()) return;
        QSaveFile file(name);
        if (!file.open(QIODevice::WriteOnly) || !preview->property("full").value<QImage>().save(&file,"PNG") || !file.commit())
            QMessageBox::warning(this,"Screenshot","Could not save the capture.");
    });
    auto copy = button("Copy","edit-copy",[preview]{
        QGuiApplication::clipboard()->setImage(preview->property("full").value<QImage>());
    });
    save->setEnabled(false);
    copy->setEnabled(false);
    auto take = new QPushButton("Capture and review");
    body->addWidget(take);
    connect(take,&QPushButton::clicked,this,[=]{
        auto temp = std::make_shared<QTemporaryDir>();
        if (!temp->isValid()) {
            QMessageBox::warning(this,"Screenshot",temp->errorString());
            return;
        }
        QStringList args{"--background","--nonotify","--output",temp->filePath("capture.png"),
                         mode->currentData().toString(),"--delay",QString::number(delay->value()*1000+400)};
        if (pointer->isChecked()) args << "--pointer";
        auto process = new QProcess(this);
        connect(process,&QProcess::finished,this,[=]{
            process->deleteLater();
            show();
            QImage image(temp->filePath("capture.png"));
            if (image.isNull()) {
                statusBar()->showMessage("Capture cancelled or unavailable.",5000);
                return;
            }
            preview->setProperty("full",image);
            preview->setPixmap(QPixmap::fromImage(image).scaled(preview->size(),Qt::KeepAspectRatio,Qt::SmoothTransformation));
            save->setEnabled(true);
            copy->setEnabled(true);
        });
        connect(process,&QProcess::errorOccurred,this,[=](QProcess::ProcessError error) {
            if (error!=QProcess::FailedToStart) return;
            show();
            process->deleteLater();
            QMessageBox::warning(this,"Screenshot",process->errorString());
        });
        hide();
        process->start("spectacle",args);
    });
}
