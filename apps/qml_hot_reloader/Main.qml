// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QmlHotReloader

PreviewWindow {
    filePath: AppPaths.filePath
    // baseFolder: ""
    visible: true

    // // We can modify the loaded item
    // onLoaded: {
    //     console.log(item.color = "blue")
    // }
}
