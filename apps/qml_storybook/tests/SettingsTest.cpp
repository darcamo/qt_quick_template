#include "SettingsTest.h"
#include "Settings.h"
#include "Configuration.h"
#include <QTemporaryDir>
#include <QFile>
#include <QDir>
#include <QSettings>

QString SettingsTest::adjustPathToTempDir(const QString& path) { return adjustPath(QDir(m_tempDir), path); }

QStringList SettingsTest::adjustPathsToTempDir(const QStringList& path)
{
    QStringList adjusted;
    for (const QString& p : path) {
        adjusted.append(adjustPathToTempDir(p));
    }
    return adjusted;
}

void SettingsTest::initTestCase()
{
    // Create a temporary directory for test files
    QTemporaryDir tempDir;
    QVERIFY(tempDir.isValid());
    tempDir.setAutoRemove(false); // We'll clean up in cleanupTestCase
    m_tempDir = tempDir.path();
    m_testConfigFile = adjustPathToTempDir("test-config.ini");
}

void SettingsTest::cleanupTestCase()
{
    // Clean up temporary directory
    QDir dir(m_tempDir);
    if (dir.exists()) {
        dir.removeRecursively();
    }
}

void SettingsTest::cleanup()
{
    // Clean up any test files created during tests
    QFile::remove(m_testConfigFile);
    QString defaultConfigPath = m_tempDir + "/" + Settings::getDefaultConfigFileName();
    QFile::remove(defaultConfigPath);
}

void SettingsTest::testParseConfigPath_data()
{
    QTest::addColumn<QString>("configPath");
    QTest::addColumn<QString>("expectedConfigDir");
    QTest::addColumn<QString>("expectedConfigFile");

    QTest::newRow("existing file") << "/tmp/config.ini" << "/tmp" << "config.ini";
    QTest::newRow("existing directory") << "/tmp/configDir/" << "/tmp/configDir" << "qml-storybook.ini";
    QTest::newRow("non-existing file with extension")
        << "/tmp/nonExistingConfig.ini" << "/tmp" << "nonExistingConfig.ini";
    QTest::newRow("non-existing directory")
        << "/tmp/nonExistingConfigDir/" << "/tmp/nonExistingConfigDir" << "qml-storybook.ini";
}

void SettingsTest::testParseConfigPath()
{
    QFETCH(QString, configPath);
    QFETCH(QString, expectedConfigDir);
    QFETCH(QString, expectedConfigFile);

    QDir outDir;
    QFile outFile;
    parseConfigPath(configPath, outDir, outFile);
    QCOMPARE(outDir.path(), expectedConfigDir);
    QCOMPARE(outFile.fileName(), expectedConfigFile);
}

void SettingsTest::testDefaultConstructor()
{
    // Test that the default constructor uses the default config file name
    QString expectedFileName = Settings::getDefaultConfigFileName();
    QCOMPARE(expectedFileName, "qml-storybook.ini");
}

void SettingsTest::testConstructorWithPath()
{
    // Create a test config file
    QSettings testSettings(m_testConfigFile, QSettings::IniFormat);
    testSettings.beginGroup("General");
    testSettings.setValue("ComponentFolder", "/test/components");
    testSettings.setValue("StoryBookFolder", "/test/storybook");
    testSettings.setValue("ImportPaths", "path1:path2");
    testSettings.setValue("Verbose", true);
    testSettings.endGroup();
    testSettings.sync();

    // Create Settings object with the test file
    Settings settings(m_testConfigFile, false);
    Configuration config = settings.getConfiguration();

    QCOMPARE(config.componentsFolder, "/test/components");
    QCOMPARE(config.storyBookFolder, "/test/storybook");
    QCOMPARE(config.importPaths.size(), 2);
    QCOMPARE(config.importPaths[0], adjustPathToTempDir("path1"));
    QCOMPARE(config.importPaths[1], adjustPathToTempDir("path2"));
    QVERIFY(config.verbose);
}

void SettingsTest::testGetDefaultConfigFileName()
{
    QString fileName = Settings::getDefaultConfigFileName();
    QCOMPARE(fileName, "qml-storybook.ini");
    QVERIFY(!fileName.isEmpty());
}

void SettingsTest::testUpdateFromConfig()
{
    // Create a Settings object
    Settings settings(m_testConfigFile, true);

    // Create a configuration
    Configuration config;
    config.componentsFolder = "/my/components";
    config.storyBookFolder = "/my/storybook";
    config.importPaths = QStringList { "/path1", "/path2", "/path3" };
    config.verbose = true;

    // Update settings from config
    settings.updateFromConfig(config);

    // Read back the configuration
    Configuration readConfig = settings.getConfiguration();

    QCOMPARE(readConfig.componentsFolder, config.componentsFolder);
    QCOMPARE(readConfig.storyBookFolder, config.storyBookFolder);
    QCOMPARE(readConfig.importPaths, config.importPaths);
    QCOMPARE(readConfig.verbose, config.verbose);
}

void SettingsTest::testGetConfigurationDefault()
{
    Configuration defaultConfig;

    // Create a Settings object with default config
    Settings settings(m_testConfigFile, true);
    Configuration config = settings.getConfiguration();

    QCOMPARE(config.componentsFolder, adjustPathToTempDir(defaultConfig.componentsFolder));
    QCOMPARE(config.storyBookFolder, adjustPathToTempDir(defaultConfig.storyBookFolder));
    QCOMPARE(config.importPaths, adjustPathsToTempDir(defaultConfig.importPaths));
    QCOMPARE(config.verbose, defaultConfig.verbose);
}

void SettingsTest::testGetConfiguration()
{
    // Create a test config file manually
    QSettings testSettings(m_testConfigFile, QSettings::IniFormat);
    testSettings.beginGroup("General");
    testSettings.setValue("ComponentFolder", "/components");
    testSettings.setValue("StoryBookFolder", "/storybook");
    testSettings.setValue("ImportPaths", "a:b:c");
    testSettings.setValue("Verbose", false);
    testSettings.endGroup();
    testSettings.sync();

    // Load it with Settings
    Settings settings(m_testConfigFile, false);
    Configuration config = settings.getConfiguration();

    QCOMPARE(config.componentsFolder, "/components");
    QCOMPARE(config.storyBookFolder, "/storybook");
    QCOMPARE(config.importPaths.size(), 3);
    QCOMPARE(config.importPaths[0], adjustPathToTempDir("a"));
    QCOMPARE(config.importPaths[1], adjustPathToTempDir("b"));
    QCOMPARE(config.importPaths[2], adjustPathToTempDir("c"));
    QVERIFY(!config.verbose);
}

void SettingsTest::testRoundTripConfiguration()
{
    // Create a configuration
    Configuration originalConfig;
    originalConfig.componentsFolder = "/original/components";
    originalConfig.storyBookFolder = "/original/storybook";
    originalConfig.importPaths = QStringList { "import1", "import2" };
    originalConfig.verbose = true;

    // Write it to settings
    Settings settings(m_testConfigFile, true);
    settings.updateFromConfig(originalConfig);

    // Create a new Settings object and read the configuration
    Settings settings2(m_testConfigFile, false);
    Configuration readConfig = settings2.getConfiguration();

    // Verify round-trip
    QCOMPARE(readConfig.componentsFolder, originalConfig.componentsFolder);
    QCOMPARE(readConfig.storyBookFolder, originalConfig.storyBookFolder);
    QCOMPARE(readConfig.importPaths, adjustPathsToTempDir(originalConfig.importPaths));
    QCOMPARE(readConfig.verbose, originalConfig.verbose);
}

void SettingsTest::testCreateIfMissing()
{
    QString newConfigFile = m_tempDir + "/new-config.ini";

    // Verify file doesn't exist
    QVERIFY(!QFile::exists(newConfigFile));

    // Create Settings with createIfMissing=true
    Settings settings(newConfigFile, true);

    // Verify file was created
    QVERIFY(QFile::exists(newConfigFile));

    // Verify default configuration
    Configuration defaultConfig;
    Configuration config = settings.getConfiguration();
    QCOMPARE(config.componentsFolder, adjustPathToTempDir(defaultConfig.componentsFolder));
    QCOMPARE(config.storyBookFolder, adjustPathToTempDir(defaultConfig.storyBookFolder));
    QCOMPARE(config.importPaths, defaultConfig.importPaths);
    QCOMPARE(config.verbose, defaultConfig.verbose);

    // Clean up
    QFile::remove(newConfigFile);
}

// Main function to run the tests
QTEST_MAIN(SettingsTest)
