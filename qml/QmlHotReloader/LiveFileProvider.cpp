// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#include "LiveFileProvider.h"
#include <QFile>

LiveFileProvider::LiveFileProvider() {
    connect(&m_fileSystemWatcher, &QFileSystemWatcher::fileChanged, this, [this](const QString& path) {
        Q_UNUSED(path)
        // qDebug() << "File " + path + " changed!";
        refresh();
    });
}

QString LiveFileProvider::filePath() const { return m_filePath; }

QUrl LiveFileProvider::fileUri() const {
    if(!isValid()) return QUrl("");

    return QUrl(m_url.toString() + QString("?t%1").arg(m_counter));
}

void LiveFileProvider::stopWatchingFile() {
    if(isValid()) {
        m_fileSystemWatcher.removePath(m_filePath);
    }
}

void LiveFileProvider::startWatchingFile() {
    if(isValid()) {
        m_fileSystemWatcher.addPath(m_filePath);
    }
}

QString LiveFileProvider::errorText() const { return m_errorText; }

// TODO Add unittests for this class
void LiveFileProvider::setFilePath(QString filePath) {
    if(m_filePath == filePath) {
        return;
    }

    filePath.replace("file://", "");

    stopWatchingFile();
    m_filePath = filePath;
    startWatchingFile();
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

    setErrorText("");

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

    m_url = isValid() ? url : QUrl("");
    emit fileUriChanged();
}

void LiveFileProvider::setErrorText(QString errorText) {
    if(m_errorText == errorText) {
        return;
    }

    m_errorText = errorText;
    emit errorTextChanged();
}

bool LiveFileProvider::isValid() const { return !m_filePath.isEmpty() && QFile(m_filePath).exists(); }

void LiveFileProvider::refresh() {
    m_counter++;
    emit fileUriChanged();
}
