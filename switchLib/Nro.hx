// nro.h

package switchLib;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Entry for each segment in the codebin.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NroSegment")
@:structAccess
extern class NroSegment {
    /**
     * file_off
     */
    @:native("file_off")
    extern public var file_off:UInt32;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Offset 0x0 in the NRO.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NroStart")
@:structAccess
extern class NroStart {
    /**
     * unused
     */
    @:native("unused")
    extern public var unused:UInt32;

    /**
     * mod_offset
     */
    @:native("mod_offset")
    extern public var mod_offset:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("padding")
    extern public var padding:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This follows NroStart, the actual nro-header.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NroHeader")
@:structAccess
extern class NroHeader {
    /**
     * magic
     */
    @:native("magic")
    extern public var magic:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk1")
    extern public var unk1:UInt32;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk2")
    extern public var unk2:UInt32;

    /**
     * segments
     */
    @:native("segments")
    extern public var segments:NroSegment;

    /**
     * bss_size
     */
    @:native("bss_size")
    extern public var bss_size:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk3")
    extern public var unk3:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Custom asset section.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NroAssetSection")
@:structAccess
extern class NroAssetSection {
    /**
     * offset
     */
    @:native("offset")
    extern public var offset:UInt64;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Custom asset header.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NroAssetHeader")
@:structAccess
extern class NroAssetHeader {
    /**
     * magic
     */
    @:native("magic")
    extern public var magic:UInt32;

    /**
     * version
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * icon
     */
    @:native("icon")
    extern public var icon:NroAssetSection;

    /**
     * nacp
     */
    @:native("nacp")
    extern public var nacp:NroAssetSection;

    /**
     * romfs
     */
    @:native("romfs")
    extern public var romfs:NroAssetSection;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
