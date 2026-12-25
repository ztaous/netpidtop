# The version given to project() is the single source of truth: version.h is
# generated from cmake/version.h.in.
include_guard(GLOBAL)

# netpidtop_generate_version_header()
#   -> <build>/gen/include/version.h
#   -> netpidtop::version, to link by whoever includes "version.h"
function(netpidtop_generate_version_header)
    set(_dir "${PROJECT_BINARY_DIR}/gen/include")
    configure_file("${PROJECT_SOURCE_DIR}/cmake/version.h.in"
        "${_dir}/version.h" @ONLY NEWLINE_STYLE LF)

    add_library(netpidtop_version INTERFACE)
    add_library(netpidtop::version ALIAS netpidtop_version)
    target_include_directories(netpidtop_version INTERFACE "${_dir}")
endfunction()
