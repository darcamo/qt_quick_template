#include "LiveFileProvider.h"
#include <QFile>

namespace {
bool urlIsValid(const QUrl& url) { return url.isValid() && QFile(url.toLocalFile()).exists(); }
}  // namespace

LiveFileProvider::LiveFileProvider() {
    connect(&m_fileSystemWatcher, &QFileSystemWatcher::fileChanged, this, [this](const QString& path) {
        Q_UNUSED(path)
        qDebug() << "File " + path + " changed!";
        refresh();
    });
}

QUrl LiveFileProvider::filePath() const {
    // The trick is to pass a parameter ("the ?t<number>" part) to the file URL just to avoid the QML cache from getting
    // in the way of realoding from the disk root.counter++;
    if(!m_url.isValid()) return QUrl("");

    return QUrl(m_url.toString() + QString("?t%1").arg(m_counter));
}

QString LiveFileProvider::errorText() const { return m_errorText; }

void LiveFileProvider::setFilePath(QUrl url) {
    if(url.isEmpty()) return;

    if(url.scheme().isEmpty()) {
        url.setScheme("file");
    }

    if(m_url == url) {
        return;
    }

    m_errorText = "";

    // Stop watching the previous file, since we will start watching a different one
    if(urlIsValid(m_url)) {
        m_fileSystemWatcher.removePath(m_url.toLocalFile());
    }

    // Add path to _fileSystemWatcher if the path exists
    if(urlIsValid(url)) {
        m_url     = url;
        m_counter = 0;
        m_fileSystemWatcher.addPath(url.toLocalFile());

    } else {
        qDebug() << "URL " + url.toString() + " does not correspond to an existing file";
        m_errorText = QString("URL '%1' is not valid!").arg(url.toString());
        m_url       = "";
    }

    emit filePathChanged();
}

bool LiveFileProvider::isValid() const { return urlIsValid(m_url); }

void LiveFileProvider::refresh() {
    m_counter++;
    emit filePathChanged();
}
