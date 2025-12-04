#pragma once

#include <QObject>
#include <QQmlEngine>

// Singleton that provide us a way to clear the QML engine cache from the QML side.
class EngineUtils : public QObject {
    Q_OBJECT
    QML_SINGLETON
    QML_ELEMENT;

public:
    Q_INVOKABLE void clearQmlCache();

    static EngineUtils *create(QQmlEngine *qmlEngine, QJSEngine * = nullptr);

protected:
    explicit EngineUtils(QQmlEngine *engine, QObject *parent = nullptr);

private:
    QQmlEngine *engine;
};
