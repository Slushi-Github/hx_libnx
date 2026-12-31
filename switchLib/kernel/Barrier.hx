// barrier.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author tatehaga
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Barrier {
    /**
     * Initializes a barrier and the number of threads to wait on.
     *
     * @param b Barrier object.
     * @param thread_count Initial value for the number of threads the barrier must wait for.
     */
    @:native("barrierInit")
    extern public static function barrierInit(b:Pointer<Barrier>, thread_count:UInt64):Void;

    /**
     * Forces threads to wait until all threads have called barrierWait.
     *
     * @param b Barrier object.
     */
    @:native("barrierWait")
    extern public static function barrierWait(b:Pointer<Barrier>):Void;
}
