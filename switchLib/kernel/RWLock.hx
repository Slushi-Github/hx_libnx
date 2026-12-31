// rwlock.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Condvar;
import switchLib.kernel.Mutex;

/**
 * Read/write lock structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RwLock")
@:structAccess
extern class RwLock {
    /**
     * mutex
     */
    @:native("mutex")
    extern public var mutex:Mutex;

    /**
     * condvar_reader_wait
     */
    @:native("condvar_reader_wait")
    extern public var condvar_reader_wait:CondVar;

    /**
     * condvar_writer_wait
     */
    @:native("condvar_writer_wait")
    extern public var condvar_writer_wait:CondVar;

    /**
     * read_lock_count
     */
    @:native("read_lock_count")
    extern public var read_lock_count:UInt32;

    /**
     * read_waiter_count
     */
    @:native("read_waiter_count")
    extern public var read_waiter_count:UInt32;
    @:native("write_lock_count")
    extern public var write_lock_count:UInt32;

    /**
     * write_waiter_count
     */
    @:native("write_waiter_count")
    extern public var write_waiter_count:UInt32;

    /**
     * write_owner_tag
     */
    @:native("write_owner_tag")
    extern public var write_owner_tag:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author plutoo, SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class RWLock {
    /**
     * Initializes the read/write lock.
     *
     * @param r Read/write lock object.
     */
    @:native("rwlockInit")
    extern public static function rwlockInit(r:Pointer<RWLock>):Void;

    /**
     * Locks the read/write lock for reading.
     *
     * @param r Read/write lock object.
     */
    @:native("rwlockReadLock")
    extern public static function rwlockReadLock(r:Pointer<RWLock>):Void;

    /**
     * Attempts to lock the read/write lock for reading without waiting.
     *
     * @param r Read/write lock object.
     *
     * @return Bool 1 if the mutex has been acquired successfully, and 0 on contention.
     */
    @:native("rwlockTryReadLock")
    extern public static function rwlockTryReadLock(r:Pointer<RWLock>):Bool;

    /**
     * Unlocks the read/write lock for reading.
     *
     * @param r Read/write lock object.
     */
    @:native("rwlockReadUnlock")
    extern public static function rwlockReadUnlock(r:Pointer<RWLock>):Void;

    /**
     * Locks the read/write lock for writing.
     *
     * @param r Read/write lock object.
     */
    @:native("rwlockWriteLock")
    extern public static function rwlockWriteLock(r:Pointer<RWLock>):Void;

    /**
     * Attempts to lock the read/write lock for writing without waiting.
     *
     * @param r Read/write lock object.
     *
     * @return Bool 1 if the mutex has been acquired successfully, and 0 on contention.
     */
    @:native("rwlockTryWriteLock")
    extern public static function rwlockTryWriteLock(r:Pointer<RWLock>):Bool;

    /**
     * Unlocks the read/write lock for writing.
     *
     * @param r Read/write lock object.
     */
    @:native("rwlockWriteUnlock")
    extern public static function rwlockWriteUnlock(r:Pointer<RWLock>):Void;

    /**
     * Checks if the write lock is held by the current thread.
     *
     * @param r Read/write lock object.
     *
     * @return Bool 1 if the current hold holds the write lock, and 0 if it does not.
     */
    @:native("rwlockIsWriteLockHeldByCurrentThread")
    extern public static function rwlockIsWriteLockHeldByCurrentThread(r:Pointer<RWLock>):Bool;

    /**
     * Checks if the read/write lock is owned by the current thread.
     *
     * @param r Read/write lock object.
     *
     * @return Bool 1 if the current hold holds the write lock or if it holds read locks acquired
     * while it held the write lock, and 0 if it does not.
     */
    @:native("rwlockIsOwnedByCurrentThread")
    extern public static function rwlockIsOwnedByCurrentThread(r:Pointer<RWLock>):Bool;
}
