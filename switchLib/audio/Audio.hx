// audio.h

package switchLib.audio;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * PcmFormat
 */

/**
 * @author hexkyz
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PcmFormat")
extern class PcmFormat {
    /**
     * PcmFormat Invalid
     */
    @:native("PcmFormat_Invalid")
    extern public static var PcmFormat_Invalid(default, never):Int;

    /**
     * PcmFormat Int8
     */
    @:native("PcmFormat_Int8")
    extern public static var PcmFormat_Int8(default, never):Int;

    /**
     * PcmFormat Int16
     */
    @:native("PcmFormat_Int16")
    extern public static var PcmFormat_Int16(default, never):Int;

    /**
     * PcmFormat Int24
     */
    @:native("PcmFormat_Int24")
    extern public static var PcmFormat_Int24(default, never):Int;

    /**
     * PcmFormat Int32
     */
    @:native("PcmFormat_Int32")
    extern public static var PcmFormat_Int32(default, never):Int;

    /**
     * PcmFormat Float
     */
    @:native("PcmFormat_Float")
    extern public static var PcmFormat_Float(default, never):Int;

    /**
     * PcmFormat Adpcm
     */
    @:native("PcmFormat_Adpcm")
    extern public static var PcmFormat_Adpcm(default, never):Int;
}

/**
 * AudioDeviceName
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioDeviceName")
@:structAccess
extern class AudioDeviceName {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
