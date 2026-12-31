// condvar.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Mutex;
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CondVar")
extern typedef CondVar = UInt32;

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Condvar {
    /**
     * Waits on a condition variable with a timeout.
     *
     * @param c Condition variable object.
     * @param m Mutex object to use inside the condition variable.
     * @param timeout Timeout in nanoseconds.
     *
     * @remark On function return, the underlying mutex is acquired.
     *
     * @return ResultType Result code (0xEA01 on timeout).
     */
    @:native("condvarWaitTimeout")
    extern public static function condvarWaitTimeout(c:Pointer<Condvar>, m:Pointer<Mutex>, timeout:UInt64):ResultType;
}
