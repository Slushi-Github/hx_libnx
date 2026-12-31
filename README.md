# hx_libnx

Haxe/C++ `@:native` bindings for [libnx](https://github.com/switchbrew/libnx), the main homebrew SDK for the Nintendo Switch.

----

This library only works with the Haxe `cpp` target via [`hxcpp` fork](https://github.com/Slushi-Github/hxcpp-nx)/[HxNXRuntime](https://github.com/Slushi-Github/HxNXRuntime) and only compiles for the Nintendo Switch target.

----

## Installation

Install through the haxelib:

```
haxelib install hx_libnx
```

Or with git for the latest updates.

```
haxelib git hx_libnx https://github.com/Slushi-Github/hx_libnx
```

----

## Coverage

The bindings mirror the public headers of libnx (Just the `switch` folder).

Intentionally omitted:

- `switch/nvidia/` and `switch/display/`: Complex proprietary NVIDIA IPC structs, not part of the public libnx API.
- `switch/applets/*_la.h`: libnx-internal applet helpers.
- Headers with only `static inline`/macro content (e.g. `crypto/crc.h`, `kernel/detect.h`, `sf/tipc.h`, `sf/hipc.h`, `sf/cmif.h`, `nro.h`)

----

## License

This project is released under the [MIT license](https://github.com/Slushi-Github/hx_libnx/blob/main/LICENSE.md).
