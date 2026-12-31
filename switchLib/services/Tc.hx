// tc.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * @author Behemoth
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Tc {
    /**
     * Initialize tc.
     *
     * @return ResultType
     */
    @:native("tcInitialize")
    extern public static function tcInitialize():ResultType;

    /**
     * Exit tc.
     */
    @:native("tcExit")
    extern public static function tcExit():Void;

    /**
     * Gets the Service for tc.
     *
     * @return Pointer<Service>
     */
    @:native("tcGetServiceSession")
    extern public static function tcGetServiceSession():Pointer<Service>;

    /**
     * @return ResultType
     */
    @:native("tcEnableFanControl")
    extern public static function tcEnableFanControl():ResultType;

    /**
     * Disabling your fan can damage your system.
     *
     * @return ResultType
     */
    @:native("tcDisableFanControl")
    extern public static function tcDisableFanControl():ResultType;

    /**
     * @param status
     *
     * @return ResultType
     */
    @:native("tcIsFanControlEnabled")
    extern public static function tcIsFanControlEnabled(status:Pointer<Bool>):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param skinTemp
     *
     * @return ResultType
     */
    @:native("tcGetSkinTemperatureMilliC")
    extern public static function tcGetSkinTemperatureMilliC(skinTemp:Pointer<Int32>):ResultType;
}
