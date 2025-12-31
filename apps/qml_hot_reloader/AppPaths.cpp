// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#include "AppPaths.h"

AppPaths *AppPaths::s_instance = nullptr;

AppPaths::AppPaths(QString filePath, QObject *parent) : QObject(parent), m_filePath(filePath) {}

AppPaths *AppPaths::create(QQmlEngine *qmlEngine, QJSEngine *) {
    if(s_instance) {
        return AppPaths::s_instance;
    }
    s_instance = new AppPaths("", qmlEngine);
    return AppPaths::s_instance;
}

void AppPaths::destroyInstance() {
    delete s_instance;
    s_instance = nullptr;
}

QString AppPaths::filePath() const { return m_filePath; }

void AppPaths::setFilePath(const QString &path) {
    if(path != m_filePath) {
        m_filePath = path;
        emit filePathChanged();
    }
}
