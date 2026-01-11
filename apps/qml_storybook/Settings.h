#pragma once

#include <QSettings>
#include <QDir>
#include <memory>
#include "Configuration.h"

class Settings {
public:
    explicit Settings(bool createIfMissing = false);
    Settings(const QString& configPath, bool createIfMissing = false);

    Configuration getConfiguration();
    void updateFromConfig(const Configuration& config);

    static QString getDefaultConfigFileName();

private:
    std::unique_ptr<QSettings> m_settings;
    QDir m_configDir; // Directory where the config file is located
    QFile m_configFilePath; // Path relative to m_configFileDir

    // Update the settings from `config`
    static void updateFromConfig(QSettings& settings, const Configuration& config);
};

void parseConfigPath(const QString& configPath, QDir& outDir, QFile& outFile);

// If `path` is relative, adjust it to be absolute based on `dir`
QString adjustPath(QDir dir, const QString& path);
