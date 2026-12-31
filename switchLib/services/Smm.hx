// smm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * TipcService structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TipcService")
@:structAccess
extern class TipcService {
    /**
     * session
     */
    @:native("session")
    extern public var session:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Smm {
    /**
     * Initialize sm:m.
     *
     * @return ResultType
     */
    @:native("smManagerInitialize")
    extern public static function smManagerInitialize():ResultType;

    /**
     * Exit sm:m.
     */
    @:native("smManagerExit")
    extern public static function smManagerExit():Void;

    /**
     * @param pid
     * @param acid_sac
     * @param acid_sac_size
     * @param aci0_sac
     * @param aci0_sac_size
     *
     * @return ResultType
     */
    @:native("smManagerRegisterProcess")
    extern public static function smManagerRegisterProcess(pid:UInt64, acid_sac:ConstPointer<CppVoid>, acid_sac_size:SizeT, aci0_sac:ConstPointer<CppVoid>, aci0_sac_size:SizeT):ResultType;

    /**
     * @param pid
     *
     * @return ResultType
     */
    @:native("smManagerUnregisterProcess")
    extern public static function smManagerUnregisterProcess(pid:UInt64):ResultType;

    /**
     * Initialize sm:m exclusively for tipc (requires <12.0.0 and non-Atmosphere).
     *
     * @return ResultType
     */
    @:native("smManagerCmifInitialize")
    extern public static function smManagerCmifInitialize():ResultType;

    /**
     * Exit sm:m exclusively for tipc (requires <12.0.0 and non-Atmosphere).
     */
    @:native("smManagerCmifExit")
    extern public static function smManagerCmifExit():Void;

    /**
     * Gets the Service object for the actual sm:m service session (requires <12.0.0 and
     * non-Atmosphere).
     *
     * @return Pointer<Service>
     */
    @:native("smManagerCmifGetServiceSession")
    extern public static function smManagerCmifGetServiceSession():Pointer<Service>;

    /**
     * @param pid
     * @param acid_sac
     * @param acid_sac_size
     * @param aci0_sac
     * @param aci0_sac_size
     *
     * @return ResultType
     */
    @:native("smManagerCmifRegisterProcess")
    extern public static function smManagerCmifRegisterProcess(pid:UInt64, acid_sac:ConstPointer<CppVoid>, acid_sac_size:SizeT, aci0_sac:ConstPointer<CppVoid>, aci0_sac_size:SizeT):ResultType;

    /**
     * @param pid
     *
     * @return ResultType
     */
    @:native("smManagerCmifUnregisterProcess")
    extern public static function smManagerCmifUnregisterProcess(pid:UInt64):ResultType;

    /**
     * Initialize sm:m exclusively for tipc (requires 12.0.0+ or Atmosphere).
     *
     * @return ResultType
     */
    @:native("smManagerTipcInitialize")
    extern public static function smManagerTipcInitialize():ResultType;

    /**
     * Exit sm:m exclusively for tipc (requires 12.0.0+ or Atmosphere).
     */
    @:native("smManagerTipcExit")
    extern public static function smManagerTipcExit():Void;

    /**
     * Gets the TipcService object for the actual sm:m service session (requires 12.0.0+ or
     * Atmosphere).
     *
     * @return Pointer<TipcService>
     */
    @:native("smManagerTipcGetServiceSession")
    extern public static function smManagerTipcGetServiceSession():Pointer<TipcService>;

    /**
     * @param pid
     * @param acid_sac
     * @param acid_sac_size
     * @param aci0_sac
     * @param aci0_sac_size
     *
     * @return ResultType
     */
    @:native("smManagerTipcRegisterProcess")
    extern public static function smManagerTipcRegisterProcess(pid:UInt64, acid_sac:ConstPointer<CppVoid>, acid_sac_size:SizeT, aci0_sac:ConstPointer<CppVoid>, aci0_sac_size:SizeT):ResultType;

    /**
     * @param pid
     *
     * @return ResultType
     */
    @:native("smManagerTipcUnregisterProcess")
    extern public static function smManagerTipcUnregisterProcess(pid:UInt64):ResultType;
}
