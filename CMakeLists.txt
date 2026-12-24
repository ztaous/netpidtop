cmake_minimum_required(VERSION 3.25)

project(netpidtop
    VERSION     0.1.0
    DESCRIPTION "Per-process TCP connection monitor for Linux"
    LANGUAGES   C
)

list(APPEND CMAKE_MODULE_PATH "${PROJECT_SOURCE_DIR}/cmake/Modules")

include(NetpidtopOptions)
include(NetpidtopInitDefaultVariables)
include(NetpidtopToolchainRequirement)
include(NetpidtopCommon)
include(NetpidtopDependencies)
include(NetpidtopVersion)
include(NetpidtopSources)

netpidtop_toolchain_requirement(LANGUAGE C GCC 11 CLANG 14)

netpidtop_generate_version_header()

# --- netpidtop::core: reads /proc, knows nothing about the terminal

# common.c and process.c call each other, so they stay in one library for now.
netpidtop_sources_core(core_headers core_sources)

add_library(netpidtop_core STATIC ${core_sources} ${core_headers})
add_library(netpidtop::core ALIAS netpidtop_core)

target_include_directories(netpidtop_core PUBLIC "${PROJECT_SOURCE_DIR}/include")
target_link_libraries(netpidtop_core PRIVATE
    netpidtop::warnings
    netpidtop::instrumentation
)

# --- netpidtop: the ncurses application

if(NETPIDTOP_BUILD_APP)
    netpidtop_sources_app(app_headers app_sources)

    add_executable(netpidtop ${app_sources} ${app_headers})

    target_link_libraries(netpidtop PRIVATE
        netpidtop::core
        netpidtop::version
        netpidtop::curses
        netpidtop::warnings
        netpidtop::instrumentation
    )

    install(TARGETS netpidtop RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
endif()

# ---

if(NETPIDTOP_BUILD_TESTS)
    enable_testing()
    add_subdirectory(tests)
endif()

include(NetpidtopFormat)

feature_summary(WHAT ENABLED_FEATURES DISABLED_FEATURES
    DESCRIPTION "netpidtop build configuration:")
