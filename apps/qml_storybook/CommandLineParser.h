#pragma once

#include <QCommandLineParser>
#include "Configuration.h"

// Class that parses command line arguments

class CommandLineParser {
public:
    CommandLineParser();

    void process(const QCoreApplication& app) { parser.process(app.arguments()); }
    void process(QStringList args) { parser.process(args); }

    // void process(const QCoreApplication &app, Configuration &config);

    void updateConfiguration(Configuration& config);
    Configuration getConfiguration();

    QString getConfigFilePath();
    bool isWriteConfigSet();

private:
    QCommandLineParser parser;
};
