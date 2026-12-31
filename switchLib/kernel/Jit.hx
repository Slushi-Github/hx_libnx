// jit.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * JIT implementation type.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("JitType")
extern class JitType {
    /**
     * JIT supported using svcSetProcessMemoryPermission
     */
    @:native("JitType_SetProcessMemoryPermission")
    extern public static var JitType_SetProcessMemoryPermission(default, never):Int;

    /**
     * JIT supported using [4.0.0+] CodeMemory syscalls
     */
    @:native("JitType_CodeMemory")
    extern public static var JitType_CodeMemory(default, never):Int;
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Jit {
    /**
     * Creates a JIT buffer.
     *
     * @param j JIT buffer.
     * @param size Size of the JIT buffer.
     *
     * @return ResultType
     */
    @:native("jitCreate")
    extern public static function jitCreate(j:Pointer<Jit>, size:SizeT):ResultType;

    /**
     * Transition a JIT buffer to have writable permission.
     *
     * @param j JIT buffer.
     *
     * @return ResultType
     */
    @:native("jitTransitionToWritable")
    extern public static function jitTransitionToWritable(j:Pointer<Jit>):ResultType;

    /**
     * Transition a JIT buffer to have executable permission.
     *
     * @param j JIT buffer.
     *
     * @return ResultType
     */
    @:native("jitTransitionToExecutable")
    extern public static function jitTransitionToExecutable(j:Pointer<Jit>):ResultType;

    /**
     * Destroys a JIT buffer.
     *
     * @param j JIT buffer.
     *
     * @return ResultType
     */
    @:native("jitClose")
    extern public static function jitClose(j:Pointer<Jit>):ResultType;
}
