
#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include <QCommandLineParser>
#include <QDir>
#include <QFontDatabase>
#include <QFontInfo>
#include <QFontMetrics>
#include <QQmlContext>

#include <QLibraryInfo>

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

// void printFontsInDatabase() {
//     // List all fonts in the font database
//     QStringList fontFamilies = QFontDatabase::families();
//     for(const QString &family : fontFamilies) {
//         qDebug() << "Font Family:" << family;
//         QStringList styles = QFontDatabase::styles(family);
//         for(const QString &style : styles) {
//             qDebug() << "  Style:" << style;
//         }
//     }
// }

int main(int argc, char *argv[]) {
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

    // printResources(":/", {":/qt-project.org/", ":/qpdf/"});

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    // Process the actual command line arguments given by the user
    parser.process(app);

    const QStringList args = parser.positionalArguments();
    for(const QString &importPath : parser.values(importPathOption)) {
        // qDebug() << "Adding import path:" << importPath;
        engine.addImportPath(importPath);
    }

    QString filePath = args.isEmpty() ? "" : args[0];
    // TODO Validate the filePath (if it is provided) to ensure it exists and is accessible
    engine.rootContext()->setContextProperty("FILE_PATH", filePath);

    // engine.loadFromModule("app", "TryCustomButton");
    engine.load(QUrl("qrc:/qt/qml/app/Main.qml"));

    return app.exec();
}
