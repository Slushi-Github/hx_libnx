// utimer.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Valid types for a user-mode timer.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimerType")
extern class TimerType {
    /**
     * Timers of this kind fire once and then stop automatically.
     */
    @:native("TimerType_OneShot")
    extern public static var TimerType_OneShot(default, never):Int;

    /**
     * Timers of this kind fire periodically.
     */
    @:native("TimerType_Repeating")
    extern public static var TimerType_Repeating(default, never):Int;
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Utimer {
    /**
     * Creates a user-mode timer.
     *
     * The timer is stopped when it is created. Use utimerStart to start it.
     *
     * It is safe to wait on this timer with several threads simultaneously.
     *
     * If more than one thread is listening on it, at least one thread will get the signal. No other
     * guarantees.
     *
     * For a repeating timer: If the timer triggers twice before you wait on it, you will only get
     * one signal.
     *
     * @param t UTimer object.
     * @param interval Interval (in nanoseconds).
     * @param type Type of timer to create (see TimerType).
     *
     * @see switchLib.kernel.TimerType
     * @see switchLib.kernel.Utimer.utimerStart
     */
    @:native("utimerCreate")
    extern public static function utimerCreate(t:Pointer<Utimer>, interval:UInt64, type:Int):Void;

    /**
     * Starts the timer.
     *
     * @param t UTimer object.
     */
    @:native("utimerStart")
    extern public static function utimerStart(t:Pointer<Utimer>):Void;

    /**
     * Stops the timer.
     *
     * @param t UTimer object.
     */
    @:native("utimerStop")
    extern public static function utimerStop(t:Pointer<Utimer>):Void;
}
