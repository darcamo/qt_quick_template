#include <QtTest/QtTest>
#include "SettingsTest.h"
#include "CommandLineParserTest.h"

int main(int argc, char *argv[])
{
    int status = 0;
    
    // Run SettingsTest
    {
        SettingsTest settingsTest;
        status |= QTest::qExec(&settingsTest, argc, argv);
    }

// if (QString(argv[0]).contains("TestClass1") || argc == 1 ) {// Restrict using argv
// status |= QTest:
    
    // Run CommandLineParserTest
    {
        CommandLineParserTest cmdLineTest;
        status |= QTest::qExec(&cmdLineTest, argc, argv);
    }
    
    return status;
}
