// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#include "EngineUtils.h"
#include <QDebug>

EngineUtils *EngineUtils::create(QQmlEngine *qmlEngine, QJSEngine *) {
    // Note that the QML Engine will be its parent
    return new EngineUtils(qmlEngine, qmlEngine);
}

EngineUtils::EngineUtils(QQmlEngine *engine, QObject *parent) : engine(engine), QObject(parent) {}

void EngineUtils::clearQmlCache() {
    if(engine) {
        engine->clearComponentCache();
        // qDebug() << "QML cache cleared";
    }
}
