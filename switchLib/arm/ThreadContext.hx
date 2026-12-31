// thread_context.h

package switchLib.arm;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Thread;

/**
 * Armv8 register group. @ref svcGetThreadContext3 uses @ref RegisterGroup_All.
 */

/**
 * @author TuxSH
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RegisterGroup")
extern class RegisterGroup {
    /**
     * General-purpose CPU registers (x0..x28 or r0..r10,r12).
     */
    @:native("RegisterGroup_CpuGprs")
    extern public static var RegisterGroup_CpuGprs(default, never):Int;

    /**
     * Special-purpose CPU registers (fp, lr, sp, pc, PSTATE or cpsr, TPIDR_EL0).
     */
    @:native("RegisterGroup_CpuSprs")
    extern public static var RegisterGroup_CpuSprs(default, never):Int;

    /**
     * General-purpose NEON registers.
     */
    @:native("RegisterGroup_FpuGprs")
    extern public static var RegisterGroup_FpuGprs(default, never):Int;

    /**
     * Special-purpose NEON registers.
     */
    @:native("RegisterGroup_FpuSprs")
    extern public static var RegisterGroup_FpuSprs(default, never):Int;

    /**
     * All CPU registers.
     */
    @:native("RegisterGroup_CpuAll")
    extern public static var RegisterGroup_CpuAll(default, never):Int;

    /**
     * All NEON registers.
     */
    @:native("RegisterGroup_FpuAll")
    extern public static var RegisterGroup_FpuAll(default, never):Int;

    /**
     * All registers.
     */
    @:native("RegisterGroup_All")
    extern public static var RegisterGroup_All(default, never):Int;
}

/**
 * This is for ThreadExceptionDump error_desc.
 *
 * @see switchLib.arm.ThreadExceptionDump
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ThreadExceptionDesc")
extern class ThreadExceptionDesc {
    /**
     * Instruction abort
     */
    @:native("ThreadExceptionDesc_InstructionAbort")
    extern public static var ThreadExceptionDesc_InstructionAbort(default, never):Int;

    /**
     * Misaligned PC
     */
    @:native("ThreadExceptionDesc_MisalignedPC")
    extern public static var ThreadExceptionDesc_MisalignedPC(default, never):Int;

    /**
     * Misaligned SP
     */
    @:native("ThreadExceptionDesc_MisalignedSP")
    extern public static var ThreadExceptionDesc_MisalignedSP(default, never):Int;

    /**
     * SError [not in 1.0.0?]
     */
    @:native("ThreadExceptionDesc_SError")
    extern public static var ThreadExceptionDesc_SError(default, never):Int;

    /**
     * Bad SVC
     */
    @:native("ThreadExceptionDesc_BadSVC")
    extern public static var ThreadExceptionDesc_BadSVC(default, never):Int;

    /**
     * Uncategorized, CP15RTTrap, CP15RRTTrap, CP14RTTrap, CP14RRTTrap, IllegalState,
     * SystemRegisterTrap
     */
    @:native("ThreadExceptionDesc_Trap")
    extern public static var ThreadExceptionDesc_Trap(default, never):Int;

    /**
     * None of the above, EC <= 0x34 and not a breakpoint
     */
    @:native("ThreadExceptionDesc_Other")
    extern public static var ThreadExceptionDesc_Other(default, never):Int;
}

/**
 * Thread context structure (register dump)
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ThreadContext")
@:structAccess
extern class ThreadContext {
    /**
     * GPRs 0..28. Note: also contains AArch32 SPRs.
     */
    @:native("cpu_gprs")
    extern public var cpu_gprs:CpuRegister;

    /**
     * Frame pointer (x29) (AArch64). For AArch32, check r11.
     */
    @:native("fp")
    extern public var fp:UInt64;

    /**
     * Link register (x30) (AArch64). For AArch32, check r14.
     */
    @:native("lr")
    extern public var lr:UInt64;

    /**
     * Stack pointer (AArch64). For AArch32, check r13.
     */
    @:native("sp")
    extern public var sp:UInt64;

    /**
     * Program counter.
     */
    @:native("pc")
    extern public var pc:CpuRegister;

    /**
     * PSTATE or cpsr.
     */
    @:native("psr")
    extern public var psr:UInt32;

    /**
     * 32 general-purpose NEON registers.
     */
    @:native("fpu_gprs")
    extern public var fpu_gprs:FpuRegister;

    /**
     * Floating-point control register.
     */
    @:native("fpcr")
    extern public var fpcr:UInt32;

    /**
     * Floating-point status register.
     */
    @:native("fpsr")
    extern public var fpsr:UInt32;

    /**
     * EL0 Read/Write Software Thread ID Register.
     */
    @:native("tpidr")
    extern public var tpidr:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Thread exception dump structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ThreadExceptionDump")
@:structAccess
extern class ThreadExceptionDump {
    /**
     * See ThreadExceptionDesc.
     *
     * @see switchLib.arm.ThreadExceptionDesc
     */
    @:native("error_desc")
    extern public var error_desc:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * GPRs 0..28. Note: also contains AArch32 registers.
     */
    @:native("cpu_gprs")
    extern public var cpu_gprs:CpuRegister;

    /**
     * Frame pointer.
     */
    @:native("fp")
    extern public var fp:CpuRegister;

    /**
     * Link register.
     */
    @:native("lr")
    extern public var lr:CpuRegister;

    /**
     * Stack pointer.
     */
    @:native("sp")
    extern public var sp:CpuRegister;

    /**
     * Program counter (elr_el1).
     */
    @:native("pc")
    extern public var pc:CpuRegister;

    /**
     * Padding / reserved space.
     */
    @:native("padding")
    extern public var padding:UInt64;

    /**
     * 32 general-purpose NEON registers.
     */
    @:native("fpu_gprs")
    extern public var fpu_gprs:FpuRegister;

    /**
     * pstate & 0xFF0FFE20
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

    /**
     * Fault Address Register.
     */
    @:native("far")
    extern public var far:CpuRegister;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ThreadExceptionFrameA64 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ThreadExceptionFrameA64")
@:structAccess
extern class ThreadExceptionFrameA64 {
    /**
     * GPRs 0..8.
     */
    @:native("cpu_gprs")
    extern public var cpu_gprs:UInt64;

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
     * elr_el1
     */
    @:native("elr_el1")
    extern public var elr_el1:UInt64;

    /**
     * pstate & 0xFF0FFE20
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

    /**
     * far
     */
    @:native("far")
    extern public var far:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ThreadExceptionFrameA32 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ThreadExceptionFrameA32")
@:structAccess
extern class ThreadExceptionFrameA32 {
    /**
     * GPRs 0..7.
     */
    @:native("cpu_gprs")
    extern public var cpu_gprs:UInt32;

    /**
     * sp
     */
    @:native("sp")
    extern public var sp:UInt32;

    /**
     * lr
     */
    @:native("lr")
    extern public var lr:UInt32;

    /**
     * elr_el1
     */
    @:native("elr_el1")
    extern public var elr_el1:UInt32;

    /**
     * tpidr_el0 = 1
     */
    @:native("tpidr_el0")
    extern public var tpidr_el0:UInt32;

    /**
     * cpsr & 0xFF0FFE20
     */
    @:native("cpsr")
    extern public var cpsr:UInt32;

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

    /**
     * far
     */
    @:native("far")
    extern public var far:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
