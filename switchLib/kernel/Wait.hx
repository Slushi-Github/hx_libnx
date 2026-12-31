// wait.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Waiter structure, representing any generic waitable synchronization object; both kernel-mode and
 * user-mode.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Waiter")
@:structAccess
extern class Waiter {
    /**
     * type
     */
    @:native("type")
    extern public var type:Int;

    /**
     * This might result in the kernel freeing the object.
     */
    @:native("handle")
    extern public var handle:UInt32;

    /**
     * waitable
     */
    @:native("waitable")
    extern public var waitable:Pointer<Waitable>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Waitable structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Waitable")
@:structAccess
extern class Waitable {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * WaiterType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WaiterType")
extern class WaiterType {
    /**
     * WaiterType Handle
     */
    @:native("WaiterType_Handle")
    extern public static var WaiterType_Handle(default, never):Int;

    /**
     * WaiterType HandleWithClear
     */
    @:native("WaiterType_HandleWithClear")
    extern public static var WaiterType_HandleWithClear(default, never):Int;

    /**
     * WaiterType Waitable
     */
    @:native("WaiterType_Waitable")
    extern public static var WaiterType_Waitable(default, never):Int;
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Wait {
    /**
     * Waits for an arbitrary number of generic waitable synchronization objects, optionally with a
     * timeout.
     *
     * The number of objects must not be greater than MAX_WAIT_OBJECTS. This is a Horizon kernel
     * limitation.
     *
     * @param idx_out Variable that will received the index of the signalled object.
     * @param objects Array containing Waiter structures.
     * @param num_objects Number of objects in the array.
     * @param timeout Timeout (in nanoseconds).
     *
     * @see switchLib.kernel.Waiter
     * @see MAX_WAIT_OBJECTS (switch/kernel/svc.h)
     *
     * @return ResultType
     */
    @:native("waitObjects")
    extern public static function waitObjects(idx_out:Pointer<Int32>, objects:ConstPointer<Waiter>, num_objects:Int32, timeout:UInt64):ResultType;

    /**
     * Waits for an arbitrary number of kernel synchronization objects, optionally with a timeout.
     * This function replaces svcWaitSynchronization.
     *
     * The number of objects must not be greater than MAX_WAIT_OBJECTS. This is a Horizon kernel
     * limitation.
     *
     * @param idx_out Variable that will received the index of the signalled object.
     * @param handles Array containing handles.
     * @param num_handles Number of handles in the array.
     * @param timeout Timeout (in nanoseconds).
     *
     * @see switchLib.kernel.Svc.svcWaitSynchronization
     * @see MAX_WAIT_OBJECTS (switch/kernel/svc.h)
     *
     * @return ResultType
     */
    @:native("waitHandles")
    extern public static function waitHandles(idx_out:Pointer<Int32>, handles:ConstPointer<UInt32>, num_handles:Int32, timeout:UInt64):ResultType;
}
