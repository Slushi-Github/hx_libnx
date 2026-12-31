// spl.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * SplConfigItem structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SplConfigItem")
extern class SplConfigItem {
    /**
     * SplConfigItem DisableProgramVerification
     */
    @:native("SplConfigItem_DisableProgramVerification")
    extern public static var SplConfigItem_DisableProgramVerification(default, never):Int;

    /**
     * SplConfigItem DramId
     */
    @:native("SplConfigItem_DramId")
    extern public static var SplConfigItem_DramId(default, never):Int;

    /**
     * SplConfigItem SecurityEngineIrqNumber
     */
    @:native("SplConfigItem_SecurityEngineIrqNumber")
    extern public static var SplConfigItem_SecurityEngineIrqNumber(default, never):Int;

    /**
     * SplConfigItem Version
     */
    @:native("SplConfigItem_Version")
    extern public static var SplConfigItem_Version(default, never):Int;

    /**
     * SplConfigItem HardwareType
     */
    @:native("SplConfigItem_HardwareType")
    extern public static var SplConfigItem_HardwareType(default, never):Int;

    /**
     * SplConfigItem IsRetail
     */
    @:native("SplConfigItem_IsRetail")
    extern public static var SplConfigItem_IsRetail(default, never):Int;

    /**
     * SplConfigItem IsRecoveryBoot
     */
    @:native("SplConfigItem_IsRecoveryBoot")
    extern public static var SplConfigItem_IsRecoveryBoot(default, never):Int;

    /**
     * SplConfigItem DeviceId
     */
    @:native("SplConfigItem_DeviceId")
    extern public static var SplConfigItem_DeviceId(default, never):Int;

    /**
     * SplConfigItem BootReason
     */
    @:native("SplConfigItem_BootReason")
    extern public static var SplConfigItem_BootReason(default, never):Int;

    /**
     * SplConfigItem MemoryArrange
     */
    @:native("SplConfigItem_MemoryArrange")
    extern public static var SplConfigItem_MemoryArrange(default, never):Int;

    /**
     * SplConfigItem IsDebugMode
     */
    @:native("SplConfigItem_IsDebugMode")
    extern public static var SplConfigItem_IsDebugMode(default, never):Int;
    @:native("SplConfigItem_KernelMemoryConfiguration")
    extern public static var SplConfigItem_KernelMemoryConfiguration(default, never):Int;

    /**
     * SplConfigItem IsChargerHiZModeEnabled
     */
    @:native("SplConfigItem_IsChargerHiZModeEnabled")
    extern public static var SplConfigItem_IsChargerHiZModeEnabled(default, never):Int;

    /**
     * SplConfigItem IsKiosk
     */
    @:native("SplConfigItem_IsKiosk")
    extern public static var SplConfigItem_IsKiosk(default, never):Int;

    /**
     * SplConfigItem NewHardwareType
     */
    @:native("SplConfigItem_NewHardwareType")
    extern public static var SplConfigItem_NewHardwareType(default, never):Int;

    /**
     * SplConfigItem NewKeyGeneration
     */
    @:native("SplConfigItem_NewKeyGeneration")
    extern public static var SplConfigItem_NewKeyGeneration(default, never):Int;

    /**
     * SplConfigItem Package2Hash
     */
    @:native("SplConfigItem_Package2Hash")
    extern public static var SplConfigItem_Package2Hash(default, never):Int;
}

/**
 * RsaKeyVersion structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RsaKeyVersion")
extern class RsaKeyVersion {
    /**
     * RsaKeyVersion Deprecated
     */
    @:native("RsaKeyVersion_Deprecated")
    extern public static var RsaKeyVersion_Deprecated(default, never):Int;

    /**
     * RsaKeyVersion Extended
     */
    @:native("RsaKeyVersion_Extended")
    extern public static var RsaKeyVersion_Extended(default, never):Int;
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Spl {
    /**
     * Initialize 'spl:'.
     *
     * @return ResultType
     */
    @:native("splInitialize")
    extern public static function splInitialize():ResultType;

    /**
     * Exit 'spl:'.
     */
    @:native("splExit")
    extern public static function splExit():Void;

    /**
     * Gets the Service object for the IGeneralInterface usable with spl*().
     *
     * @return Pointer<Service>
     */
    @:native("splGetServiceSession")
    extern public static function splGetServiceSession():Pointer<Service>;

    /**
     * Initialize spl:mig. On pre-4.0.0 this just calls splInitialize.
     *
     * @see switchLib.services.Spl.splInitialize
     *
     * @return ResultType
     */
    @:native("splCryptoInitialize")
    extern public static function splCryptoInitialize():ResultType;

    /**
     * Exit spl:mig. On pre-4.0.0 this just calls splExit.
     *
     * @see switchLib.services.Spl.splExit
     */
    @:native("splCryptoExit")
    extern public static function splCryptoExit():Void;

    /**
     * Gets the Service object for the IGeneralInterface usable with splCrypto*().
     *
     * @return Pointer<Service>
     */
    @:native("splCryptoGetServiceSession")
    extern public static function splCryptoGetServiceSession():Pointer<Service>;

    /**
     * Initialize spl:ssl. On pre-4.0.0 this just calls splInitialize.
     *
     * @see switchLib.services.Spl.splInitialize
     *
     * @return ResultType
     */
    @:native("splSslInitialize")
    extern public static function splSslInitialize():ResultType;

    /**
     * Exit spl:ssl. On pre-4.0.0 this just calls splExit.
     *
     * @see switchLib.services.Spl.splExit
     */
    @:native("splSslExit")
    extern public static function splSslExit():Void;

    /**
     * Gets the Service object for the IGeneralInterface usable with splSsl*().
     *
     * @return Pointer<Service>
     */
    @:native("splSslGetServiceSession")
    extern public static function splSslGetServiceSession():Pointer<Service>;

    /**
     * Initialize spl:es. On pre-4.0.0 this just calls splInitialize.
     *
     * @see switchLib.services.Spl.splInitialize
     *
     * @return ResultType
     */
    @:native("splEsInitialize")
    extern public static function splEsInitialize():ResultType;

    /**
     * Exit spl:es. On pre-4.0.0 this just calls splExit.
     *
     * @see switchLib.services.Spl.splExit
     */
    @:native("splEsExit")
    extern public static function splEsExit():Void;

    /**
     * Gets the Service object for the IGeneralInterface usable with splEs*().
     *
     * @return Pointer<Service>
     */
    @:native("splEsGetServiceSession")
    extern public static function splEsGetServiceSession():Pointer<Service>;

    /**
     * Initialize spl:fs. On pre-4.0.0 this just calls splInitialize.
     *
     * @see switchLib.services.Spl.splInitialize
     *
     * @return ResultType
     */
    @:native("splFsInitialize")
    extern public static function splFsInitialize():ResultType;

    /**
     * Exit spl:fs. On pre-4.0.0 this just calls splExit.
     *
     * @see switchLib.services.Spl.splExit
     */
    @:native("splFsExit")
    extern public static function splFsExit():Void;

    /**
     * Gets the Service object for the IGeneralInterface usable with splFs*().
     *
     * @return Pointer<Service>
     */
    @:native("splFsGetServiceSession")
    extern public static function splFsGetServiceSession():Pointer<Service>;

    /**
     * Initialize spl:manu. On pre-4.0.0 this just calls splInitialize.
     *
     * @see switchLib.services.Spl.splInitialize
     *
     * @return ResultType
     */
    @:native("splManuInitialize")
    extern public static function splManuInitialize():ResultType;

    /**
     * Exit spl:manu. On pre-4.0.0 this just calls splExit.
     *
     * @see switchLib.services.Spl.splExit
     */
    @:native("splManuExit")
    extern public static function splManuExit():Void;

    /**
     * Gets the Service object for the IGeneralInterface usable with splManu*().
     *
     * @return Pointer<Service>
     */
    @:native("splManuGetServiceSession")
    extern public static function splManuGetServiceSession():Pointer<Service>;

    /**
     * @param config_item
     * @param out_config
     *
     * @return ResultType
     */
    @:native("splGetConfig")
    extern public static function splGetConfig(config_item:Int, out_config:Pointer<UInt64>):ResultType;

    /**
     * @param input
     * @param modulus
     * @param exp
     * @param exp_size
     * @param dst
     *
     * @return ResultType
     */
    @:native("splUserExpMod")
    extern public static function splUserExpMod(input:ConstPointer<CppVoid>, modulus:ConstPointer<CppVoid>, exp:ConstPointer<CppVoid>, exp_size:SizeT, dst:Pointer<Void>):ResultType;

    /**
     * @param config_item
     * @param value
     *
     * @return ResultType
     */
    @:native("splSetConfig")
    extern public static function splSetConfig(config_item:Int, value:UInt64):ResultType;

    /**
     * @param out
     * @param out_size
     *
     * @return ResultType
     */
    @:native("splGetRandomBytes")
    extern public static function splGetRandomBytes(out:Pointer<Void>, out_size:SizeT):ResultType;

    /**
     * @param out_is_development
     *
     * @return ResultType
     */
    @:native("splIsDevelopment")
    extern public static function splIsDevelopment(out_is_development:Pointer<Bool>):ResultType;

    /**
     * @param value
     *
     * @return ResultType
     */
    @:native("splSetBootReason")
    extern public static function splSetBootReason(value:UInt32):ResultType;

    /**
     * @param out_value
     *
     * @return ResultType
     */
    @:native("splGetBootReason")
    extern public static function splGetBootReason(out_value:Pointer<UInt32>):ResultType;

    /**
     * @param wrapped_kek
     * @param key_generation
     * @param option
     * @param out_sealed_kek
     *
     * @return ResultType
     */
    @:native("splCryptoGenerateAesKek")
    extern public static function splCryptoGenerateAesKek(wrapped_kek:ConstPointer<CppVoid>, key_generation:UInt32, option:UInt32, out_sealed_kek:Pointer<Void>):ResultType;

    /**
     * @param sealed_kek
     * @param wrapped_key
     * @param keyslot
     *
     * @return ResultType
     */
    @:native("splCryptoLoadAesKey")
    extern public static function splCryptoLoadAesKey(sealed_kek:ConstPointer<CppVoid>, wrapped_key:ConstPointer<CppVoid>, keyslot:UInt32):ResultType;

    /**
     * @param sealed_kek
     * @param wrapped_key
     * @param out_sealed_key
     *
     * @return ResultType
     */
    @:native("splCryptoGenerateAesKey")
    extern public static function splCryptoGenerateAesKey(sealed_kek:ConstPointer<CppVoid>, wrapped_key:ConstPointer<CppVoid>, out_sealed_key:Pointer<Void>):ResultType;

    /**
     * @param wrapped_key
     * @param key_generation
     * @param option
     * @param out_sealed_key
     *
     * @return ResultType
     */
    @:native("splCryptoDecryptAesKey")
    extern public static function splCryptoDecryptAesKey(wrapped_key:ConstPointer<CppVoid>, key_generation:UInt32, option:UInt32, out_sealed_key:Pointer<Void>):ResultType;

    /**
     * @param input
     * @param output
     * @param size
     * @param keyslot
     * @param ctr
     *
     * @return ResultType
     */
    @:native("splCryptoCryptAesCtr")
    extern public static function splCryptoCryptAesCtr(input:ConstPointer<CppVoid>, output:Pointer<Void>, size:SizeT, keyslot:UInt32, ctr:ConstPointer<CppVoid>):ResultType;

    /**
     * @param input
     * @param size
     * @param keyslot
     * @param out_cmac
     *
     * @return ResultType
     */
    @:native("splCryptoComputeCmac")
    extern public static function splCryptoComputeCmac(input:ConstPointer<CppVoid>, size:SizeT, keyslot:UInt32, out_cmac:Pointer<Void>):ResultType;

    /**
     * @param out_keyslot
     *
     * @return ResultType
     */
    @:native("splCryptoLockAesEngine")
    extern public static function splCryptoLockAesEngine(out_keyslot:Pointer<UInt32>):ResultType;

    /**
     * @param keyslot
     *
     * @return ResultType
     */
    @:native("splCryptoUnlockAesEngine")
    extern public static function splCryptoUnlockAesEngine(keyslot:UInt32):ResultType;

    /**
     * @param out_event
     *
     * @return ResultType
     */
    @:native("splCryptoGetSecurityEngineEvent")
    extern public static function splCryptoGetSecurityEngineEvent(out_event:Pointer<Event>):ResultType;

    /**
     * @param sealed_kek
     * @param wrapped_key
     * @param wrapped_rsa_key
     * @param wrapped_rsa_key_size
     * @param version
     * @param dst
     * @param dst_size
     *
     * @return ResultType
     */
    @:native("splRsaDecryptPrivateKey")
    extern public static function splRsaDecryptPrivateKey(sealed_kek:ConstPointer<CppVoid>, wrapped_key:ConstPointer<CppVoid>, wrapped_rsa_key:ConstPointer<CppVoid>, wrapped_rsa_key_size:SizeT, version:Int, dst:Pointer<Void>, dst_size:SizeT):ResultType;

    /**
     * @param sealed_kek
     * @param wrapped_key
     * @param wrapped_rsa_key
     * @param wrapped_rsa_key_size
     *
     * @return ResultType
     */
    @:native("splSslLoadSecureExpModKey")
    extern public static function splSslLoadSecureExpModKey(sealed_kek:ConstPointer<CppVoid>, wrapped_key:ConstPointer<CppVoid>, wrapped_rsa_key:ConstPointer<CppVoid>, wrapped_rsa_key_size:SizeT):ResultType;

    /**
     * @param input
     * @param modulus
     * @param dst
     *
     * @return ResultType
     */
    @:native("splSslSecureExpMod")
    extern public static function splSslSecureExpMod(input:ConstPointer<CppVoid>, modulus:ConstPointer<CppVoid>, dst:Pointer<Void>):ResultType;

    /**
     * @param sealed_kek
     * @param wrapped_key
     * @param wrapped_rsa_key
     * @param wrapped_rsa_key_size
     * @param version
     *
     * @return ResultType
     */
    @:native("splEsLoadRsaOaepKey")
    extern public static function splEsLoadRsaOaepKey(sealed_kek:ConstPointer<CppVoid>, wrapped_key:ConstPointer<CppVoid>, wrapped_rsa_key:ConstPointer<CppVoid>, wrapped_rsa_key_size:SizeT, version:Int):ResultType;

    /**
     * @param rsa_wrapped_titlekey
     * @param modulus
     * @param label_hash
     * @param label_hash_size
     * @param key_generation
     * @param out_sealed_titlekey
     *
     * @return ResultType
     */
    @:native("splEsUnwrapRsaOaepWrappedTitlekey")
    extern public static function splEsUnwrapRsaOaepWrappedTitlekey(rsa_wrapped_titlekey:ConstPointer<CppVoid>, modulus:ConstPointer<CppVoid>, label_hash:ConstPointer<CppVoid>, label_hash_size:SizeT, key_generation:UInt32, out_sealed_titlekey:Pointer<Void>):ResultType;

    /**
     * @param aes_wrapped_titlekey
     * @param key_generation
     * @param out_sealed_titlekey
     *
     * @return ResultType
     */
    @:native("splEsUnwrapAesWrappedTitlekey")
    extern public static function splEsUnwrapAesWrappedTitlekey(aes_wrapped_titlekey:ConstPointer<CppVoid>, key_generation:UInt32, out_sealed_titlekey:Pointer<Void>):ResultType;

    /**
     * @param sealed_kek
     * @param wrapped_key
     * @param wrapped_rsa_key
     * @param wrapped_rsa_key_size
     *
     * @return ResultType
     */
    @:native("splEsLoadSecureExpModKey")
    extern public static function splEsLoadSecureExpModKey(sealed_kek:ConstPointer<CppVoid>, wrapped_key:ConstPointer<CppVoid>, wrapped_rsa_key:ConstPointer<CppVoid>, wrapped_rsa_key_size:SizeT):ResultType;

    /**
     * @param input
     * @param modulus
     * @param dst
     *
     * @return ResultType
     */
    @:native("splEsSecureExpMod")
    extern public static function splEsSecureExpMod(input:ConstPointer<CppVoid>, modulus:ConstPointer<CppVoid>, dst:Pointer<Void>):ResultType;

    /**
     * @param rsa_wrapped_elicense_key
     * @param modulus
     * @param label_hash
     * @param label_hash_size
     * @param key_generation
     * @param out_sealed_elicense_key
     *
     * @return ResultType
     */
    @:native("splEsUnwrapElicenseKey")
    extern public static function splEsUnwrapElicenseKey(rsa_wrapped_elicense_key:ConstPointer<CppVoid>, modulus:ConstPointer<CppVoid>, label_hash:ConstPointer<CppVoid>, label_hash_size:SizeT, key_generation:UInt32, out_sealed_elicense_key:Pointer<Void>):ResultType;

    /**
     * @param sealed_elicense_key
     * @param keyslot
     *
     * @return ResultType
     */
    @:native("splEsLoadElicenseKey")
    extern public static function splEsLoadElicenseKey(sealed_elicense_key:ConstPointer<CppVoid>, keyslot:UInt32):ResultType;

    /**
     * @param sealed_kek
     * @param wrapped_key
     * @param wrapped_rsa_key
     * @param wrapped_rsa_key_size
     * @param version
     *
     * @return ResultType
     */
    @:native("splFsLoadSecureExpModKey")
    extern public static function splFsLoadSecureExpModKey(sealed_kek:ConstPointer<CppVoid>, wrapped_key:ConstPointer<CppVoid>, wrapped_rsa_key:ConstPointer<CppVoid>, wrapped_rsa_key_size:SizeT, version:Int):ResultType;

    /**
     * @param input
     * @param modulus
     * @param dst
     *
     * @return ResultType
     */
    @:native("splFsSecureExpMod")
    extern public static function splFsSecureExpMod(input:ConstPointer<CppVoid>, modulus:ConstPointer<CppVoid>, dst:Pointer<Void>):ResultType;

    /**
     * @param wrapped_key
     * @param key_generation
     * @param option
     * @param out_sealed_key
     *
     * @return ResultType
     */
    @:native("splFsGenerateSpecificAesKey")
    extern public static function splFsGenerateSpecificAesKey(wrapped_key:ConstPointer<CppVoid>, key_generation:UInt32, option:UInt32, out_sealed_key:Pointer<Void>):ResultType;

    /**
     * @param sealed_titlekey
     * @param keyslot
     *
     * @return ResultType
     */
    @:native("splFsLoadTitlekey")
    extern public static function splFsLoadTitlekey(sealed_titlekey:ConstPointer<CppVoid>, keyslot:UInt32):ResultType;

    /**
     * @param out_hash
     *
     * @return ResultType
     */
    @:native("splFsGetPackage2Hash")
    extern public static function splFsGetPackage2Hash(out_hash:Pointer<Void>):ResultType;

    /**
     * @param sealed_kek_pre
     * @param wrapped_key_pre
     * @param sealed_kek_post
     * @param wrapped_kek_post
     * @param option
     * @param wrapped_rsa_key
     * @param out_wrapped_rsa_key
     * @param rsa_key_size
     *
     * @return ResultType
     */
    @:native("splManuEncryptRsaKeyForImport")
    extern public static function splManuEncryptRsaKeyForImport(sealed_kek_pre:ConstPointer<CppVoid>, wrapped_key_pre:ConstPointer<CppVoid>, sealed_kek_post:ConstPointer<CppVoid>, wrapped_kek_post:ConstPointer<CppVoid>, option:UInt32, wrapped_rsa_key:ConstPointer<CppVoid>, out_wrapped_rsa_key:Pointer<Void>, rsa_key_size:SizeT):ResultType;
}
