// Copyright (C) 2025 Darlan Cavalcante Moreira <darcamo@gmail.com>
// SPDX-License-Identifier: MIT

#include "init.h"

namespace QmlTools {
void initialize()
{
    // The importance of this function is to ensure the module is linked into the final binary. Just call it in the main
    // function to make sure the linker does not drop the whole library.
}
} // namespace QmlTools
