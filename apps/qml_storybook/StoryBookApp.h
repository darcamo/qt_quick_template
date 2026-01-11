#pragma once

#include <QString>
#include <QStringList>

class StoryBookApp {

public:
    int run(int argc, char* argv[]);

    void addImportPath(const QString& path);

private:
    QStringList m_extraImportPaths;
};
