#include "CommandLineParserTest.h"
#include "CommandLineParser.h"
#include "Configuration.h"

void CommandLineParserTest::testConstructor()
{
    // Test that the constructor initializes properly
    CommandLineParser parser;

    // Create the list of arguments
    QStringList args { "test" };

    // Process with no arguments should work
    parser.process(args);
    Configuration config = parser.getConfiguration();

    // Default values should be empty/false
    QVERIFY(config.componentsFolder.isEmpty());
    QVERIFY(config.storyBookFolder.isEmpty());
    QVERIFY(config.importPaths.isEmpty());
    QVERIFY(!config.verbose);
}

void CommandLineParserTest::testComponentsFolderOption()
{
    CommandLineParser parser;

    QStringList args { "test", "--components-folder", "/path/to/components" };

    parser.process(args);
    Configuration config = parser.getConfiguration();
    QCOMPARE(config.componentsFolder, "/path/to/components");
}

void CommandLineParserTest::testStoryBookFolderOption()
{
    CommandLineParser parser;

    QStringList args { "test", "--storyBook-folder", "/path/to/storybook" };

    parser.process(args);
    Configuration config = parser.getConfiguration();
    QCOMPARE(config.storyBookFolder, "/path/to/storybook");
}

void CommandLineParserTest::testImportPathOption()
{
    CommandLineParser parser;

    QStringList args { "test", "--import-path", "/path/to/imports" };

    parser.process(args);
    Configuration config = parser.getConfiguration();
    QCOMPARE(config.importPaths.size(), 1);
    QCOMPARE(config.importPaths[0], "/path/to/imports");
}

void CommandLineParserTest::testMultipleImportPaths()
{
    CommandLineParser parser;

    QStringList args { "test", "--import-path", "/path/to/imports1", "--import-path", "/path/to/imports2" };

    parser.process(args);
    Configuration config = parser.getConfiguration();
    QCOMPARE(config.importPaths.size(), 2);
    QCOMPARE(config.importPaths[0], "/path/to/imports1");
    QCOMPARE(config.importPaths[1], "/path/to/imports2");
}

void CommandLineParserTest::testVerboseOption()
{
    CommandLineParser parser;

    QStringList args { "test", "--verbose" };

    parser.process(args);
    Configuration config = parser.getConfiguration();
    QVERIFY(config.verbose);
}

void CommandLineParserTest::testConfigFileOption()
{
    CommandLineParser parser;

    QStringList args { "test", "--config-file", "/path/to/config.ini" };

    parser.process(args);
    QCOMPARE(parser.getConfigFilePath(), "/path/to/config.ini");
}

void CommandLineParserTest::testWriteConfigOption()
{
    CommandLineParser parser;

    QStringList args { "test", "--write-config" };

    parser.process(args);
    QVERIFY(parser.isWriteConfigSet());
}

void CommandLineParserTest::testUpdateConfiguration()
{
    CommandLineParser parser;

    QStringList args { "test", "--components-folder", "/components", "--verbose" };

    parser.process(args);

    // Create a configuration with some values
    Configuration config;
    config.storyBookFolder = "/existing/storybook";

    // Update it with command line values
    parser.updateConfiguration(config);

    // Check that components folder was updated
    QCOMPARE(config.componentsFolder, "/components");
    QVERIFY(config.verbose);
    // Check that existing storyBookFolder was preserved
    QCOMPARE(config.storyBookFolder, "/existing/storybook");
}

void CommandLineParserTest::testGetConfiguration()
{
    CommandLineParser parser;

    QStringList args { "test", "--components-folder", "/components", "--verbose" };

    parser.process(args);
    Configuration config = parser.getConfiguration();

    QCOMPARE(config.componentsFolder, "/components");
    QVERIFY(config.verbose);
}

void CommandLineParserTest::testAllOptionsSet()
{
    CommandLineParser parser;

    QStringList args { "test", "--components-folder", "/components", "--storyBook-folder", "/storybook",
        "--import-path", "/import1", "--import-path", "/import2", "--verbose", "--config-file", "/config.ini" };

    parser.process(args);
    Configuration config = parser.getConfiguration();

    QCOMPARE(config.componentsFolder, "/components");
    QCOMPARE(config.storyBookFolder, "/storybook");
    QCOMPARE(config.importPaths.size(), 2);
    QCOMPARE(config.importPaths[0], "/import1");
    QCOMPARE(config.importPaths[1], "/import2");
    QVERIFY(config.verbose);
    QCOMPARE(parser.getConfigFilePath(), "/config.ini");
}

void CommandLineParserTest::testShortOptions()
{
    CommandLineParser parser;

    QStringList args { "test", "-c", "/components", "-s", "/storybook", "-I", "/import", "-v" };

    parser.process(args);
    Configuration config = parser.getConfiguration();

    QCOMPARE(config.componentsFolder, "/components");
    QCOMPARE(config.storyBookFolder, "/storybook");
    QCOMPARE(config.importPaths.size(), 1);
    QCOMPARE(config.importPaths[0], "/import");
    QVERIFY(config.verbose);
}

void CommandLineParserTest::testLongOptions()
{
    CommandLineParser parser;

    QStringList args { "test", "--components-folder", "/components", "--storyBook-folder", "/storybook",
        "--import-path", "/import", "--verbose" };

    parser.process(args);
    Configuration config = parser.getConfiguration();

    QCOMPARE(config.componentsFolder, "/components");
    QCOMPARE(config.storyBookFolder, "/storybook");
    QCOMPARE(config.importPaths.size(), 1);
    QCOMPARE(config.importPaths[0], "/import");
    QVERIFY(config.verbose);
}

void CommandLineParserTest::testMixedOptions()
{
    CommandLineParser parser;

    QStringList args { "test", "-c", "/components", "--storyBook-folder", "/storybook", "-v" };

    parser.process(args);
    Configuration config = parser.getConfiguration();

    QCOMPARE(config.componentsFolder, "/components");
    QCOMPARE(config.storyBookFolder, "/storybook");
    QVERIFY(config.verbose);
}

// Main function to run the tests
QTEST_MAIN(CommandLineParserTest)
