// sha1.h

package switchLib.crypto;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Sha1 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Sha1 {
    /**
     * Initialize a SHA1 context.
     *
     * @param out
     */
    @:native("sha1ContextCreate")
    extern public static function sha1ContextCreate(out:Pointer<Sha1Context>):Void;

    /**
     * Updates SHA1 context with data to hash
     *
     * @param ctx
     * @param src
     * @param size
     */
    @:native("sha1ContextUpdate")
    extern public static function sha1ContextUpdate(ctx:Pointer<Sha1Context>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Gets the context's output hash, finalizes the context.
     *
     * @param ctx
     * @param dst
     */
    @:native("sha1ContextGetHash")
    extern public static function sha1ContextGetHash(ctx:Pointer<Sha1Context>, dst:Pointer<Void>):Void;

    /**
     * Simple all-in-one SHA1 calculator.
     *
     * @param dst
     * @param src
     * @param size
     */
    @:native("sha1CalculateHash")
    extern public static function sha1CalculateHash(dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):Void;
}

/**
 * Context for SHA1 operations.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Sha1Context")
@:structAccess
extern class Sha1Context {
    /**
     * buffer
     */
    @:native("buffer")
    extern public var buffer:RawPointer<UInt8>;

    /**
     * bits_consumed
     */
    @:native("bits_consumed")
    extern public var bits_consumed:UInt64;

    /**
     * num_buffered
     */
    @:native("num_buffered")
    extern public var num_buffered:SizeT;

    /**
     * finalized
     */
    @:native("finalized")
    extern public var finalized:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
