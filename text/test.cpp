#include "app.h"

int main(int argc, char **argv) {
    QTemporaryDir home;
    if (!home.isValid()) return 1;
    QFile file(home.filePath("notes.txt"));
    QByteArray initial("A café\n");
    if (!file.open(QIODevice::WriteOnly) || file.write(initial)!=initial.size()) return 2;
    file.close();
    auto name = file.fileName().toUtf8();
    int count = 2;
    char *args[] = {argv[0],name.data(),nullptr};
    QApplication app(count,args);
    Window w("Text");
    w.setup();
    auto editor = w.findChild<QPlainTextEdit *>();
    if (editor->toPlainText().toUtf8()!=initial) return 3;
    editor->moveCursor(QTextCursor::End);
    editor->insertPlainText("updated");
    if (!editor->document()->isModified()) return 4;
    for (auto b : w.findChildren<QPushButton *>())
        if (b->shortcut()==QKeySequence::Save) b->click();
    if (editor->document()->isModified() || !file.open(QIODevice::ReadOnly)) return 5;
    return file.readAll()==initial+"updated" ? 0 : 6;
}
