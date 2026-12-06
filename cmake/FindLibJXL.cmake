# SPDX-FileCopyrightText: 2026 Ian Monroe <imonroe@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

find_package(PkgConfig QUIET)
pkg_check_modules(PC_LibJXL QUIET libjxl)

find_library(LibJXL_LIBRARY
    NAMES jxl
    HINTS ${PC_LibJXL_LIBRARY_DIRS}
)

set(LibJXL_VERSION ${PC_LibJXL_VERSION})

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(LibJXL
    FOUND_VAR
        LibJXL_FOUND
    REQUIRED_VARS
        LibJXL_LIBRARY
    VERSION_VAR
        LibJXL_VERSION
)

mark_as_advanced(LibJXL_LIBRARY LibJXL_VERSION)
