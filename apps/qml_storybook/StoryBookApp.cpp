#include "StoryBookApp.h"
#include <QDir>
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "CommandLineParser.h"
#include "QmlTools/StoryBook/Context.h"
#include "QmlTools/internal/helper_functions.h"
#include "Settings.h"

namespace {

void addImportPathsToEngine(QQmlApplicationEngine& engine, const QStringList& paths, bool verbose)
{
    for (const QString& path : paths) {
        QString absPath = QFileInfo(path).absoluteFilePath();
        if (verbose) {
            qDebug() << "Adding import path:" << absPath;
        }
        engine.addImportPath(absPath);
    }
}

} // namespace

int StoryBookApp::run(int argc, char* argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;

    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    CommandLineParser parser;
    parser.process(app);

    auto configFile = parser.getConfigFilePath();
    if (configFile.isEmpty()) {
        configFile = Settings::getDefaultConfigFileName();
    }

    // Config file is first obtained from configuration file and then overridden by command line
    Settings settings(configFile, true);
    Configuration m_config = settings.getConfiguration();
    parser.updateConfiguration(m_config);

    if (parser.isWriteConfigSet()) {
        settings.updateFromConfig(m_config);
        qDebug() << "Configuration saved to" << configFile;
        return 0;
    }

    // Now we can use the configuration
    const QString& componentsFolder = m_config.componentsFolder;
    const QString storyBookFolder = m_config.storyBookFolder;
    addImportPathsToEngine(engine, m_config.importPaths, m_config.verbose);
    addImportPathsToEngine(engine, m_extraImportPaths, m_config.verbose);

    if (m_config.verbose) {
        qDebug() << "xxxxxxxxxx Resources - Start xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx";
        // printResources(":/", {":/qt-project.org/", ":/qt/", ":/qpdf/"});
        printResources(":/", { ":/qt-project.org/", ":/qpdf/" });
        qDebug() << "xxxxxxxxxx Resources - End xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx";

        qDebug() << "Components folder:" << componentsFolder;
        qDebug() << "StoryBook folder:" << storyBookFolder;
    }

    // Add information to the Context, which will set values in the StoryBookPaths singleton that we can use in QML
    auto context = QmlTools::Context(&engine) //
                       .setStoryBookFolder(storyBookFolder)
                       .setComponentsFolder(componentsFolder);

    engine.loadFromModule("app", "Main");

    return app.exec();
}

void StoryBookApp::addImportPath(const QString& path) { m_extraImportPaths.append(path); }
