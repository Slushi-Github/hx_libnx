// ts.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * Location
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TsLocation")
extern class TsLocation {
    /**
     * TMP451 Internal: PCB
     */
    @:native("TsLocation_Internal")
    extern public static var TsLocation_Internal(default, never):Int;

    /**
     * TMP451 External: SoC
     */
    @:native("TsLocation_External")
    extern public static var TsLocation_External(default, never):Int;
}

/**
 * TsDeviceCode structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TsDeviceCode")
extern class TsDeviceCode {
    /**
     * TsDeviceCode LocationInternal
     */
    @:native("TsDeviceCode_LocationInternal")
    extern public static var TsDeviceCode_LocationInternal(default, never):Int;

    /**
     * TsDeviceCode LocationExternal
     */
    @:native("TsDeviceCode_LocationExternal")
    extern public static var TsDeviceCode_LocationExternal(default, never):Int;
}

/**
 * TsSession structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TsSession")
@:structAccess
extern class TsSession {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Ts {
    /**
     * Exit ts.
     */
    @:native("tsExit")
    extern public static function tsExit():Void;

    /**
     * Gets the Service for ts.
     *
     * @return Pointer<Service>
     */
    @:native("tsGetServiceSession")
    extern public static function tsGetServiceSession():Pointer<Service>;

    /**
     * Gets the temperature for the specified TsLocation.
     *
     * @param location TsLocation
     * @param temperature Output temperature in Celsius.
     *
     * @see switchLib.services.TsLocation
     *
     * @return ResultType
     */
    @:native("tsGetTemperature")
    extern public static function tsGetTemperature(location:Int, temperature:Pointer<Int32>):ResultType;

    /**
     * Gets the temperature for the specified TsLocation, in MilliC. [1.0.0-13.2.1]
     *
     * @param location TsLocation
     * @param temperature Output temperature in MilliC.
     *
     * @see switchLib.services.TsLocation
     *
     * @return ResultType
     */
    @:native("tsGetTemperatureMilliC")
    extern public static function tsGetTemperatureMilliC(location:Int, temperature:Pointer<Int32>):ResultType;

    /**
     * Gets the min/max temperature for the specified TsLocation.
     *
     * @param location TsLocation
     * @param min_temperature Output minimum temperature in Celsius.
     * @param max_temperature Output maximum temperature in Celsius.
     *
     * @see switchLib.services.TsLocation
     *
     * @return ResultType
     */
    @:native("tsGetTemperatureRange")
    extern public static function tsGetTemperatureRange(location:Int, min_temperature:Pointer<Int32>, max_temperature:Pointer<Int32>):ResultType;

    /**
     * Initialize ts.
     *
     * @return ResultType
     */
    @:native("tsInitialize")
    extern public static function tsInitialize():ResultType;

    /**
     * @param s
     * @param device_code
     *
     * @return ResultType
     */
    @:native("tsOpenSession")
    extern public static function tsOpenSession(s:Pointer<TsSession>, device_code:UInt32):ResultType;

    /**
     * @param s
     */
    @:native("tsSessionClose")
    extern public static function tsSessionClose(s:Pointer<TsSession>):Void;

    /**
     * @param s
     * @param temperature
     *
     * @return ResultType
     */
    @:native("tsSessionGetTemperature")
    extern public static function tsSessionGetTemperature(s:Pointer<TsSession>, temperature:Pointer<Float>):ResultType;
}
