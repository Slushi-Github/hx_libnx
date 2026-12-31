// aes_cbc.h

package switchLib.crypto;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.crypto.Aes;

/**
 * AesCbc structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class AesCbc {
    /**
     * 128-bit CBC API.
     *
     * @param out
     * @param key
     * @param iv
     * @param is_encryptor
     */
    @:native("aes128CbcContextCreate")
    extern public static function aes128CbcContextCreate(out:Pointer<Aes128CbcContext>, key:ConstPointer<CppVoid>, iv:ConstPointer<CppVoid>, is_encryptor:Bool):Void;

    /**
     * @param ctx
     * @param iv
     */
    @:native("aes128CbcContextResetIv")
    extern public static function aes128CbcContextResetIv(ctx:Pointer<Aes128CbcContext>, iv:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes128CbcEncrypt")
    extern public static function aes128CbcEncrypt(ctx:Pointer<Aes128CbcContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes128CbcDecrypt")
    extern public static function aes128CbcDecrypt(ctx:Pointer<Aes128CbcContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * 192-bit CBC API.
     *
     * @param out
     * @param key
     * @param iv
     * @param is_encryptor
     */
    @:native("aes192CbcContextCreate")
    extern public static function aes192CbcContextCreate(out:Pointer<Aes192CbcContext>, key:ConstPointer<CppVoid>, iv:ConstPointer<CppVoid>, is_encryptor:Bool):Void;

    /**
     * @param ctx
     * @param iv
     */
    @:native("aes192CbcContextResetIv")
    extern public static function aes192CbcContextResetIv(ctx:Pointer<Aes192CbcContext>, iv:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes192CbcEncrypt")
    extern public static function aes192CbcEncrypt(ctx:Pointer<Aes192CbcContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes192CbcDecrypt")
    extern public static function aes192CbcDecrypt(ctx:Pointer<Aes192CbcContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * 256-bit CBC API.
     *
     * @param out
     * @param key
     * @param iv
     * @param is_encryptor
     */
    @:native("aes256CbcContextCreate")
    extern public static function aes256CbcContextCreate(out:Pointer<Aes256CbcContext>, key:ConstPointer<CppVoid>, iv:ConstPointer<CppVoid>, is_encryptor:Bool):Void;

    /**
     * @param ctx
     * @param iv
     */
    @:native("aes256CbcContextResetIv")
    extern public static function aes256CbcContextResetIv(ctx:Pointer<Aes256CbcContext>, iv:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes256CbcEncrypt")
    extern public static function aes256CbcEncrypt(ctx:Pointer<Aes256CbcContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     *
     * @return SizeT
     */
    @:native("aes256CbcDecrypt")
    extern public static function aes256CbcDecrypt(ctx:Pointer<Aes256CbcContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):SizeT;
}
