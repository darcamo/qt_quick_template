// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include <QDir>
#include <QFontDatabase>
#include <QFontInfo>
#include <QFontMetrics>
#include <QQmlContext>

#include <iostream>

void printResources(const QString &path = ":/", const QStringList &ignorePaths = QStringList()) {
    // Check if the current path is in the ignore list
    if(ignorePaths.contains(path)) {
        return;
    }

    QDir dir(path);
    qDebug() << "Contents of" << path << ":";

    // List files
    foreach(const QString &file, dir.entryList(QDir::Files)) {
        qDebug() << " File:" << path + file;
    }

    // Recursively list subdirectories
    foreach(const QString &subDir, dir.entryList(QDir::Dirs | QDir::NoDotAndDotDot)) {
        printResources(path + subDir + "/", ignorePaths);
    }
}

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);

    if(auto res = QFontDatabase::addApplicationFont(":/fonts/Roboto-Regular.ttf"); res < 0) {
        std::cerr << "Failed to load font" << std::endl;
    } else {
        std::cout << "Font loaded successfully with ID: " << res << std::endl;
    }

    // QFont defaultFont = QFont("Z003", 16);
    QFont defaultFont = QFont("Roboto", 12);
    QGuiApplication::setFont(defaultFont);
    QFontInfo info(defaultFont);
    std::cout << "Is exact match? " << info.exactMatch() << std::endl;
    std::cout << "Using font family " << info.family().toStdString() << std::endl;

    // std::cout << "xxxxxxxxxx Resources - Start xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" << std::endl;
    // printResources(":/", {":/qt-project.org/", ":/qt/", ":/qpdf/"});
    printResources(":/", {":/qt-project.org/", ":/qpdf/"});
    // std::cout << "xxxxxxxxxx Resources - End xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" << std::endl;

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    // engine.addImportPath(":/qt/qml/");
    // engine.loadFromModule("app", "Main");
    // engine.loadFromModule("app", "TryCustomButton");
    qDebug() << QStringLiteral("Adding '%1' to import path").arg(COMPONENTS_FOLDER);
    engine.rootContext()->setContextProperty("COMPONENTS_FOLDER", COMPONENTS_FOLDER);
    engine.load(QUrl("qrc:/qt/qml/app/Main.qml"));

    return app.exec();
}
