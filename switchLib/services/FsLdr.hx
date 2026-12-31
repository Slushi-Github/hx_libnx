// fsldr.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.services.Ncm;
import switchLib.services.Fs;

/**
 * FsCodeInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsCodeInfo")
@:structAccess
extern class FsCodeInfo {
    /**
     * signature
     */
    @:native("signature")
    extern public var signature:RawPointer<UInt8>;

    /**
     * hash
     */
    @:native("hash")
    extern public var hash:RawPointer<UInt8>;

    /**
     * is_signed
     */
    @:native("is_signed")
    extern public var is_signed:Bool;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class FsLdr {
    /**
     * Initialize fsp-ldr.
     *
     * @return ResultType
     */
    @:native("fsldrInitialize")
    extern public static function fsldrInitialize():ResultType;

    /**
     * Exit fsp-ldr.
     */
    @:native("fsldrExit")
    extern public static function fsldrExit():Void;

    /**
     * Gets the Service object for the actual fsp-ldr service session.
     *
     * @return Pointer<Service>
     */
    @:native("fsldrGetServiceSession")
    extern public static function fsldrGetServiceSession():Pointer<Service>;

    /**
     * @param out_code_info
     * @param tid
     * @param storage_id
     * @param path
     * @param attr
     * @param out
     *
     * @return ResultType
     */
    @:native("fsldrOpenCodeFileSystem")
    extern public static function fsldrOpenCodeFileSystem(out_code_info:Pointer<FsCodeInfo>, tid:UInt64, storage_id:NcmStorageId, path:ConstCharStar, attr:Int, out:Pointer<FsFileSystem>):ResultType;

    /**
     * @param pid
     * @param out
     *
     * @return ResultType
     */
    @:native("fsldrIsArchivedProgram")
    extern public static function fsldrIsArchivedProgram(pid:UInt64, out:Pointer<Bool>):ResultType;
}
