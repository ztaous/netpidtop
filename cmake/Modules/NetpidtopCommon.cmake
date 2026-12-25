# Build settings as interface targets, linked PRIVATE by whoever needs them:
#   netpidtop::instrumentation  sanitizers, coverage, hardening (all code, Unity too)
#   netpidtop::warnings         warning policy (our code only)
include_guard(GLOBAL)

add_library(netpidtop_instrumentation INTERFACE)
add_library(netpidtop::instrumentation ALIAS netpidtop_instrumentation)

if(NETPIDTOP_SANITIZE)
    # -fno-sanitize-recover: UBSan otherwise prints and carries on, and CTest passes.
    target_compile_options(netpidtop_instrumentation INTERFACE
        -fsanitize=${NETPIDTOP_SANITIZE} -fno-sanitize-recover=all -fno-omit-frame-pointer)
    target_link_options(netpidtop_instrumentation INTERFACE -fsanitize=${NETPIDTOP_SANITIZE})
endif()

if(NETPIDTOP_COVERAGE)
    target_compile_options(netpidtop_instrumentation INTERFACE --coverage)
    target_link_options(netpidtop_instrumentation INTERFACE --coverage)
endif()

# _FORTIFY_SOURCE needs optimization and hides bugs from ASan.
if(NETPIDTOP_HARDENING AND NOT NETPIDTOP_SANITIZE)
    target_compile_options(netpidtop_instrumentation INTERFACE
        -fstack-protector-strong
        "$<$<NOT:$<CONFIG:Debug>>:-U_FORTIFY_SOURCE;-D_FORTIFY_SOURCE=3>")
    target_link_options(netpidtop_instrumentation INTERFACE -Wl,-z,relro,-z,now)
endif()

add_library(netpidtop_warnings INTERFACE)
add_library(netpidtop::warnings ALIAS netpidtop_warnings)

target_compile_options(netpidtop_warnings INTERFACE
    -Wall -Wextra
    $<$<BOOL:${NETPIDTOP_WERROR}>:-Werror>)

if(NETPIDTOP_STRICT_WARNINGS)
    target_compile_options(netpidtop_warnings INTERFACE
        -Wpedantic -Wshadow -Wcast-align -Wcast-qual -Wconversion -Wsign-conversion
        -Wdouble-promotion -Wnull-dereference -Wformat=2 -Wundef
        $<$<COMPILE_LANGUAGE:C>:-Wstrict-prototypes>
        "$<$<COMPILE_LANGUAGE:CXX>:-Wnon-virtual-dtor;-Woverloaded-virtual;-Wold-style-cast>")
endif()