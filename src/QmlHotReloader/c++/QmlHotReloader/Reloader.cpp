// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#include "Reloader.h"

namespace QmlHotReloader {
void Initialize() {
    // We don't have any initialization logic yet.

    // The importance of this function is to ensure the QmlHotReloader namespace is linked into the final binary. Just
    // call it in the main function to make sure the linker does not drop the whole library.
}

}  // namespace QmlHotReloader
