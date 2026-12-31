#pragma once

// libnx exposes the low-level bsd/htcs/sfdnsres APIs as C functions, but those
// headers are not wrapped in extern "C" and are not included by switch.h.
// Without this shim, Haxe/C++ callers reference C++-mangled symbols (e.g.
// _Z9bsdSocketiii) that do not exist in libnx.a.
#ifdef __cplusplus
extern "C" {
#endif

#include <switch/services/bsd.h>
#include <switch/services/htcs.h>
#include <switch/services/sfdnsres.h>

#ifdef __cplusplus
}
#endif
