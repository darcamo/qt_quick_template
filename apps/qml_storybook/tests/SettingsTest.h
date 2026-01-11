#pragma once

#include <QObject>
#include <QtTest/QtTest>

class SettingsTest : public QObject {
    Q_OBJECT

private slots:
    void initTestCase();
    void cleanupTestCase();
    void cleanup();

    // Data for parametric tests
    void testParseConfigPath_data();

    // Test cases
    void testParseConfigPath();
    void testDefaultConstructor();
    void testConstructorWithPath();
    void testGetDefaultConfigFileName();
    void testUpdateFromConfig();
    void testGetConfigurationDefault();
    void testGetConfiguration();
    void testRoundTripConfiguration();
    void testCreateIfMissing();

private:
    QString m_tempDir;
    QString m_testConfigFile;

    QString adjustPathToTempDir(const QString& path);
    QStringList adjustPathsToTempDir(const QStringList& path);
};
