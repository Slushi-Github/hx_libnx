// random.h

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
extern class Random {
    /**
     * Fills a buffer with random data.
     *
     * @param buf Pointer to the buffer.
     * @param len Size of the buffer in bytes.
     */
    @:native("randomGet")
    extern public static function randomGet(buf:CppVoid, len:SizeT):Void;

    /**
     * Returns a random 64-bit value.
     *
     * @return UInt64 Random value.
     */
    @:native("randomGet64")
    extern public static function randomGet64():UInt64;
}
