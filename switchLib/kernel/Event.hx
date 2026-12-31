// event.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Event {
    /**
     * Creates a kernel-mode event.
     *
     * This is a privileged operation; in normal circumstances applications shouldn't use this
     * function.
     *
     * @param t Pointer to Event structure.
     * @param autoclear Autoclear flag.
     *
     * @see switchLib.kernel.Event
     *
     * @return ResultType
     */
    @:native("eventCreate")
    extern public static function eventCreate(t:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * Loads a kernel-mode event obtained from IPC.
     *
     * @param t Pointer to Event structure.
     * @param handle Read-only event handle.
     * @param autoclear Autoclear flag.
     *
     * @see switchLib.kernel.Event
     */
    @:native("eventLoadRemote")
    extern public static function eventLoadRemote(t:Pointer<Event>, handle:UInt32, autoclear:Bool):Void;

    /**
     * Closes a kernel-mode event.
     *
     * @param t Pointer to Event structure.
     *
     * @see switchLib.kernel.Event
     */
    @:native("eventClose")
    extern public static function eventClose(t:Pointer<Event>):Void;

    /**
     * Waits on a kernel-mode event.
     *
     * @param t Pointer to Event structure.
     * @param timeout Timeout in nanoseconds (pass UINT64_MAX to wait indefinitely).
     *
     * @see switchLib.kernel.Event
     *
     * @return ResultType
     */
    @:native("eventWait")
    extern public static function eventWait(t:Pointer<Event>, timeout:UInt64):ResultType;

    /**
     * Signals a kernel-mode event.
     *
     * This function only works for events initialized with eventCreate, it doesn't work with events
     * initialized with eventLoadRemote.
     *
     * This is a privileged operation; in normal circumstances applications shouldn't use this
     * function.
     *
     * @param t Pointer to Event structure.
     *
     * @see switchLib.kernel.Event
     * @see switchLib.kernel.Event.eventCreate
     * @see switchLib.kernel.Event.eventLoadRemote
     *
     * @return ResultType
     */
    @:native("eventFire")
    extern public static function eventFire(t:Pointer<Event>):ResultType;

    /**
     * Clears a kernel-mode event.
     *
     * This function shouldn't be used on autoclear events.
     *
     * @param t Pointer to Event structure.
     *
     * @see switchLib.kernel.Event
     *
     * @return ResultType
     */
    @:native("eventClear")
    extern public static function eventClear(t:Pointer<Event>):ResultType;
}
