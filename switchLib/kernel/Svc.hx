// svc.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Thread;

/**
 * Flags for svcCreateProcess and CreateProcess event
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CreateProcessFlags")
@:structAccess
extern class CreateProcessFlags {
    /**
     * is_64bit
     */
    @:native("is_64bit")
    extern public var is_64bit:UInt32;

    /**
     * CreateProcessFlagAddressSpace
     *
     * @see switchLib.kernel.CreateProcessFlagAddressSpace
     */
    @:native("address_space")
    extern public var address_space:UInt32;

    /**
     * [2.0.0+]
     */
    @:native("enable_debug")
    extern public var enable_debug:UInt32;

    /**
     * enable_aslr
     */
    @:native("enable_aslr")
    extern public var enable_aslr:UInt32;

    /**
     * is_application
     */
    @:native("is_application")
    extern public var is_application:UInt32;

    /**
     * [4.0.0-4.1.0] MemoryRegion, [5.0.0+] PhysicalMemorySystemInfo
     *
     * @see switchLib.kernel.MemoryRegion
     * @see switchLib.kernel.PhysicalMemorySystemInfo
     */
    @:native("pool_partition")
    extern public var pool_partition:UInt32;

    /**
     * [7.0.0+] Only allowed in combination with is_application
     */
    @:native("optimize_memory_allocation")
    extern public var optimize_memory_allocation:UInt32;

    /**
     * [11.0.0+]
     */
    @:native("disable_device_address_space_merge")
    extern public var disable_device_address_space_merge:UInt32;

    /**
     * [18.0.0+]
     */
    @:native("enable_alias_region_extra_size")
    extern public var enable_alias_region_extra_size:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SecmonArgs structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MemoryInfo")
@:structAccess
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SecmonArgs")
@:structAccess
extern class SecmonArgs {
    /**
     * X
     */
    @:native("X")
    extern public var X:RawPointer<UInt64>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Memory information structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MemoryInfo")
@:structAccess
extern class MemoryInfo {
    /**
     * Base address.
     */
    @:native("addr")
    extern public var addr:UInt64;

    /**
     * Size.
     */
    @:native("size")
    extern public var size:UInt64;

    /**
     * Memory type (see lower 8 bits of MemoryState).
     *
     * @see switchLib.kernel.MemoryState
     */
    @:native("type")
    extern public var type:UInt32;

    /**
     * Memory attributes (see MemoryAttribute).
     *
     * @see switchLib.kernel.MemoryAttribute
     */
    @:native("attr")
    extern public var attr:UInt32;

    /**
     * Memory permissions (see Permission).
     *
     * @see switchLib.kernel.Permission
     */
    @:native("perm")
    extern public var perm:UInt32;

    /**
     * IPC reference count.
     */
    @:native("ipc_refcount")
    extern public var ipc_refcount:UInt32;

    /**
     * Device reference count.
     */
    @:native("device_refcount")
    extern public var device_refcount:UInt32;

    /**
     * Padding.
     */
    @:native("padding")
    extern public var padding:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Physical memory information structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PhysicalMemoryInfo")
@:structAccess
extern class PhysicalMemoryInfo {
    /**
     * Physical address.
     */
    @:native("physical_address")
    extern public var physical_address:UInt64;

    /**
     * Virtual address.
     */
    @:native("virtual_address")
    extern public var virtual_address:UInt64;

    /**
     * Size.
     */
    @:native("size")
    extern public var size:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Memory type enumeration (lower 8 bits of MemoryState)
 *
 * @see switchLib.kernel.MemoryState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MemoryType")
extern class MemoryType {
    /**
     * Unmapped memory.
     */
    @:native("MemType_Unmapped")
    extern public static var MemType_Unmapped(default, never):Int;

    /**
     * Mapped by kernel capability parsing in svcCreateProcess.
     *
     * @see switchLib.kernel.Svc.svcCreateProcess
     */
    @:native("MemType_Io")
    extern public static var MemType_Io(default, never):Int;

    /**
     * Mapped by kernel capability parsing in svcCreateProcess.
     *
     * @see switchLib.kernel.Svc.svcCreateProcess
     */
    @:native("MemType_Normal")
    extern public static var MemType_Normal(default, never):Int;

    /**
     * Mapped during svcCreateProcess.
     *
     * @see switchLib.kernel.Svc.svcCreateProcess
     */
    @:native("MemType_CodeStatic")
    extern public static var MemType_CodeStatic(default, never):Int;

    /**
     * Transition from MemType_CodeStatic performed by svcSetProcessMemoryPermission.
     *
     * @see switchLib.kernel.Svc.svcSetProcessMemoryPermission
     */
    @:native("MemType_CodeMutable")
    extern public static var MemType_CodeMutable(default, never):Int;

    /**
     * Mapped using svcSetHeapSize.
     *
     * @see switchLib.kernel.Svc.svcSetHeapSize
     */
    @:native("MemType_Heap")
    extern public static var MemType_Heap(default, never):Int;

    /**
     * Mapped using svcMapSharedMemory.
     *
     * @see switchLib.kernel.Svc.svcMapSharedMemory
     */
    @:native("MemType_SharedMem")
    extern public static var MemType_SharedMem(default, never):Int;

    /**
     * Mapped using svcMapMemory.
     *
     * @see switchLib.kernel.Svc.svcMapMemory
     */
    @:native("MemType_WeirdMappedMem")
    extern public static var MemType_WeirdMappedMem(default, never):Int;

    /**
     * Mapped using svcMapProcessCodeMemory.
     *
     * @see switchLib.kernel.Svc.svcMapProcessCodeMemory
     */
    @:native("MemType_ModuleCodeStatic")
    extern public static var MemType_ModuleCodeStatic(default, never):Int;

    /**
     * Transition from MemType_ModuleCodeStatic performed by svcSetProcessMemoryPermission.
     *
     * @see switchLib.kernel.MemoryType.MemType_ModuleCodeStatic
     * @see switchLib.kernel.Svc.svcSetProcessMemoryPermission
     */
    @:native("MemType_ModuleCodeMutable")
    extern public static var MemType_ModuleCodeMutable(default, never):Int;

    /**
     * IPC buffers with descriptor flags=0.
     */
    @:native("MemType_IpcBuffer0")
    extern public static var MemType_IpcBuffer0(default, never):Int;

    /**
     * Mapped using svcMapMemory.
     *
     * @see switchLib.kernel.Svc.svcMapMemory
     */
    @:native("MemType_MappedMemory")
    extern public static var MemType_MappedMemory(default, never):Int;

    /**
     * Mapped during svcCreateThread.
     *
     * @see switchLib.kernel.Svc.svcCreateThread
     */
    @:native("MemType_ThreadLocal")
    extern public static var MemType_ThreadLocal(default, never):Int;

    /**
     * Mapped using svcMapTransferMemory when the owning process has perm=0.
     *
     * @see switchLib.kernel.Svc.svcMapTransferMemory
     */
    @:native("MemType_TransferMemIsolated")
    extern public static var MemType_TransferMemIsolated(default, never):Int;

    /**
     * Mapped using svcMapTransferMemory when the owning process has perm!=0.
     *
     * @see switchLib.kernel.Svc.svcMapTransferMemory
     */
    @:native("MemType_TransferMem")
    extern public static var MemType_TransferMem(default, never):Int;

    /**
     * Mapped using svcMapProcessMemory.
     *
     * @see switchLib.kernel.Svc.svcMapProcessMemory
     */
    @:native("MemType_ProcessMem")
    extern public static var MemType_ProcessMem(default, never):Int;

    /**
     * Reserved.
     */
    @:native("MemType_Reserved")
    extern public static var MemType_Reserved(default, never):Int;

    /**
     * IPC buffers with descriptor flags=1.
     */
    @:native("MemType_IpcBuffer1")
    extern public static var MemType_IpcBuffer1(default, never):Int;

    /**
     * IPC buffers with descriptor flags=3.
     */
    @:native("MemType_IpcBuffer3")
    extern public static var MemType_IpcBuffer3(default, never):Int;

    /**
     * Mapped in kernel during svcCreateThread.
     *
     * @see switchLib.kernel.Svc.svcCreateThread
     */
    @:native("MemType_KernelStack")
    extern public static var MemType_KernelStack(default, never):Int;

    /**
     * Mapped in kernel during svcControlCodeMemory.
     *
     * @see switchLib.kernel.Svc.svcControlCodeMemory
     */
    @:native("MemType_CodeReadOnly")
    extern public static var MemType_CodeReadOnly(default, never):Int;

    /**
     * Mapped in kernel during svcControlCodeMemory.
     *
     * @see switchLib.kernel.Svc.svcControlCodeMemory
     */
    @:native("MemType_CodeWritable")
    extern public static var MemType_CodeWritable(default, never):Int;

    /**
     * Not available.
     */
    @:native("MemType_Coverage")
    extern public static var MemType_Coverage(default, never):Int;

    /**
     * Mapped in kernel during svcMapInsecurePhysicalMemory.
     *
     * @see switchLib.kernel.Svc.svcMapInsecurePhysicalMemory
     */
    @:native("MemType_Insecure")
    extern public static var MemType_Insecure(default, never):Int;
}

/**
 * Memory state bitmasks.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MemoryState")
extern class MemoryState {
    /**
     * Type field (see MemoryType).
     *
     * @see switchLib.kernel.MemoryType
     */
    @:native("MemState_Type")
    extern public static var MemState_Type(default, never):Int;

    /**
     * Permission change allowed.
     */
    @:native("MemState_PermChangeAllowed")
    extern public static var MemState_PermChangeAllowed(default, never):Int;

    /**
     * Force read/writable by debug syscalls.
     */
    @:native("MemState_ForceRwByDebugSyscalls")
    extern public static var MemState_ForceRwByDebugSyscalls(default, never):Int;

    /**
     * IPC type 0 send allowed.
     */
    @:native("MemState_IpcSendAllowed_Type0")
    extern public static var MemState_IpcSendAllowed_Type0(default, never):Int;

    /**
     * IPC type 3 send allowed.
     */
    @:native("MemState_IpcSendAllowed_Type3")
    extern public static var MemState_IpcSendAllowed_Type3(default, never):Int;

    /**
     * IPC type 1 send allowed.
     */
    @:native("MemState_IpcSendAllowed_Type1")
    extern public static var MemState_IpcSendAllowed_Type1(default, never):Int;

    /**
     * Process permission change allowed.
     */
    @:native("MemState_ProcessPermChangeAllowed")
    extern public static var MemState_ProcessPermChangeAllowed(default, never):Int;

    /**
     * Map allowed.
     */
    @:native("MemState_MapAllowed")
    extern public static var MemState_MapAllowed(default, never):Int;

    /**
     * Unmap process code memory allowed.
     */
    @:native("MemState_UnmapProcessCodeMemAllowed")
    extern public static var MemState_UnmapProcessCodeMemAllowed(default, never):Int;

    /**
     * Transfer memory allowed.
     */
    @:native("MemState_TransferMemAllowed")
    extern public static var MemState_TransferMemAllowed(default, never):Int;

    /**
     * Query physical address allowed.
     */
    @:native("MemState_QueryPAddrAllowed")
    extern public static var MemState_QueryPAddrAllowed(default, never):Int;

    /**
     * Map device allowed (svcMapDeviceAddressSpace and svcMapDeviceAddressSpaceByForce).
     *
     * @see switchLib.kernel.Svc.svcMapDeviceAddressSpace
     * @see switchLib.kernel.Svc.svcMapDeviceAddressSpaceByForce
     */
    @:native("MemState_MapDeviceAllowed")
    extern public static var MemState_MapDeviceAllowed(default, never):Int;

    /**
     * Map device aligned allowed.
     */
    @:native("MemState_MapDeviceAlignedAllowed")
    extern public static var MemState_MapDeviceAlignedAllowed(default, never):Int;

    /**
     * IPC buffer allowed.
     */
    @:native("MemState_IpcBufferAllowed")
    extern public static var MemState_IpcBufferAllowed(default, never):Int;

    /**
     * Is pool allocated.
     */
    @:native("MemState_IsPoolAllocated")
    extern public static var MemState_IsPoolAllocated(default, never):Int;

    /**
     * Alias for MemState_IsPoolAllocated.
     *
     * @see switchLib.kernel.MemoryState.MemState_IsPoolAllocated
     */
    @:native("MemState_IsRefCounted")
    extern public static var MemState_IsRefCounted(default, never):Int;

    /**
     * Map process allowed.
     */
    @:native("MemState_MapProcessAllowed")
    extern public static var MemState_MapProcessAllowed(default, never):Int;

    /**
     * Attribute change allowed.
     */
    @:native("MemState_AttrChangeAllowed")
    extern public static var MemState_AttrChangeAllowed(default, never):Int;

    /**
     * Code memory allowed.
     */
    @:native("MemState_CodeMemAllowed")
    extern public static var MemState_CodeMemAllowed(default, never):Int;
}

/**
 * Memory attribute bitmasks.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MemoryAttribute")
extern class MemoryAttribute {
    /**
     * Is borrowed memory.
     */
    @:native("MemAttr_IsBorrowed")
    extern public static var MemAttr_IsBorrowed(default, never):Int;

    /**
     * Is IPC mapped (when IpcRefCount > 0).
     */
    @:native("MemAttr_IsIpcMapped")
    extern public static var MemAttr_IsIpcMapped(default, never):Int;

    /**
     * Is device mapped (when DeviceRefCount > 0).
     */
    @:native("MemAttr_IsDeviceMapped")
    extern public static var MemAttr_IsDeviceMapped(default, never):Int;

    /**
     * Is uncached.
     */
    @:native("MemAttr_IsUncached")
    extern public static var MemAttr_IsUncached(default, never):Int;

    /**
     * Is permission locked.
     */
    @:native("MemAttr_IsPermissionLocked")
    extern public static var MemAttr_IsPermissionLocked(default, never):Int;
}

/**
 * Memory permission bitmasks.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Permission")
extern class Permission {
    /**
     * No permissions.
     */
    @:native("Perm_None")
    extern public static var Perm_None(default, never):Int;

    /**
     * Read permission.
     */
    @:native("Perm_R")
    extern public static var Perm_R(default, never):Int;

    /**
     * Write permission.
     */
    @:native("Perm_W")
    extern public static var Perm_W(default, never):Int;

    /**
     * Execute permission.
     */
    @:native("Perm_X")
    extern public static var Perm_X(default, never):Int;

    /**
     * Read/write permissions.
     */
    @:native("Perm_Rw")
    extern public static var Perm_Rw(default, never):Int;

    /**
     * Read/execute permissions.
     */
    @:native("Perm_Rx")
    extern public static var Perm_Rx(default, never):Int;

    /**
     * Don't care
     */
    @:native("Perm_DontCare")
    extern public static var Perm_DontCare(default, never):Int;
}

/**
 * Break reasons
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BreakReason")
extern class BreakReason {
    /**
     * BreakReason Panic
     */
    @:native("BreakReason_Panic")
    extern public static var BreakReason_Panic(default, never):Int;
    @:native("BreakReason_Assert")
    extern public static var BreakReason_Assert(default, never):Int;

    /**
     * BreakReason User
     */
    @:native("BreakReason_User")
    extern public static var BreakReason_User(default, never):Int;
    @:native("BreakReason_PreLoadDll")
    extern public static var BreakReason_PreLoadDll(default, never):Int;

    /**
     * BreakReason PostLoadDll
     */
    @:native("BreakReason_PostLoadDll")
    extern public static var BreakReason_PostLoadDll(default, never):Int;

    /**
     * BreakReason PreUnloadDll
     */
    @:native("BreakReason_PreUnloadDll")
    extern public static var BreakReason_PreUnloadDll(default, never):Int;
    @:native("BreakReason_PostUnloadDll")
    extern public static var BreakReason_PostUnloadDll(default, never):Int;

    /**
     * BreakReason CppException
     */
    @:native("BreakReason_CppException")
    extern public static var BreakReason_CppException(default, never):Int;

    /**
     * BreakReason NotificationOnlyFlag
     */
    @:native("BreakReason_NotificationOnlyFlag")
    extern public static var BreakReason_NotificationOnlyFlag(default, never):Int;
}

/**
 * Code memory mapping operations
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CodeMapOperation")
extern class CodeMapOperation {
    /**
     * Map owner.
     */
    @:native("CodeMapOperation_MapOwner")
    extern public static var CodeMapOperation_MapOwner(default, never):Int;

    /**
     * Map slave.
     */
    @:native("CodeMapOperation_MapSlave")
    extern public static var CodeMapOperation_MapSlave(default, never):Int;

    /**
     * Unmap owner.
     */
    @:native("CodeMapOperation_UnmapOwner")
    extern public static var CodeMapOperation_UnmapOwner(default, never):Int;

    /**
     * Unmap slave.
     */
    @:native("CodeMapOperation_UnmapSlave")
    extern public static var CodeMapOperation_UnmapSlave(default, never):Int;
}

/**
 * Limitable Resources.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LimitableResource")
extern class LimitableResource {
    /**
     * How much memory can a process map.
     */
    @:native("LimitableResource_Memory")
    extern public static var LimitableResource_Memory(default, never):Int;

    /**
     * How many threads can a process spawn.
     */
    @:native("LimitableResource_Threads")
    extern public static var LimitableResource_Threads(default, never):Int;

    /**
     * How many events can a process have.
     */
    @:native("LimitableResource_Events")
    extern public static var LimitableResource_Events(default, never):Int;

    /**
     * How many transfer memories can a process make.
     */
    @:native("LimitableResource_TransferMemories")
    extern public static var LimitableResource_TransferMemories(default, never):Int;

    /**
     * How many sessions can a process own.
     */
    @:native("LimitableResource_Sessions")
    extern public static var LimitableResource_Sessions(default, never):Int;
}

/**
 * Thread Activity.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ThreadActivity")
extern class ThreadActivity {
    /**
     * Thread can run.
     */
    @:native("ThreadActivity_Runnable")
    extern public static var ThreadActivity_Runnable(default, never):Int;

    /**
     * Thread is paused.
     */
    @:native("ThreadActivity_Paused")
    extern public static var ThreadActivity_Paused(default, never):Int;
}

/**
 * Process Information.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ProcessInfoType")
extern class ProcessInfoType {
    /**
     * What state is a process in.
     */
    @:native("ProcessInfoType_ProcessState")
    extern public static var ProcessInfoType_ProcessState(default, never):Int;
}

/**
 * Process States.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ProcessState")
extern class ProcessState {
    /**
     * Newly-created process, not yet started.
     */
    @:native("ProcessState_Created")
    extern public static var ProcessState_Created(default, never):Int;

    /**
     * Newly-created process, not yet started but attached to debugger.
     */
    @:native("ProcessState_CreatedAttached")
    extern public static var ProcessState_CreatedAttached(default, never):Int;

    /**
     * Process that is running normally (and detached from any debugger).
     */
    @:native("ProcessState_Running")
    extern public static var ProcessState_Running(default, never):Int;

    /**
     * Process that has just crashed.
     */
    @:native("ProcessState_Crashed")
    extern public static var ProcessState_Crashed(default, never):Int;

    /**
     * Process that is running normally, attached to a debugger.
     */
    @:native("ProcessState_RunningAttached")
    extern public static var ProcessState_RunningAttached(default, never):Int;

    /**
     * Process has begun exiting.
     */
    @:native("ProcessState_Exiting")
    extern public static var ProcessState_Exiting(default, never):Int;

    /**
     * Process has finished exiting.
     */
    @:native("ProcessState_Exited")
    extern public static var ProcessState_Exited(default, never):Int;

    /**
     * Process execution suspended by debugger.
     */
    @:native("ProcessState_DebugSuspended")
    extern public static var ProcessState_DebugSuspended(default, never):Int;
}

/**
 * Process Activity.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ProcessActivity")
extern class ProcessActivity {
    /**
     * Process can run.
     */
    @:native("ProcessActivity_Runnable")
    extern public static var ProcessActivity_Runnable(default, never):Int;

    /**
     * Process is paused.
     */
    @:native("ProcessActivity_Paused")
    extern public static var ProcessActivity_Paused(default, never):Int;
}

/**
 * Debug Thread Parameters.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("DebugThreadParam")
extern class DebugThreadParam {
    /**
     * DebugThreadParam ActualPriority
     */
    @:native("DebugThreadParam_ActualPriority")
    extern public static var DebugThreadParam_ActualPriority(default, never):Int;

    /**
     * DebugThreadParam State
     */
    @:native("DebugThreadParam_State")
    extern public static var DebugThreadParam_State(default, never):Int;
    @:native("DebugThreadParam_IdealCore")
    extern public static var DebugThreadParam_IdealCore(default, never):Int;

    /**
     * DebugThreadParam CurrentCore
     */
    @:native("DebugThreadParam_CurrentCore")
    extern public static var DebugThreadParam_CurrentCore(default, never):Int;

    /**
     * DebugThreadParam CoreMask
     */
    @:native("DebugThreadParam_CoreMask")
    extern public static var DebugThreadParam_CoreMask(default, never):Int;
}

/**
 * GetInfo IDs.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("InfoType")
extern class InfoType {
    /**
     * Bitmask of allowed Core IDs.
     */
    @:native("InfoType_CoreMask")
    extern public static var InfoType_CoreMask(default, never):Int;

    /**
     * Bitmask of allowed Thread Priorities.
     */
    @:native("InfoType_PriorityMask")
    extern public static var InfoType_PriorityMask(default, never):Int;

    /**
     * Base of the Alias memory region.
     */
    @:native("InfoType_AliasRegionAddress")
    extern public static var InfoType_AliasRegionAddress(default, never):Int;

    /**
     * Size of the Alias memory region.
     */
    @:native("InfoType_AliasRegionSize")
    extern public static var InfoType_AliasRegionSize(default, never):Int;

    /**
     * Base of the Heap memory region.
     */
    @:native("InfoType_HeapRegionAddress")
    extern public static var InfoType_HeapRegionAddress(default, never):Int;

    /**
     * Size of the Heap memory region.
     */
    @:native("InfoType_HeapRegionSize")
    extern public static var InfoType_HeapRegionSize(default, never):Int;

    /**
     * Total amount of memory available for process.
     */
    @:native("InfoType_TotalMemorySize")
    extern public static var InfoType_TotalMemorySize(default, never):Int;

    /**
     * Amount of memory currently used by process.
     */
    @:native("InfoType_UsedMemorySize")
    extern public static var InfoType_UsedMemorySize(default, never):Int;

    /**
     * Whether current process is being debugged.
     */
    @:native("InfoType_DebuggerAttached")
    extern public static var InfoType_DebuggerAttached(default, never):Int;

    /**
     * Current process's resource limit handle.
     */
    @:native("InfoType_ResourceLimit")
    extern public static var InfoType_ResourceLimit(default, never):Int;

    /**
     * Number of idle ticks on CPU (only usable with current thread's core).
     */
    @:native("InfoType_IdleTickCount")
    extern public static var InfoType_IdleTickCount(default, never):Int;

    /**
     * [2.0.0+] Random entropy for current process.
     */
    @:native("InfoType_RandomEntropy")
    extern public static var InfoType_RandomEntropy(default, never):Int;

    /**
     * [2.0.0+] Base of the process's address space.
     */
    @:native("InfoType_AslrRegionAddress")
    extern public static var InfoType_AslrRegionAddress(default, never):Int;

    /**
     * [2.0.0+] Size of the process's address space.
     */
    @:native("InfoType_AslrRegionSize")
    extern public static var InfoType_AslrRegionSize(default, never):Int;

    /**
     * [2.0.0+] Base of the Stack memory region.
     */
    @:native("InfoType_StackRegionAddress")
    extern public static var InfoType_StackRegionAddress(default, never):Int;

    /**
     * [2.0.0+] Size of the Stack memory region.
     */
    @:native("InfoType_StackRegionSize")
    extern public static var InfoType_StackRegionSize(default, never):Int;

    /**
     * [3.0.0+] Total memory allocated for process memory management.
     */
    @:native("InfoType_SystemResourceSizeTotal")
    extern public static var InfoType_SystemResourceSizeTotal(default, never):Int;

    /**
     * [3.0.0+] Amount of memory currently used by process memory management.
     */
    @:native("InfoType_SystemResourceSizeUsed")
    extern public static var InfoType_SystemResourceSizeUsed(default, never):Int;

    /**
     * [3.0.0+] Program ID for the process.
     */
    @:native("InfoType_ProgramId")
    extern public static var InfoType_ProgramId(default, never):Int;

    /**
     * [4.0.0-4.1.0] Min/max initial process IDs.
     */
    @:native("InfoType_InitialProcessIdRange")
    extern public static var InfoType_InitialProcessIdRange(default, never):Int;

    /**
     * [5.0.0+] Address of the process's exception context (for break).
     */
    @:native("InfoType_UserExceptionContextAddress")
    extern public static var InfoType_UserExceptionContextAddress(default, never):Int;

    /**
     * [6.0.0+] Total amount of memory available for process, excluding that for process memory
     * management.
     */
    @:native("InfoType_TotalNonSystemMemorySize")
    extern public static var InfoType_TotalNonSystemMemorySize(default, never):Int;

    /**
     * [6.0.0+] Amount of memory used by process, excluding that for process memory management.
     */
    @:native("InfoType_UsedNonSystemMemorySize")
    extern public static var InfoType_UsedNonSystemMemorySize(default, never):Int;

    /**
     * [9.0.0+] Whether the specified process is an Application.
     */
    @:native("InfoType_IsApplication")
    extern public static var InfoType_IsApplication(default, never):Int;

    /**
     * [11.0.0+] The number of free threads available to the process's resource limit.
     */
    @:native("InfoType_FreeThreadCount")
    extern public static var InfoType_FreeThreadCount(default, never):Int;

    /**
     * [13.0.0+] Number of ticks spent on thread.
     */
    @:native("InfoType_ThreadTickCount")
    extern public static var InfoType_ThreadTickCount(default, never):Int;

    /**
     * [14.0.0+] Does process have access to SVC (only usable with svcSynchronizePreemptionState at
     * present).
     *
     * @see switchLib.kernel.Svc.svcSynchronizePreemptionState
     */
    @:native("InfoType_IsSvcPermitted")
    extern public static var InfoType_IsSvcPermitted(default, never):Int;

    /**
     * [16.0.0+] Low bits of the physical address for a KIoRegion.
     */
    @:native("InfoType_IoRegionHint")
    extern public static var InfoType_IoRegionHint(default, never):Int;

    /**
     * [18.0.0+] Extra size added to the reserved region.
     */
    @:native("InfoType_AliasRegionExtraSize")
    extern public static var InfoType_AliasRegionExtraSize(default, never):Int;

    /**
     * [19.0.0+] Low bits of the process address for a KTransferMemory.
     */
    @:native("InfoType_TransferMemoryHint")
    extern public static var InfoType_TransferMemoryHint(default, never):Int;

    /**
     * [1.0.0-12.1.0] Number of ticks spent on thread.
     */
    @:native("InfoType_ThreadTickCountDeprecated")
    extern public static var InfoType_ThreadTickCountDeprecated(default, never):Int;
}

/**
 * GetSystemInfo IDs.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SystemInfoType")
extern class SystemInfoType {
    /**
     * Total amount of DRAM available to system.
     */
    @:native("SystemInfoType_TotalPhysicalMemorySize")
    extern public static var SystemInfoType_TotalPhysicalMemorySize(default, never):Int;

    /**
     * Current amount of DRAM used by system.
     */
    @:native("SystemInfoType_UsedPhysicalMemorySize")
    extern public static var SystemInfoType_UsedPhysicalMemorySize(default, never):Int;

    /**
     * Min/max initial process IDs.
     */
    @:native("SystemInfoType_InitialProcessIdRange")
    extern public static var SystemInfoType_InitialProcessIdRange(default, never):Int;
}

/**
 * GetInfo Idle/Thread Tick Count Sub IDs.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TickCountInfo")
extern class TickCountInfo {
    /**
     * Tick count on core 0.
     */
    @:native("TickCountInfo_Core0")
    extern public static var TickCountInfo_Core0(default, never):Int;

    /**
     * Tick count on core 1.
     */
    @:native("TickCountInfo_Core1")
    extern public static var TickCountInfo_Core1(default, never):Int;

    /**
     * Tick count on core 2.
     */
    @:native("TickCountInfo_Core2")
    extern public static var TickCountInfo_Core2(default, never):Int;

    /**
     * Tick count on core 3.
     */
    @:native("TickCountInfo_Core3")
    extern public static var TickCountInfo_Core3(default, never):Int;

    /**
     * ThreadTickCount: Tick count on all cores, IdleTickCount: Thread's current core.
     */
    @:native("TickCountInfo_Total")
    extern public static var TickCountInfo_Total(default, never):Int;
}

/**
 * GetInfo InitialProcessIdRange Sub IDs.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("InitialProcessIdRangeInfo")
extern class InitialProcessIdRangeInfo {
    /**
     * Lowest initial process ID.
     */
    @:native("InitialProcessIdRangeInfo_Minimum")
    extern public static var InitialProcessIdRangeInfo_Minimum(default, never):Int;

    /**
     * Highest initial process ID.
     */
    @:native("InitialProcessIdRangeInfo_Maximum")
    extern public static var InitialProcessIdRangeInfo_Maximum(default, never):Int;
}

/**
 * GetSystemInfo PhysicalMemory Sub IDs.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PhysicalMemorySystemInfo")
extern class PhysicalMemorySystemInfo {
    /**
     * Memory allocated for application usage.
     */
    @:native("PhysicalMemorySystemInfo_Application")
    extern public static var PhysicalMemorySystemInfo_Application(default, never):Int;

    /**
     * Memory allocated for applet usage.
     */
    @:native("PhysicalMemorySystemInfo_Applet")
    extern public static var PhysicalMemorySystemInfo_Applet(default, never):Int;

    /**
     * Memory allocated for system usage.
     */
    @:native("PhysicalMemorySystemInfo_System")
    extern public static var PhysicalMemorySystemInfo_System(default, never):Int;

    /**
     * Memory allocated for unsafe system usage (accessible to devices).
     */
    @:native("PhysicalMemorySystemInfo_SystemUnsafe")
    extern public static var PhysicalMemorySystemInfo_SystemUnsafe(default, never):Int;
}

/**
 * SleepThread yield types.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("YieldType")
extern class YieldType {
    /**
     * Yields to another thread on the same core.
     */
    @:native("YieldType_WithoutCoreMigration")
    extern public static var YieldType_WithoutCoreMigration(default, never):Int;

    /**
     * Yields to another thread (possibly on a different core).
     */
    @:native("YieldType_WithCoreMigration")
    extern public static var YieldType_WithCoreMigration(default, never):Int;

    /**
     * Yields and performs forced load-balancing.
     */
    @:native("YieldType_ToAnyThread")
    extern public static var YieldType_ToAnyThread(default, never):Int;
}

/**
 * SignalToAddress behaviors.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SignalType")
extern class SignalType {
    /**
     * Signals the address.
     */
    @:native("SignalType_Signal")
    extern public static var SignalType_Signal(default, never):Int;

    /**
     * Signals the address and increments its value if equal to argument.
     */
    @:native("SignalType_SignalAndIncrementIfEqual")
    extern public static var SignalType_SignalAndIncrementIfEqual(default, never):Int;

    /**
     * Signals the address and updates its value if equal to argument.
     */
    @:native("SignalType_SignalAndModifyBasedOnWaitingThreadCountIfEqual")
    extern public static var SignalType_SignalAndModifyBasedOnWaitingThreadCountIfEqual(default, never):Int;
}

/**
 * WaitForAddress behaviors.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ArbitrationType")
extern class ArbitrationType {
    /**
     * Wait if the 32-bit value is less than argument.
     */
    @:native("ArbitrationType_WaitIfLessThan")
    extern public static var ArbitrationType_WaitIfLessThan(default, never):Int;

    /**
     * Decrement the 32-bit value and wait if it is less than argument.
     */
    @:native("ArbitrationType_DecrementAndWaitIfLessThan")
    extern public static var ArbitrationType_DecrementAndWaitIfLessThan(default, never):Int;

    /**
     * Wait if the 32-bit value is equal to argument.
     */
    @:native("ArbitrationType_WaitIfEqual")
    extern public static var ArbitrationType_WaitIfEqual(default, never):Int;

    /**
     * [19.0.0+] Wait if the 64-bit value is equal to argument.
     */
    @:native("ArbitrationType_WaitIfEqual64")
    extern public static var ArbitrationType_WaitIfEqual64(default, never):Int;
}

/**
 * Memory mapping type.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MemoryMapping")
extern class MemoryMapping {
    /**
     * Mapping IO registers.
     */
    @:native("MemoryMapping_IoRegister")
    extern public static var MemoryMapping_IoRegister(default, never):Int;

    /**
     * Mapping normal memory without cache.
     */
    @:native("MemoryMapping_Uncached")
    extern public static var MemoryMapping_Uncached(default, never):Int;

    /**
     * Mapping normal memory.
     */
    @:native("MemoryMapping_Memory")
    extern public static var MemoryMapping_Memory(default, never):Int;
}

/**
 * Io Pools.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IoPoolType")
extern class IoPoolType {
    /**
     * Physical address range 0x12000000-0x1FFFFFFF
     */
    @:native("IoPoolType_PcieA2")
    extern public static var IoPoolType_PcieA2(default, never):Int;
}

/**
 * DebugEvent types
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("DebugEventType")
extern class DebugEventType {
    /**
     * DebugEventType CreateProcess
     */
    @:native("DebugEventType_CreateProcess")
    extern public static var DebugEventType_CreateProcess(default, never):Int;

    /**
     * DebugEventType CreateThread
     */
    @:native("DebugEventType_CreateThread")
    extern public static var DebugEventType_CreateThread(default, never):Int;

    /**
     * DebugEventType ExitProcess
     */
    @:native("DebugEventType_ExitProcess")
    extern public static var DebugEventType_ExitProcess(default, never):Int;

    /**
     * DebugEventType ExitThread
     */
    @:native("DebugEventType_ExitThread")
    extern public static var DebugEventType_ExitThread(default, never):Int;

    /**
     * DebugEventType Exception
     */
    @:native("DebugEventType_Exception")
    extern public static var DebugEventType_Exception(default, never):Int;
}

/**
 * Process exit reasons
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ProcessExitReason")
extern class ProcessExitReason {
    /**
     * ProcessExitReason ExitProcess
     */
    @:native("ProcessExitReason_ExitProcess")
    extern public static var ProcessExitReason_ExitProcess(default, never):Int;

    /**
     * ProcessExitReason TerminateProcess
     */
    @:native("ProcessExitReason_TerminateProcess")
    extern public static var ProcessExitReason_TerminateProcess(default, never):Int;

    /**
     * ProcessExitReason Exception
     */
    @:native("ProcessExitReason_Exception")
    extern public static var ProcessExitReason_Exception(default, never):Int;
}

/**
 * Thread exit reasons
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ThreadExitReason")
extern class ThreadExitReason {
    /**
     * ThreadExitReason ExitThread
     */
    @:native("ThreadExitReason_ExitThread")
    extern public static var ThreadExitReason_ExitThread(default, never):Int;

    /**
     * ThreadExitReason TerminateThread
     */
    @:native("ThreadExitReason_TerminateThread")
    extern public static var ThreadExitReason_TerminateThread(default, never):Int;

    /**
     * ThreadExitReason ExitProcess
     */
    @:native("ThreadExitReason_ExitProcess")
    extern public static var ThreadExitReason_ExitProcess(default, never):Int;

    /**
     * ThreadExitReason TerminateProcess
     */
    @:native("ThreadExitReason_TerminateProcess")
    extern public static var ThreadExitReason_TerminateProcess(default, never):Int;
}

/**
 * Debug exception types
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("DebugException")
extern class DebugException {
    /**
     * DebugException UndefinedInstruction
     */
    @:native("DebugException_UndefinedInstruction")
    extern public static var DebugException_UndefinedInstruction(default, never):Int;

    /**
     * DebugException InstructionAbort
     */
    @:native("DebugException_InstructionAbort")
    extern public static var DebugException_InstructionAbort(default, never):Int;

    /**
     * DebugException DataAbort
     */
    @:native("DebugException_DataAbort")
    extern public static var DebugException_DataAbort(default, never):Int;

    /**
     * DebugException AlignmentFault
     */
    @:native("DebugException_AlignmentFault")
    extern public static var DebugException_AlignmentFault(default, never):Int;

    /**
     * DebugException DebuggerAttached
     */
    @:native("DebugException_DebuggerAttached")
    extern public static var DebugException_DebuggerAttached(default, never):Int;

    /**
     * DebugException BreakPoint
     */
    @:native("DebugException_BreakPoint")
    extern public static var DebugException_BreakPoint(default, never):Int;

    /**
     * DebugException UserBreak
     */
    @:native("DebugException_UserBreak")
    extern public static var DebugException_UserBreak(default, never):Int;

    /**
     * DebugException DebuggerBreak
     */
    @:native("DebugException_DebuggerBreak")
    extern public static var DebugException_DebuggerBreak(default, never):Int;

    /**
     * DebugException UndefinedSystemCall
     */
    @:native("DebugException_UndefinedSystemCall")
    extern public static var DebugException_UndefinedSystemCall(default, never):Int;

    /**
     * [2.0.0+]
     */
    @:native("DebugException_MemorySystemError")
    extern public static var DebugException_MemorySystemError(default, never):Int;
}

/**
 * Break point types
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BreakPointType")
extern class BreakPointType {
    /**
     * BreakPointType HardwareInstruction
     */
    @:native("BreakPointType_HardwareInstruction")
    extern public static var BreakPointType_HardwareInstruction(default, never):Int;

    /**
     * BreakPointType HardwareData
     */
    @:native("BreakPointType_HardwareData")
    extern public static var BreakPointType_HardwareData(default, never):Int;
}

/**
 * DebugEvent flags
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("DebugEventFlag")
extern class DebugEventFlag {
    /**
     * DebugEventFlag Stopped
     */
    @:native("DebugEventFlag_Stopped")
    extern public static var DebugEventFlag_Stopped(default, never):Int;
}

/**
 * Address space types for CreateProcessFlags
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CreateProcessFlagAddressSpace")
extern class CreateProcessFlagAddressSpace {
    /**
     * CreateProcessFlagAddressSpace 32bit
     */
    @:native("CreateProcessFlagAddressSpace_32bit")
    extern public static var CreateProcessFlagAddressSpace_32bit(default, never):Int;

    /**
     * 36-bit width
     */
    @:native("CreateProcessFlagAddressSpace_64bitDeprecated")
    extern public static var CreateProcessFlagAddressSpace_64bitDeprecated(default, never):Int;

    /**
     * CreateProcessFlagAddressSpace 32bitWithoutAlias
     */
    @:native("CreateProcessFlagAddressSpace_32bitWithoutAlias")
    extern public static var CreateProcessFlagAddressSpace_32bitWithoutAlias(default, never):Int;

    /**
     * [2.0.0+] 39-bit width
     */
    @:native("CreateProcessFlagAddressSpace_64bit")
    extern public static var CreateProcessFlagAddressSpace_64bit(default, never):Int;
}

/**
 * Memory regions
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MemoryRegion")
extern class MemoryRegion {
    /**
     * [1.0.0-4.1.0]
     */
    @:native("MemoryRegion_Default")
    extern public static var MemoryRegion_Default(default, never):Int;

    /**
     * [2.0.0-4.1.0]
     */
    @:native("MemoryRegion_Secure")
    extern public static var MemoryRegion_Secure(default, never):Int;
}

/**
 * Svc structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Svc {
    /**
     * Set the process heap to a given size. It can both extend and shrink the heap.
     *
     * Syscall number 0x01.
     *
     * @param out_addr Variable to which write the address of the heap (which is randomized and
     * fixed by the kernel)
     * @param size Size of the heap, must be a multiple of 0x200000.
     *
     * @return ResultType
     */
    @:native("svcSetHeapSize")
    extern public static function svcSetHeapSize(out_addr:Pointer<CppVoid>, size:UInt64):ResultType;

    /**
     * Set the memory permissions of a (page-aligned) range of memory.
     *
     * Syscall number 0x02.
     *
     * @param addr Start address of the range.
     * @param size Size of the range, in bytes.
     * @param perm Permissions (see Permission).
     *
     * @remark Perm_X is not allowed. Setting write-only is not allowed either (Perm_W). This can be
     * used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     * @see switchLib.kernel.Permission
     *
     * @return ResultType
     */
    @:native("svcSetMemoryPermission")
    extern public static function svcSetMemoryPermission(addr:CppVoid, size:UInt64, perm:UInt32):ResultType;

    /**
     * Set the memory attributes of a (page-aligned) range of memory.
     *
     * Syscall number 0x03.
     *
     * @param addr Start address of the range.
     * @param size Size of the range, in bytes.
     * @param val0 State0
     * @param val1 State1
     *
     * @remark See <a href="https://switchbrew.org/wiki/SVC#svcSetMemoryAttribute">switchbrew.org
     * Wiki</a> for more details.
     *
     * @return ResultType
     */
    @:native("svcSetMemoryAttribute")
    extern public static function svcSetMemoryAttribute(addr:CppVoid, size:UInt64, val0:UInt32, val1:UInt32):ResultType;

    /**
     * Maps a memory range into a different range. Mainly used for adding guard pages around stack.
     * Source range gets reprotected to Perm_None (it can no longer be accessed), and
     * MemAttr_IsBorrowed is set in the source MemoryAttribute.
     *
     * Syscall number 0x04.
     *
     * @param dst_addr Destination address.
     * @param src_addr Source address.
     * @param size Size of the range.
     *
     * @see switchLib.kernel.MemoryAttribute.MemAttr_IsBorrowed
     * @see switchLib.kernel.MemoryAttribute
     *
     * @return ResultType
     */
    @:native("svcMapMemory")
    extern public static function svcMapMemory(dst_addr:CppVoid, src_addr:CppVoid, size:UInt64):ResultType;

    /**
     * Unmaps a region that was previously mapped with svcMapMemory.
     *
     * Syscall number 0x05.
     *
     * @param dst_addr Destination address.
     * @param src_addr Source address.
     * @param size Size of the range.
     *
     * @see switchLib.kernel.Svc.svcMapMemory
     *
     * @return ResultType
     */
    @:native("svcUnmapMemory")
    extern public static function svcUnmapMemory(dst_addr:CppVoid, src_addr:CppVoid, size:UInt64):ResultType;

    /**
     * Query information about an address. Will always fetch the lowest page-aligned mapping that
     * contains the provided address.
     *
     * Syscall number 0x06.
     *
     * @param meminfo_ptr MemoryInfo structure which will be filled in.
     * @param pageinfo Page information which will be filled in.
     * @param addr Address to query.
     *
     * @see switchLib.kernel.MemoryInfo
     *
     * @return ResultType
     */
    @:native("svcQueryMemory")
    extern public static function svcQueryMemory(meminfo_ptr:Pointer<MemoryInfo>, pageinfo:Pointer<UInt32>, addr:UInt64):ResultType;

    /**
     * @return CppVoid
     */
    @:native("svcExitProcess")
    extern public static function svcExitProcess():CppVoid;

    /**
     * Creates a thread.
     *
     * Syscall number 0x08.
     *
     * @param out
     * @param entry
     * @param arg
     * @param stack_top
     * @param prio
     * @param cpuid
     *
     * @return ResultType
     */
    @:native("svcCreateThread")
    extern public static function svcCreateThread(out:Pointer<UInt32>, entry:CppVoid, arg:CppVoid, stack_top:CppVoid, prio:Int, cpuid:Int):ResultType;

    /**
     * Starts a freshly created thread.
     *
     * Syscall number 0x09.
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("svcStartThread")
    extern public static function svcStartThread(handle:UInt32):ResultType;

    /**
     * Exits the current thread.
     *
     * Syscall number 0x0A.
     *
     * @return CppVoid
     */
    @:native("svcExitThread")
    extern public static function svcExitThread():CppVoid;

    /**
     * Sleeps the current thread for the specified amount of time.
     *
     * Syscall number 0x0B.
     *
     * @param nano Number of nanoseconds to sleep, or YieldType for yield.
     *
     * @see switchLib.kernel.YieldType
     */
    @:native("svcSleepThread")
    extern public static function svcSleepThread(nano:Int64):Void;

    /**
     * Gets a thread's priority.
     *
     * Syscall number 0x0C.
     *
     * @param priority
     * @param handle
     *
     * @return ResultType
     */
    @:native("svcGetThreadPriority")
    extern public static function svcGetThreadPriority(priority:Pointer<Int32>, handle:UInt32):ResultType;

    /**
     * Sets a thread's priority.
     *
     * Syscall number 0x0D.
     *
     * @param handle
     * @param priority
     *
     * @return ResultType
     */
    @:native("svcSetThreadPriority")
    extern public static function svcSetThreadPriority(handle:UInt32, priority:UInt32):ResultType;

    /**
     * Gets a thread's core mask.
     *
     * Syscall number 0x0E.
     *
     * @param preferred_core
     * @param affinity_mask
     * @param handle
     *
     * @return ResultType
     */
    @:native("svcGetThreadCoreMask")
    extern public static function svcGetThreadCoreMask(preferred_core:Pointer<Int32>, affinity_mask:Pointer<UInt64>, handle:UInt32):ResultType;

    /**
     * Sets a thread's core mask.
     *
     * Syscall number 0x0F.
     *
     * @param handle
     * @param preferred_core
     * @param affinity_mask
     *
     * @return ResultType
     */
    @:native("svcSetThreadCoreMask")
    extern public static function svcSetThreadCoreMask(handle:UInt32, preferred_core:Int32, affinity_mask:UInt32):ResultType;

    /**
     * Gets the current processor's number.
     *
     * Syscall number 0x10.
     *
     * @return UInt32 The current processor's number.
     */
    @:native("svcGetCurrentProcessorNumber")
    extern public static function svcGetCurrentProcessorNumber():UInt32;

    /**
     * Sets an event's signalled status.
     *
     * Syscall number 0x11.
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("svcSignalEvent")
    extern public static function svcSignalEvent(handle:UInt32):ResultType;

    /**
     * Clears an event's signalled status.
     *
     * Syscall number 0x12.
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("svcClearEvent")
    extern public static function svcClearEvent(handle:UInt32):ResultType;

    /**
     * Maps a block of shared memory.
     *
     * Syscall number 0x13.
     *
     * @param handle
     * @param addr
     * @param size
     * @param perm
     *
     * @return ResultType
     */
    @:native("svcMapSharedMemory")
    extern public static function svcMapSharedMemory(handle:UInt32, addr:CppVoid, size:SizeT, perm:UInt32):ResultType;

    /**
     * Unmaps a block of shared memory.
     *
     * Syscall number 0x14.
     *
     * @param handle
     * @param addr
     * @param size
     *
     * @return ResultType
     */
    @:native("svcUnmapSharedMemory")
    extern public static function svcUnmapSharedMemory(handle:UInt32, addr:CppVoid, size:SizeT):ResultType;

    /**
     * Creates a block of transfer memory.
     *
     * Syscall number 0x15.
     *
     * @param out
     * @param addr
     * @param size
     * @param perm
     *
     * @return ResultType
     */
    @:native("svcCreateTransferMemory")
    extern public static function svcCreateTransferMemory(out:Pointer<UInt32>, addr:CppVoid, size:SizeT, perm:UInt32):ResultType;

    /**
     * Closes a handle, decrementing the reference count of the corresponding kernel object.
     * This might result in the kernel freeing the object.
     *
     * Syscall number 0x16.
     *
     * @param handle Handle to close.
     *
     * @return ResultType
     */
    @:native("svcCloseHandle")
    extern public static function svcCloseHandle(handle:UInt32):ResultType;

    /**
     * Resets a signal.
     *
     * Syscall number 0x17.
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("svcResetSignal")
    extern public static function svcResetSignal(handle:UInt32):ResultType;

    /**
     * Waits on one or more synchronization objects, optionally with a timeout.
     *
     * Syscall number 0x18.
     *
     * \p handleCount must not be greater than MAX_WAIT_OBJECTS. This is a Horizon kernel
     * limitation.
     *
     * This is the raw syscall, which can be cancelled by svcCancelSynchronization or other means.
     * waitHandles or waitMultiHandle should normally be used instead.
     *
     * @param index
     * @param handles
     * @param handleCount
     * @param timeout
     *
     * @see MAX_WAIT_OBJECTS (switch/kernel/svc.h)
     * @see switchLib.kernel.Svc.svcCancelSynchronization
     * @see switchLib.kernel.Wait.waitHandles
     * @see waitMultiHandle (switch/kernel/wait.h)
     *
     * @return ResultType
     */
    @:native("svcWaitSynchronization")
    extern public static function svcWaitSynchronization(index:Pointer<Int32>, handles:ConstPointer<UInt32>, handleCount:Int32, timeout:UInt64):ResultType;

    /**
     * Waits a svcWaitSynchronization operation being done on a synchronization object in another
     * thread.
     *
     * Syscall number 0x19.
     *
     * @param thread
     *
     * @see switchLib.kernel.Svc.svcWaitSynchronization
     *
     * @return ResultType
     */
    @:native("svcCancelSynchronization")
    extern public static function svcCancelSynchronization(thread:UInt32):ResultType;

    /**
     * Arbitrates a mutex lock operation in userspace.
     *
     * Syscall number 0x1A.
     *
     * @param wait_tag
     * @param tag_location
     * @param self_tag
     *
     * @return ResultType
     */
    @:native("svcArbitrateLock")
    extern public static function svcArbitrateLock(wait_tag:UInt32, tag_location:Pointer<UInt32>, self_tag:UInt32):ResultType;

    /**
     * Arbitrates a mutex unlock operation in userspace.
     *
     * Syscall number 0x1B.
     *
     * @param tag_location
     *
     * @return ResultType
     */
    @:native("svcArbitrateUnlock")
    extern public static function svcArbitrateUnlock(tag_location:Pointer<UInt32>):ResultType;

    /**
     * Performs a condition variable wait operation in userspace.
     *
     * Syscall number 0x1C.
     *
     * @param key
     * @param tag_location
     * @param self_tag
     * @param timeout
     *
     * @return ResultType
     */
    @:native("svcWaitProcessWideKeyAtomic")
    extern public static function svcWaitProcessWideKeyAtomic(key:Pointer<UInt32>, tag_location:Pointer<UInt32>, self_tag:UInt32, timeout:UInt64):ResultType;

    /**
     * Performs a condition variable wake-up operation in userspace.
     *
     * Syscall number 0x1D.
     *
     * @param key
     * @param num
     */
    @:native("svcSignalProcessWideKey")
    extern public static function svcSignalProcessWideKey(key:Pointer<UInt32>, num:Int32):Void;

    /**
     * Gets the current system tick.
     *
     * Syscall number 0x1E.
     *
     * @return UInt64 The current system tick.
     */
    @:native("svcGetSystemTick")
    extern public static function svcGetSystemTick():UInt64;

    /**
     * Connects to a registered named port.
     *
     * Syscall number 0x1F.
     *
     * @param session
     * @param name
     *
     * @return ResultType
     */
    @:native("svcConnectToNamedPort")
    extern public static function svcConnectToNamedPort(session:Pointer<UInt32>, name:ConstCharStar):ResultType;

    /**
     * Sends a light IPC synchronization request to a session.
     *
     * Syscall number 0x20.
     *
     * @param session
     *
     * @return ResultType
     */
    @:native("svcSendSyncRequestLight")
    extern public static function svcSendSyncRequestLight(session:UInt32):ResultType;

    /**
     * Sends an IPC synchronization request to a session.
     *
     * Syscall number 0x21.
     *
     * @param session
     *
     * @return ResultType
     */
    @:native("svcSendSyncRequest")
    extern public static function svcSendSyncRequest(session:UInt32):ResultType;

    /**
     * Sends an IPC synchronization request to a session from an user allocated buffer.
     *
     * Syscall number 0x22.
     *
     * @param usrBuffer
     * @param size
     * @param session
     *
     * @remark size must be allocated to 0x1000 bytes.
     *
     * @return ResultType
     */
    @:native("svcSendSyncRequestWithUserBuffer")
    extern public static function svcSendSyncRequestWithUserBuffer(usrBuffer:CppVoid, size:UInt64, session:UInt32):ResultType;

    /**
     * Sends an IPC synchronization request to a session from an user allocated buffer (asynchronous
     * version).
     *
     * Syscall number 0x23.
     *
     * @param handle
     * @param usrBuffer
     * @param size
     * @param session
     *
     * @remark size must be allocated to 0x1000 bytes.
     *
     * @return ResultType
     */
    @:native("svcSendAsyncRequestWithUserBuffer")
    extern public static function svcSendAsyncRequestWithUserBuffer(handle:Pointer<UInt32>, usrBuffer:CppVoid, size:UInt64, session:UInt32):ResultType;

    /**
     * Gets the PID associated with a process.
     *
     * Syscall number 0x24.
     *
     * @param processID
     * @param handle
     *
     * @return ResultType
     */
    @:native("svcGetProcessId")
    extern public static function svcGetProcessId(processID:Pointer<UInt64>, handle:UInt32):ResultType;

    /**
     * Gets the TID associated with a process.
     *
     * Syscall number 0x25.
     *
     * @param threadID
     * @param handle
     *
     * @return ResultType
     */
    @:native("svcGetThreadId")
    extern public static function svcGetThreadId(threadID:Pointer<UInt64>, handle:UInt32):ResultType;

    /**
     * Breaks execution.
     *
     * Syscall number 0x26.
     *
     * @param breakReason Break reason (see BreakReason).
     * @param address Address of the buffer to pass to the debugger.
     * @param size Size of the buffer to pass to the debugger.
     *
     * @see switchLib.kernel.BreakReason
     *
     * @return ResultType
     */
    @:native("svcBreak")
    extern public static function svcBreak(breakReason:UInt32, address:UInt64, size:UInt64):ResultType;

    /**
     * Outputs debug text, if used during debugging.
     *
     * Syscall number 0x27.
     *
     * @param str Text to output.
     * @param size Size of the text in bytes.
     *
     * @return ResultType
     */
    @:native("svcOutputDebugString")
    extern public static function svcOutputDebugString(str:ConstCharStar, size:UInt64):ResultType;

    /**
     * Returns from an exception.
     *
     * Syscall number 0x28.
     *
     * @param res Result code.
     *
     * @return CppVoid
     */
    @:native("svcReturnFromException")
    extern public static function svcReturnFromException(res:Result):CppVoid;

    /**
     * Retrieves information about the system, or a certain kernel object.
     *
     * Syscall number 0x29.
     *
     * @param out Variable to which store the information.
     * @param id0 First ID of the property to retrieve.
     * @param handle Handle of the object to retrieve information from, or INVALID_HANDLE to
     * retrieve information about the system.
     * @param id1 Second ID of the property to retrieve.
     *
     * @remark The full list of property IDs can be found on the <a
     * href="https://switchbrew.org/wiki/SVC#svcGetInfo">switchbrew.org wiki</a>.
     * @see INVALID_HANDLE (switch/types.h)
     *
     * @return ResultType
     */
    @:native("svcGetInfo")
    extern public static function svcGetInfo(out:Pointer<UInt64>, id0:UInt32, handle:UInt32, id1:UInt64):ResultType;

    /**
     * Flushes the entire data cache (by set/way).
     *
     * Syscall number 0x2A.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * This syscall is dangerous, and should not be used.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     */
    @:native("svcFlushEntireDataCache")
    extern public static function svcFlushEntireDataCache():Void;

    /**
     * Flushes data cache for a virtual address range.
     *
     * Syscall number 0x2B.
     *
     * @param address Address of region to flush.
     * @param size Size of region to flush.
     *
     * @remark armDCacheFlush should be used instead of this syscall whenever possible.
     *
     * @return ResultType
     */
    @:native("svcFlushDataCache")
    extern public static function svcFlushDataCache(address:Pointer<Void>, size:SizeT):ResultType;

    /**
     * Maps new heap memory at the desired address. [3.0.0+]
     *
     * Syscall number 0x2C.
     *
     * @param address
     * @param size
     *
     * @return ResultType
     */
    @:native("svcMapPhysicalMemory")
    extern public static function svcMapPhysicalMemory(address:Pointer<Void>, size:UInt64):ResultType;

    /**
     * Undoes the effects of svcMapPhysicalMemory. [3.0.0+]
     *
     * Syscall number 0x2D.
     *
     * @param address
     * @param size
     *
     * @see switchLib.kernel.Svc.svcMapPhysicalMemory
     *
     * @return ResultType
     */
    @:native("svcUnmapPhysicalMemory")
    extern public static function svcUnmapPhysicalMemory(address:Pointer<Void>, size:UInt64):ResultType;

    /**
     * Gets information about a thread that will be scheduled in the future. [5.0.0+]
     *
     * Syscall number 0x2E.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out_context Output LastThreadContext for the thread that will be scheduled.
     * @param out_thread_id Output thread id for the thread that will be scheduled.
     * @param debug Debug handle.
     * @param ns Nanoseconds in the future to get scheduled thread at.
     *
     * @see switchLib.kernel.LastThreadContext
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetDebugFutureThreadInfo")
    extern public static function svcGetDebugFutureThreadInfo(out_context:Pointer<LastThreadContext>, out_thread_id:Pointer<UInt64>, debug:UInt32, ns:Int64):ResultType;

    /**
     * Gets information about the previously-scheduled thread.
     *
     * Syscall number 0x2F.
     *
     * @param out_context Output LastThreadContext for the previously scheduled thread.
     * @param out_tls_address Output tls address for the previously scheduled thread.
     * @param out_flags Output flags for the previously scheduled thread.
     *
     * @see switchLib.kernel.LastThreadContext
     *
     * @return ResultType
     */
    @:native("svcGetLastThreadInfo")
    extern public static function svcGetLastThreadInfo(out_context:Pointer<LastThreadContext>, out_tls_address:Pointer<UInt64>, out_flags:Pointer<UInt32>):ResultType;

    /**
     * Gets the maximum value a LimitableResource can have, for a Resource Limit handle.
     *
     * Syscall number 0x30.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out
     * @param reslimit_h
     * @param which
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetResourceLimitLimitValue")
    extern public static function svcGetResourceLimitLimitValue(out:Pointer<Int64>, reslimit_h:UInt32, which:Int):ResultType;

    /**
     * Gets the maximum value a LimitableResource can have, for a Resource Limit handle.
     *
     * Syscall number 0x31.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out
     * @param reslimit_h
     * @param which
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetResourceLimitCurrentValue")
    extern public static function svcGetResourceLimitCurrentValue(out:Pointer<Int64>, reslimit_h:UInt32, which:Int):ResultType;

    /**
     * Configures the pause/unpause status of a thread.
     *
     * Syscall number 0x32.
     *
     * @param thread
     * @param paused
     *
     * @return ResultType
     */
    @:native("svcSetThreadActivity")
    extern public static function svcSetThreadActivity(thread:UInt32, paused:Int):ResultType;

    /**
     * Dumps the registers of a thread paused by @ref svcSetThreadActivity (register groups: all).
     *
     * Syscall number 0x33.
     *
     * Official kernel will not dump x0..x18 if the thread is currently executing a system call, and
     * prior to 6.0.0 doesn't dump TPIDR_EL0.
     *
     * @param ctx Output thread context (register dump).
     * @param thread Thread handle.
     *
     * @return ResultType
     */
    @:native("svcGetThreadContext3")
    extern public static function svcGetThreadContext3(ctx:Pointer<ThreadContext>, thread:UInt32):ResultType;

    /**
     * Arbitrates an address depending on type and value. [4.0.0+]
     *
     * Syscall number 0x34.
     *
     * @param address Address to arbitrate.
     * @param arb_type ArbitrationType to use.
     * @param value Value to arbitrate on.
     * @param timeout Maximum time in nanoseconds to wait.
     *
     * @see switchLib.kernel.ArbitrationType
     *
     * @return ResultType
     */
    @:native("svcWaitForAddress")
    extern public static function svcWaitForAddress(address:Pointer<Void>, arb_type:UInt32, value:Int64, timeout:Int64):ResultType;

    /**
     * Signals (and updates) an address depending on type and value. [4.0.0+]
     *
     * Syscall number 0x35.
     *
     * @param address Address to arbitrate.
     * @param signal_type SignalType to use.
     * @param value Value to arbitrate on.
     * @param count Number of waiting threads to signal.
     *
     * @see switchLib.kernel.SignalType
     *
     * @return ResultType
     */
    @:native("svcSignalToAddress")
    extern public static function svcSignalToAddress(address:Pointer<Void>, signal_type:UInt32, value:Int32, count:Int32):ResultType;

    /**
     * Sets thread preemption state (used during abort/panic). [8.0.0+]
     *
     * Syscall number 0x36.
     */
    @:native("svcSynchronizePreemptionState")
    extern public static function svcSynchronizePreemptionState():Void;

    /**
     * Gets the peak value a LimitableResource has had, for a Resource Limit handle. [11.0.0+]
     *
     * Syscall number 0x37.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out
     * @param reslimit_h
     * @param which
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetResourceLimitPeakValue")
    extern public static function svcGetResourceLimitPeakValue(out:Pointer<Int64>, reslimit_h:UInt32, which:Int):ResultType;

    /**
     * Creates an IO Pool. [13.0.0+]
     *
     * Syscall number 0x39.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out_handle
     * @param pool_type
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateIoPool")
    extern public static function svcCreateIoPool(out_handle:Pointer<UInt32>, pool_type:UInt32):ResultType;

    /**
     * Creates an IO Region. [13.0.0+]
     *
     * Syscall number 0x3A.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out_handle
     * @param io_pool_h
     * @param physical_address
     * @param size
     * @param memory_mapping
     * @param perm
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateIoRegion")
    extern public static function svcCreateIoRegion(out_handle:Pointer<UInt32>, io_pool_h:UInt32, physical_address:UInt64, size:UInt64, memory_mapping:UInt32, perm:UInt32):ResultType;

    /**
     * Syscall number 0x3C.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param dump_info_type Type of information to dump.
     * @param arg0 Argument to the debugging operation.
     *
     * @name Debugging Causes the kernel to dump debug information. [1.0.0-3.0.2]
     * @see switchLib.runtime.Env.envIsSyscallHinted
     */
    @:native("svcDumpInfo")
    extern public static function svcDumpInfo(dump_info_type:UInt32, arg0:UInt64):Void;

    /**
     * Performs a debugging operation on the kernel. [4.0.0+]
     *
     * Syscall number 0x3C.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param kern_debug_type Type of debugging operation to perform.
     * @param arg0 First argument to the debugging operation.
     * @param arg1 Second argument to the debugging operation.
     * @param arg2 Third argument to the debugging operation.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     */
    @:native("svcKernelDebug")
    extern public static function svcKernelDebug(kern_debug_type:UInt32, arg0:UInt64, arg1:UInt64, arg2:UInt64):Void;

    /**
     * Performs a debugging operation on the kernel. [4.0.0+]
     *
     * Syscall number 0x3D.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param kern_trace_state Type of tracing the kernel should perform.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     */
    @:native("svcChangeKernelTraceState")
    extern public static function svcChangeKernelTraceState(kern_trace_state:UInt32):Void;

    /**
     * Creates an IPC session.
     *
     * Syscall number 0x40.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param server_handle
     * @param client_handle
     * @param unk0
     * @param unk1
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateSession")
    extern public static function svcCreateSession(server_handle:Pointer<UInt32>, client_handle:Pointer<UInt32>, unk0:UInt32, unk1:UInt64):ResultType;

    /**
     * Accepts an IPC session.
     *
     * Syscall number 0x41.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param session_handle
     * @param port_handle
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcAcceptSession")
    extern public static function svcAcceptSession(session_handle:Pointer<UInt32>, port_handle:UInt32):ResultType;

    /**
     * Performs light IPC input/output.
     *
     * Syscall number 0x42.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param handle Server or port handle to act on.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcReplyAndReceiveLight")
    extern public static function svcReplyAndReceiveLight(handle:UInt32):ResultType;

    /**
     * Performs IPC input/output.
     *
     * Syscall number 0x43.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param index
     * @param handles
     * @param handleCount
     * @param replyTarget
     * @param timeout
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcReplyAndReceive")
    extern public static function svcReplyAndReceive(index:Pointer<Int32>, handles:ConstPointer<UInt32>, handleCount:Int32, replyTarget:UInt32, timeout:UInt64):ResultType;

    /**
     * Performs IPC input/output from an user allocated buffer.
     *
     * Syscall number 0x44.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param index
     * @param usrBuffer
     * @param size
     * @param handles
     * @param handleCount
     * @param replyTarget
     * @param timeout
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcReplyAndReceiveWithUserBuffer")
    extern public static function svcReplyAndReceiveWithUserBuffer(index:Pointer<Int32>, usrBuffer:CppVoid, size:UInt64, handles:ConstPointer<UInt32>, handleCount:Int32, replyTarget:UInt32, timeout:UInt64):ResultType;

    /**
     * Creates a system event.
     *
     * Syscall number 0x45.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param server_handle
     * @param client_handle
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateEvent")
    extern public static function svcCreateEvent(server_handle:Pointer<UInt32>, client_handle:Pointer<UInt32>):ResultType;

    /**
     * Maps an IO Region. [13.0.0+]
     *
     * Syscall number 0x46.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param io_region_h
     * @param address
     * @param size
     * @param perm
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcMapIoRegion")
    extern public static function svcMapIoRegion(io_region_h:UInt32, address:Pointer<Void>, size:UInt64, perm:UInt32):ResultType;

    /**
     * Undoes the effects of svcMapIoRegion. [13.0.0+]
     *
     * Syscall number 0x47.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param io_region_h
     * @param address
     * @param size
     *
     * @see switchLib.kernel.Svc.svcMapIoRegion
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcUnmapIoRegion")
    extern public static function svcUnmapIoRegion(io_region_h:UInt32, address:Pointer<Void>, size:UInt64):ResultType;

    /**
     * Maps unsafe memory (usable for GPU DMA) for a system module at the desired address. [5.0.0+]
     *
     * Syscall number 0x48.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param address
     * @param size
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcMapPhysicalMemoryUnsafe")
    extern public static function svcMapPhysicalMemoryUnsafe(address:Pointer<Void>, size:UInt64):ResultType;

    /**
     * Undoes the effects of svcMapPhysicalMemoryUnsafe. [5.0.0+]
     *
     * Syscall number 0x49.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param address
     * @param size
     *
     * @see switchLib.kernel.Svc.svcMapPhysicalMemoryUnsafe
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcUnmapPhysicalMemoryUnsafe")
    extern public static function svcUnmapPhysicalMemoryUnsafe(address:Pointer<Void>, size:UInt64):ResultType;

    /**
     * Sets the system-wide limit for unsafe memory mappable using svcMapPhysicalMemoryUnsafe.
     * [5.0.0+]
     *
     * Syscall number 0x4A.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param size
     *
     * @see switchLib.kernel.Svc.svcMapPhysicalMemoryUnsafe
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcSetUnsafeLimit")
    extern public static function svcSetUnsafeLimit(size:UInt64):ResultType;

    /**
     * Creates code memory in the caller's address space [4.0.0+].
     *
     * Syscall number 0x4B.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param code_handle
     * @param src_addr
     * @param size
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateCodeMemory")
    extern public static function svcCreateCodeMemory(code_handle:Pointer<UInt32>, src_addr:CppVoid, size:UInt64):ResultType;

    /**
     * Maps code memory in the caller's address space [4.0.0+].
     *
     * Syscall number 0x4C.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param code_handle
     * @param op
     * @param dst_addr
     * @param size
     * @param perm
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcControlCodeMemory")
    extern public static function svcControlCodeMemory(code_handle:UInt32, op:Int, dst_addr:CppVoid, size:UInt64, perm:UInt64):ResultType;

    /**
     * Causes the system to enter deep sleep.
     *
     * Syscall number 0x4D.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     */
    @:native("svcSleepSystem")
    extern public static function svcSleepSystem():Void;

    /**
     * Reads/writes a protected MMIO register.
     *
     * Syscall number 0x4E.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param outVal
     * @param regAddr
     * @param rwMask
     * @param inVal
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcReadWriteRegister")
    extern public static function svcReadWriteRegister(outVal:Pointer<UInt32>, regAddr:UInt64, rwMask:UInt32, inVal:UInt32):ResultType;

    /**
     * Configures the pause/unpause status of a process.
     *
     * Syscall number 0x4F.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param process
     * @param paused
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcSetProcessActivity")
    extern public static function svcSetProcessActivity(process:UInt32, paused:Int):ResultType;

    /**
     * Creates a block of shared memory.
     *
     * Syscall number 0x50.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out
     * @param size
     * @param local_perm
     * @param other_perm
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateSharedMemory")
    extern public static function svcCreateSharedMemory(out:Pointer<UInt32>, size:SizeT, local_perm:UInt32, other_perm:UInt32):ResultType;

    /**
     * Maps a block of transfer memory.
     *
     * Syscall number 0x51.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param tmem_handle
     * @param addr
     * @param size
     * @param perm
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcMapTransferMemory")
    extern public static function svcMapTransferMemory(tmem_handle:UInt32, addr:CppVoid, size:SizeT, perm:UInt32):ResultType;

    /**
     * Unmaps a block of transfer memory.
     *
     * Syscall number 0x52.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param tmem_handle
     * @param addr
     * @param size
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcUnmapTransferMemory")
    extern public static function svcUnmapTransferMemory(tmem_handle:UInt32, addr:CppVoid, size:SizeT):ResultType;

    /**
     * Creates an event and binds it to a specific hardware interrupt.
     *
     * Syscall number 0x53.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param handle
     * @param irqNum
     * @param flag
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateInterruptEvent")
    extern public static function svcCreateInterruptEvent(handle:Pointer<UInt32>, irqNum:UInt64, flag:UInt32):ResultType;

    /**
     * Queries information about a certain virtual address, including its physical address.
     *
     * Syscall number 0x54.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out
     * @param virtaddr
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcQueryPhysicalAddress")
    extern public static function svcQueryPhysicalAddress(out:Pointer<PhysicalMemoryInfo>, virtaddr:UInt64):ResultType;

    /**
     * Returns a virtual address mapped to a given IO range.
     *
     * Syscall number 0x55.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * Only exists on [10.0.0+]. For older versions use svcLegacyQueryIoMapping.
     *
     * @param virtaddr
     * @param out_size
     * @param physaddr
     * @param size
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     * @see switchLib.kernel.Svc.svcLegacyQueryIoMapping
     *
     * @return ResultType
     */
    @:native("svcQueryMemoryMapping")
    extern public static function svcQueryMemoryMapping(virtaddr:Pointer<UInt64>, out_size:Pointer<UInt64>, physaddr:UInt64, size:UInt64):ResultType;

    /**
     * Returns a virtual address mapped to a given IO range.
     *
     * Syscall number 0x55.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * Only exists on [1.0.0-9.2.0]. For newer versions use svcQueryMemoryMapping.
     *
     * @param virtaddr
     * @param physaddr
     * @param size
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     * @see switchLib.kernel.Svc.svcQueryMemoryMapping
     *
     * @return ResultType
     */
    @:native("svcLegacyQueryIoMapping")
    extern public static function svcLegacyQueryIoMapping(virtaddr:Pointer<UInt64>, physaddr:UInt64, size:UInt64):ResultType;

    /**
     * Creates a virtual address space for binding device address spaces.
     *
     * Syscall number 0x56.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param handle
     * @param dev_addr
     * @param dev_size
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateDeviceAddressSpace")
    extern public static function svcCreateDeviceAddressSpace(handle:Pointer<UInt32>, dev_addr:UInt64, dev_size:UInt64):ResultType;

    /**
     * Attaches a device address space to a device.
     *
     * Syscall number 0x57.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param device
     * @param handle
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcAttachDeviceAddressSpace")
    extern public static function svcAttachDeviceAddressSpace(device:UInt64, handle:UInt32):ResultType;

    /**
     * Detaches a device address space from a device.
     *
     * Syscall number 0x58.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param device
     * @param handle
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcDetachDeviceAddressSpace")
    extern public static function svcDetachDeviceAddressSpace(device:UInt64, handle:UInt32):ResultType;

    /**
     * Maps an attached device address space to an userspace address.
     *
     * Syscall number 0x59.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param handle
     * @param proc_handle
     * @param map_addr
     * @param dev_size
     * @param dev_addr
     * @param option
     *
     * @remark The userspace destination address must have the MemState_MapDeviceAllowed bit set.
     * @see switchLib.kernel.MemoryState.MemState_MapDeviceAllowed
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcMapDeviceAddressSpaceByForce")
    extern public static function svcMapDeviceAddressSpaceByForce(handle:UInt32, proc_handle:UInt32, map_addr:UInt64, dev_size:UInt64, dev_addr:UInt64, option:UInt32):ResultType;

    /**
     * Maps an attached device address space to an userspace address.
     *
     * Syscall number 0x5A.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param handle
     * @param proc_handle
     * @param map_addr
     * @param dev_size
     * @param dev_addr
     * @param option
     *
     * @remark The userspace destination address must have the MemState_MapDeviceAlignedAllowed bit
     * set.
     * @see switchLib.kernel.MemoryState.MemState_MapDeviceAlignedAllowed
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcMapDeviceAddressSpaceAligned")
    extern public static function svcMapDeviceAddressSpaceAligned(handle:UInt32, proc_handle:UInt32, map_addr:UInt64, dev_size:UInt64, dev_addr:UInt64, option:UInt32):ResultType;

    /**
     * Maps an attached device address space to an userspace address. [1.0.0-12.1.0]
     *
     * Syscall number 0x5B.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out_mapped_size
     * @param handle
     * @param proc_handle
     * @param map_addr
     * @param dev_size
     * @param dev_addr
     * @param perm
     *
     * @remark The userspace destination address must have the MemState_MapDeviceAlignedAllowed bit
     * set.
     * @see switchLib.kernel.MemoryState.MemState_MapDeviceAlignedAllowed
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcMapDeviceAddressSpace")
    extern public static function svcMapDeviceAddressSpace(out_mapped_size:Pointer<UInt64>, handle:UInt32, proc_handle:UInt32, map_addr:UInt64, dev_size:UInt64, dev_addr:UInt64, perm:UInt32):ResultType;

    /**
     * Unmaps an attached device address space from an userspace address.
     *
     * Syscall number 0x5C.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param handle
     * @param proc_handle
     * @param map_addr
     * @param map_size
     * @param dev_addr
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcUnmapDeviceAddressSpace")
    extern public static function svcUnmapDeviceAddressSpace(handle:UInt32, proc_handle:UInt32, map_addr:UInt64, map_size:UInt64, dev_addr:UInt64):ResultType;

    /**
     * Invalidates data cache for a virtual address range within a process.
     *
     * Syscall number 0x5D.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param process
     * @param address Address of region to invalidate.
     * @param size Size of region to invalidate.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcInvalidateProcessDataCache")
    extern public static function svcInvalidateProcessDataCache(process:UInt32, address:UInt64, size:SizeT):ResultType;

    /**
     * Stores data cache for a virtual address range within a process.
     *
     * Syscall number 0x5E.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param process
     * @param address Address of region to store.
     * @param size Size of region to store.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcStoreProcessDataCache")
    extern public static function svcStoreProcessDataCache(process:UInt32, address:UInt64, size:SizeT):ResultType;

    /**
     * Flushes data cache for a virtual address range within a process.
     *
     * Syscall number 0x5F.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param process
     * @param address Address of region to flush.
     * @param size Size of region to flush.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcFlushProcessDataCache")
    extern public static function svcFlushProcessDataCache(process:UInt32, address:UInt64, size:SizeT):ResultType;

    /**
     * Debugs an active process.
     *
     * Syscall number 0x60.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param debug
     * @param processID
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcDebugActiveProcess")
    extern public static function svcDebugActiveProcess(debug:Pointer<UInt32>, processID:UInt64):ResultType;

    /**
     * Breaks an active debugging session.
     *
     * Syscall number 0x61.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param debug
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcBreakDebugProcess")
    extern public static function svcBreakDebugProcess(debug:UInt32):ResultType;

    /**
     * Terminates the process of an active debugging session.
     *
     * Syscall number 0x62.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param debug
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcTerminateDebugProcess")
    extern public static function svcTerminateDebugProcess(debug:UInt32):ResultType;

    /**
     * Gets an incoming debug event from a debugging session.
     *
     * Syscall number 0x63.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param event_out
     * @param debug
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetDebugEvent")
    extern public static function svcGetDebugEvent(event_out:Pointer<DebugEventInfo>, debug:UInt32):ResultType;

    /**
     * Continues a debugging session.
     *
     * Syscall number 0x64.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * Only exists on [3.0.0+]. For older versions use svcLegacyContinueDebugEvent.
     *
     * @param debug
     * @param flags
     * @param tid_list
     * @param num_tids
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     * @see switchLib.kernel.Svc.svcLegacyContinueDebugEvent
     *
     * @return ResultType
     */
    @:native("svcContinueDebugEvent")
    extern public static function svcContinueDebugEvent(debug:UInt32, flags:UInt32, tid_list:Pointer<UInt64>, num_tids:UInt32):ResultType;

    /**
     * Continues a debugging session.
     *
     * Syscall number 0x64.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * Only exists on [1.0.0-2.3.0]. For newer versions use svcContinueDebugEvent.
     *
     * @param debug
     * @param flags
     * @param threadID
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     * @see switchLib.kernel.Svc.svcContinueDebugEvent
     *
     * @return ResultType
     */
    @:native("svcLegacyContinueDebugEvent")
    extern public static function svcLegacyContinueDebugEvent(debug:UInt32, flags:UInt32, threadID:UInt64):ResultType;

    /**
     * Gets the context (dump the registers) of a thread in a debugging session.
     *
     * Syscall number 0x67.
     *
     * Official kernel will not dump any CPU GPR if the thread is currently executing a system call
     * (except @ref svcBreak and @ref svcReturnFromException).
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param ctx Output thread context (register dump).
     * @param debug Debug handle.
     * @param threadID ID of the thread to dump the context of.
     * @param flags Register groups to select, combination of @ref RegisterGroup flags.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetDebugThreadContext")
    extern public static function svcGetDebugThreadContext(ctx:Pointer<ThreadContext>, debug:UInt32, threadID:UInt64, flags:UInt32):ResultType;

    /**
     * Gets the context (dump the registers) of a thread in a debugging session.
     *
     * Syscall number 0x68.
     *
     * Official kernel will return an error if the thread is currently executing a system call
     * (except @ref svcBreak and @ref svcReturnFromException).
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param debug Debug handle.
     * @param threadID ID of the thread to set the context of.
     * @param ctx Input thread context (register dump).
     * @param flags Register groups to select, combination of @ref RegisterGroup flags.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcSetDebugThreadContext")
    extern public static function svcSetDebugThreadContext(debug:UInt32, threadID:UInt64, ctx:ConstPointer<ThreadContext>, flags:UInt32):ResultType;

    /**
     * Retrieves a list of all running processes.
     *
     * Syscall number 0x65.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param num_out
     * @param pids_out
     * @param max_pids
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetProcessList")
    extern public static function svcGetProcessList(num_out:Pointer<Int32>, pids_out:Pointer<UInt64>, max_pids:UInt32):ResultType;

    /**
     * Retrieves a list of all threads for a debug handle (or zero).
     *
     * Syscall number 0x66.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param num_out
     * @param tids_out
     * @param max_tids
     * @param debug
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetThreadList")
    extern public static function svcGetThreadList(num_out:Pointer<Int32>, tids_out:Pointer<UInt64>, max_tids:UInt32, debug:UInt32):ResultType;

    /**
     * Queries memory information from a process that is being debugged.
     *
     * Syscall number 0x69.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param meminfo_ptr
     * @param pageinfo
     * @param debug
     * @param addr
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcQueryDebugProcessMemory")
    extern public static function svcQueryDebugProcessMemory(meminfo_ptr:Pointer<MemoryInfo>, pageinfo:Pointer<UInt32>, debug:UInt32, addr:UInt64):ResultType;

    /**
     * Reads memory from a process that is being debugged.
     *
     * Syscall number 0x6A.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param buffer
     * @param debug
     * @param addr
     * @param size
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcReadDebugProcessMemory")
    extern public static function svcReadDebugProcessMemory(buffer:CppVoid, debug:UInt32, addr:UInt64, size:UInt64):ResultType;

    /**
     * Writes to memory in a process that is being debugged.
     *
     * Syscall number 0x6B.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param debug
     * @param buffer
     * @param addr
     * @param size
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcWriteDebugProcessMemory")
    extern public static function svcWriteDebugProcessMemory(debug:UInt32, buffer:ConstPointer<CppVoid>, addr:UInt64, size:UInt64):ResultType;

    /**
     * Sets one of the hardware breakpoints.
     *
     * Syscall number 0x6C.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param which
     * @param flags
     * @param value
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcSetHardwareBreakPoint")
    extern public static function svcSetHardwareBreakPoint(which:UInt32, flags:UInt64, value:UInt64):ResultType;

    /**
     * Gets parameters from a thread in a debugging session.
     *
     * Syscall number 0x6D.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out_64
     * @param out_32
     * @param debug
     * @param threadID
     * @param param
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetDebugThreadParam")
    extern public static function svcGetDebugThreadParam(out_64:Pointer<UInt64>, out_32:Pointer<UInt32>, debug:UInt32, threadID:UInt64, param:Int):ResultType;

    /**
     * Retrieves privileged information about the system, or a certain kernel object.
     *
     * Syscall number 0x6F.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out Variable to which store the information.
     * @param id0 First ID of the property to retrieve.
     * @param handle Handle of the object to retrieve information from, or INVALID_HANDLE to
     * retrieve information about the system.
     * @param id1 Second ID of the property to retrieve.
     *
     * @remark The full list of property IDs can be found on the <a
     * href="https://switchbrew.org/wiki/SVC#svcGetSystemInfo">switchbrew.org wiki</a>.
     * @see INVALID_HANDLE (switch/types.h)
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetSystemInfo")
    extern public static function svcGetSystemInfo(out:Pointer<UInt64>, id0:UInt64, handle:UInt32, id1:UInt64):ResultType;

    /**
     * Creates a port.
     *
     * Syscall number 0x70.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param portServer
     * @param portClient
     * @param max_sessions
     * @param is_light
     * @param name
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreatePort")
    extern public static function svcCreatePort(portServer:Pointer<UInt32>, portClient:Pointer<UInt32>, max_sessions:Int32, is_light:Bool, name:ConstCharStar):ResultType;

    /**
     * Manages a named port.
     *
     * Syscall number 0x71.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param portServer
     * @param name
     * @param maxSessions
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcManageNamedPort")
    extern public static function svcManageNamedPort(portServer:Pointer<UInt32>, name:ConstCharStar, maxSessions:Int32):ResultType;

    /**
     * Manages a named port.
     *
     * Syscall number 0x72.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param session
     * @param port
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcConnectToPort")
    extern public static function svcConnectToPort(session:Pointer<UInt32>, port:UInt32):ResultType;

    /**
     * Sets the memory permissions for the specified memory with the supplied process handle.
     *
     * Syscall number 0x73.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param proc Process handle.
     * @param addr Address of the memory.
     * @param size Size of the memory.
     * @param perm Permissions (see Permission).
     *
     * @remark This returns an error (0xD801) when \p perm is >0x5, hence -WX and RWX are not
     * allowed.
     * @see switchLib.kernel.Permission
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcSetProcessMemoryPermission")
    extern public static function svcSetProcessMemoryPermission(proc:UInt32, addr:UInt64, size:UInt64, perm:UInt32):ResultType;

    /**
     * Maps the src address from the supplied process handle into the current process.
     *
     * Syscall number 0x74.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param dst Address to which map the memory in the current process.
     * @param proc Process handle.
     * @param src Source mapping address.
     * @param size Size of the memory.
     *
     * @remark This allows mapping code and rodata with RW- permission.
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcMapProcessMemory")
    extern public static function svcMapProcessMemory(dst:CppVoid, proc:UInt32, src:UInt64, size:UInt64):ResultType;

    /**
     * Undoes the effects of svcMapProcessMemory.
     *
     * Syscall number 0x75.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param dst Destination mapping address
     * @param proc Process handle.
     * @param src Address of the memory in the process.
     * @param size Size of the memory.
     *
     * @remark This allows mapping code and rodata with RW- permission.
     * @see switchLib.kernel.Svc.svcMapProcessMemory
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcUnmapProcessMemory")
    extern public static function svcUnmapProcessMemory(dst:CppVoid, proc:UInt32, src:UInt64, size:UInt64):ResultType;

    /**
     * Equivalent to svcQueryMemory, for another process.
     *
     * Syscall number 0x76.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param meminfo_ptr MemoryInfo structure which will be filled in.
     * @param pageinfo Page information which will be filled in.
     * @param proc Process handle.
     * @param addr Address to query.
     *
     * @see switchLib.kernel.Svc.svcQueryMemory
     * @see switchLib.kernel.MemoryInfo
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcQueryProcessMemory")
    extern public static function svcQueryProcessMemory(meminfo_ptr:Pointer<MemoryInfo>, pageinfo:Pointer<UInt32>, proc:UInt32, addr:UInt64):ResultType;

    /**
     * Maps normal heap in a certain process as executable code (used when loading NROs).
     *
     * Syscall number 0x77.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param proc Process handle (cannot be CUR_PROCESS_HANDLE).
     * @param dst Destination mapping address.
     * @param src Source mapping address.
     * @param size Size of the mapping.
     *
     * @see CUR_PROCESS_HANDLE (switch/kernel/svc.h)
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcMapProcessCodeMemory")
    extern public static function svcMapProcessCodeMemory(proc:UInt32, dst:UInt64, src:UInt64, size:UInt64):ResultType;

    /**
     * Undoes the effects of svcMapProcessCodeMemory.
     *
     * Syscall number 0x78.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param proc Process handle (cannot be CUR_PROCESS_HANDLE).
     * @param dst Destination mapping address.
     * @param src Source mapping address.
     * @param size Size of the mapping.
     *
     * @see switchLib.kernel.Svc.svcMapProcessCodeMemory
     * @see CUR_PROCESS_HANDLE (switch/kernel/svc.h)
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcUnmapProcessCodeMemory")
    extern public static function svcUnmapProcessCodeMemory(proc:UInt32, dst:UInt64, src:UInt64, size:UInt64):ResultType;

    /**
     * Creates a new process.
     *
     * Syscall number 0x79.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out
     * @param proc_info
     * @param caps
     * @param cap_num
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateProcess")
    extern public static function svcCreateProcess(out:Pointer<UInt32>, proc_info:ConstPointer<CppVoid>, caps:ConstPointer<UInt32>, cap_num:UInt64):ResultType;

    /**
     * Starts executing a freshly created process.
     *
     * Syscall number 0x7A.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param proc
     * @param main_prio
     * @param default_cpu
     * @param stack_size
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcStartProcess")
    extern public static function svcStartProcess(proc:UInt32, main_prio:Int32, default_cpu:Int32, stack_size:UInt32):ResultType;

    /**
     * Terminates a running process.
     *
     * Syscall number 0x7B.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param proc
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcTerminateProcess")
    extern public static function svcTerminateProcess(proc:UInt32):ResultType;

    /**
     * Gets a ProcessInfoType for a process.
     *
     * Syscall number 0x7C.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out
     * @param proc
     * @param which
     *
     * @see switchLib.kernel.ProcessInfoType
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcGetProcessInfo")
    extern public static function svcGetProcessInfo(out:Pointer<Int64>, proc:UInt32, which:Int):ResultType;

    /**
     * Creates a new Resource Limit handle.
     *
     * Syscall number 0x7D.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param out
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcCreateResourceLimit")
    extern public static function svcCreateResourceLimit(out:Pointer<UInt32>):ResultType;

    /**
     * Sets the value for a LimitableResource for a Resource Limit handle.
     *
     * Syscall number 0x7E.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param reslimit
     * @param which
     * @param value
     *
     * @see switchLib.kernel.LimitableResource
     * @see switchLib.runtime.Env.envIsSyscallHinted
     *
     * @return ResultType
     */
    @:native("svcSetResourceLimitLimitValue")
    extern public static function svcSetResourceLimitLimitValue(reslimit:UInt32, which:Int, value:UInt64):ResultType;

    /**
     * Calls a secure monitor function (TrustZone, EL3).
     *
     * Syscall number 0x7F.
     *
     * This is a privileged syscall. Use envIsSyscallHinted to check if it is available.
     *
     * @param regs Arguments to pass to the secure monitor.
     *
     * @see switchLib.runtime.Env.envIsSyscallHinted
     */
    @:native("svcCallSecureMonitor")
    extern public static function svcCallSecureMonitor(regs:Pointer<SecmonArgs>):Void;

    /**
     * Maps new insecure memory at the desired address. [15.0.0+]
     *
     * Syscall number 0x90.
     *
     * @param address
     * @param size
     *
     * @return ResultType
     */
    @:native("svcMapInsecurePhysicalMemory")
    extern public static function svcMapInsecurePhysicalMemory(address:Pointer<Void>, size:UInt64):ResultType;

    /**
     * Undoes the effects of svcMapInsecureMemory. [15.0.0+]
     *
     * Syscall number 0x91.
     *
     * @param address
     * @param size
     *
     * @see svcMapInsecureMemory (switch/kernel/svc.h)
     *
     * @return ResultType
     */
    @:native("svcUnmapInsecurePhysicalMemory")
    extern public static function svcUnmapInsecurePhysicalMemory(address:Pointer<Void>, size:UInt64):ResultType;
}
