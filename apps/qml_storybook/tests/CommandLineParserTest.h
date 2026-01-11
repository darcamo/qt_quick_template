#pragma once

#include <QObject>
#include <QtTest/QtTest>

class CommandLineParserTest : public QObject {
    Q_OBJECT

private slots:
    void testConstructor();
    void testComponentsFolderOption();
    void testStoryBookFolderOption();
    void testImportPathOption();
    void testMultipleImportPaths();
    void testVerboseOption();
    void testConfigFileOption();
    void testWriteConfigOption();
    void testUpdateConfiguration();
    void testGetConfiguration();
    void testAllOptionsSet();
    void testShortOptions();
    void testLongOptions();
    void testMixedOptions();
};
