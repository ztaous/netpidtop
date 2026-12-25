# The only place that resolves third-party packages. The rest of the build
# links netpidtop::curses and does not know where it comes from.
include_guard(GLOBAL)

if(NETPIDTOP_BUILD_APP)
    set(CURSES_NEED_NCURSES TRUE)
    find_package(Curses REQUIRED)

    # FindCurses only sets variables: wrap them in a target.
    add_library(netpidtop_curses INTERFACE)
    add_library(netpidtop::curses ALIAS netpidtop_curses)
    target_include_directories(netpidtop_curses SYSTEM INTERFACE ${CURSES_INCLUDE_DIRS})
    target_compile_options(netpidtop_curses INTERFACE ${CURSES_CFLAGS})
    target_link_libraries(netpidtop_curses INTERFACE ${CURSES_LIBRARIES})
endif()