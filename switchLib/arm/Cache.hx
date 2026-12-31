// cache.h

package switchLib.arm;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Cache {
    /**
     * Performs a data cache flush on the specified buffer.
     *
     * Cache flush is defined as Clean + Invalidate.
     *
     * The start and end addresses of the buffer are forcibly rounded to cache line boundaries (read
     * from CTR_EL0 system register).
     *
     * @param addr Address of the buffer.
     * @param size Size of the buffer, in bytes.
     */
    @:native("armDCacheFlush")
    extern public static function armDCacheFlush(addr:CppVoid, size:SizeT):Void;

    /**
     * Performs a data cache clean on the specified buffer.
     *
     * The start and end addresses of the buffer are forcibly rounded to cache line boundaries (read
     * from CTR_EL0 system register).
     *
     * @param addr Address of the buffer.
     * @param size Size of the buffer, in bytes.
     */
    @:native("armDCacheClean")
    extern public static function armDCacheClean(addr:CppVoid, size:SizeT):Void;

    /**
     * Performs an instruction cache invalidation clean on the specified buffer.
     *
     * The start and end addresses of the buffer are forcibly rounded to cache line boundaries (read
     * from CTR_EL0 system register).
     *
     * @param addr Address of the buffer.
     * @param size Size of the buffer, in bytes.
     */
    @:native("armICacheInvalidate")
    extern public static function armICacheInvalidate(addr:CppVoid, size:SizeT):Void;

    /**
     * Performs a data cache zeroing operation on the specified buffer.
     *
     * The start and end addresses of the buffer are forcibly rounded to cache line boundaries (read
     * from CTR_EL0 system register).
     *
     * @param addr Address of the buffer.
     * @param size Size of the buffer, in bytes.
     */
    @:native("armDCacheZero")
    extern public static function armDCacheZero(addr:CppVoid, size:SizeT):Void;
}
