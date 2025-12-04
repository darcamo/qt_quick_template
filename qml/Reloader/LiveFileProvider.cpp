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

QString LiveFileProvider::filePath() const { return m_filePath; }

QUrl LiveFileProvider::fileUri() const {
    if(!m_url.isValid()) return QUrl("");

    return QUrl(m_url.toString() + QString("?t%1").arg(m_counter));
}

QString LiveFileProvider::errorText() const { return m_errorText; }

// TODO Add unittests for this class
void LiveFileProvider::setFilePath(QString filePath) {
    if(m_filePath == filePath) {
        return;
    }

    m_filePath = filePath;
    emit filePathChanged();

    if(filePath.isEmpty()) {
        setErrorText("File path is empty!");
        setFileUri(QUrl(""));
        return;
    }

    if(!QFile::exists(filePath)) {
        setErrorText(QString("File '%1' does not exist!").arg(filePath));
        setFileUri(QUrl(""));
        return;
    }

    QUrl url = QUrl::fromLocalFile(filePath);
    url.setScheme("file");
    setFileUri(url);
}

void LiveFileProvider::setFileUri(QUrl url) {
    if(url.isEmpty()) return;

    assert(!url.scheme().isEmpty());

    if(m_url == url) {
        return;
    }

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
        m_url = "";
    }

    emit fileUriChanged();
}

void LiveFileProvider::setErrorText(QString errorText) {
    if(m_errorText == errorText) {
        return;
    }

    m_errorText = errorText;
    emit errorTextChanged();
}

bool LiveFileProvider::isValid() const { return urlIsValid(m_url); }

void LiveFileProvider::refresh() {
    m_counter++;
    emit fileUriChanged();
}
