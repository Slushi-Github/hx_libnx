// shmem.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Svc;

/**
 * Shared memory information structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SharedMemory")
@:structAccess
extern class SharedMemory {
    /**
     * Kernel object handle.
     */
    @:native("handle")
    extern public var handle:UInt32;

    /**
     * Size of the shared memory object.
     */
    @:native("size")
    extern public var size:SizeT;

    /**
     * Permissions.
     */
    @:native("perm")
    extern public var perm:Int;

    /**
     * Address to which the shared memory object is mapped.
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
extern class Shmem {
    /**
     * Creates a shared memory object.
     *
     * This is a privileged operation; in normal circumstances applications cannot use this
     * function.
     *
     * @param s Shared memory information structure which will be filled in.
     * @param size Size of the shared memory object to create.
     * @param local_perm Permissions with which the shared memory object will be mapped in the local
     * process.
     * @param remote_perm Permissions with which the shared memory object will be mapped in the
     * remote process (can be Perm_DontCare).
     *
     * @return ResultType
     */
    @:native("shmemCreate")
    extern public static function shmemCreate(s:Pointer<SharedMemory>, size:SizeT, local_perm:Int, remote_perm:Int):ResultType;

    /**
     * Loads a shared memory object coming from a remote process.
     *
     * @param s Shared memory information structure which will be filled in.
     * @param handle Handle of the shared memory object.
     * @param size Size of the shared memory object that is being loaded.
     * @param perm Permissions with which the shared memory object will be mapped in the local
     * process.
     */
    @:native("shmemLoadRemote")
    extern public static function shmemLoadRemote(s:Pointer<SharedMemory>, handle:UInt32, size:SizeT, perm:Int):Void;

    /**
     * Maps a shared memory object.
     *
     * @param s Shared memory information structure.
     *
     * @return ResultType
     */
    @:native("shmemMap")
    extern public static function shmemMap(s:Pointer<SharedMemory>):ResultType;

    /**
     * Unmaps a shared memory object.
     *
     * @param s Shared memory information structure.
     *
     * @return ResultType
     */
    @:native("shmemUnmap")
    extern public static function shmemUnmap(s:Pointer<SharedMemory>):ResultType;

    /**
     * Frees up resources used by a shared memory object, unmapping and closing handles, etc.
     *
     * @param s Shared memory information structure.
     *
     * @return ResultType
     */
    @:native("shmemClose")
    extern public static function shmemClose(s:Pointer<SharedMemory>):ResultType;
}
