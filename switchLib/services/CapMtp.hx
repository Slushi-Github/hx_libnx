// capmtp.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * @author Behemoth
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapMtp")
extern class CapMtp {
    /**
     * @param mem
     * @param size
     * @param app_count
     * @param max_img
     * @param max_vid
     * @param other_name
     *
     * @return ResultType
     */
@:native("capmtpInitialize")
    extern public static function capmtpInitialize(mem:CppVoid, size:SizeT, app_count:UInt32, max_img:UInt32, max_vid:UInt32, other_name:ConstCharStar):ResultType;
@:native("capmtpExit")
    extern public static function capmtpExit():Void;

    /**
     * @return Pointer<Service>
     */
@:native("capmtpGetRootServiceSession")
    extern public static function capmtpGetRootServiceSession():Pointer<Service>;

    /**
     * @return Pointer<Service>
     */
@:native("capmtpGetServiceSession")
    extern public static function capmtpGetServiceSession():Pointer<Service>;

    /**
     * @return ResultType
     */
@:native("capmtpStartCommandHandler")
    extern public static function capmtpStartCommandHandler():ResultType;

    /**
     * @return ResultType
     */
@:native("capmtpStopCommandHandler")
    extern public static function capmtpStopCommandHandler():ResultType;

    /**
     * @return Bool
     */
@:native("capmtpIsRunning")
    extern public static function capmtpIsRunning():Bool;

    /**
     * @return Bool
     */
@:native("capmtpIsConnected")
    extern public static function capmtpIsConnected():Bool;

    /**
     * @return ResultType
     */
@:native("capmtpGetScanError")
    extern public static function capmtpGetScanError():ResultType;
}
