// levent.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * User-mode light event structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LEvent")
@:structAccess
extern class LEvent {
    /**
     * counter
     */
    @:native("counter")
    extern public var counter:UInt32;

    /**
     * autoclear
     */
    @:native("autoclear")
    extern public var autoclear:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author fincs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Levent {
    /**
     * Waits on a user-mode light event.
     *
     * @param le Pointer to LEvent structure.
     * @param timeout_ns Timeout in nanoseconds (pass UINT64_MAX to wait indefinitely).
     *
     * @see switchLib.kernel.LEvent
     *
     * @return Bool true if wait succeeded, false if wait timed out.
     */
    @:native("leventWait")
    extern public static function leventWait(le:Pointer<Levent>, timeout_ns:UInt64):Bool;

    /**
     * Polls a user-mode light event.
     *
     * @param le Pointer to LEvent structure.
     *
     * @see switchLib.kernel.LEvent
     *
     * @return Bool true if event is signaled, false otherwise.
     */
    @:native("leventTryWait")
    extern public static function leventTryWait(le:Pointer<Levent>):Bool;

    /**
     * Signals a user-mode light event.
     *
     * @param le Pointer to LEvent structure.
     *
     * @see switchLib.kernel.LEvent
     */
    @:native("leventSignal")
    extern public static function leventSignal(le:Pointer<Levent>):Void;

    /**
     * Clears a user-mode light event.
     *
     * @param le Pointer to LEvent structure.
     *
     * @see switchLib.kernel.LEvent
     */
    @:native("leventClear")
    extern public static function leventClear(le:Pointer<Levent>):Void;
}
