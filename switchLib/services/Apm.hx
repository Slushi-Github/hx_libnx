// apm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * PerformanceMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ApmPerformanceMode")
extern class ApmPerformanceMode {
    /**
     * Invalid
     */
    @:native("ApmPerformanceMode_Invalid")
    extern public static var ApmPerformanceMode_Invalid(default, never):Int;

    /**
     * Normal
     */
    @:native("ApmPerformanceMode_Normal")
    extern public static var ApmPerformanceMode_Normal(default, never):Int;

    /**
     * Boost
     */
    @:native("ApmPerformanceMode_Boost")
    extern public static var ApmPerformanceMode_Boost(default, never):Int;
}

/**
 * CpuBoostMode. With appletSetCpuBoostMode, only values 0/1 are available. This allows using higher
 * clock rates.
 *
 * @see switchLib.services.Applet.appletSetCpuBoostMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ApmCpuBoostMode")
extern class ApmCpuBoostMode {
    /**
     * Default, boost-mode disabled.
     */
    @:native("ApmCpuBoostMode_Normal")
    extern public static var ApmCpuBoostMode_Normal(default, never):Int;

    /**
     * Boost CPU. Additionally, throttle GPU to minimum. Use performance configurations 0x92220009
     * (Docked) and 0x9222000A (Handheld), or 0x9222000B and 0x9222000C.
     */
    @:native("ApmCpuBoostMode_FastLoad")
    extern public static var ApmCpuBoostMode_FastLoad(default, never):Int;

    /**
     * Conserve power. Only throttle GPU to minimum. Use performance configurations 0x9222000B and
     * 0x9222000C.
     */
    @:native("ApmCpuBoostMode_Type2")
    extern public static var ApmCpuBoostMode_Type2(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Apm {
    /**
     * Exit apm. Used automatically by appletExit with AppletType_Application.
     *
     * @see switchLib.services.Applet.appletExit
     */
    @:native("apmExit")
    extern public static function apmExit():Void;

    /**
     * Gets the PerformanceConfiguration for the specified PerformanceMode.
     *
     * @param PerformanceMode ApmPerformanceMode
     * @param PerformanceConfiguration PerformanceConfiguration
     *
     * @see switchLib.services.ApmPerformanceMode
     *
     * @return ResultType
     */
    @:native("apmGetPerformanceConfiguration")
    extern public static function apmGetPerformanceConfiguration(PerformanceMode:Int, PerformanceConfiguration:Pointer<UInt32>):ResultType;

    /**
     * Gets the current ApmPerformanceMode.
     *
     * @param out_performanceMode ApmPerformanceMode
     *
     * @return ResultType
     */
    @:native("apmGetPerformanceMode")
    extern public static function apmGetPerformanceMode(out_performanceMode:Pointer<ApmPerformanceMode>):ResultType;

    /**
     * Gets the Service object for the actual apm service session.
     *
     * @return Pointer<Service>
     */
    @:native("apmGetServiceSession")
    extern public static function apmGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for ISession.
     *
     * @return Pointer<Service>
     */
    @:native("apmGetServiceSession_Session")
    extern public static function apmGetServiceSession_Session():Pointer<Service>;

    /**
     * Initialize apm. Used automatically by appletInitialize with AppletType_Application.
     *
     * @see switchLib.services.Applet.appletInitialize
     *
     * @return ResultType
     */
    @:native("apmInitialize")
    extern public static function apmInitialize():ResultType;

    /**
     * Sets the PerformanceConfiguration for the specified PerformanceMode.
     *
     * @param PerformanceMode ApmPerformanceMode
     * @param PerformanceConfiguration PerformanceConfiguration
     *
     * @see switchLib.services.ApmPerformanceMode
     *
     * @return ResultType
     */
    @:native("apmSetPerformanceConfiguration")
    extern public static function apmSetPerformanceConfiguration(PerformanceMode:Int, PerformanceConfiguration:UInt32):ResultType;
}
