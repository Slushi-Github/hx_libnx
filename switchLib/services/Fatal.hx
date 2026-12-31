// fatal.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.*;

/**
 * Struct for fatal Cpu context, 64-bit.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FatalAarch64Context")
@:structAccess
extern class FatalAarch64Context {
    /**
     * kilobits/sec.
     */
    @:native("x")
    extern public var x:RawPointer<UInt64>;

    /**
     * pstate
     */
    @:native("pstate")
    extern public var pstate:UInt64;

    /**
     * afsr0
     */
    @:native("afsr0")
    extern public var afsr0:UInt64;

    /**
     * afsr1
     */
    @:native("afsr1")
    extern public var afsr1:UInt64;

    /**
     * esr
     */
    @:native("esr")
    extern public var esr:UInt64;

    /**
     * far
     */
    @:native("far")
    extern public var far:UInt64;

    /**
     * stack_trace
     */
    @:native("stack_trace")
    extern public var stack_trace:RawPointer<UInt64>;

    /**
     * Address of first NSO loaded (generally, process entrypoint).
     */
    @:native("start_address")
    extern public var start_address:UInt64;

    /**
     * Bitmask, bit i indicates GPR i has a value.
     */
    @:native("register_set_flags")
    extern public var register_set_flags:UInt64;

    /**
     * stack_trace_size
     */
    @:native("stack_trace_size")
    extern public var stack_trace_size:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Struct for fatal Cpu context, 32-bit.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FatalAarch32Context")
@:structAccess
extern class FatalAarch32Context {
    /**
     * get vif pkt cnt
     */
    @:native("r")
    extern public var r:RawPointer<UInt32>;

    /**
     * pstate
     */
    @:native("pstate")
    extern public var pstate:UInt32;

    /**
     * afsr0
     */
    @:native("afsr0")
    extern public var afsr0:UInt32;

    /**
     * afsr1
     */
    @:native("afsr1")
    extern public var afsr1:UInt32;

    /**
     * esr
     */
    @:native("esr")
    extern public var esr:UInt32;
    @:native("far")
    extern public var far:UInt32;

    /**
     * stack_trace
     */
    @:native("stack_trace")
    extern public var stack_trace:RawPointer<UInt32>;

    /**
     * stack_trace_size
     */
    @:native("stack_trace_size")
    extern public var stack_trace_size:UInt32;

    /**
     * Address of first NSO loaded (generally, process entrypoint).
     */
    @:native("start_address")
    extern public var start_address:UInt32;

    /**
     * Bitmask, bit i indicates GPR i has a value.
     */
    @:native("register_set_flags")
    extern public var register_set_flags:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Type of thrown fatal error.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FatalPolicy")
extern class FatalPolicy {
    /**
     * FatalPolicy ErrorReportAndErrorScreen
     */
    @:native("FatalPolicy_ErrorReportAndErrorScreen")
    extern public static var FatalPolicy_ErrorReportAndErrorScreen(default, never):Int;

    /**
     * FatalPolicy ErrorReport
     */
    @:native("FatalPolicy_ErrorReport")
    extern public static var FatalPolicy_ErrorReport(default, never):Int;
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Fatal {
    /**
     * Triggers a system fatal error.
     *
     * This function does not return.
     *
     * This uses fatalThrowWithPolicy with FatalPolicy_ErrorScreen internally.
     *
     * @param err Result code to throw.
     *
     * @see switchLib.services.Fatal.fatalThrowWithPolicy
     * @see FatalPolicy_ErrorScreen (switch/services/fatal.h)
     *
     * @return CppVoid
     */
    @:native("fatalThrow")
    extern public static function fatalThrow(err:Result):CppVoid;

    /**
     * Triggers a system fatal error with a custom FatalPolicy.
     *
     * This function may not return, depending on FatalPolicy.
     *
     * @param err Result code to throw.
     * @param type Type of fatal error to throw.
     *
     * @see switchLib.services.FatalPolicy
     */
    @:native("fatalThrowWithPolicy")
    extern public static function fatalThrowWithPolicy(err:Result, type:Int):Void;

    /**
     * Triggers a system fatal error with a custom FatalPolicy and FatalCpuContext.
     *
     * This function may not return, depending on FatalPolicy.
     *
     * @param err Result code to throw.
     * @param type Type of fatal error to throw.
     * @param ctx Cpu context for fatal error to throw.
     *
     * @see switchLib.services.FatalPolicy
     * @see switchLib.services.FatalCpuContext
     */
    @:native("fatalThrowWithContext")
    extern public static function fatalThrowWithContext(err:Result, type:Int, ctx:Pointer<FatalCpuContext>):Void;
}

/**
 * FatalCpuContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FatalCpuContext")
@:structAccess
extern class FatalCpuContext {
    /**
     * aarch64_ctx
     */
    @:native("aarch64_ctx")
    extern public var aarch64_ctx:FatalAarch64Context;

    /**
     * aarch32_ctx
     */
    @:native("aarch32_ctx")
    extern public var aarch32_ctx:FatalAarch32Context;

    /**
     * is_aarch32
     */
    @:native("is_aarch32")
    extern public var is_aarch32:Bool;

    /**
     * type
     */
    @:native("type")
    extern public var type:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
