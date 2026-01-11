// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

import QmlTools.HotReloader

PreviewWindow {
    filePath: AppPaths.filePath
    // baseFolder: ""
    visible: true

    // // We can modify the loaded item
    // onLoaded: {
    //     console.log(item.color = "blue")
    // }
}
