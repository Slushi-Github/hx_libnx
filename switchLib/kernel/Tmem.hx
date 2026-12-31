// tmem.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Svc;

/**
 * Transfer memory information structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TransferMemory")
@:structAccess
extern class TransferMemory {
    /**
     * Kernel object handle.
     */
    @:native("handle")
    extern public var handle:UInt32;

    /**
     * Size of the transfer memory object.
     */
    @:native("size")
    extern public var size:SizeT;

    /**
     * Permissions of the transfer memory object.
     */
    @:native("perm")
    extern public var perm:Int;

    /**
     * Address of the source backing memory.
     */
    @:native("src_addr")
    extern public var src_addr:Pointer<CppVoid>;

    /**
     * Address to which the transfer memory object is mapped.
     */
    @:native("map_addr")
    extern public var map_addr:Pointer<CppVoid>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Tmem {
    /**
     * Creates a transfer memory object.
     *
     * @param t Transfer memory information structure that will be filled in.
     * @param size Size of the transfer memory object to create.
     * @param perm Permissions with which to protect the transfer memory in the local process.
     *
     * @return ResultType
     */
    @:native("tmemCreate")
    extern public static function tmemCreate(t:Pointer<TransferMemory>, size:SizeT, perm:Int):ResultType;

    /**
     * Creates a transfer memory object from existing memory.
     *
     * @param t Transfer memory information structure that will be filled in.
     * @param buf Pointer to a page-aligned buffer.
     * @param size Size of the transfer memory object to create.
     * @param perm Permissions with which to protect the transfer memory in the local process.
     *
     * @return ResultType
     */
    @:native("tmemCreateFromMemory")
    extern public static function tmemCreateFromMemory(t:Pointer<TransferMemory>, buf:CppVoid, size:SizeT, perm:Int):ResultType;

    /**
     * Loads a transfer memory object coming from a remote process.
     *
     * This is a privileged operation; in normal circumstances applications shouldn't use this
     * function.
     *
     * @param t Transfer memory information structure which will be filled in.
     * @param handle Handle of the transfer memory object.
     * @param size Size of the transfer memory object that is being loaded.
     * @param perm Permissions which the transfer memory is expected to have in the process that
     * owns the memory.
     */
    @:native("tmemLoadRemote")
    extern public static function tmemLoadRemote(t:Pointer<TransferMemory>, handle:UInt32, size:SizeT, perm:Int):Void;

    /**
     * Maps a transfer memory object.
     *
     * This is a privileged operation; in normal circumstances applications cannot use this
     * function.
     *
     * @param t Transfer memory information structure.
     *
     * @return ResultType
     */
    @:native("tmemMap")
    extern public static function tmemMap(t:Pointer<TransferMemory>):ResultType;

    /**
     * Unmaps a transfer memory object.
     *
     * This is a privileged operation; in normal circumstances applications cannot use this
     * function.
     *
     * @param t Transfer memory information structure.
     *
     * @return ResultType
     */
    @:native("tmemUnmap")
    extern public static function tmemUnmap(t:Pointer<TransferMemory>):ResultType;

    /**
     * Closes handle of a transfer memory object.
     *
     * @param t Transfer memory information structure.
     *
     * @return ResultType
     */
    @:native("tmemCloseHandle")
    extern public static function tmemCloseHandle(t:Pointer<TransferMemory>):ResultType;

    /**
     * Waits until source backing memory permissions match perm.
     *
     * @param t Transfer memory information structure.
     * @param perm Permissions which the source backing memory is expected to have before return.
     *
     * @return ResultType
     */
    @:native("tmemWaitForPermission")
    extern public static function tmemWaitForPermission(t:Pointer<TransferMemory>, perm:Int):ResultType;

    /**
     * Frees up resources used by a transfer memory object, unmapping and closing handles, etc.
     *
     * @param t Transfer memory information structure.
     *
     * @return ResultType
     */
    @:native("tmemClose")
    extern public static function tmemClose(t:Pointer<TransferMemory>):ResultType;
}
