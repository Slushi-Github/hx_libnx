// aes.h

package switchLib.crypto;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Aes structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Aes {
    /**
     * Initialize a 128-bit AES context.
     *
     * @param out
     * @param key
     * @param is_encryptor
     */
    @:native("aes128ContextCreate")
    extern public static function aes128ContextCreate(out:Pointer<Aes128Context>, key:ConstPointer<CppVoid>, is_encryptor:Bool):Void;

    /**
     * Encrypt using an AES context (Requires is_encryptor when initializing)
     *
     * @param ctx
     * @param dst
     * @param src
     */
    @:native("aes128EncryptBlock")
    extern public static function aes128EncryptBlock(ctx:ConstPointer<Aes128Context>, dst:Pointer<Void>, src:ConstPointer<CppVoid>):Void;

    /**
     * Decrypt using an AES context (Requires !is_encryptor when initializing)
     *
     * @param ctx
     * @param dst
     * @param src
     */
    @:native("aes128DecryptBlock")
    extern public static function aes128DecryptBlock(ctx:ConstPointer<Aes128Context>, dst:Pointer<Void>, src:ConstPointer<CppVoid>):Void;

    /**
     * Initialize a 192-bit AES context.
     *
     * @param out
     * @param key
     * @param is_encryptor
     */
    @:native("aes192ContextCreate")
    extern public static function aes192ContextCreate(out:Pointer<Aes192Context>, key:ConstPointer<CppVoid>, is_encryptor:Bool):Void;

    /**
     * Encrypt using an AES context (Requires is_encryptor when initializing)
     *
     * @param ctx
     * @param dst
     * @param src
     */
    @:native("aes192EncryptBlock")
    extern public static function aes192EncryptBlock(ctx:ConstPointer<Aes192Context>, dst:Pointer<Void>, src:ConstPointer<CppVoid>):Void;

    /**
     * Decrypt using an AES context (Requires !is_encryptor when initializing)
     *
     * @param ctx
     * @param dst
     * @param src
     */
    @:native("aes192DecryptBlock")
    extern public static function aes192DecryptBlock(ctx:ConstPointer<Aes192Context>, dst:Pointer<Void>, src:ConstPointer<CppVoid>):Void;

    /**
     * Initialize a 256-bit AES context.
     *
     * @param out
     * @param key
     * @param is_encryptor
     */
    @:native("aes256ContextCreate")
    extern public static function aes256ContextCreate(out:Pointer<Aes256Context>, key:ConstPointer<CppVoid>, is_encryptor:Bool):Void;

    /**
     * Encrypt using an AES context (Requires is_encryptor when initializing)
     *
     * @param ctx
     * @param dst
     * @param src
     */
    @:native("aes256EncryptBlock")
    extern public static function aes256EncryptBlock(ctx:ConstPointer<Aes256Context>, dst:Pointer<Void>, src:ConstPointer<CppVoid>):Void;

    /**
     * Decrypt using an AES context (Requires !is_encryptor when initializing)
     *
     * @param ctx
     * @param dst
     * @param src
     */
    @:native("aes256DecryptBlock")
    extern public static function aes256DecryptBlock(ctx:ConstPointer<Aes256Context>, dst:Pointer<Void>, src:ConstPointer<CppVoid>):Void;
}

/**
 * Context for AES-128 operations.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes128Context")
@:structAccess
extern class Aes128Context {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Context for AES-192 operations.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes192Context")
@:structAccess
extern class Aes192Context {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Context for AES-256 operations.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes256Context")
@:structAccess
extern class Aes256Context {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Aes128CbcContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes128CbcContext")
@:structAccess
extern class Aes128CbcContext {
    /**
     * aes_ctx
     */
    @:native("aes_ctx")
    extern public var aes_ctx:Aes128Context;

    /**
     * iv
     */
    @:native("iv")
    extern public var iv:RawPointer<UInt8>;

    /**
     * buffer
     */
    @:native("buffer")
    extern public var buffer:RawPointer<UInt8>;

    /**
     * num_buffered
     */
    @:native("num_buffered")
    extern public var num_buffered:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Aes128CtrContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes128CtrContext")
@:structAccess
extern class Aes128CtrContext {
    /**
     * aes_ctx
     */
    @:native("aes_ctx")
    extern public var aes_ctx:Aes128Context;

    /**
     * ctr
     */
    @:native("ctr")
    extern public var ctr:RawPointer<UInt8>;

    /**
     * enc_ctr_buffer
     */
    @:native("enc_ctr_buffer")
    extern public var enc_ctr_buffer:RawPointer<UInt8>;

    /**
     * buffer_offset
     */
    @:native("buffer_offset")
    extern public var buffer_offset:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Aes128XtsContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes128XtsContext")
@:structAccess
extern class Aes128XtsContext {
    /**
     * aes_ctx
     */
    @:native("aes_ctx")
    extern public var aes_ctx:Aes128Context;

    /**
     * tweak_ctx
     */
    @:native("tweak_ctx")
    extern public var tweak_ctx:Aes128Context;

    /**
     * tweak
     */
    @:native("tweak")
    extern public var tweak:RawPointer<UInt8>;

    /**
     * buffer
     */
    @:native("buffer")
    extern public var buffer:RawPointer<UInt8>;

    /**
     * num_buffered
     */
    @:native("num_buffered")
    extern public var num_buffered:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Aes192CbcContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes192CbcContext")
@:structAccess
extern class Aes192CbcContext {
    /**
     * aes_ctx
     */
    @:native("aes_ctx")
    extern public var aes_ctx:Aes192Context;

    /**
     * iv
     */
    @:native("iv")
    extern public var iv:RawPointer<UInt8>;

    /**
     * buffer
     */
    @:native("buffer")
    extern public var buffer:RawPointer<UInt8>;

    /**
     * num_buffered
     */
    @:native("num_buffered")
    extern public var num_buffered:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Aes192CtrContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes192CtrContext")
@:structAccess
extern class Aes192CtrContext {
    /**
     * aes_ctx
     */
    @:native("aes_ctx")
    extern public var aes_ctx:Aes192Context;

    /**
     * ctr
     */
    @:native("ctr")
    extern public var ctr:RawPointer<UInt8>;

    /**
     * enc_ctr_buffer
     */
    @:native("enc_ctr_buffer")
    extern public var enc_ctr_buffer:RawPointer<UInt8>;

    /**
     * buffer_offset
     */
    @:native("buffer_offset")
    extern public var buffer_offset:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Aes192XtsContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes192XtsContext")
@:structAccess
extern class Aes192XtsContext {
    /**
     * aes_ctx
     */
    @:native("aes_ctx")
    extern public var aes_ctx:Aes192Context;

    /**
     * tweak_ctx
     */
    @:native("tweak_ctx")
    extern public var tweak_ctx:Aes192Context;

    /**
     * tweak
     */
    @:native("tweak")
    extern public var tweak:RawPointer<UInt8>;

    /**
     * buffer
     */
    @:native("buffer")
    extern public var buffer:RawPointer<UInt8>;

    /**
     * num_buffered
     */
    @:native("num_buffered")
    extern public var num_buffered:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Aes256CbcContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes256CbcContext")
@:structAccess
extern class Aes256CbcContext {
    /**
     * aes_ctx
     */
    @:native("aes_ctx")
    extern public var aes_ctx:Aes256Context;

    /**
     * iv
     */
    @:native("iv")
    extern public var iv:RawPointer<UInt8>;

    /**
     * buffer
     */
    @:native("buffer")
    extern public var buffer:RawPointer<UInt8>;

    /**
     * num_buffered
     */
    @:native("num_buffered")
    extern public var num_buffered:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Aes256CtrContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes256CtrContext")
@:structAccess
extern class Aes256CtrContext {
    /**
     * aes_ctx
     */
    @:native("aes_ctx")
    extern public var aes_ctx:Aes256Context;

    /**
     * ctr
     */
    @:native("ctr")
    extern public var ctr:RawPointer<UInt8>;

    /**
     * enc_ctr_buffer
     */
    @:native("enc_ctr_buffer")
    extern public var enc_ctr_buffer:RawPointer<UInt8>;

    /**
     * buffer_offset
     */
    @:native("buffer_offset")
    extern public var buffer_offset:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Aes256XtsContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes256XtsContext")
@:structAccess
extern class Aes256XtsContext {
    /**
     * aes_ctx
     */
    @:native("aes_ctx")
    extern public var aes_ctx:Aes256Context;

    /**
     * tweak_ctx
     */
    @:native("tweak_ctx")
    extern public var tweak_ctx:Aes256Context;

    /**
     * tweak
     */
    @:native("tweak")
    extern public var tweak:RawPointer<UInt8>;

    /**
     * buffer
     */
    @:native("buffer")
    extern public var buffer:RawPointer<UInt8>;

    /**
     * num_buffered
     */
    @:native("num_buffered")
    extern public var num_buffered:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
