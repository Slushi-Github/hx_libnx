// pgl.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;
import switchLib.services.Smm;
import switchLib.services.Ncm;
import switchLib.services.Pm;

/**
 * LaunchFlag
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PglLaunchFlag")
extern class PglLaunchFlag {
    /**
     * PglLaunchFlag None
     */
    @:native("PglLaunchFlag_None")
    extern public static var PglLaunchFlag_None(default, never):Int;

    /**
     * PglLaunchFlag EnableDetailedCrashReport
     */
    @:native("PglLaunchFlag_EnableDetailedCrashReport")
    extern public static var PglLaunchFlag_EnableDetailedCrashReport(default, never):Int;

    /**
     * PglLaunchFlag EnableCrashReportScreenShotForProduction
     */
    @:native("PglLaunchFlag_EnableCrashReportScreenShotForProduction")
    extern public static var PglLaunchFlag_EnableCrashReportScreenShotForProduction(default, never):Int;

    /**
     * PglLaunchFlag EnableCrashReportScreenShotForDevelop
     */
    @:native("PglLaunchFlag_EnableCrashReportScreenShotForDevelop")
    extern public static var PglLaunchFlag_EnableCrashReportScreenShotForDevelop(default, never):Int;
}

/**
 * SnapShotDumpType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PglSnapShotDumpType")
extern class PglSnapShotDumpType {
    /**
     * PglSnapShotDumpType None
     */
    @:native("PglSnapShotDumpType_None")
    extern public static var PglSnapShotDumpType_None(default, never):Int;

    /**
     * PglSnapShotDumpType Auto
     */
    @:native("PglSnapShotDumpType_Auto")
    extern public static var PglSnapShotDumpType_Auto(default, never):Int;

    /**
     * PglSnapShotDumpType Full
     */
    @:native("PglSnapShotDumpType_Full")
    extern public static var PglSnapShotDumpType_Full(default, never):Int;
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Pgl {
    /**
     * Initialize pgl.
     *
     * @return ResultType
     */
    @:native("pglInitialize")
    extern public static function pglInitialize():ResultType;

    /**
     * Exit pgl.
     */
    @:native("pglExit")
    extern public static function pglExit():Void;

    /**
     * Gets the Service object for the actual pgl service session. Requires < 12.0.0
     *
     * @return Pointer<Service>
     */
    @:native("pglGetServiceSessionCmif")
    extern public static function pglGetServiceSessionCmif():Pointer<Service>;

    /**
     * Gets the TipcService object for the actual pgl service session. Requires 12.0.0+
     *
     * @return Pointer<TipcService>
     */
    @:native("pglGetServiceSessionTipc")
    extern public static function pglGetServiceSessionTipc():Pointer<TipcService>;

    /**
     * @param out_pid
     * @param loc
     * @param pm_launch_flags
     * @param pgl_launch_flags
     *
     * @return ResultType
     */
    @:native("pglLaunchProgram")
    extern public static function pglLaunchProgram(out_pid:Pointer<UInt64>, loc:ConstPointer<NcmProgramLocation>, pm_launch_flags:UInt32, pgl_launch_flags:UInt8):ResultType;

    /**
     * @param pid
     *
     * @return ResultType
     */
    @:native("pglTerminateProcess")
    extern public static function pglTerminateProcess(pid:UInt64):ResultType;

    /**
     * @param out_pid
     * @param content_path
     * @param pm_launch_flags
     *
     * @return ResultType
     */
    @:native("pglLaunchProgramFromHost")
    extern public static function pglLaunchProgramFromHost(out_pid:Pointer<UInt64>, content_path:ConstCharStar, pm_launch_flags:UInt32):ResultType;

    /**
     * @param out
     * @param content_path
     *
     * @return ResultType
     */
    @:native("pglGetHostContentMetaInfo")
    extern public static function pglGetHostContentMetaInfo(out:Pointer<PglContentMetaInfo>, content_path:ConstCharStar):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("pglGetApplicationProcessId")
    extern public static function pglGetApplicationProcessId(out:Pointer<UInt64>):ResultType;

    /**
     * @param size
     *
     * @return ResultType
     */
    @:native("pglBoostSystemMemoryResourceLimit")
    extern public static function pglBoostSystemMemoryResourceLimit(size:UInt64):ResultType;

    /**
     * @param out
     * @param pid
     *
     * @return ResultType
     */
    @:native("pglIsProcessTracked")
    extern public static function pglIsProcessTracked(out:Pointer<Bool>, pid:UInt64):ResultType;

    /**
     * @param en
     *
     * @return ResultType
     */
    @:native("pglEnableApplicationCrashReport")
    extern public static function pglEnableApplicationCrashReport(en:Bool):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("pglIsApplicationCrashReportEnabled")
    extern public static function pglIsApplicationCrashReportEnabled(out:Pointer<Bool>):ResultType;

    /**
     * @param en
     *
     * @return ResultType
     */
    @:native("pglEnableApplicationAllThreadDumpOnCrash")
    extern public static function pglEnableApplicationAllThreadDumpOnCrash(en:Bool):ResultType;

    /**
     * @param dump_type
     * @param arg
     *
     * @return ResultType
     */
    @:native("pglTriggerApplicationSnapShotDumper")
    extern public static function pglTriggerApplicationSnapShotDumper(dump_type:Int, arg:ConstCharStar):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("pglGetEventObserver")
    extern public static function pglGetEventObserver(out:Pointer<PglEventObserver>):ResultType;

    /**
     * @param observer
     * @param out
     *
     * @return ResultType
     */
    @:native("pglEventObserverGetProcessEvent")
    extern public static function pglEventObserverGetProcessEvent(observer:Pointer<PglEventObserver>, out:Pointer<Event>):ResultType;

    /**
     * @param observer
     * @param out
     *
     * @return ResultType
     */
    @:native("pglEventObserverGetProcessEventInfo")
    extern public static function pglEventObserverGetProcessEventInfo(observer:Pointer<PglEventObserver>, out:Pointer<PmProcessEventInfo>):ResultType;

    /**
     * @param observer
     */
    @:native("pglEventObserverClose")
    extern public static function pglEventObserverClose(observer:Pointer<PglEventObserver>):Void;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PglContentMetaInfo")
@:structAccess
extern class PglContentMetaInfo {
    /**
     * Program Id
     */
    @:native("id")
    extern public var id:UInt64;

    /**
     * Version
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * NcmContentType
     */
    @:native("content_type")
    extern public var content_type:UInt8;

    /**
     * Id Offset
     */
    @:native("id_offset")
    extern public var id_offset:UInt8;

    /**
     * Padding
     */
    @:native("reserved_0E")
    extern public var reserved_0E:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PglEventObserver structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PglEventObserver")
@:structAccess
extern class PglEventObserver {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
