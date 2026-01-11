// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include <QCommandLineParser>
#include <QDir>
#include <QFontDatabase>
#include <QFontInfo>
#include <QFontMetrics>
#include <QQmlContext>

#include <QLibraryInfo>

#include "AppPaths.h"

#include "QmlTools/HotReloader/init.h"
#include "QmlTools/internal/helper_functions.h"

int main(int argc, char* argv[])
{
    QmlTools::initialize();

    QGuiApplication app(argc, argv);

    QCommandLineParser parser;
    parser.setApplicationDescription("Preview QML files");
    parser.addHelpOption();
    parser.addPositionalArgument("path", QCoreApplication::translate("main", "Path of the file to preview."));

    QCommandLineOption importPathOption(QStringList() << "I"
                                                      << "import-path",
        QCoreApplication::translate("main", "Additional import path for QML modules."),
        QCoreApplication::translate("main", "import-path"));
    parser.addOption(importPathOption);

    printResources(":/", { ":/qt-project.org/", ":/qpdf/" });

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    // Process the actual command line arguments given by the user
    parser.process(app);

    const QStringList args = parser.positionalArguments();
    for (const QString& importPath : parser.values(importPathOption)) {
        qDebug() << "Adding import path:" << importPath;
        engine.addImportPath(importPath);
    }

    QString filePath = args.isEmpty() ? "" : args[0];
    auto appPaths = AppPaths::create(&engine, nullptr);
    appPaths->setFilePath(filePath);

    engine.load(QUrl("qrc:/qt/qml/app/Main.qml"));

    qDebug() << "Import path list:" << engine.importPathList();

    AppPaths::destroyInstance();

    return app.exec();
}
