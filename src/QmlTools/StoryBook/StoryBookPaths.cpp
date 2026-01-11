// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#include "StoryBookPaths.h"

StoryBookPaths *StoryBookPaths::s_instance = nullptr;

StoryBookPaths::StoryBookPaths(QObject *parent) : QObject(parent) {}

StoryBookPaths *StoryBookPaths::create(QQmlEngine *qmlEngine, QJSEngine *) {
    if(s_instance) {
        return StoryBookPaths::s_instance;
    }
    s_instance = new StoryBookPaths(qmlEngine);
    return StoryBookPaths::s_instance;
}

void StoryBookPaths::destroyInstance() {
    delete s_instance;
    s_instance = nullptr;
}

QString StoryBookPaths::componentsFolder() const { return m_componentsFolder; }
QString StoryBookPaths::storyBookFolder() const { return m_storyBookFolder; }

QStringList StoryBookPaths::storyBookFiles() const { return m_storyBookFiles; }

void StoryBookPaths::setComponentsFolder(const QString &path) {
    if(path != m_componentsFolder) {
        m_componentsFolder = path;
        emit componentsFolderChanged();
    }
}

void StoryBookPaths::setStoryBookFolder(const QString &path) {
    if(path == m_storyBookFolder) {
        return;
    }

    m_storyBookFolder = path;
    emit storyBookFolderChanged();

    QDir dir(m_storyBookFolder);

    // Set the filter for .qml files
    QStringList filters{"*.qml"};

    m_storyBookFiles = dir.entryList(filters, QDir::Files);
    emit storyBookFilesChanged();
}
