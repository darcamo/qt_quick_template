// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#pragma once

#include <QObject>
#include <QQmlEngine>
#include <QtQmlIntegration>
#include <QStringList>

class StoryBookPaths : public QObject {
    Q_OBJECT
    QML_SINGLETON
    QML_ELEMENT;

    Q_PROPERTY(QString componentsFolder READ componentsFolder NOTIFY componentsFolderChanged);
    Q_PROPERTY(QString storyBookFolder READ storyBookFolder NOTIFY storyBookFolderChanged);
    Q_PROPERTY(QStringList storyBookFiles READ storyBookFiles NOTIFY storyBookFilesChanged)

public:
    static StoryBookPaths* create(QQmlEngine* qmlEngine, QJSEngine*);
    static void destroyInstance();

    QString componentsFolder() const;
    QString storyBookFolder() const;
    QStringList storyBookFiles() const;

    void setComponentsFolder(const QString& path);
    void setStoryBookFolder(const QString& path);

signals:
    void componentsFolderChanged();
    void storyBookFolderChanged();
    void storyBookFilesChanged();

protected:
    explicit StoryBookPaths(QObject* parent = nullptr);

private:
    QString m_componentsFolder;
    QString m_storyBookFolder;
    QStringList m_storyBookFiles;

    static StoryBookPaths* s_instance;
};
