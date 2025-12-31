// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#pragma once

#include <QFileSystemWatcher>
#include <QObject>
#include <QQmlEngine>
#include <QUrl>

// Set the filePath with the full absolute path of a QML file.
//
// When reading the filePath property, the URL will be appended with "?t<counter>". Any time the file is changed on
// disk, counter is incremented and a signal is emited to force anyone using the filePath property to refresh.
// Therefore, just pass the value of the filePath property as to the "source" property in a Loader and you will have it
// refresh the file whenever it changes.
class LiveFileProvider : public QObject {
    Q_OBJECT;

    Q_PROPERTY(QUrl fileUri READ fileUri NOTIFY fileUriChanged)
    Q_PROPERTY(QString filePath READ filePath WRITE setFilePath NOTIFY filePathChanged)
    Q_PROPERTY(bool isValid READ isValid NOTIFY filePathChanged)
    Q_PROPERTY(QString errorText READ errorText NOTIFY errorTextChanged)

    QML_ELEMENT;

public:
    LiveFileProvider();

    QUrl fileUri() const;
    QString filePath() const;
    QString errorText() const;
    void setFilePath(QString url);
    // void setFilePath(QUrl url);
    bool isValid() const;

    Q_INVOKABLE void refresh();

signals:
    void filePathChanged();
    void fileUriChanged();
    void errorTextChanged();

protected:
    void setFileUri(QUrl url);
    void setErrorText(QString errorText);

private:
    QQmlEngine *engine             = nullptr;
    QString m_filePath             = "";
    QUrl m_url                     = QUrl("");
    QString m_errorText            = "";
    mutable unsigned int m_counter = 0;

    QFileSystemWatcher m_fileSystemWatcher;

    void stopWatchingFile();
    void startWatchingFile();
};
