# Unity is third-party code: instrumented like ours, but without our warnings.
add_library(netpidtop_unity STATIC
    "${PROJECT_SOURCE_DIR}/third_party/unity/unity.c")
target_include_directories(netpidtop_unity SYSTEM PUBLIC
    "${PROJECT_SOURCE_DIR}/third_party/unity")
target_link_libraries(netpidtop_unity PRIVATE netpidtop::instrumentation)

# netpidtop_add_test(<name> SOURCES <file>... [LINK <target>...])
# The framework is named here and nowhere else: Cest will replace it here.
function(netpidtop_add_test name)
    cmake_parse_arguments(PARSE_ARGV 1 ARG "" "" "SOURCES;LINK")
    if(DEFINED ARG_UNPARSED_ARGUMENTS OR NOT ARG_SOURCES)
        message(FATAL_ERROR "netpidtop_add_test(${name}): bad arguments: ${ARGN}")
    endif()

    add_executable(${name} ${ARG_SOURCES})
    target_link_libraries(${name} PRIVATE
        ${ARG_LINK}
        netpidtop_unity
        netpidtop::warnings
        netpidtop::instrumentation
    )

    add_test(NAME ${name} COMMAND ${name})
    set_tests_properties(${name} PROPERTIES TIMEOUT 30 LABELS unit)
endfunction()

netpidtop_add_test(test_common SOURCES test_common.c LINK netpidtop::core)
