// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#include "StoryBookApp.h"

int main(int argc, char* argv[])
{
    StoryBookApp app;
    // We can add imports here with
    //     app.addImportPath("<some-path>");
    // But they can also be listed in the configuration file.
    return app.run(argc, argv);
}
