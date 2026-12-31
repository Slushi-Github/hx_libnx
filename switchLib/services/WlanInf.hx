// wlaninf.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * WLAN State.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WlanInfState")
extern class WlanInfState {
    /**
     * WLAN is disabled or enabled and not connected.
     */
    @:native("WlanInfState_NotConnected")
    extern public static var WlanInfState_NotConnected(default, never):Int;

    /**
     * WLAN is connecting.
     */
    @:native("WlanInfState_Connecting")
    extern public static var WlanInfState_Connecting(default, never):Int;

    /**
     * WLAN is connected.
     */
    @:native("WlanInfState_Connected")
    extern public static var WlanInfState_Connected(default, never):Int;
}

/**
 * @author natinusala, yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class WlanInf {
    /**
     * [1.0.0-14.1.2] Initialize wlan:inf.
     *
     * @return ResultType
     */
    @:native("wlaninfInitialize")
    extern public static function wlaninfInitialize():ResultType;

    /**
     * Exit wlan:inf.
     */
    @:native("wlaninfExit")
    extern public static function wlaninfExit():Void;

    /**
     * Gets the Service object for the actual wlan:inf service session.
     *
     * @return Pointer<Service>
     */
    @:native("wlaninfGetServiceSession")
    extern public static function wlaninfGetServiceSession():Pointer<Service>;

    /**
     * Gets WlanInfState.
     *
     * @param out
     *
     * @see switchLib.services.WlanInfState
     *
     * @return ResultType
     */
    @:native("wlaninfGetState")
    extern public static function wlaninfGetState(out:Pointer<WlanInfState>):ResultType;

    /**
     * Value goes from -30 (really good signal) to -90 (barely enough to stay connected)
     * on a logarithmic scale
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("wlaninfGetRSSI")
    extern public static function wlaninfGetRSSI(out:Pointer<Int32>):ResultType;
}
