// bpc.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * BpcSleepButtonState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BpcSleepButtonState")
extern class BpcSleepButtonState {
    /**
     * BpcSleepButtonState Held
     */
    @:native("BpcSleepButtonState_Held")
    extern public static var BpcSleepButtonState_Held(default, never):Int;

    /**
     * BpcSleepButtonState Released
     */
    @:native("BpcSleepButtonState_Released")
    extern public static var BpcSleepButtonState_Released(default, never):Int;
}

/**
 * @author XorTroll, SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Bpc {
    /**
     * Initialize bpc.
     *
     * @return ResultType
     */
    @:native("bpcInitialize")
    extern public static function bpcInitialize():ResultType;

    /**
     * Exit bpc.
     */
    @:native("bpcExit")
    extern public static function bpcExit():Void;

    /**
     * Gets the Service object for the actual bpc service session.
     *
     * @return Pointer<Service>
     */
    @:native("bpcGetServiceSession")
    extern public static function bpcGetServiceSession():Pointer<Service>;

    /**
     * @return ResultType
     */
    @:native("bpcShutdownSystem")
    extern public static function bpcShutdownSystem():ResultType;

    /**
     * @return ResultType
     */
    @:native("bpcRebootSystem")
    extern public static function bpcRebootSystem():ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("bpcGetSleepButtonState")
    extern public static function bpcGetSleepButtonState(out:Pointer<BpcSleepButtonState>):ResultType;

    /**
     * @param out_is_pushed
     *
     * @return ResultType
     */
    @:native("bpcGetPowerButton")
    extern public static function bpcGetPowerButton(out_is_pushed:Pointer<Bool>):ResultType;
}
