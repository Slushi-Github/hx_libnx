// fspr.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.services.Ncm;

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class FsPr {
    /**
     * Initialize fsp-pr.
     *
     * @return ResultType
     */
    @:native("fsprInitialize")
    extern public static function fsprInitialize():ResultType;

    /**
     * Exit fsp-pr.
     */
    @:native("fsprExit")
    extern public static function fsprExit():Void;

    /**
     * Gets the Service object for the actual fsp-pr service session.
     *
     * @return Pointer<Service>
     */
    @:native("fsprGetServiceSession")
    extern public static function fsprGetServiceSession():Pointer<Service>;

    /**
     * @param pid
     * @param tid
     * @param sid
     * @param fs_access_header
     * @param fah_size
     * @param fs_access_control
     * @param fac_size
     * @param fs_access_control_restriction_mode
     *
     * @return ResultType
     */
    @:native("fsprRegisterProgram")
    extern public static function fsprRegisterProgram(pid:UInt64, tid:UInt64, sid:NcmStorageId, fs_access_header:ConstPointer<CppVoid>, fah_size:SizeT, fs_access_control:ConstPointer<CppVoid>, fac_size:SizeT, fs_access_control_restriction_mode:UInt8):ResultType;

    /**
     * @param pid
     *
     * @return ResultType
     */
    @:native("fsprUnregisterProgram")
    extern public static function fsprUnregisterProgram(pid:UInt64):ResultType;

    /**
     * @return ResultType
     */
    @:native("fsprSetCurrentProcess")
    extern public static function fsprSetCurrentProcess():ResultType;

    /**
     * @param enabled
     *
     * @return ResultType
     */
    @:native("fsprSetEnabledProgramVerification")
    extern public static function fsprSetEnabledProgramVerification(enabled:Bool):ResultType;
}
