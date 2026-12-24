# User-facing options. Nothing else in the build declares a cache variable.
include_guard(GLOBAL)
include(FeatureSummary)

option(NETPIDTOP_BUILD_APP       "Build the netpidtop executable (need ncurses)" ON)
option(NETPIDTOP_BUILD_TESTS     "Build the test suite" OFF)
option(NETPIDTOP_WERROR          "Treat compiler warnings as errors" OFF)
option(NETPIDTOP_STRICT_WARNINGS "Add the conversion/shadowing warnings" OFF)
option(NETPIDTOP_HARDENING       "Harden optimized builds (the tool runs as root)" ON)
option(NETPIDTOP_COVERAGE        "Instrument for coverage" OFF)
set(NETPIDTOP_SANITIZE "" CACHE STRING
    "Comma-separated -fsanitize list (e.g address,undefined); empty to disable")

foreach(_opt IN ITEMS BUILD_APP BUILD_TESTS WERROR STRICT_WARNINGS HARDENING COVERAGE)
    get_property(_doc CACHE NETPIDTOP_${_opt} PROPERTY HELPSTRING)
    add_feature_info(NETPIDTOP_${_opt} NETPIDTOP_${_opt} "${_doc}")
endforeach()

add_feature_info(NETPIDTOP_SANITIZE NETPIDTOP_SANITIZE "sanitizers: ${NETPIDTOP_SANITIZE}")