// mutex.h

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
extern class Mutex {
    /**
     * Locks a mutex.
     *
     * @param m Mutex object.
     */
    @:native("mutexLock")
    extern public static function mutexLock(m:Pointer<Mutex>):Void;

    /**
     * Attempts to lock a mutex without waiting.
     *
     * @param m Mutex object.
     *
     * @return Bool 1 if the mutex has been acquired successfully, and 0 on contention.
     */
    @:native("mutexTryLock")
    extern public static function mutexTryLock(m:Pointer<Mutex>):Bool;

    /**
     * Unlocks a mutex.
     *
     * @param m Mutex object.
     */
    @:native("mutexUnlock")
    extern public static function mutexUnlock(m:Pointer<Mutex>):Void;

    /**
     * Gets whether the current thread owns the mutex.
     *
     * @param m Mutex object.
     *
     * @return Bool 1 if the mutex is locked by the current thread, and 0 otherwise.
     */
    @:native("mutexIsLockedByCurrentThread")
    extern public static function mutexIsLockedByCurrentThread(m:ConstPointer<Mutex>):Bool;

    /**
     * Locks a recursive mutex.
     *
     * @param m Recursive mutex object.
     */
    @:native("rmutexLock")
    extern public static function rmutexLock(m:Pointer<Mutex>):Void;

    /**
     * Attempts to lock a recursive mutex without waiting.
     *
     * @param m Recursive mutex object.
     *
     * @return Bool 1 if the mutex has been acquired successfully, and 0 on contention.
     */
    @:native("rmutexTryLock")
    extern public static function rmutexTryLock(m:Pointer<Mutex>):Bool;

    /**
     * Unlocks a recursive mutex.
     *
     * @param m Recursive mutex object.
     */
    @:native("rmutexUnlock")
    extern public static function rmutexUnlock(m:Pointer<Mutex>):Void;
}
