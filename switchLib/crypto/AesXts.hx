// aes_xts.h

package switchLib.crypto;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.crypto.Aes;

/**
 * AesXts structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class AesXts {
    /**
     * 128-bit XTS API.
     *
     * @param out
     * @param key0
     * @param key1
     * @param is_encryptor
     */
    @:native("aes128XtsContextCreate")
    extern public static function aes128XtsContextCreate(out:Pointer<Aes128XtsContext>, key0:ConstPointer<CppVoid>, key1:ConstPointer<CppVoid>, is_encryptor:Bool):Void;

    /**
     * @param ctx
     * @param tweak
     */
    @:native("aes128XtsContextResetTweak")
    extern public static function aes128XtsContextResetTweak(ctx:Pointer<Aes128XtsContext>, tweak:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param sector
     * @param is_nintendo
     */
    @:native("aes128XtsContextResetSector")
    extern public static function aes128XtsContextResetSector(ctx:Pointer<Aes128XtsContext>, sector:UInt64, is_nintendo:Bool):Void;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes128XtsEncrypt")
    extern public static function aes128XtsEncrypt(ctx:Pointer<Aes128XtsContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes128XtsDecrypt")
    extern public static function aes128XtsDecrypt(ctx:Pointer<Aes128XtsContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * 192-bit XTS API.
     *
     * @param out
     * @param key0
     * @param key1
     * @param is_encryptor
     */
    @:native("aes192XtsContextCreate")
    extern public static function aes192XtsContextCreate(out:Pointer<Aes192XtsContext>, key0:ConstPointer<CppVoid>, key1:ConstPointer<CppVoid>, is_encryptor:Bool):Void;

    /**
     * @param ctx
     * @param tweak
     */
    @:native("aes192XtsContextResetTweak")
    extern public static function aes192XtsContextResetTweak(ctx:Pointer<Aes192XtsContext>, tweak:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param sector
     * @param is_nintendo
     */
    @:native("aes192XtsContextResetSector")
    extern public static function aes192XtsContextResetSector(ctx:Pointer<Aes192XtsContext>, sector:UInt64, is_nintendo:Bool):Void;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes192XtsEncrypt")
    extern public static function aes192XtsEncrypt(ctx:Pointer<Aes192XtsContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes192XtsDecrypt")
    extern public static function aes192XtsDecrypt(ctx:Pointer<Aes192XtsContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * 256-bit XTS API.
     *
     * @param out
     * @param key0
     * @param key1
     * @param is_encryptor
     */
    @:native("aes256XtsContextCreate")
    extern public static function aes256XtsContextCreate(out:Pointer<Aes256XtsContext>, key0:ConstPointer<CppVoid>, key1:ConstPointer<CppVoid>, is_encryptor:Bool):Void;

    /**
     * @param ctx
     * @param tweak
     */
    @:native("aes256XtsContextResetTweak")
    extern public static function aes256XtsContextResetTweak(ctx:Pointer<Aes256XtsContext>, tweak:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param sector
     * @param is_nintendo
     */
    @:native("aes256XtsContextResetSector")
    extern public static function aes256XtsContextResetSector(ctx:Pointer<Aes256XtsContext>, sector:UInt64, is_nintendo:Bool):Void;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes256XtsEncrypt")
    extern public static function aes256XtsEncrypt(ctx:Pointer<Aes256XtsContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes256XtsDecrypt")
    extern public static function aes256XtsDecrypt(ctx:Pointer<Aes256XtsContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;
}
