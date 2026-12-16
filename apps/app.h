#pragma once
#include <QtWidgets>

class Window : public QMainWindow {
public:
    QVBoxLayout *body;
    QHBoxLayout *tools;
    std::function<bool()> canClose;
    void closeEvent(QCloseEvent *event) override {
        if (canClose && !canClose()) event->ignore();
    }
    explicit Window(const QString &title);
    QPushButton *button(const QString &label, const QString &icon, std::function<void()> run);
    void launch(const QString &program, const QStringList &args = {});
    void setup();
};
