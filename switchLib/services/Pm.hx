// pm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;
import switchLib.services.Ncm;

/**
 * LaunchFlag
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PmLaunchFlag")
extern class PmLaunchFlag {
    /**
     * PmLaunchFlag None
     */
    @:native("PmLaunchFlag_None")
    extern public static var PmLaunchFlag_None(default, never):Int;

    /**
     * PmLaunchFlag SignalOnExit
     */
    @:native("PmLaunchFlag_SignalOnExit")
    extern public static var PmLaunchFlag_SignalOnExit(default, never):Int;

    /**
     * PmLaunchFlag SignalOnStart
     */
    @:native("PmLaunchFlag_SignalOnStart")
    extern public static var PmLaunchFlag_SignalOnStart(default, never):Int;

    /**
     * PmLaunchFlag SignalOnCrash
     */
    @:native("PmLaunchFlag_SignalOnCrash")
    extern public static var PmLaunchFlag_SignalOnCrash(default, never):Int;

    /**
     * PmLaunchFlag SignalOnDebug
     */
    @:native("PmLaunchFlag_SignalOnDebug")
    extern public static var PmLaunchFlag_SignalOnDebug(default, never):Int;

    /**
     * PmLaunchFlag StartSuspended
     */
    @:native("PmLaunchFlag_StartSuspended")
    extern public static var PmLaunchFlag_StartSuspended(default, never):Int;

    /**
     * PmLaunchFlag DisableAslr
     */
    @:native("PmLaunchFlag_DisableAslr")
    extern public static var PmLaunchFlag_DisableAslr(default, never):Int;

    /**
     * PmLaunchFlagOld SignalOnExit
     */
    @:native("PmLaunchFlagOld_SignalOnExit")
    extern public static var PmLaunchFlagOld_SignalOnExit(default, never):Int;

    /**
     * PmLaunchFlagOld StartSuspended
     */
    @:native("PmLaunchFlagOld_StartSuspended")
    extern public static var PmLaunchFlagOld_StartSuspended(default, never):Int;

    /**
     * PmLaunchFlagOld SignalOnCrash
     */
    @:native("PmLaunchFlagOld_SignalOnCrash")
    extern public static var PmLaunchFlagOld_SignalOnCrash(default, never):Int;

    /**
     * PmLaunchFlagOld DisableAslr
     */
    @:native("PmLaunchFlagOld_DisableAslr")
    extern public static var PmLaunchFlagOld_DisableAslr(default, never):Int;

    /**
     * PmLaunchFlagOld SignalOnDebug
     */
    @:native("PmLaunchFlagOld_SignalOnDebug")
    extern public static var PmLaunchFlagOld_SignalOnDebug(default, never):Int;

    /**
     * PmLaunchFlagOld SignalOnStart
     */
    @:native("PmLaunchFlagOld_SignalOnStart")
    extern public static var PmLaunchFlagOld_SignalOnStart(default, never):Int;
}

/**
 * ProcessEvent
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PmProcessEvent")
extern class PmProcessEvent {
    /**
     * PmProcessEvent None
     */
    @:native("PmProcessEvent_None")
    extern public static var PmProcessEvent_None(default, never):Int;

    /**
     * PmProcessEvent Exit
     */
    @:native("PmProcessEvent_Exit")
    extern public static var PmProcessEvent_Exit(default, never):Int;

    /**
     * PmProcessEvent Start
     */
    @:native("PmProcessEvent_Start")
    extern public static var PmProcessEvent_Start(default, never):Int;

    /**
     * PmProcessEvent Crash
     */
    @:native("PmProcessEvent_Crash")
    extern public static var PmProcessEvent_Crash(default, never):Int;

    /**
     * PmProcessEvent DebugStart
     */
    @:native("PmProcessEvent_DebugStart")
    extern public static var PmProcessEvent_DebugStart(default, never):Int;

    /**
     * PmProcessEvent DebugBreak
     */
    @:native("PmProcessEvent_DebugBreak")
    extern public static var PmProcessEvent_DebugBreak(default, never):Int;
}

/**
 * BootMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PmBootMode")
extern class PmBootMode {
    /**
     * Normal
     */
    @:native("PmBootMode_Normal")
    extern public static var PmBootMode_Normal(default, never):Int;

    /**
     * Maintenance
     */
    @:native("PmBootMode_Maintenance")
    extern public static var PmBootMode_Maintenance(default, never):Int;

    /**
     * SafeMode
     */
    @:native("PmBootMode_SafeMode")
    extern public static var PmBootMode_SafeMode(default, never):Int;
}

/**
 * ProcessEventInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PmProcessEventInfo")
@:structAccess
extern class PmProcessEventInfo {
    /**
     * event
     */
    @:native("event")
    extern public var event:Int;

    /**
     * process_id
     */
    @:native("process_id")
    extern public var process_id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ResourceLimitValues
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PmResourceLimitValues")
@:structAccess
extern class PmResourceLimitValues {
    /**
     * physical_memory
     */
    @:native("physical_memory")
    extern public var physical_memory:UInt64;

    /**
     * thread_count
     */
    @:native("thread_count")
    extern public var thread_count:UInt32;
    @:native("event_count")
    extern public var event_count:UInt32;

    /**
     * transfer_memory_count
     */
    @:native("transfer_memory_count")
    extern public var transfer_memory_count:UInt32;

    /**
     * session_count
     */
    @:native("session_count")
    extern public var session_count:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author plutoo
 * @author yellows8
 * @author mdbell
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Pm {
    /**
     * Exit pm:bm.
     */
    @:native("pmbmExit")
    extern public static function pmbmExit():Void;

    /**
     * Gets the PmBootMode.
     *
     * @param out PmBootMode
     *
     * @see switchLib.services.PmBootMode
     *
     * @return ResultType
     */
    @:native("pmbmGetBootMode")
    extern public static function pmbmGetBootMode(out:Pointer<PmBootMode>):ResultType;

    /**
     * Gets the Service object for the actual pm:bm service session.
     *
     * @return Pointer<Service>
     */
    @:native("pmbmGetServiceSession")
    extern public static function pmbmGetServiceSession():Pointer<Service>;

    /**
     * Initialize pm:bm.
     *
     * @return ResultType
     */
    @:native("pmbmInitialize")
    extern public static function pmbmInitialize():ResultType;

    /**
     * Sets the PmBootMode to ::PmBootMode_Maintenance.
     *
     * @see switchLib.services.PmBootMode
     *
     * @return ResultType
     */
    @:native("pmbmSetMaintenanceBoot")
    extern public static function pmbmSetMaintenanceBoot():ResultType;

    /**
     * @param which
     *
     * @return ResultType
     */
    @:native("pmdmntClearHook")
    extern public static function pmdmntClearHook(which:UInt32):ResultType;

    /**
     * Exit pm:dmnt.
     */
    @:native("pmdmntExit")
    extern public static function pmdmntExit():Void;

    /**
     * @param pid_out
     *
     * @return ResultType
     */
    @:native("pmdmntGetApplicationProcessId")
    extern public static function pmdmntGetApplicationProcessId(pid_out:Pointer<UInt64>):ResultType;

    /**
     * @param out_count
     * @param out_pids
     * @param max_pids
     *
     * @return ResultType
     */
    @:native("pmdmntGetJitDebugProcessIdList")
    extern public static function pmdmntGetJitDebugProcessIdList(out_count:Pointer<UInt32>, out_pids:Pointer<UInt64>, max_pids:SizeT):ResultType;

    /**
     * @param pid_out
     * @param program_id
     *
     * @return ResultType
     */
    @:native("pmdmntGetProcessId")
    extern public static function pmdmntGetProcessId(pid_out:Pointer<UInt64>, program_id:UInt64):ResultType;

    /**
     * @param program_id_out
     * @param pid
     *
     * @return ResultType
     */
    @:native("pmdmntGetProgramId")
    extern public static function pmdmntGetProgramId(program_id_out:Pointer<UInt64>, pid:UInt64):ResultType;

    /**
     * Gets the Service object for the actual pm:dmnt service session.
     *
     * @return Pointer<Service>
     */
    @:native("pmdmntGetServiceSession")
    extern public static function pmdmntGetServiceSession():Pointer<Service>;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("pmdmntHookToCreateApplicationProcess")
    extern public static function pmdmntHookToCreateApplicationProcess(out:Pointer<Event>):ResultType;

    /**
     * @param out
     * @param program_id
     *
     * @return ResultType
     */
    @:native("pmdmntHookToCreateProcess")
    extern public static function pmdmntHookToCreateProcess(out:Pointer<Event>, program_id:UInt64):ResultType;

    /**
     * Initialize pm:dmnt.
     *
     * @return ResultType
     */
    @:native("pmdmntInitialize")
    extern public static function pmdmntInitialize():ResultType;

    /**
     * @param pid
     *
     * @return ResultType
     */
    @:native("pmdmntStartProcess")
    extern public static function pmdmntStartProcess(pid:UInt64):ResultType;

    /**
     * Exit pm:info.
     */
    @:native("pminfoExit")
    extern public static function pminfoExit():Void;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("pminfoGetAppletCurrentResourceLimitValues")
    extern public static function pminfoGetAppletCurrentResourceLimitValues(out:Pointer<PmResourceLimitValues>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("pminfoGetAppletPeakResourceLimitValues")
    extern public static function pminfoGetAppletPeakResourceLimitValues(out:Pointer<PmResourceLimitValues>):ResultType;

    /**
     * @param program_id_out
     * @param pid
     *
     * @return ResultType
     */
    @:native("pminfoGetProgramId")
    extern public static function pminfoGetProgramId(program_id_out:Pointer<UInt64>, pid:UInt64):ResultType;

    /**
     * Gets the Service object for the actual pm:info service session.
     *
     * @return Pointer<Service>
     */
    @:native("pminfoGetServiceSession")
    extern public static function pminfoGetServiceSession():Pointer<Service>;

    /**
     * Initialize pm:info.
     *
     * @return ResultType
     */
    @:native("pminfoInitialize")
    extern public static function pminfoInitialize():ResultType;

    /**
     * @return ResultType
     */
    @:native("pmshellBoostApplicationThreadResourceLimit")
    extern public static function pmshellBoostApplicationThreadResourceLimit():ResultType;

    /**
     * @param boost_size
     *
     * @return ResultType
     */
    @:native("pmshellBoostSystemMemoryResourceLimit")
    extern public static function pmshellBoostSystemMemoryResourceLimit(boost_size:UInt64):ResultType;

    /**
     * @return ResultType
     */
    @:native("pmshellBoostSystemThreadResourceLimit")
    extern public static function pmshellBoostSystemThreadResourceLimit():ResultType;

    /**
     * @param pid
     *
     * @return ResultType
     */
    @:native("pmshellCleanupProcess")
    extern public static function pmshellCleanupProcess(pid:UInt64):ResultType;

    /**
     * @param pid
     *
     * @return ResultType
     */
    @:native("pmshellClearJitDebugOccured")
    extern public static function pmshellClearJitDebugOccured(pid:UInt64):ResultType;

    /**
     * Exit pm:shell.
     */
    @:native("pmshellExit")
    extern public static function pmshellExit():Void;

    /**
     * @param pid_out
     *
     * @return ResultType
     */
    @:native("pmshellGetApplicationProcessIdForShell")
    extern public static function pmshellGetApplicationProcessIdForShell(pid_out:Pointer<UInt64>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("pmshellGetProcessEventHandle")
    extern public static function pmshellGetProcessEventHandle(out:Pointer<Event>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("pmshellGetProcessEventInfo")
    extern public static function pmshellGetProcessEventInfo(out:Pointer<PmProcessEventInfo>):ResultType;

    /**
     * @param pid_out
     * @param program_id
     *
     * @return ResultType
     */
    @:native("pmshellGetProcessId")
    extern public static function pmshellGetProcessId(pid_out:Pointer<UInt64>, program_id:UInt64):ResultType;

    /**
     * Gets the Service object for the actual pm:shell service session.
     *
     * @return Pointer<Service>
     */
    @:native("pmshellGetServiceSession")
    extern public static function pmshellGetServiceSession():Pointer<Service>;

    /**
     * Initialize pm:shell.
     *
     * @return ResultType
     */
    @:native("pmshellInitialize")
    extern public static function pmshellInitialize():ResultType;

    /**
     * @param launch_flags
     * @param location
     * @param pid
     *
     * @return ResultType
     */
    @:native("pmshellLaunchProgram")
    extern public static function pmshellLaunchProgram(launch_flags:UInt32, location:ConstPointer<NcmProgramLocation>, pid:Pointer<UInt64>):ResultType;

    /**
     * @return ResultType
     */
    @:native("pmshellNotifyBootFinished")
    extern public static function pmshellNotifyBootFinished():ResultType;

    /**
     * @param processID
     *
     * @return ResultType
     */
    @:native("pmshellTerminateProcess")
    extern public static function pmshellTerminateProcess(processID:UInt64):ResultType;

    /**
     * @param program_id
     *
     * @return ResultType
     */
    @:native("pmshellTerminateProgram")
    extern public static function pmshellTerminateProgram(program_id:UInt64):ResultType;
}
