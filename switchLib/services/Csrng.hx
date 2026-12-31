// csrng.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Csrng {
    /**
     * Initialize csrng.
     *
     * @return ResultType
     */
    @:native("csrngInitialize")
    extern public static function csrngInitialize():ResultType;

    /**
     * Exit csrng.
     */
    @:native("csrngExit")
    extern public static function csrngExit():Void;

    /**
     * Gets the Service object for the actual csrng service session.
     *
     * @return Pointer<Service>
     */
    @:native("csrngGetServiceSession")
    extern public static function csrngGetServiceSession():Pointer<Service>;

    /**
     * @param out
     * @param out_size
     *
     * @return ResultType
     */
    @:native("csrngGetRandomBytes")
    extern public static function csrngGetRandomBytes(out:Pointer<Void>, out_size:SizeT):ResultType;
}
