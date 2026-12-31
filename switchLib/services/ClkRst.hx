// clkrst.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.services.Pcv;

/**
 * @author p-sam
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class ClkRst {
    /**
     * Initialize clkrst. Only available on [8.0.0+].
     *
     * @return ResultType
     */
    @:native("clkrstInitialize")
    extern public static function clkrstInitialize():ResultType;

    /**
     * Exit clkrst.
     */
    @:native("clkrstExit")
    extern public static function clkrstExit():Void;

    /**
     * Gets the Service object for the actual clkrst service session.
     *
     * @return Pointer<Service>
     */
    @:native("clkrstGetServiceSession")
    extern public static function clkrstGetServiceSession():Pointer<Service>;

    /**
     * Opens a ClkrstSession for the requested PcvModuleId, unk is set to 3 in official sysmodules.
     *
     * @param session_out
     * @param module_id
     * @param unk
     *
     * @return ResultType
     */
    @:native("clkrstOpenSession")
    extern public static function clkrstOpenSession(session_out:Pointer<ClkrstSession>, module_id:Int, unk:UInt32):ResultType;

    /**
     * @param session
     */
    @:native("clkrstCloseSession")
    extern public static function clkrstCloseSession(session:Pointer<ClkrstSession>):Void;

    /**
     * @param session
     * @param hz
     *
     * @return ResultType
     */
    @:native("clkrstSetClockRate")
    extern public static function clkrstSetClockRate(session:Pointer<ClkrstSession>, hz:UInt32):ResultType;

    /**
     * @param session
     * @param out_hz
     *
     * @return ResultType
     */
    @:native("clkrstGetClockRate")
    extern public static function clkrstGetClockRate(session:Pointer<ClkrstSession>, out_hz:Pointer<UInt32>):ResultType;

    /**
     * @param session
     * @param rates
     * @param max_count
     * @param out_type
     * @param out_count
     *
     * @return ResultType
     */
    @:native("clkrstGetPossibleClockRates")
    extern public static function clkrstGetPossibleClockRates(session:Pointer<ClkrstSession>, rates:Pointer<UInt32>, max_count:Int32, out_type:Pointer<PcvClockRatesListType>, out_count:Pointer<Int32>):ResultType;
}

/**
 * ClkrstSession structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ClkrstSession")
@:structAccess
extern class ClkrstSession {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
