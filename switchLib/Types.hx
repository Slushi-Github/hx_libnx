// types.h

package switchLib;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch/types.h")

/**
 * Function error code result type.
 */
@:native("Result")
extern typedef ResultType = UInt32; // To avoid conflicts with Result class...

/**
 * Unique identifier.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Uuid")
@:structAccess
extern class Uuid {
    /**
     * 16-byte UUID value.
     */
    @:native("uuid")
    extern public var uuid:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Function without arguments nor return value.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("VoidFn")
@:structAccess
extern class VoidFn {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
