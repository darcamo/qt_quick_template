#include "Settings.h"
#include <QFile>
#include <QFileInfo>

QString adjustPath(QDir dir, const QString& path)
{
    QFileInfo fileInfo(path);
    if (fileInfo.isAbsolute()) {
        return path;
    } else {
        return dir.absoluteFilePath(path);
    }
}

// Parse the configPath into directory and file components
void parseConfigPath(const QString& configPath, QDir& outDir, QFile& outFile)
{
    QFileInfo fileInfo(configPath);

    if (fileInfo.exists() && !fileInfo.isFile() && !fileInfo.isDir()) {
        throw std::runtime_error("Invalid config file path");
    }

    bool isDirectory = fileInfo.isDir()
        || (!fileInfo.exists() && (configPath.endsWith(QDir::separator()) || fileInfo.suffix().isEmpty()));

    if (isDirectory) {
        outDir = QDir(configPath).absolutePath();
        outFile.setFileName(Settings::getDefaultConfigFileName());
    } else {
        outDir = fileInfo.dir().absolutePath();
        outFile.setFileName(outDir.relativeFilePath(configPath));
    }
}

Settings::Settings(bool createIfMissing)
    : Settings(Settings::getDefaultConfigFileName(), createIfMissing)
{
}

Settings::Settings(const QString& configPath, bool createIfMissing)
{
    parseConfigPath(configPath, m_configDir, m_configFilePath);

    auto fullFilename = m_configDir.filePath(m_configFilePath.fileName());
    m_settings = std::make_unique<QSettings>(fullFilename, QSettings::IniFormat);

    if (!QFileInfo(fullFilename).exists() && createIfMissing) {
        // Create default settings file
        Settings::updateFromConfig(*m_settings, Configuration {});
    }
}

QString Settings::getDefaultConfigFileName() { return "qml-storybook.ini"; }

void Settings::updateFromConfig(const Configuration& config) { updateFromConfig(*m_settings, config); }

void Settings::updateFromConfig(QSettings& settings, const Configuration& config)
{
    settings.beginGroup("General");
    settings.setValue("ComponentFolder", config.componentsFolder);
    settings.setValue("StoryBookFolder", config.storyBookFolder);
    settings.setValue("ImportPaths", config.importPaths.join(':'));
    settings.setValue("Verbose", config.verbose);
    settings.endGroup();

    settings.sync();
}

Configuration Settings::getConfiguration()
{
    Configuration config;
    m_settings->beginGroup("General");

    // Adjust paths to be absolute based on the config file directory
    config.componentsFolder = adjustPath(m_configDir, m_settings->value("ComponentFolder", "").toString());
    config.storyBookFolder = adjustPath(m_configDir, m_settings->value("StoryBookFolder", "").toString());

    QString importPathsStr = m_settings->value("ImportPaths", "").toString();
    QStringList importPathsStrList = importPathsStr.split(':', Qt::SkipEmptyParts);
    for (QString& path : importPathsStrList) {
        path = adjustPath(m_configDir, path);
    }
    config.importPaths = importPathsStrList;

    config.verbose = m_settings->value("Verbose", false).toBool();
    m_settings->endGroup();
    return config;
}
