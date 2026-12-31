// semaphore.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author SciresM & Kevoot
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Semaphore {
    /**
     * Initializes a semaphore and its internal counter.
     *
     * @param s Semaphore object.
     * @param initial_count initial value for internal counter (typically the # of free resources).
     */
    @:native("semaphoreInit")
    extern public static function semaphoreInit(s:Pointer<Semaphore>, initial_count:UInt64):Void;

    /**
     * Increments the Semaphore to allow other threads to continue.
     *
     * @param s Semaphore object.
     */
    @:native("semaphoreSignal")
    extern public static function semaphoreSignal(s:Pointer<Semaphore>):Void;

    /**
     * Decrements Semaphore and waits if 0.
     *
     * @param s Semaphore object.
     */
    @:native("semaphoreWait")
    extern public static function semaphoreWait(s:Pointer<Semaphore>):Void;

    /**
     * Attempts to get lock without waiting.
     *
     * @param s Semaphore object.
     *
     * @return Bool true if no wait and successful lock, false otherwise.
     */
    @:native("semaphoreTryWait")
    extern public static function semaphoreTryWait(s:Pointer<Semaphore>):Bool;
}
