#include "Reloader.h"

namespace Reloader {
void Initialize()
{
    // We don't have any initialization logic yet.

    // The imporrtance of this function is to ensure the Reloader namespace is linked into the final binary. Just call
    // it in the main function to make sure the linker does not drop the whole library.
}

} // namespace Reloader
