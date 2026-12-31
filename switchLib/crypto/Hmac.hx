// hmac.h

package switchLib.crypto;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.crypto.Sha1;
import switchLib.crypto.Sha256;

/**
 * Hmac structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Hmac {
    /**
     * Initialize a HMAC-SHA256 context.
     *
     * @param out
     * @param key
     * @param key_size
     */
    @:native("hmacSha256ContextCreate")
    extern public static function hmacSha256ContextCreate(out:Pointer<HmacSha256Context>, key:ConstPointer<CppVoid>, key_size:SizeT):Void;

    /**
     * Updates HMAC-SHA256 context with data to hash
     *
     * @param ctx
     * @param src
     * @param size
     */
    @:native("hmacSha256ContextUpdate")
    extern public static function hmacSha256ContextUpdate(ctx:Pointer<HmacSha256Context>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Gets the context's output mac, finalizes the context.
     *
     * @param ctx
     * @param dst
     */
    @:native("hmacSha256ContextGetMac")
    extern public static function hmacSha256ContextGetMac(ctx:Pointer<HmacSha256Context>, dst:Pointer<Void>):Void;

    /**
     * Simple all-in-one HMAC-SHA256 calculator.
     *
     * @param dst
     * @param key
     * @param key_size
     * @param src
     * @param size
     */
    @:native("hmacSha256CalculateMac")
    extern public static function hmacSha256CalculateMac(dst:Pointer<Void>, key:ConstPointer<CppVoid>, key_size:SizeT, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Initialize a HMAC-SHA1 context.
     *
     * @param out
     * @param key
     * @param key_size
     */
    @:native("hmacSha1ContextCreate")
    extern public static function hmacSha1ContextCreate(out:Pointer<HmacSha1Context>, key:ConstPointer<CppVoid>, key_size:SizeT):Void;

    /**
     * Updates HMAC-SHA1 context with data to hash
     *
     * @param ctx
     * @param src
     * @param size
     */
    @:native("hmacSha1ContextUpdate")
    extern public static function hmacSha1ContextUpdate(ctx:Pointer<HmacSha1Context>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Gets the context's output mac, finalizes the context.
     *
     * @param ctx
     * @param dst
     */
    @:native("hmacSha1ContextGetMac")
    extern public static function hmacSha1ContextGetMac(ctx:Pointer<HmacSha1Context>, dst:Pointer<Void>):Void;

    /**
     * Simple all-in-one HMAC-SHA1 calculator.
     *
     * @param dst
     * @param key
     * @param key_size
     * @param src
     * @param size
     */
    @:native("hmacSha1CalculateMac")
    extern public static function hmacSha1CalculateMac(dst:Pointer<Void>, key:ConstPointer<CppVoid>, key_size:SizeT, src:ConstPointer<CppVoid>, size:SizeT):Void;
}

/**
 * Context for HMAC-SHA1 operations.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HmacSha1Context")
@:structAccess
extern class HmacSha1Context {
    /**
     * sha_ctx
     */
    @:native("sha_ctx")
    extern public var sha_ctx:Sha1Context;

    /**
     * finalized
     */
    @:native("finalized")
    extern public var finalized:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Context for HMAC-SHA256 operations.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HmacSha256Context")
@:structAccess
extern class HmacSha256Context {
    /**
     * sha_ctx
     */
    @:native("sha_ctx")
    extern public var sha_ctx:Sha256Context;

    /**
     * finalized
     */
    @:native("finalized")
    extern public var finalized:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
