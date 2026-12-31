// diag.h

package switchLib.runtime;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.*;

/**
 * @author fincs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Diag {
    /**
     * Aborts program execution with a result code.
     *
     * @param res Result code.
     *
     * @return CppVoid
     */
    @:native("diagAbortWithResult")
    extern public static function diagAbortWithResult(res:Result):CppVoid;
}
