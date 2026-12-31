// aes_ctr.h

package switchLib.crypto;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.crypto.Aes;

/**
 * AesCtr structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class AesCtr {
    /**
     * 128-bit CTR API.
     *
     * @param out
     * @param key
     * @param ctr
     */
    @:native("aes128CtrContextCreate")
    extern public static function aes128CtrContextCreate(out:Pointer<Aes128CtrContext>, key:ConstPointer<CppVoid>, ctr:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param ctr
     */
    @:native("aes128CtrContextResetCtr")
    extern public static function aes128CtrContextResetCtr(ctx:Pointer<Aes128CtrContext>, ctr:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     */
    @:native("aes128CtrCrypt")
    extern public static function aes128CtrCrypt(ctx:Pointer<Aes128CtrContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * 192-bit CTR API.
     *
     * @param out
     * @param key
     * @param ctr
     */
    @:native("aes192CtrContextCreate")
    extern public static function aes192CtrContextCreate(out:Pointer<Aes192CtrContext>, key:ConstPointer<CppVoid>, ctr:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param ctr
     */
    @:native("aes192CtrContextResetCtr")
    extern public static function aes192CtrContextResetCtr(ctx:Pointer<Aes192CtrContext>, ctr:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     */
    @:native("aes192CtrCrypt")
    extern public static function aes192CtrCrypt(ctx:Pointer<Aes192CtrContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * 256-bit CTR API.
     *
     * @param out
     * @param key
     * @param ctr
     */
    @:native("aes256CtrContextCreate")
    extern public static function aes256CtrContextCreate(out:Pointer<Aes256CtrContext>, key:ConstPointer<CppVoid>, ctr:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param ctr
     */
    @:native("aes256CtrContextResetCtr")
    extern public static function aes256CtrContextResetCtr(ctx:Pointer<Aes256CtrContext>, ctr:ConstPointer<CppVoid>):Void;

    /**
     * @param ctx
     * @param dst
     * @param src
     * @param size
     */
    @:native("aes256CtrCrypt")
    extern public static function aes256CtrCrypt(ctx:Pointer<Aes256CtrContext>, dst:Pointer<Void>, src:ConstPointer<CppVoid>, size:SizeT):Void;
}
