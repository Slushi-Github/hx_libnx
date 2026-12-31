// thread.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * ThreadContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ThreadContext")
@:structAccess
extern class ThreadContext {
    /**
     * cpu_gprs
     */
    @:native("cpu_gprs")
    extern public var cpu_gprs:RawPointer<CpuRegister>;

    /**
     * fp
     */
    @:native("fp")
    extern public var fp:UInt64;

    /**
     * lr
     */
    @:native("lr")
    extern public var lr:UInt64;

    /**
     * sp
     */
    @:native("sp")
    extern public var sp:UInt64;

    /**
     * pc
     */
    @:native("pc")
    extern public var pc:CpuRegister;

    /**
     * psr
     */
    @:native("psr")
    extern public var psr:UInt32;

    /**
     * fpu_gprs
     */
    @:native("fpu_gprs")
    extern public var fpu_gprs:RawPointer<FpuRegister>;

    /**
     * fpcr
     */
    @:native("fpcr")
    extern public var fpcr:UInt32;

    /**
     * fpsr
     */
    @:native("fpsr")
    extern public var fpsr:UInt32;

    /**
     * tpidr
     */
    @:native("tpidr")
    extern public var tpidr:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LastThreadContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LastThreadContext")
@:structAccess
extern class LastThreadContext {
    /**
     * fp
     */
    @:native("fp")
    extern public var fp:UInt64;

    /**
     * sp
     */
    @:native("sp")
    extern public var sp:UInt64;

    /**
     * lr
     */
    @:native("lr")
    extern public var lr:UInt64;

    /**
     * pc
     */
    @:native("pc")
    extern public var pc:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ThreadFunc structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ThreadFunc")
@:structAccess
extern class ThreadFunc {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DebugEventInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("DebugEventInfo")
@:structAccess
extern class DebugEventInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * CpuRegister structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CpuRegister")
@:structAccess
extern class CpuRegister {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FpuRegister structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FpuRegister")
@:structAccess
extern class FpuRegister {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Thread {
    /**
     * Creates a thread.
     *
     * @param t Thread information structure which will be filled in.
     * @param entry Entrypoint of the thread.
     * @param arg Argument to pass to the entrypoint.
     * @param stack_mem Memory to use as backing for stack/tls/reent. Must be page-aligned. NULL
     * argument means to allocate new memory.
     * @param stack_sz If stack_mem is NULL, size to use for stack. If stack_mem is non-NULL, size
     * to use for stack + reent + tls (must be page-aligned).
     * @param prio Thread priority (0x00~0x3F); 0x2C is the usual priority of the main thread, 0x3B
     * is a special priority on cores 0..2 that enables preemptive multithreading (0x3F on core 3).
     * @param cpuid ID of the core on which to create the thread (0~3); or -2 to use the default
     * core for the current process.
     *
     * @return ResultType
     */
    @:native("threadCreate")
    extern public static function threadCreate(t:Pointer<Thread>, entry:ThreadFunc, arg:CppVoid, stack_mem:Pointer<Void>, stack_sz:SizeT, prio:Int, cpuid:Int):ResultType;

    /**
     * Starts the execution of a thread.
     *
     * @param t Thread information structure.
     *
     * @return ResultType
     */
    @:native("threadStart")
    extern public static function threadStart(t:Pointer<Thread>):ResultType;

    /**
     * Exits the current thread immediately.
     *
     * @return CppVoid
     */
    @:native("threadExit")
    extern public static function threadExit():CppVoid;

    /**
     * Waits for a thread to finish executing.
     *
     * @param t Thread information structure.
     *
     * @return ResultType
     */
    @:native("threadWaitForExit")
    extern public static function threadWaitForExit(t:Pointer<Thread>):ResultType;

    /**
     * Frees up resources associated with a thread.
     *
     * @param t Thread information structure.
     *
     * @return ResultType
     */
    @:native("threadClose")
    extern public static function threadClose(t:Pointer<Thread>):ResultType;

    /**
     * Pauses the execution of a thread.
     *
     * @param t Thread information structure.
     *
     * @return ResultType
     */
    @:native("threadPause")
    extern public static function threadPause(t:Pointer<Thread>):ResultType;

    /**
     * Resumes the execution of a thread, after having been paused.
     *
     * @param t Thread information structure.
     *
     * @return ResultType
     */
    @:native("threadResume")
    extern public static function threadResume(t:Pointer<Thread>):ResultType;

    /**
     * Dumps the registers of a thread paused by @ref threadPause (register groups: all).
     *
     * Official kernel will not dump x0..x18 if the thread is currently executing a system call, and
     * prior to 6.0.0 doesn't dump TPIDR_EL0.
     *
     * @param ctx Output thread context (register dump).
     * @param t Thread information structure.
     *
     * @return ResultType
     */
    @:native("threadDumpContext")
    extern public static function threadDumpContext(ctx:Pointer<ThreadContext>, t:Pointer<Thread>):ResultType;

    /**
     * Gets the raw handle to the current thread.
     *
     * @return UInt32 The current thread's handle.
     */
    @:native("threadGetCurHandle")
    extern public static function threadGetCurHandle():UInt32;

    /**
     * Retrieves the value stored in a TLS slot.
     *
     * @param slot_id TLS slot ID.
     *
     * @return Pointer<Void> Value.
     */
    @:native("threadTlsGet")
    extern public static function threadTlsGet(slot_id:Int32):Pointer<Void>;

    /**
     * Stores the specified value into a TLS slot.
     *
     * @param slot_id TLS slot ID.
     * @param value Value.
     */
    @:native("threadTlsSet")
    extern public static function threadTlsSet(slot_id:Int32, value:CppVoid):Void;

    /**
     * Frees a TLS slot.
     *
     * @param slot_id TLS slot ID.
     */
    @:native("threadTlsFree")
    extern public static function threadTlsFree(slot_id:Int32):Void;
}
