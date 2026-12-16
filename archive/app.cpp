#include "app.h"
#include <KZip>
#include <KArchiveDirectory>

void Window::setup() {
    auto tree = new QTreeWidget;
    tree->setHeaderLabels({"Archive contents", "Size"});
    tree->header()->setSectionResizeMode(0,QHeaderView::Stretch);
    body->addWidget(tree);
    auto extract = button("Extract","archive-extract",[=]{
        launch("ark",{"--dialog",tree->property("archive").toString()});
    });
    extract->setEnabled(false);
    auto open = [=](QString name){
        if (name.isEmpty()) return;
        KZip zip(name);
        if (!zip.open(QIODevice::ReadOnly)) {
            QMessageBox::warning(this,"Cannot read ZIP",zip.errorString());
            return;
        }
        tree->clear();
        tree->setProperty("archive",name);
        extract->setEnabled(true);
        setWindowTitle(QFileInfo(name).fileName()+" · DEX Archive");
        QList<QPair<const KArchiveDirectory*,QTreeWidgetItem*>> pending{{zip.directory(),tree->invisibleRootItem()}};
        while (!pending.isEmpty()) {
            auto [dir,parent] = pending.takeFirst();
            for (auto &file : dir->entries()) {
                auto entry = dir->entry(file);
                if (!entry) continue;
                auto item = new QTreeWidgetItem(parent,{file});
                if (entry->isDirectory()) pending.append({static_cast<const KArchiveDirectory*>(entry),item});
                else item->setText(1,QLocale().formattedDataSize(static_cast<const KArchiveFile*>(entry)->size()));
            }
        }
    };
    button("Open ZIP","document-open",[=]{ open(QFileDialog::getOpenFileName(this,"Open",{},"ZIP (*.zip)")); });
    button("Create ZIP","archive-insert",[=]{
        auto files = QFileDialog::getOpenFileNames(this,"Select files");
        if (files.isEmpty()) return;
        QFileDialog dialog(this,"Create ZIP");
        dialog.setAcceptMode(QFileDialog::AcceptSave);
        dialog.setDefaultSuffix("zip");
        if (!dialog.exec()) return;
        auto name = dialog.selectedFiles().first();
        QSaveFile output(name);
        if (files.contains(name) || !output.open(QIODevice::WriteOnly)) {
            QMessageBox::warning(this,"Cannot create ZIP","Choose another destination.");
            return;
        }
        KZip zip(&output);
        bool ok = zip.open(QIODevice::WriteOnly);
        for (auto &file : files) ok = ok && zip.addLocalFile(file,QFileInfo(file).fileName());
        if (!ok || !zip.close() || !output.commit()) {
            QMessageBox::warning(this,"Archive","Could not write the complete archive.");
            return;
        }
        open(name);
    });
    auto arg = qApp->arguments().value(1);
    if (!arg.startsWith("--")) open(arg);
}
