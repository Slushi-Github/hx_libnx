// ldr.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.services.Ncm;

/**
 * LoaderProgramAttributes structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LoaderProgramAttributes")
@:structAccess
extern class LoaderProgramAttributes {
    /**
     * NcmContentMetaPlatform
     */
    @:native("platform")
    extern public var platform:UInt8;

    /**
     * FsContentAttributes
     */
    @:native("content_attributes")
    extern public var content_attributes:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LoaderProgramInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LoaderProgramInfo")
@:structAccess
extern class LoaderProgramInfo {
    /**
     * main_thread_priority
     */
    @:native("main_thread_priority")
    extern public var main_thread_priority:UInt8;

    /**
     * default_cpu_id
     */
    @:native("default_cpu_id")
    extern public var default_cpu_id:UInt8;

    /**
     * application_type
     */
    @:native("application_type")
    extern public var application_type:UInt16;

    /**
     * main_thread_stack_size
     */
    @:native("main_thread_stack_size")
    extern public var main_thread_stack_size:UInt32;

    /**
     * program_id
     */
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * acid_sac_size
     */
    @:native("acid_sac_size")
    extern public var acid_sac_size:UInt32;

    /**
     * aci0_sac_size
     */
    @:native("aci0_sac_size")
    extern public var aci0_sac_size:UInt32;

    /**
     * acid_fac_size
     */
    @:native("acid_fac_size")
    extern public var acid_fac_size:UInt32;

    /**
     * aci0_fah_size
     */
    @:native("aci0_fah_size")
    extern public var aci0_fah_size:UInt32;

    /**
     * unused_20
     */
    @:native("unused_20")
    extern public var unused_20:RawPointer<UInt8>;

    /**
     * ac_buffer
     */
    @:native("ac_buffer")
    extern public var ac_buffer:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LoaderProgramInfoV1 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LoaderProgramInfoV1")
@:structAccess
extern class LoaderProgramInfoV1 {
    /**
     * main_thread_priority
     */
    @:native("main_thread_priority")
    extern public var main_thread_priority:UInt8;

    /**
     * default_cpu_id
     */
    @:native("default_cpu_id")
    extern public var default_cpu_id:UInt8;

    /**
     * application_type
     */
    @:native("application_type")
    extern public var application_type:UInt16;

    /**
     * main_thread_stack_size
     */
    @:native("main_thread_stack_size")
    extern public var main_thread_stack_size:UInt32;
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * acid_sac_size
     */
    @:native("acid_sac_size")
    extern public var acid_sac_size:UInt32;

    /**
     * aci0_sac_size
     */
    @:native("aci0_sac_size")
    extern public var aci0_sac_size:UInt32;

    /**
     * acid_fac_size
     */
    @:native("acid_fac_size")
    extern public var acid_fac_size:UInt32;

    /**
     * aci0_fah_size
     */
    @:native("aci0_fah_size")
    extern public var aci0_fah_size:UInt32;
    @:native("ac_buffer")
    extern public var ac_buffer:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LoaderModuleInfo")
@:structAccess
extern class LoaderModuleInfo {
    /**
     * build_id
     */
    @:native("build_id")
    extern public var build_id:RawPointer<UInt8>;

    /**
     * base_address
     */
    @:native("base_address")
    extern public var base_address:UInt64;
    @:native("size")
    extern public var size:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LoaderReturnFn")
@:structAccess
extern class LoaderReturnFn {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Ldr {
    /**
     * Initialize ldr:shel.
     *
     * @return ResultType
     */
    @:native("ldrShellInitialize")
    extern public static function ldrShellInitialize():ResultType;

    /**
     * Exit ldr:shel.
     */
    @:native("ldrShellExit")
    extern public static function ldrShellExit():Void;

    /**
     * Gets the Service object for the actual ldr:shel service session.
     *
     * @return Pointer<Service>
     */
    @:native("ldrShellGetServiceSession")
    extern public static function ldrShellGetServiceSession():Pointer<Service>;

    /**
     * Initialize ldr:dmnt.
     *
     * @return ResultType
     */
    @:native("ldrDmntInitialize")
    extern public static function ldrDmntInitialize():ResultType;

    /**
     * Exit ldr:dmnt.
     */
    @:native("ldrDmntExit")
    extern public static function ldrDmntExit():Void;

    /**
     * Gets the Service object for the actual ldr:dmnt service session.
     *
     * @return Pointer<Service>
     */
    @:native("ldrDmntGetServiceSession")
    extern public static function ldrDmntGetServiceSession():Pointer<Service>;

    /**
     * Initialize ldr:pm.
     *
     * @return ResultType
     */
    @:native("ldrPmInitialize")
    extern public static function ldrPmInitialize():ResultType;

    /**
     * Exit ldr:pm.
     */
    @:native("ldrPmExit")
    extern public static function ldrPmExit():Void;

    /**
     * Gets the Service object for the actual ldr:pm service session.
     *
     * @return Pointer<Service>
     */
    @:native("ldrPmGetServiceSession")
    extern public static function ldrPmGetServiceSession():Pointer<Service>;

    /**
     * @param program_id
     * @param args
     * @param args_size
     *
     * @return ResultType
     */
    @:native("ldrShellSetProgramArguments")
    extern public static function ldrShellSetProgramArguments(program_id:UInt64, args:ConstPointer<CppVoid>, args_size:SizeT):ResultType;

    /**
     * @return ResultType
     */
    @:native("ldrShellFlushArguments")
    extern public static function ldrShellFlushArguments():ResultType;

    /**
     * @param program_id
     * @param args
     * @param args_size
     *
     * @return ResultType
     */
    @:native("ldrDmntSetProgramArguments")
    extern public static function ldrDmntSetProgramArguments(program_id:UInt64, args:ConstPointer<CppVoid>, args_size:SizeT):ResultType;

    /**
     * @return ResultType
     */
    @:native("ldrDmntFlushArguments")
    extern public static function ldrDmntFlushArguments():ResultType;

    /**
     * @param pid
     * @param out_module_infos
     * @param max_out_modules
     * @param num_out
     *
     * @return ResultType
     */
    @:native("ldrDmntGetProcessModuleInfo")
    extern public static function ldrDmntGetProcessModuleInfo(pid:UInt64, out_module_infos:Pointer<LoaderModuleInfo>, max_out_modules:SizeT, num_out:Pointer<Int32>):ResultType;

    /**
     * @param pin_id
     * @param flags
     * @param reslimit_h
     * @param attrs
     * @param out_process_h
     *
     * @return ResultType
     */
    @:native("ldrPmCreateProcess")
    extern public static function ldrPmCreateProcess(pin_id:UInt64, flags:UInt32, reslimit_h:UInt32, attrs:ConstPointer<LoaderProgramAttributes>, out_process_h:Pointer<UInt32>):ResultType;

    /**
     * @param loc
     * @param attrs
     * @param out_program_info
     *
     * @return ResultType
     */
    @:native("ldrPmGetProgramInfo")
    extern public static function ldrPmGetProgramInfo(loc:ConstPointer<NcmProgramLocation>, attrs:ConstPointer<LoaderProgramAttributes>, out_program_info:Pointer<LoaderProgramInfo>):ResultType;

    /**
     * @param loc
     * @param out_program_info
     *
     * @return ResultType
     */
    @:native("ldrPmGetProgramInfoV1")
    extern public static function ldrPmGetProgramInfoV1(loc:ConstPointer<NcmProgramLocation>, out_program_info:Pointer<LoaderProgramInfoV1>):ResultType;

    /**
     * @param loc
     * @param out_pin_id
     *
     * @return ResultType
     */
    @:native("ldrPmPinProgram")
    extern public static function ldrPmPinProgram(loc:ConstPointer<NcmProgramLocation>, out_pin_id:Pointer<UInt64>):ResultType;

    /**
     * @param pin_id
     *
     * @return ResultType
     */
    @:native("ldrPmUnpinProgram")
    extern public static function ldrPmUnpinProgram(pin_id:UInt64):ResultType;

    /**
     * @param enabled
     *
     * @return ResultType
     */
    @:native("ldrPmSetEnabledProgramVerification")
    extern public static function ldrPmSetEnabledProgramVerification(enabled:Bool):ResultType;
}
