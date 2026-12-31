// spsm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Spsm {
    /**
     * Initialize spsm.
     *
     * @return ResultType
     */
    @:native("spsmInitialize")
    extern public static function spsmInitialize():ResultType;

    /**
     * Exit spsm.
     */
    @:native("spsmExit")
    extern public static function spsmExit():Void;

    /**
     * Gets the Service object for the actual spsm service session.
     *
     * @return Pointer<Service>
     */
    @:native("spsmGetServiceSession")
    extern public static function spsmGetServiceSession():Pointer<Service>;

    /**
     * @param reboot
     *
     * @return ResultType
     */
    @:native("spsmShutdown")
    extern public static function spsmShutdown(reboot:Bool):ResultType;

    /**
     * @return ResultType
     */
    @:native("spsmPutErrorState")
    extern public static function spsmPutErrorState():ResultType;
}
