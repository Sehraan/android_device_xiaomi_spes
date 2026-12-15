// SPDX-License-Identifier: Apache-2.0
#include <android-base/file.h>
#include <android-base/strings.h>

namespace android::base {
// Preserve the stock charger ABI across libbase's move to string_view.
bool WriteStringToFd(const std::string& content, borrowed_fd fd) {
    return WriteStringToFd(std::string_view(content), fd);
}

std::string Trim(const std::string& input) {
    return Trim(std::string_view(input));
}
}  // namespace android::base
