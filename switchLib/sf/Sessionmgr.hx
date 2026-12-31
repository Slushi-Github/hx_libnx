// sessionmgr.h

package switchLib.sf;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Mutex;
import switchLib.kernel.Condvar;

/**
 * Session manager structure used to manage multiple sessions.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SessionMgr")
@:structAccess
extern class SessionMgr {
    /**
     * Mutex protecting the session manager.
     */
    @:native("mutex")
    extern public var mutex:Mutex;

    /**
     * Condition variable signaling slot availability.
     */
    @:native("condvar")
    extern public var condvar:CondVar;

    /**
     * Number of sessions in use.
     */
    @:native("num_sessions")
    extern public var num_sessions:UInt32;

    /**
     * Bitmask of free slots.
     */
    @:native("free_mask")
    extern public var free_mask:UInt32;

    /**
     * Number of threads waiting for a slot.
     */
    @:native("num_waiters")
    extern public var num_waiters:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Session manager functions.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Sessionmgr {
    /**
     * @param mgr Session manager object.
     * @param root_session IPC session handle for the root session.
     * @param num_sessions Number of sessions to allocate.
     *
     * @return ResultType
     */
    @:native("sessionmgrCreate")
    extern public static function sessionmgrCreate(mgr:Pointer<Sessionmgr>, root_session :UInt32, num_sessions:UInt32):ResultType;

    /**
     * @param mgr Session manager object.
     */
    @:native("sessionmgrClose")
    extern public static function sessionmgrClose(mgr:Pointer<Sessionmgr>):Void;

    /**
     * Attach a client, waiting for a free slot if needed.
     *
     * @param mgr Session manager object.
     *
     * @return Int Slot index assigned to the client, or a negative error code.
     */
    @:native("sessionmgrAttachClient")
    extern public static function sessionmgrAttachClient(mgr:Pointer<Sessionmgr>):Int;

    /**
     * Detach a client and free its slot.
     *
     * @param mgr Session manager object.
     * @param slot Slot index of the client to detach.
     */
    @:native("sessionmgrDetachClient")
    extern public static function sessionmgrDetachClient(mgr:Pointer<Sessionmgr>, slot:Int):Void;
}
