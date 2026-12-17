#include "app.h"

void Window::setup() {
    auto editor = new QPlainTextEdit;
    editor->setFont(QFontDatabase::systemFont(QFontDatabase::FixedFont));
    editor->setTabStopDistance(editor->fontMetrics().horizontalAdvance(' ')*4);
    body->addWidget(editor);
    auto path = [editor]{ return editor->document()->metaInformation(QTextDocument::DocumentUrl); };
    auto identify = [=](const QString &file) {
        editor->document()->setMetaInformation(QTextDocument::DocumentUrl,file);
        editor->document()->setModified(false);
        setWindowTitle((file.isEmpty() ? "Untitled" : QFileInfo(file).fileName()) + QString("[*]"));
    };
    connect(editor,&QPlainTextEdit::modificationChanged,this,&Window::setWindowModified);
    auto save = [=](bool as) {
        QString name = path();
        if (as || name.isEmpty()) name = QFileDialog::getSaveFileName(this,"Save text",name);
        if (name.isEmpty()) return false;
        QSaveFile file(name);
        auto bytes = editor->toPlainText().toUtf8();
        if (!file.open(QIODevice::WriteOnly) || file.write(bytes)!=bytes.size() || !file.commit()) {
            QMessageBox::warning(this,"Cannot save",file.errorString());
            return false;
        }
        identify(name);
        return true;
    };
    canClose = [=]{
        if (!editor->document()->isModified()) return true;
        auto answer = QMessageBox::question(this,"DEX Text","Save your changes?",
            QMessageBox::Save|QMessageBox::Discard|QMessageBox::Cancel);
        return answer==QMessageBox::Discard || (answer==QMessageBox::Save && save(false));
    };
    auto load = [=](QString name) {
        if (name.isEmpty() || !canClose()) return;
        QFile file(name);
        if (!file.open(QIODevice::ReadOnly)) {
            QMessageBox::warning(this,"Cannot open",file.errorString());
            return;
        }
        auto bytes = file.readAll();
        if (file.error()!=QFile::NoError || !bytes.isValidUtf8() || bytes.contains('\0')) {
            QMessageBox::warning(this,"Cannot open","Could not read this file as UTF-8 text.");
            return;
        }
        editor->setPlainText(QString::fromUtf8(bytes));
        identify(name);
    };
    button("New","document-new",[=]{ if (canClose()) { editor->clear(); identify({}); } })->setShortcut(QKeySequence::New);
    button("Open","document-open",[=]{ load(QFileDialog::getOpenFileName(this)); })->setShortcut(QKeySequence::Open);
    button("Save","document-save",[=]{ save(false); })->setShortcut(QKeySequence::Save);
    button("Save as","document-save-as",[=]{ save(true); })->setShortcut(QKeySequence::SaveAs);
    auto find = new QLineEdit;
    find->setClearButtonEnabled(true);
    find->setMaximumWidth(240);
    tools->setAlignment({});
    tools->addStretch();
    tools->addWidget(find);
    find->setPlaceholderText("Find");
    new QShortcut(QKeySequence::Find,this,[find]{ find->setFocus(); find->selectAll(); });
    connect(find,&QLineEdit::returnPressed,this,[=]{
        if (!editor->find(find->text())) {
            editor->moveCursor(QTextCursor::Start);
            editor->find(find->text());
        }
    });
    identify({});
    auto arg = qApp->arguments().value(1);
    if (!arg.startsWith("--")) load(arg);
}
