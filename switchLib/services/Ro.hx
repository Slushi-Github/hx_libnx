// ro.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.runtime.*;
import switchLib.sf.*;
import switchLib.services.Ldr;

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Ro {
    /**
     * Initialize ldr:ro.
     *
     * @return ResultType
     */
    @:native("ldrRoInitialize")
    extern public static function ldrRoInitialize():ResultType;

    /**
     * Exit ldr:ro.
     */
    @:native("ldrRoExit")
    extern public static function ldrRoExit():Void;

    /**
     * Gets the Service object for the actual ldr:ro service session.
     *
     * @return Pointer<Service>
     */
    @:native("ldrRoGetServiceSession")
    extern public static function ldrRoGetServiceSession():Pointer<Service>;

    /**
     * Initialize ro:1. Only available with [7.0.0+].
     *
     * @return ResultType
     */
    @:native("ro1Initialize")
    extern public static function ro1Initialize():ResultType;

    /**
     * Exit ro:1.
     */
    @:native("ro1Exit")
    extern public static function ro1Exit():Void;

    /**
     * Gets the Service object for the actual ro:1 service session.
     *
     * @return Pointer<Service>
     */
    @:native("ro1GetServiceSession")
    extern public static function ro1GetServiceSession():Pointer<Service>;

    /**
     * Initialize ro:dmnt. Only available with [3.0.0+].
     *
     * @return ResultType
     */
    @:native("roDmntInitialize")
    extern public static function roDmntInitialize():ResultType;

    /**
     * Exit ro:dmnt.
     */
    @:native("roDmntExit")
    extern public static function roDmntExit():Void;

    /**
     * Gets the Service object for the actual ro:dmnt service session.
     *
     * @return Pointer<Service>
     */
    @:native("roDmntGetServiceSession")
    extern public static function roDmntGetServiceSession():Pointer<Service>;

    /**
     * @param out_address
     * @param nro_address
     * @param nro_size
     * @param bss_address
     * @param bss_size
     *
     * @return ResultType
     */
    @:native("ldrRoLoadNro")
    extern public static function ldrRoLoadNro(out_address:Pointer<UInt64>, nro_address:UInt64, nro_size:UInt64, bss_address:UInt64, bss_size:UInt64):ResultType;

    /**
     * @param nro_address
     *
     * @return ResultType
     */
    @:native("ldrRoUnloadNro")
    extern public static function ldrRoUnloadNro(nro_address:UInt64):ResultType;

    /**
     * @param nrr_address
     * @param nrr_size
     *
     * @return ResultType
     */
    @:native("ldrRoLoadNrr")
    extern public static function ldrRoLoadNrr(nrr_address:UInt64, nrr_size:UInt64):ResultType;

    /**
     * @param nrr_address
     *
     * @return ResultType
     */
    @:native("ldrRoUnloadNrr")
    extern public static function ldrRoUnloadNrr(nrr_address:UInt64):ResultType;

    /**
     * @param nrr_address
     * @param nrr_size
     *
     * @return ResultType
     */
    @:native("ldrRoLoadNrrEx")
    extern public static function ldrRoLoadNrrEx(nrr_address:UInt64, nrr_size:UInt64):ResultType;

    /**
     * @param out_address
     * @param nro_address
     * @param nro_size
     * @param bss_address
     * @param bss_size
     *
     * @return ResultType
     */
    @:native("ro1LoadNro")
    extern public static function ro1LoadNro(out_address:Pointer<UInt64>, nro_address:UInt64, nro_size:UInt64, bss_address:UInt64, bss_size:UInt64):ResultType;

    /**
     * @param nro_address
     *
     * @return ResultType
     */
    @:native("ro1UnloadNro")
    extern public static function ro1UnloadNro(nro_address:UInt64):ResultType;

    /**
     * @param nrr_address
     * @param nrr_size
     *
     * @return ResultType
     */
    @:native("ro1LoadNrr")
    extern public static function ro1LoadNrr(nrr_address:UInt64, nrr_size:UInt64):ResultType;

    /**
     * @param nrr_address
     *
     * @return ResultType
     */
    @:native("ro1UnloadNrr")
    extern public static function ro1UnloadNrr(nrr_address:UInt64):ResultType;

    /**
     * @param nrr_address
     * @param nrr_size
     *
     * @return ResultType
     */
    @:native("ro1LoadNrrEx")
    extern public static function ro1LoadNrrEx(nrr_address:UInt64, nrr_size:UInt64):ResultType;

    /**
     * @param pid
     * @param out_module_infos
     * @param max_out_modules
     * @param num_out
     *
     * @return ResultType
     */
    @:native("roDmntGetProcessModuleInfo")
    extern public static function roDmntGetProcessModuleInfo(pid:UInt64, out_module_infos:Pointer<LoaderModuleInfo>, max_out_modules:SizeT, num_out:Pointer<Int32>):ResultType;
}
