// cmac.h

package switchLib.crypto;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.crypto.Aes;

/**
 * Cmac structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Cmac {
    /**
     * Initialize an AES-128-CMAC context.
     *
     * @param out
     * @param key
     */
    @:native("cmacAes128ContextCreate")
    extern public static function cmacAes128ContextCreate(out:Pointer<Aes128CmacContext>, key:ConstPointer<CppVoid>):Void;

    /**
     * Updates AES-128-CMAC context with data to hash
     *
     * @param ctx
     * @param src
     * @param size
     */
    @:native("cmacAes128ContextUpdate")
    extern public static function cmacAes128ContextUpdate(ctx:Pointer<Aes128CmacContext>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Gets the context's output mac, finalizes the context.
     *
     * @param ctx
     * @param dst
     */
    @:native("cmacAes128ContextGetMac")
    extern public static function cmacAes128ContextGetMac(ctx:Pointer<Aes128CmacContext>, dst:Pointer<Void>):Void;

    /**
     * Simple all-in-one AES-128-CMAC calculator.
     *
     * @param dst
     * @param key
     * @param src
     * @param size
     */
    @:native("cmacAes128CalculateMac")
    extern public static function cmacAes128CalculateMac(dst:Pointer<Void>, key:ConstPointer<CppVoid>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Initialize an AES-192-CMAC context.
     *
     * @param out
     * @param key
     */
    @:native("cmacAes192ContextCreate")
    extern public static function cmacAes192ContextCreate(out:Pointer<Aes192CmacContext>, key:ConstPointer<CppVoid>):Void;

    /**
     * Updates AES-192-CMAC context with data to hash
     *
     * @param ctx
     * @param src
     * @param size
     */
    @:native("cmacAes192ContextUpdate")
    extern public static function cmacAes192ContextUpdate(ctx:Pointer<Aes192CmacContext>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Gets the context's output mac, finalizes the context.
     *
     * @param ctx
     * @param dst
     */
    @:native("cmacAes192ContextGetMac")
    extern public static function cmacAes192ContextGetMac(ctx:Pointer<Aes192CmacContext>, dst:Pointer<Void>):Void;

    /**
     * Simple all-in-one AES-192-CMAC calculator.
     *
     * @param dst
     * @param key
     * @param src
     * @param size
     */
    @:native("cmacAes192CalculateMac")
    extern public static function cmacAes192CalculateMac(dst:Pointer<Void>, key:ConstPointer<CppVoid>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Initialize an AES-256-CMAC context.
     *
     * @param out
     * @param key
     */
    @:native("cmacAes256ContextCreate")
    extern public static function cmacAes256ContextCreate(out:Pointer<Aes256CmacContext>, key:ConstPointer<CppVoid>):Void;

    /**
     * Updates AES-256-CMAC context with data to hash
     *
     * @param ctx
     * @param src
     * @param size
     */
    @:native("cmacAes256ContextUpdate")
    extern public static function cmacAes256ContextUpdate(ctx:Pointer<Aes256CmacContext>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Gets the context's output mac, finalizes the context.
     *
     * @param ctx
     * @param dst
     */
    @:native("cmacAes256ContextGetMac")
    extern public static function cmacAes256ContextGetMac(ctx:Pointer<Aes256CmacContext>, dst:Pointer<Void>):Void;

    /**
     * Simple all-in-one AES-256-CMAC calculator.
     *
     * @param dst
     * @param key
     * @param src
     * @param size
     */
    @:native("cmacAes256CalculateMac")
    extern public static function cmacAes256CalculateMac(dst:Pointer<Void>, key:ConstPointer<CppVoid>, src:ConstPointer<CppVoid>, size:SizeT):Void;
}

/**
 * Context for AES-128 CMAC.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes128CmacContext")
@:structAccess
extern class Aes128CmacContext {
    /**
     * ctx
     */
    @:native("ctx")
    extern public var ctx:Aes128Context;

    /**
     * subkey
     */
    @:native("subkey")
    extern public var subkey:RawPointer<UInt8>;

    /**
     * mac
     */
    @:native("mac")
    extern public var mac:RawPointer<UInt8>;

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

    /**
     * finalized
     */
    @:native("finalized")
    extern public var finalized:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Context for AES-192 CMAC.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes192CmacContext")
@:structAccess
extern class Aes192CmacContext {
    /**
     * ctx
     */
    @:native("ctx")
    extern public var ctx:Aes192Context;

    /**
     * subkey
     */
    @:native("subkey")
    extern public var subkey:RawPointer<UInt8>;

    /**
     * mac
     */
    @:native("mac")
    extern public var mac:RawPointer<UInt8>;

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

    /**
     * finalized
     */
    @:native("finalized")
    extern public var finalized:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Context for AES-256 CMAC.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Aes256CmacContext")
@:structAccess
extern class Aes256CmacContext {
    /**
     * ctx
     */
    @:native("ctx")
    extern public var ctx:Aes256Context;

    /**
     * subkey
     */
    @:native("subkey")
    extern public var subkey:RawPointer<UInt8>;

    /**
     * mac
     */
    @:native("mac")
    extern public var mac:RawPointer<UInt8>;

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

    /**
     * finalized
     */
    @:native("finalized")
    extern public var finalized:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
