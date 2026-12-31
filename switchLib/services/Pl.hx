// pl.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * PlServiceType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PlServiceType")
extern class PlServiceType {
    /**
     * Initializes pl:u.
     */
    @:native("PlServiceType_User")
    extern public static var PlServiceType_User(default, never):Int;

    /**
     * Initializes pl:s. With [16.0.0+] SharedFont is no longer available with this, pl:u must be
     * used for that.
     */
    @:native("PlServiceType_System")
    extern public static var PlServiceType_System(default, never):Int;
}

/**
 * SharedFontType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PlSharedFontType")
extern class PlSharedFontType {
    /**
     * Japan, US and Europe
     */
    @:native("PlSharedFontType_Standard")
    extern public static var PlSharedFontType_Standard(default, never):Int;

    /**
     * Chinese Simplified
     */
    @:native("PlSharedFontType_ChineseSimplified")
    extern public static var PlSharedFontType_ChineseSimplified(default, never):Int;

    /**
     * Extended Chinese Simplified
     */
    @:native("PlSharedFontType_ExtChineseSimplified")
    extern public static var PlSharedFontType_ExtChineseSimplified(default, never):Int;

    /**
     * Chinese Traditional
     */
    @:native("PlSharedFontType_ChineseTraditional")
    extern public static var PlSharedFontType_ChineseTraditional(default, never):Int;

    /**
     * Korean (Hangul)
     */
    @:native("PlSharedFontType_KO")
    extern public static var PlSharedFontType_KO(default, never):Int;

    /**
     * Nintendo Extended. This font only has the special Nintendo-specific characters, which aren't
     * available with the other fonts.
     */
    @:native("PlSharedFontType_NintendoExt")
    extern public static var PlSharedFontType_NintendoExt(default, never):Int;

    /**
     * Total fonts supported by this enum.
     */
    @:native("PlSharedFontType_Total")
    extern public static var PlSharedFontType_Total(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Pl {
    /**
     * Initialize pl.
     *
     * @param service_type
     *
     * @return ResultType
     */
    @:native("plInitialize")
    extern public static function plInitialize(service_type:Int):ResultType;

    /**
     * Exit pl.
     */
    @:native("plExit")
    extern public static function plExit():Void;

    /**
     * Gets the Service object for the actual pl service session.
     *
     * @return Pointer<Service>
     */
    @:native("plGetServiceSession")
    extern public static function plGetServiceSession():Pointer<Service>;

    /**
     * Gets the address of the SharedMemory.
     *
     * @return Pointer<Void>
     */
    @:native("plGetSharedmemAddr")
    extern public static function plGetSharedmemAddr():Pointer<Void>;

    /**
     * @param font
     * @param SharedFontType
     *
     * @return ResultType
     */
    @:native("plGetSharedFontByType")
    extern public static function plGetSharedFontByType(font:Pointer<PlFontData>, SharedFontType:Int):ResultType;

    /**
     * @param LanguageCode
     * @param fonts
     * @param max_fonts
     * @param total_fonts
     *
     * @return ResultType
     */
    @:native("plGetSharedFont")
    extern public static function plGetSharedFont(LanguageCode:UInt64, fonts:Pointer<PlFontData>, max_fonts:Int32, total_fonts:Pointer<Int32>):ResultType;
}

/**
 * FontData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PlFontData")
@:structAccess
extern class PlFontData {
    /**
     * PlSharedFontType
     *
     * @see switchLib.services.PlSharedFontType
     */
    @:native("type")
    extern public var type:UInt32;

    /**
     * Offset of the font in sharedmem.
     */
    @:native("offset")
    extern public var offset:UInt32;

    /**
     * Size of the font.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * Address of the actual font.
     */
    @:native("address")
    extern public var address:Pointer<CppVoid>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
