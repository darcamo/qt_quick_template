#pragma once

#include <QString>
#include <QStringList>
#include <QDebug>
#include <optional>

struct Configuration {
    QString componentsFolder = "";
    QString storyBookFolder = "";
    QStringList importPaths = {};
    bool verbose = false;
};

// struct PartialConfiguration {
//     std::optional<QString> componentsFolder;
//     std::optional<QString> storyBookFolder;
//     std::optional<QStringList> importPaths;
//     std::optional<bool> verbose;
// };

// Operator<< for easy debugging
inline QDebug operator<<(QDebug dbg, const Configuration& config)
{
    dbg.nospace() << "Configuration(";
    dbg.nospace() << "componentsFolder: " << config.componentsFolder << ", ";
    dbg.nospace() << "storyBookFolder: " << config.storyBookFolder << ", importPaths: " << config.importPaths << ", ";
    dbg.nospace() << "verbose: " << config.verbose;
    dbg.nospace() << ")";
    return dbg.space();
}
