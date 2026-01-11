#include "CommandLineParser.h"

namespace {
QString tr(const char* key) { return QCoreApplication::translate("main", key); }
} // namespace

CommandLineParser::CommandLineParser()
{
    parser.setApplicationDescription("Storybook for QML components");
    parser.addHelpOption();

    QCommandLineOption componentsFolderOption(
        { "c", "components-folder" }, tr("Folder containing the QML components."), tr("components-folder"));
    parser.addOption(componentsFolderOption);

    QCommandLineOption storyBookFolderOption(
        { "s", "storyBook-folder" }, tr("Folder containing the QML storyBook."), tr("storyBook-folder"));
    parser.addOption(storyBookFolderOption);

    QCommandLineOption importPathOption(
        { "I", "import-path" }, tr("Additional import path for QML modules."), tr("import-path"));
    parser.addOption(importPathOption);

    QCommandLineOption verboseOption({ "v", "verbose" }, tr("Enable verbose output."));
    parser.addOption(verboseOption);

    QCommandLineOption configOption({ "C", "config-file" }, tr("Specify a config file."), tr("config-file"));
    parser.addOption(configOption);

    QCommandLineOption writeConfigOption({ "w", "write-config" }, tr("Write default configuration to file."));
    parser.addOption(writeConfigOption);
}

// void CommandLineParser::process(const QCoreApplication &app, Configuration &config) { parser.process(app); }

void CommandLineParser::updateConfiguration(Configuration& config)
{
    if (parser.isSet("components-folder")) {
        config.componentsFolder = parser.value("components-folder");
    }
    if (parser.isSet("storyBook-folder")) {
        config.storyBookFolder = parser.value("storyBook-folder");
    }
    if (parser.isSet("import-path")) {
        config.importPaths = parser.values("import-path");
    }
    if (parser.isSet("verbose")) {
        config.verbose = true;
    }
}

Configuration CommandLineParser::getConfiguration()
{
    Configuration config;
    updateConfiguration(config);
    return config;
}

QString CommandLineParser::getConfigFilePath() { return parser.value("config-file"); }

bool CommandLineParser::isWriteConfigSet() { return parser.isSet("write-config"); }
