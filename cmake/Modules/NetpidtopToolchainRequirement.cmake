# netpidtop_toolchain_requirement(LANGUAGE <C|CXX> GCC <ver> CLANG <ver>)
# Stops the configuration when the compiler is older than the supported minimum.
include_guard(GLOBAL)

function(netpidtop_toolchain_requirement)
    cmake_parse_arguments(PARSE_ARGV 0 ARG "" "LANGUAGE;GCC;CLANG" "")
    if(DEFINED ARG_UNPARSED_ARGUMENTS OR NOT ARG_LANGUAGE)
        message(FATAL_ERROR "${CMAKE_CURRENT_FUNCTION}(): bad arguments: ${ARGN}")
    endif()

    set(_id  "${CMAKE_${ARG_LANGUAGE}_COMPILER_ID}")
    set(_ver "${CMAKE_${ARG_LANGUAGE}_COMPILER_VERSION}")
    if(_id STREQUAL "GNU")
        set(_min "${ARG_GCC}")
    elseif(_id STREQUAL "Clang")
        set(_min "${ARG_CLANG}")
    else()
        message(WARNING "netpidtop is not tested with ${_id} ${_ver}")
        return()
    endif()

    if(_ver VERSION_LESS _min)
        message(FATAL_ERROR "netpidtop needs ${_id} >= ${_min} (${ARG_LANGUAGE}), found ${_ver}.")
    endif()

    message(STATUS "netpidtop: ${ARG_LANGUAGE} compiler ${_id} ${_ver} (minimum ${_min})")
endfunction()