// uevent.h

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
extern class Uevent {
    /**
     * Creates a user-mode event.
     *
     * It is safe to wait on this event with several threads simultaneously.
     *
     * If more than one thread is listening on it, at least one thread will get the signal. No other
     * guarantees.
     *
     * @param e UEvent object.
     * @param auto_clear Whether to automatically clear the event.
     */
    @:native("ueventCreate")
    extern public static function ueventCreate(e:Pointer<Uevent>, auto_clear:Bool):Void;

    /**
     * Clears the event signal.
     *
     * @param e UEvent object.
     */
    @:native("ueventClear")
    extern public static function ueventClear(e:Pointer<Uevent>):Void;

    /**
     * Signals the event.
     *
     * @param e UEvent object.
     */
    @:native("ueventSignal")
    extern public static function ueventSignal(e:Pointer<Uevent>):Void;
}
