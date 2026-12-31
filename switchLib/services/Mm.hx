// mm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * MmuModuleId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MmuModuleId")
extern class MmuModuleId {
    /**
     * MmuModuleId Ram
     */
    @:native("MmuModuleId_Ram")
    extern public static var MmuModuleId_Ram(default, never):Int;

    /**
     * MmuModuleId Nvenc
     */
    @:native("MmuModuleId_Nvenc")
    extern public static var MmuModuleId_Nvenc(default, never):Int;

    /**
     * MmuModuleId Nvdec
     */
    @:native("MmuModuleId_Nvdec")
    extern public static var MmuModuleId_Nvdec(default, never):Int;

    /**
     * MmuModuleId Nvjpg
     */
    @:native("MmuModuleId_Nvjpg")
    extern public static var MmuModuleId_Nvjpg(default, never):Int;
}

/**
 * MmuRequest structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MmuRequest")
@:structAccess
extern class MmuRequest {
    /**
     * module
     */
    @:native("module")
    extern public var module:Int;

    /**
     * + @oaram[in] id Player controller, must be <8.
     */
    @:native("id")
    extern public var id:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author averne
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Mm {
    @:native("mmuExit")
    extern public static function mmuExit():Void;

    /**
     * @return Pointer<Service>
     */
    @:native("mmuGetServiceSession")
    extern public static function mmuGetServiceSession():Pointer<Service>;

    /**
     * @return ResultType
     */
    @:native("mmuInitialize")
    extern public static function mmuInitialize():ResultType;

    /**
     * @param request
     *
     * @return ResultType
     */
    @:native("mmuRequestFinalize")
    extern public static function mmuRequestFinalize(request:ConstPointer<MmuRequest>):ResultType;

    /**
     * @param request
     * @param out_freq_hz
     *
     * @return ResultType
     */
    @:native("mmuRequestGet")
    extern public static function mmuRequestGet(request:ConstPointer<MmuRequest>, out_freq_hz:Pointer<UInt32>):ResultType;

    /**
     * @param request
     * @param module
     * @param unk
     * @param autoclear
     *
     * @return ResultType
     */
    @:native("mmuRequestInitialize")
    extern public static function mmuRequestInitialize(request:Pointer<MmuRequest>, module:Int, unk:UInt32, autoclear:Bool):ResultType;

    /**
     * @param request
     * @param freq_hz
     * @param timeout
     *
     * @return ResultType
     */
    @:native("mmuRequestSetAndWait")
    extern public static function mmuRequestSetAndWait(request:ConstPointer<MmuRequest>, freq_hz:UInt32, timeout:Int32):ResultType;
}
