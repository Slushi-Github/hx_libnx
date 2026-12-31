// sha256.h

package switchLib.crypto;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Sha256 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Sha256 {
    /**
     * Initialize a SHA256 context.
     *
     * @param out
     */
    @:native("sha256ContextCreate")
    extern public static function sha256ContextCreate(out:Pointer<Sha256Context>):Void;

    /**
     * Updates SHA256 context with data to hash
     *
     * @param ctx
     * @param src
     * @param size
     */
    @:native("sha256ContextUpdate")
    extern public static function sha256ContextUpdate(ctx:Pointer<Sha256Context>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Gets the context's output hash, finalizes the context.
     *
     * @param ctx
     * @param dst
     */
    @:native("sha256ContextGetHash")
    extern public static function sha256ContextGetHash(ctx:Pointer<Sha256Context>, dst:Pointer<Void>):Void;

    /**
     * Simple all-in-one SHA256 calculator.
     *
     * @param dst
     * @param src
     * @param size
     */
    @:native("sha256CalculateHash")
    extern public static function sha256CalculateHash(dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):Void;
}

/**
 * Context for SHA256 operations.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Sha256Context")
@:structAccess
extern class Sha256Context {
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
