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

    Q_PROPERTY(QUrl filePath READ filePath WRITE setFilePath NOTIFY filePathChanged)
    Q_PROPERTY(bool isValid READ isValid NOTIFY filePathChanged)
    Q_PROPERTY(QString errorText READ errorText NOTIFY filePathChanged)

    QML_ELEMENT;

public:
    LiveFileProvider();

    QUrl filePath() const;
    QString errorText() const;
    void setFilePath(const QUrl &url);
    bool isValid() const;

    Q_INVOKABLE void refresh();

signals:
    void filePathChanged();

private:
    QQmlEngine *engine             = nullptr;
    QUrl m_url                     = QUrl("");
    QString m_errorText            = "";
    mutable unsigned int m_counter = 0;

    QFileSystemWatcher m_fileSystemWatcher;
};
