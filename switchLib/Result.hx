// result.h

package switchLib;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * + @oaram[in] id Player controller, must be <8.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
extern class Result {
    /**
     * Checks whether a result code indicates success.
     *
     * @param res Result code to check.
     *
     * @return Bool `true` if the result code indicates success.
     */
    public static inline function R_SUCCEEDED(res:ResultType):Bool return res == 0;

    /**
     * Checks whether a result code indicates failure.
     *
     * @param res Result code to check.
     *
     * @return Bool `true` if the result code indicates failure.
     */
    public static inline function R_FAILED(res:ResultType):Bool return res != 0;
}
