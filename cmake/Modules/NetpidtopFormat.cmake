# Targets: format (rewrite in place) and format-check (fail on any difference).
include_guard(GLOBAL)

find_program(NETPIDTOP_CLANG_FORMAT NAMES clang-format)
mark_as_advanced(NETPIDTOP_CLANG_FORMAT)
if(NOT NETPIDTOP_CLANG_FORMAT)
    message(STATUS "netpidtop: clang-format not found, no format targets")
    return()
endif()

file(GLOB_RECURSE _format_files CONFIGURE_DEPENDS
    "${PROJECT_SOURCE_DIR}/include/*.[ch]" "${PROJECT_SOURCE_DIR}/include/*.[ch]pp"
    "${PROJECT_SOURCE_DIR}/src/*.[ch]"     "${PROJECT_SOURCE_DIR}/src/*.[ch]pp"
    "${PROJECT_SOURCE_DIR}/tests/*.[ch]"   "${PROJECT_SOURCE_DIR}/tests/*.[ch]pp")

add_custom_target(format
    COMMAND "${NETPIDTOP_CLANG_FORMAT}" -i ${_format_files} VERBATIM)
add_custom_target(format-check
    COMMAND "${NETPIDTOP_CLANG_FORMAT}" --dry-run --Werror ${_format_files} VERBATIM)