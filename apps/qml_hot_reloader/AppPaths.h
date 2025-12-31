// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#pragma once

#include <QObject>
#include <QtQmlIntegration>
#include <QQmlEngine>

class AppPaths : public QObject {
    Q_OBJECT
    QML_SINGLETON
    QML_ELEMENT;

    Q_PROPERTY(QString filePath READ filePath WRITE setFilePath NOTIFY filePathChanged)

public:
    static AppPaths *create(QQmlEngine *qmlEngine, QJSEngine *);
    static void destroyInstance();

    QString filePath() const;

    void setFilePath(const QString &path);

signals:
    void filePathChanged();

protected:
    explicit AppPaths(QString filePath, QObject *parent = nullptr);
    
private:
    QString m_filePath;
    static AppPaths *s_instance;
};
