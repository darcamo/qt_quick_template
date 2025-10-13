#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include <QDir>
#include <QFontDatabase>
#include <QFontInfo>
#include <QFontMetrics>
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

void printFontsInDatabase() {
    // List all fonts in the font database
    QStringList fontFamilies = QFontDatabase::families();
    for(const QString &family : fontFamilies) {
        qDebug() << "Font Family:" << family;
        QStringList styles = QFontDatabase::styles(family);
        for(const QString &style : styles) {
            qDebug() << "  Style:" << style;
        }
    }
}

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);

    if(auto res = QFontDatabase::addApplicationFont(":/fonts/Roboto-Regular.ttf"); res < 0) {
        std::cerr << "Failed to load font" << std::endl;
    } else {
        std::cout << "Font loaded successfully with ID: " << res << std::endl;
    }

    // Add Noto fonts
    // QFontDatabase::addApplicationFont(":/fonts/NotoSansJP-Black.ttf");
    // QFontDatabase::addApplicationFont(":/fonts/NotoSansJP-Bold.ttf");
    // QFontDatabase::addApplicationFont(":/fonts/NotoSansJP-ExtraBold.ttf");
    // QFontDatabase::addApplicationFont(":/fonts/NotoSansJP-ExtraLight.ttf");
    // QFontDatabase::addApplicationFont(":/fonts/NotoSansJP-Light.ttf");
    // QFontDatabase::addApplicationFont(":/fonts/NotoSansJP-Medium.ttf");
    // QFontDatabase::addApplicationFont(":/fonts/NotoSansJP-Regular.ttf");
    // QFontDatabase::addApplicationFont(":/fonts/NotoSansJP-SemiBold.ttf");
    // QFontDatabase::addApplicationFont(":/fonts/NotoSansJP-Thin.ttf");

    QFontDatabase::addApplicationFont(":/fonts/FormaDJRChineseSimplified.woff2");
    QFontDatabase::addApplicationFont(":/fonts/FormaDJRChineseTraditional.woff2");
    QFontDatabase::addApplicationFont(":/fonts/FormaDJRGreek.woff2");
    QFontDatabase::addApplicationFont(":/fonts/FormaDJRJapanese.woff2");
    QFontDatabase::addApplicationFont(":/fonts/FormaDJRKorean.woff2");
    QFontDatabase::addApplicationFont(":/fonts/FormaDJRUI.woff2");

    printFontsInDatabase();

    // QFont defaultFont = QFont("Z003", 16);
    QFont defaultFont = QFont("Roboto", 12);
    QGuiApplication::setFont(defaultFont);
    QFontInfo info(defaultFont);
    std::cout << "Is exact match? " << info.exactMatch() << std::endl;
    std::cout << "Using font family " << info.family().toStdString() << std::endl;

    std::cout << "xxxxxxxxxx Resources - Start xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" << std::endl;
    printResources(":/", {":/qt-project.org/", ":/qt/", ":/qpdf/"});
    std::cout << "xxxxxxxxxx Resources - End xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" << std::endl;
    // printResources();

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("qt_quick_template", "Main");

    QString testString = "日本語";

    return app.exec();
    // return 0;
}
