# The source and header files of each target, listed by hand: a new file is a
# visible change, and a stray one is never compiled. Paths are absolute, so the
# lists work from any directory.
include_guard(GLOBAL)

# netpidtop_sources_core(<out-headers> <out-sources>)  -> netpidtop::core
function(netpidtop_sources_core out_headers out_sources)
    set(headers
        core/common.h
        core/network.h
        core/process.h
    )
    set(sources
        core/common.c
        core/network.c
        core/process.c
    )

    list(TRANSFORM headers PREPEND "${PROJECT_SOURCE_DIR}/include/")
    list(TRANSFORM sources PREPEND "${PROJECT_SOURCE_DIR}/src/")

    set(${out_headers} ${headers} PARENT_SCOPE)
    set(${out_sources} ${sources} PARENT_SCOPE)
endfunction()

# netpidtop_sources_app(<out-headers> <out-sources>)  -> the netpidtop executable
function(netpidtop_sources_app out_headers out_sources)
    set(headers
        ui/ui.h
    )
    set(sources
        main.c
        ui.c
    )

    list(TRANSFORM headers PREPEND "${PROJECT_SOURCE_DIR}/include/")
    list(TRANSFORM sources PREPEND "${PROJECT_SOURCE_DIR}/src/")

    set(${out_headers} ${headers} PARENT_SCOPE)
    set(${out_sources} ${sources} PARENT_SCOPE)
endfunction()
