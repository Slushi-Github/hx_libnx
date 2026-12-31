// set.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;
import switchLib.applets.*;
import switchLib.services.BtDrv;
import switchLib.services.Fs;
import switchLib.Types;
import switchLib.services.Time;
import switchLib.services.BtmTypes;
import switchLib.runtime.Env;
import switchLib.services.Acc;

/**
 * Console Product Models
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysProductModel")
@:unreflective
extern class SetSysProductModelImpl {}

/**
 * Console Product Models
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:unreflective
extern enum abstract SetSysProductModel(SetSysProductModelImpl) {
    /**
     * Invalid Model
     */
    @:native("SetSysProductModel_Invalid")
    var SetSysProductModel_Invalid;

    /**
     * Erista Model
     */
    @:native("SetSysProductModel_Nx")
    var SetSysProductModel_Nx;

    /**
     * Erista "Simulation" Model
     */
    @:native("SetSysProductModel_Copper")
    var SetSysProductModel_Copper;

    /**
     * Mariko Model
     */
    @:native("SetSysProductModel_Iowa")
    var SetSysProductModel_Iowa;

    /**
     * Mariko Lite Model
     */
    @:native("SetSysProductModel_Hoag")
    var SetSysProductModel_Hoag;

    /**
     * Mariko "Simulation" Model
     */
    @:native("SetSysProductModel_Calcio")
    var SetSysProductModel_Calcio;

    /**
     * Mariko OLED Model
     */
    @:native("SetSysProductModel_Aula")
    var SetSysProductModel_Aula;
}

/**
 * IDs for Language.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetLanguage")
@:unreflective
extern class SetLanguageImpl {}

/**
 * IDs for Language.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:unreflective
extern enum abstract SetLanguage(SetLanguageImpl) {
    /**
     * Japanese
     */
    @:native("SetLanguage_JA")
    var SetLanguage_JA;

    /**
     * US English ("AmericanEnglish")
     */
    @:native("SetLanguage_ENUS")
    var SetLanguage_ENUS;

    /**
     * French
     */
    @:native("SetLanguage_FR")
    var SetLanguage_FR;

    /**
     * German
     */
    @:native("SetLanguage_DE")
    var SetLanguage_DE;

    /**
     * Italian
     */
    @:native("SetLanguage_IT")
    var SetLanguage_IT;

    /**
     * Spanish
     */
    @:native("SetLanguage_ES")
    var SetLanguage_ES;

    /**
     * Simplified Chinese ("Chinese")
     */
    @:native("SetLanguage_ZHCN")
    var SetLanguage_ZHCN;

    /**
     * Korean
     */
    @:native("SetLanguage_KO")
    var SetLanguage_KO;

    /**
     * Dutch
     */
    @:native("SetLanguage_NL")
    var SetLanguage_NL;

    /**
     * Portuguese
     */
    @:native("SetLanguage_PT")
    var SetLanguage_PT;

    /**
     * Russian
     */
    @:native("SetLanguage_RU")
    var SetLanguage_RU;

    /**
     * Traditional Chinese ("Taiwanese")
     */
    @:native("SetLanguage_ZHTW")
    var SetLanguage_ZHTW;

    /**
     * GB English ("BritishEnglish")
     */
    @:native("SetLanguage_ENGB")
    var SetLanguage_ENGB;

    /**
     * CA French ("CanadianFrench")
     */
    @:native("SetLanguage_FRCA")
    var SetLanguage_FRCA;

    /**
     * "LatinAmericanSpanish"
     */
    @:native("SetLanguage_ES419")
    var SetLanguage_ES419;

    /**
     * [4.0.0+] ChineseSimplified
     */
    @:native("SetLanguage_ZHHANS")
    var SetLanguage_ZHHANS;

    /**
     * [4.0.0+] ChineseTraditional
     */
    @:native("SetLanguage_ZHHANT")
    var SetLanguage_ZHHANT;

    /**
     * [10.1.0+] "BrazilianPortuguese"
     */
    @:native("SetLanguage_PTBR")
    var SetLanguage_PTBR;

    /**
     * Total languages supported by this enum.
     */
    @:native("SetLanguage_Total")
    var SetLanguage_Total;
}

/**
 * SetSysModeLine structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysModeLine")
@:structAccess
extern class SetSysModeLine {
    /**
     * In 10 kHz units.
     */
    @:native("pixel_clock")
    extern public var pixel_clock:UInt16;

    /**
     * horizontal_active_pixels_lsb
     */
    @:native("horizontal_active_pixels_lsb")
    extern public var horizontal_active_pixels_lsb:UInt8;

    /**
     * horizontal_blanking_pixels_lsb
     */
    @:native("horizontal_blanking_pixels_lsb")
    extern public var horizontal_blanking_pixels_lsb:UInt8;

    /**
     * horizontal_blanking_pixels_msb
     */
    @:native("horizontal_blanking_pixels_msb")
    extern public var horizontal_blanking_pixels_msb:UInt8;

    /**
     * horizontal_active_pixels_msb
     */
    @:native("horizontal_active_pixels_msb")
    extern public var horizontal_active_pixels_msb:UInt8;

    /**
     * vertical_active_lines_lsb
     */
    @:native("vertical_active_lines_lsb")
    extern public var vertical_active_lines_lsb:UInt8;

    /**
     * vertical_blanking_lines_lsb
     */
    @:native("vertical_blanking_lines_lsb")
    extern public var vertical_blanking_lines_lsb:UInt8;

    /**
     * vertical_blanking_lines_msb
     */
    @:native("vertical_blanking_lines_msb")
    extern public var vertical_blanking_lines_msb:UInt8;

    /**
     * vertical_active_lines_msb
     */
    @:native("vertical_active_lines_msb")
    extern public var vertical_active_lines_msb:UInt8;

    /**
     * horizontal_sync_offset_pixels_lsb
     */
    @:native("horizontal_sync_offset_pixels_lsb")
    extern public var horizontal_sync_offset_pixels_lsb:UInt8;

    /**
     * horizontal_sync_pulse_width_pixels_lsb
     */
    @:native("horizontal_sync_pulse_width_pixels_lsb")
    extern public var horizontal_sync_pulse_width_pixels_lsb:UInt8;

    /**
     * vertical_sync_pulse_width_lines_lsb
     */
    @:native("vertical_sync_pulse_width_lines_lsb")
    extern public var vertical_sync_pulse_width_lines_lsb:UInt8;

    /**
     * vertical_sync_offset_lines_lsb
     */
    @:native("vertical_sync_offset_lines_lsb")
    extern public var vertical_sync_offset_lines_lsb:UInt8;

    /**
     * vertical_sync_pulse_width_lines_msb
     */
    @:native("vertical_sync_pulse_width_lines_msb")
    extern public var vertical_sync_pulse_width_lines_msb:UInt8;

    /**
     * vertical_sync_offset_lines_msb
     */
    @:native("vertical_sync_offset_lines_msb")
    extern public var vertical_sync_offset_lines_msb:UInt8;

    /**
     * horizontal_sync_pulse_width_pixels_msb
     */
    @:native("horizontal_sync_pulse_width_pixels_msb")
    extern public var horizontal_sync_pulse_width_pixels_msb:UInt8;

    /**
     * horizontal_sync_offset_pixels_msb
     */
    @:native("horizontal_sync_offset_pixels_msb")
    extern public var horizontal_sync_offset_pixels_msb:UInt8;

    /**
     * horizontal_image_size_mm_lsb
     */
    @:native("horizontal_image_size_mm_lsb")
    extern public var horizontal_image_size_mm_lsb:UInt8;
    @:native("vertical_image_size_mm_lsb")
    extern public var vertical_image_size_mm_lsb:UInt8;

    /**
     * vertical_image_size_mm_msb
     */
    @:native("vertical_image_size_mm_msb")
    extern public var vertical_image_size_mm_msb:UInt8;

    /**
     * horizontal_image_size_mm_msb
     */
    @:native("horizontal_image_size_mm_msb")
    extern public var horizontal_image_size_mm_msb:UInt8;

    /**
     * horizontal_border_pixels
     */
    @:native("horizontal_border_pixels")
    extern public var horizontal_border_pixels:UInt8;

    /**
     * vertical_border_lines
     */
    @:native("vertical_border_lines")
    extern public var vertical_border_lines:UInt8;

    /**
     * features_bitmap_0
     */
    @:native("features_bitmap_0")
    extern public var features_bitmap_0:UInt8;
    @:native("features_bitmap_1")
    extern public var features_bitmap_1:UInt8;

    /**
     * features_bitmap_2
     */
    @:native("features_bitmap_2")
    extern public var features_bitmap_2:UInt8;

    /**
     * features_bitmap_34
     */
    @:native("features_bitmap_34")
    extern public var features_bitmap_34:UInt8;

    /**
     * features_bitmap_56
     */
    @:native("features_bitmap_56")
    extern public var features_bitmap_56:UInt8;

    /**
     * interlaced
     */
    @:native("interlaced")
    extern public var interlaced:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetSysDataBlock structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysDataBlock")
@:structAccess
extern class SetSysDataBlock {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetSysExtensionBlock structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysExtensionBlock")
@:structAccess
extern class SetSysExtensionBlock {
    /**
     * 2 = CEA EDID timing extension, 0x70 = DisplayID Extension Block, 0xF0 = EDID Extension Block
     * Map
     */
    @:native("extension_tag")
    extern public var extension_tag:UInt8;

    /**
     * Sum of 128 extended bytes should equal 0 mod 256.
     */
    @:native("extended_checksum")
    extern public var extended_checksum:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalRegionCode structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalRegionCode")
@:structAccess
extern class SetCalRegionCode {
    /**
     * Region code.
     */
    @:native("code")
    extern public var code:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Actually nn::util::Color4u8Type.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysColor4u8Type")
@:structAccess
extern class SetSysColor4u8Type {
    /**
     * field
     */
    @:native("field")
    extern public var field:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author plutoo
 * @author yellows8
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Set {
    /**
     * Initialize set.
     *
     * @return ResultType
     */
    @:native("setInitialize")
    extern public static function setInitialize():ResultType;

    /**
     * Exit set.
     */
    @:native("setExit")
    extern public static function setExit():Void;

    /**
     * Gets the Service object for the actual set service session.
     *
     * @return Pointer<Service>
     */
    @:native("setGetServiceSession")
    extern public static function setGetServiceSession():Pointer<Service>;

    /**
     * Converts LanguageCode to SetLanguage.
     *
     * @param LanguageCode
     * @param Language
     *
     * @see switchLib.services.SetLanguageImpl
     *
     * @return ResultType
     */
    @:native("setMakeLanguage")
    extern public static function setMakeLanguage(LanguageCode:UInt64, Language:Pointer<SetLanguage>):ResultType;

    /**
     * Converts SetLanguage to LanguageCode.
     *
     * @param Language
     * @param LanguageCode
     *
     * @see switchLib.services.SetLanguageImpl
     *
     * @return ResultType
     */
    @:native("setMakeLanguageCode")
    extern public static function setMakeLanguageCode(Language:SetLanguage, LanguageCode:Pointer<UInt64>):ResultType;

    /**
     * Gets the current system LanguageCode.
     * Normally this should be used instead of setGetLanguageCode.
     * LanguageCode is a string, see here:
     * https://switchbrew.org/wiki/Settings_services#LanguageCode
     *
     * @param LanguageCode
     *
     * @see switchLib.services.Set.setGetLanguageCode
     *
     * @return ResultType
     */
    @:native("setGetSystemLanguage")
    extern public static function setGetSystemLanguage(LanguageCode:Pointer<UInt64>):ResultType;

    /**
     * Gets the current LanguageCode, setGetSystemLanguage should be used instead normally.
     *
     * @param LanguageCode
     *
     * @see switchLib.services.Set.setGetSystemLanguage
     *
     * @return ResultType
     */
    @:native("setGetLanguageCode")
    extern public static function setGetLanguageCode(LanguageCode:Pointer<UInt64>):ResultType;

    /**
     * Gets available LanguageCodes.
     * On system-version <4.0.0, max_entries is set to the output from
     * setGetAvailableLanguageCodeCount if max_entries is larger than that.
     *
     * @param total_entries
     * @param LanguageCodes
     * @param max_entries
     *
     * @see switchLib.services.Set.setGetAvailableLanguageCodeCount
     *
     * @return ResultType
     */
    @:native("setGetAvailableLanguageCodes")
    extern public static function setGetAvailableLanguageCodes(total_entries:Pointer<Int32>, LanguageCodes:Pointer<UInt64>, max_entries:SizeT):ResultType;

    /**
     * Gets total available LanguageCodes.
     * Output total is overridden with value 0 if the total is <0.
     *
     * @param total
     *
     * @return ResultType
     */
    @:native("setGetAvailableLanguageCodeCount")
    extern public static function setGetAvailableLanguageCodeCount(total:Pointer<Int32>):ResultType;

    /**
     * Gets the RegionCode.
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("setGetRegionCode")
    extern public static function setGetRegionCode(out:Pointer<SetRegion>):ResultType;

    /**
     * GetQuestFlag
     *
     * Only available on [5.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setGetQuestFlag")
    extern public static function setGetQuestFlag(out:Pointer<Bool>):ResultType;

    /**
     * Gets the system's nickname.
     *
     * Only available on [10.1.0+].
     *
     * @param nickname SetSysDeviceNickName
     *
     * @see switchLib.services.SetSysDeviceNickName
     *
     * @return ResultType
     */
    @:native("setGetDeviceNickname")
    extern public static function setGetDeviceNickname(nickname:Pointer<SetSysDeviceNickName>):ResultType;

    /**
     * Initialize setsys.
     *
     * @return ResultType
     */
    @:native("setsysInitialize")
    extern public static function setsysInitialize():ResultType;

    /**
     * Exit setsys.
     */
    @:native("setsysExit")
    extern public static function setsysExit():Void;

    /**
     * Gets the Service object for the actual setsys service session.
     *
     * @return Pointer<Service>
     */
    @:native("setsysGetServiceSession")
    extern public static function setsysGetServiceSession():Pointer<Service>;

    /**
     * SetLanguageCode
     *
     * @param LanguageCode LanguageCode.
     *
     * @return ResultType
     */
    @:native("setsysSetLanguageCode")
    extern public static function setsysSetLanguageCode(LanguageCode:UInt64):ResultType;
    public static inline function setSetSystemLanguage(language:UInt64):ResultType return setsysSetLanguageCode(language);

    /**
     * SetNetworkSettings
     *
     * @param settings Input array of SetSysNetworkSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysNetworkSettings
     *
     * @return ResultType
     */
    @:native("setsysSetNetworkSettings")
    extern public static function setsysSetNetworkSettings(settings:ConstPointer<SetSysNetworkSettings>, count:Int32):ResultType;

    /**
     * GetNetworkSettings
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysNetworkSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysNetworkSettings
     *
     * @return ResultType
     */
    @:native("setsysGetNetworkSettings")
    extern public static function setsysGetNetworkSettings(total_out:Pointer<Int32>, settings:Pointer<SetSysNetworkSettings>, count:Int32):ResultType;

    /**
     * Gets the system firmware version.
     *
     * @param out Firmware version to populate.
     *
     * @return ResultType
     */
    @:native("setsysGetFirmwareVersion")
    extern public static function setsysGetFirmwareVersion(out:Pointer<SetSysFirmwareVersion>):ResultType;

    /**
     * GetFirmwareVersionDigest
     *
     * @param out SetSysFirmwareVersionDigest
     *
     * @see switchLib.services.SetSysFirmwareVersionDigest
     *
     * @return ResultType
     */
    @:native("setsysGetFirmwareVersionDigest")
    extern public static function setsysGetFirmwareVersionDigest(out:Pointer<SetSysFirmwareVersionDigest>):ResultType;

    /**
     * GetLockScreenFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetLockScreenFlag")
    extern public static function setsysGetLockScreenFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetLockScreenFlag
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetLockScreenFlag")
    extern public static function setsysSetLockScreenFlag(flag:Bool):ResultType;

    /**
     * GetBacklightSettings
     *
     * @param out SetSysBacklightSettings
     *
     * @see switchLib.services.SetSysBacklightSettings
     *
     * @return ResultType
     */
    @:native("setsysGetBacklightSettings")
    extern public static function setsysGetBacklightSettings(out:Pointer<SetSysBacklightSettings>):ResultType;

    /**
     * SetBacklightSettings
     *
     * @param settings SetSysBacklightSettings
     *
     * @see switchLib.services.SetSysBacklightSettings
     *
     * @return ResultType
     */
    @:native("setsysSetBacklightSettings")
    extern public static function setsysSetBacklightSettings(settings:ConstPointer<SetSysBacklightSettings>):ResultType;

    /**
     * SetBluetoothDevicesSettings
     *
     * @param settings Input array of SetSysBluetoothDevicesSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysBluetoothDevicesSettings
     *
     * @return ResultType
     */
    @:native("setsysSetBluetoothDevicesSettings")
    extern public static function setsysSetBluetoothDevicesSettings(settings:ConstPointer<SetSysBluetoothDevicesSettings>, count:Int32):ResultType;

    /**
     * GetBluetoothDevicesSettings
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysBluetoothDevicesSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysBluetoothDevicesSettings
     *
     * @return ResultType
     */
    @:native("setsysGetBluetoothDevicesSettings")
    extern public static function setsysGetBluetoothDevicesSettings(total_out:Pointer<Int32>, settings:Pointer<SetSysBluetoothDevicesSettings>, count:Int32):ResultType;

    /**
     * GetExternalSteadyClockSourceId
     *
     * @param out Uuid
     *
     * @see switchLib.Uuid
     *
     * @return ResultType
     */
    @:native("setsysGetExternalSteadyClockSourceId")
    extern public static function setsysGetExternalSteadyClockSourceId(out:Pointer<Uuid>):ResultType;

    /**
     * SetExternalSteadyClockSourceId
     *
     * @param uuid Uuid
     *
     * @see switchLib.Uuid
     *
     * @return ResultType
     */
    @:native("setsysSetExternalSteadyClockSourceId")
    extern public static function setsysSetExternalSteadyClockSourceId(uuid:ConstPointer<Uuid>):ResultType;

    /**
     * GetUserSystemClockContext
     *
     * @param out TimeSystemClockContext
     *
     * @see switchLib.services.TimeSystemClockContext
     *
     * @return ResultType
     */
    @:native("setsysGetUserSystemClockContext")
    extern public static function setsysGetUserSystemClockContext(out:Pointer<TimeSystemClockContext>):ResultType;

    /**
     * SetUserSystemClockContext
     *
     * @param context TimeSystemClockContext
     *
     * @see switchLib.services.TimeSystemClockContext
     *
     * @return ResultType
     */
    @:native("setsysSetUserSystemClockContext")
    extern public static function setsysSetUserSystemClockContext(context:ConstPointer<TimeSystemClockContext>):ResultType;

    /**
     * GetAccountSettings
     *
     * @param out SetSysAccountSettings
     *
     * @see switchLib.services.SetSysAccountSettings
     *
     * @return ResultType
     */
    @:native("setsysGetAccountSettings")
    extern public static function setsysGetAccountSettings(out:Pointer<SetSysAccountSettings>):ResultType;

    /**
     * SetAccountSettings
     *
     * @param settings SetSysAccountSettings
     *
     * @see switchLib.services.SetSysAccountSettings
     *
     * @return ResultType
     */
    @:native("setsysSetAccountSettings")
    extern public static function setsysSetAccountSettings(settings:SetSysAccountSettings):ResultType;

    /**
     * GetAudioVolume
     *
     * @param device SetSysAudioDevice
     * @param out SetSysAudioVolume
     *
     * @see switchLib.services.SetSysAudioDevice
     * @see switchLib.services.SetSysAudioVolume
     *
     * @return ResultType
     */
    @:native("setsysGetAudioVolume")
    extern public static function setsysGetAudioVolume(device:Int, out:Pointer<SetSysAudioVolume>):ResultType;

    /**
     * SetAudioVolume
     *
     * @param device SetSysAudioDevice
     * @param volume SetSysAudioVolume
     *
     * @see switchLib.services.SetSysAudioDevice
     * @see switchLib.services.SetSysAudioVolume
     *
     * @return ResultType
     */
    @:native("setsysSetAudioVolume")
    extern public static function setsysSetAudioVolume(device:Int, volume:ConstPointer<SetSysAudioVolume>):ResultType;

    /**
     * GetEulaVersions
     *
     * @param total_out Total output entries.
     * @param versions Output array of SetSysEulaVersion.
     * @param count Size of the versions array in entries.
     *
     * @see switchLib.services.SetSysEulaVersion
     *
     * @return ResultType
     */
    @:native("setsysGetEulaVersions")
    extern public static function setsysGetEulaVersions(total_out:Pointer<Int32>, versions:Pointer<SetSysEulaVersion>, count:Int32):ResultType;

    /**
     * SetEulaVersions
     *
     * @param versions Input array of SetSysEulaVersion.
     * @param count Size of the versions array in entries.
     *
     * @see switchLib.services.SetSysEulaVersion
     *
     * @return ResultType
     */
    @:native("setsysSetEulaVersions")
    extern public static function setsysSetEulaVersions(versions:ConstPointer<SetSysEulaVersion>, count:Int32):ResultType;

    /**
     * Gets the current system theme.
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("setsysGetColorSetId")
    extern public static function setsysGetColorSetId(out:Pointer<ColorSetId>):ResultType;

    /**
     * Sets the current system theme.
     *
     * @param id
     *
     * @return ResultType
     */
    @:native("setsysSetColorSetId")
    extern public static function setsysSetColorSetId(id:Int):ResultType;

    /**
     * GetConsoleInformationUploadFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetConsoleInformationUploadFlag")
    extern public static function setsysGetConsoleInformationUploadFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetConsoleInformationUploadFlag
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetConsoleInformationUploadFlag")
    extern public static function setsysSetConsoleInformationUploadFlag(flag:Bool):ResultType;

    /**
     * GetAutomaticApplicationDownloadFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetAutomaticApplicationDownloadFlag")
    extern public static function setsysGetAutomaticApplicationDownloadFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetAutomaticApplicationDownloadFlag
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetAutomaticApplicationDownloadFlag")
    extern public static function setsysSetAutomaticApplicationDownloadFlag(flag:Bool):ResultType;

    /**
     * GetNotificationSettings
     *
     * @param out SetSysNotificationSettings
     *
     * @see switchLib.services.SetSysNotificationSettings
     *
     * @return ResultType
     */
    @:native("setsysGetNotificationSettings")
    extern public static function setsysGetNotificationSettings(out:Pointer<SetSysNotificationSettings>):ResultType;

    /**
     * SetNotificationSettings
     *
     * @param settings SetSysNotificationSettings
     *
     * @see switchLib.services.SetSysNotificationSettings
     *
     * @return ResultType
     */
    @:native("setsysSetNotificationSettings")
    extern public static function setsysSetNotificationSettings(settings:ConstPointer<SetSysNotificationSettings>):ResultType;

    /**
     * GetAccountNotificationSettings
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysAccountNotificationSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysAccountNotificationSettings
     *
     * @return ResultType
     */
    @:native("setsysGetAccountNotificationSettings")
    extern public static function setsysGetAccountNotificationSettings(total_out:Pointer<Int32>, settings:Pointer<SetSysAccountNotificationSettings>, count:Int32):ResultType;

    /**
     * SetAccountNotificationSettings
     *
     * @param settings Input array of SetSysAccountNotificationSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysAccountNotificationSettings
     *
     * @return ResultType
     */
    @:native("setsysSetAccountNotificationSettings")
    extern public static function setsysSetAccountNotificationSettings(settings:ConstPointer<SetSysAccountNotificationSettings>, count:Int32):ResultType;

    /**
     * GetVibrationMasterVolume
     *
     * @param out Output volume.
     *
     * @return ResultType
     */
    @:native("setsysGetVibrationMasterVolume")
    extern public static function setsysGetVibrationMasterVolume(out:Pointer<Float>):ResultType;

    /**
     * SetVibrationMasterVolume
     *
     * @param volume Input volume.
     *
     * @return ResultType
     */
    @:native("setsysSetVibrationMasterVolume")
    extern public static function setsysSetVibrationMasterVolume(volume:Float):ResultType;

    /**
     * Gets the size of a settings item value.
     *
     * @param name Name string.
     * @param item_key Item key string.
     * @param size_out Pointer to output the size to.
     *
     * @return ResultType
     */
    @:native("setsysGetSettingsItemValueSize")
    extern public static function setsysGetSettingsItemValueSize(name:ConstCharStar, item_key:ConstCharStar, size_out:Pointer<UInt64>):ResultType;

    /**
     * Gets the value of a settings item.
     *
     * @param name Name string.
     * @param item_key Item key string.
     * @param value_out Pointer to output the value to.
     * @param value_out_size Size of the value_out buffer.
     * @param size_out Total size which was copied to value_out.
     *
     * @return ResultType
     */
    @:native("setsysGetSettingsItemValue")
    extern public static function setsysGetSettingsItemValue(name:ConstCharStar, item_key:ConstCharStar, value_out:Pointer<Void>, value_out_size:SizeT, size_out:Pointer<UInt64>):ResultType;

    /**
     * GetTvSettings
     *
     * @param out SetSysTvSettings
     *
     * @see switchLib.services.SetSysTvSettings
     *
     * @return ResultType
     */
    @:native("setsysGetTvSettings")
    extern public static function setsysGetTvSettings(out:Pointer<SetSysTvSettings>):ResultType;

    /**
     * SetTvSettings
     *
     * @param settings SetSysTvSettings
     *
     * @see switchLib.services.SetSysTvSettings
     *
     * @return ResultType
     */
    @:native("setsysSetTvSettings")
    extern public static function setsysSetTvSettings(settings:ConstPointer<SetSysTvSettings>):ResultType;

    /**
     * GetEdid
     *
     * @param out SetSysEdid
     *
     * @see switchLib.services.SetSysEdid
     *
     * @return ResultType
     */
    @:native("setsysGetEdid")
    extern public static function setsysGetEdid(out:Pointer<SetSysEdid>):ResultType;

    /**
     * SetEdid
     *
     * @param edid SetSysEdid
     *
     * @see switchLib.services.SetSysEdid
     *
     * @return ResultType
     */
    @:native("setsysSetEdid")
    extern public static function setsysSetEdid(edid:ConstPointer<SetSysEdid>):ResultType;

    /**
     * GetAudioOutputMode
     *
     * @param target SetSysAudioOutputModeTarget
     * @param out SetSysAudioOutputMode
     *
     * @see switchLib.services.SetSysAudioOutputModeTarget
     * @see switchLib.services.SetSysAudioOutputMode
     *
     * @return ResultType
     */
    @:native("setsysGetAudioOutputMode")
    extern public static function setsysGetAudioOutputMode(target:Int, out:Pointer<SetSysAudioOutputMode>):ResultType;

    /**
     * SetAudioOutputMode
     *
     * @param target SetSysAudioOutputModeTarget
     * @param mode SetSysAudioOutputMode
     *
     * @see switchLib.services.SetSysAudioOutputModeTarget
     * @see switchLib.services.SetSysAudioOutputMode
     *
     * @return ResultType
     */
    @:native("setsysSetAudioOutputMode")
    extern public static function setsysSetAudioOutputMode(target:Int, mode:Int):ResultType;

    /**
     * GetSpeakerAutoMuteFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetSpeakerAutoMuteFlag")
    extern public static function setsysGetSpeakerAutoMuteFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetSpeakerAutoMuteFlag
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetSpeakerAutoMuteFlag")
    extern public static function setsysSetSpeakerAutoMuteFlag(flag:Bool):ResultType;

    /**
     * GetQuestFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetQuestFlag")
    extern public static function setsysGetQuestFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetQuestFlag
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetQuestFlag")
    extern public static function setsysSetQuestFlag(flag:Bool):ResultType;

    /**
     * GetDataDeletionSettings
     *
     * @param out SetSysDataDeletionSettings
     *
     * @see switchLib.services.SetSysDataDeletionSettings
     *
     * @return ResultType
     */
    @:native("setsysGetDataDeletionSettings")
    extern public static function setsysGetDataDeletionSettings(out:Pointer<SetSysDataDeletionSettings>):ResultType;

    /**
     * SetDataDeletionSettings
     *
     * @param settings SetSysDataDeletionSettings
     *
     * @see switchLib.services.SetSysDataDeletionSettings
     *
     * @return ResultType
     */
    @:native("setsysSetDataDeletionSettings")
    extern public static function setsysSetDataDeletionSettings(settings:ConstPointer<SetSysDataDeletionSettings>):ResultType;

    /**
     * GetInitialSystemAppletProgramId
     *
     * @param out output ProgramId.
     *
     * @return ResultType
     */
    @:native("setsysGetInitialSystemAppletProgramId")
    extern public static function setsysGetInitialSystemAppletProgramId(out:Pointer<UInt64>):ResultType;

    /**
     * GetOverlayDispProgramId
     *
     * @param out output ProgramId.
     *
     * @return ResultType
     */
    @:native("setsysGetOverlayDispProgramId")
    extern public static function setsysGetOverlayDispProgramId(out:Pointer<UInt64>):ResultType;

    /**
     * GetDeviceTimeZoneLocationName
     *
     * @param out TimeLocationName
     *
     * @see switchLib.services.TimeLocationName
     *
     * @return ResultType
     */
    @:native("setsysGetDeviceTimeZoneLocationName")
    extern public static function setsysGetDeviceTimeZoneLocationName(out:Pointer<TimeLocationName>):ResultType;

    /**
     * SetDeviceTimeZoneLocationName
     *
     * @param name TimeLocationName
     *
     * @see switchLib.services.TimeLocationName
     *
     * @return ResultType
     */
    @:native("setsysSetDeviceTimeZoneLocationName")
    extern public static function setsysSetDeviceTimeZoneLocationName(name:ConstPointer<TimeLocationName>):ResultType;

    /**
     * GetWirelessCertificationFileSize
     *
     * @param out_size Output size.
     *
     * @return ResultType
     */
    @:native("setsysGetWirelessCertificationFileSize")
    extern public static function setsysGetWirelessCertificationFileSize(out_size:Pointer<UInt64>):ResultType;

    /**
     * GetWirelessCertificationFile
     *
     * @param buffer Output buffer.
     * @param size Output buffer size.
     * @param out_size Output size.
     *
     * @return ResultType
     */
    @:native("setsysGetWirelessCertificationFile")
    extern public static function setsysGetWirelessCertificationFile(buffer:Pointer<Void>, size:SizeT, out_size:Pointer<UInt64>):ResultType;

    /**
     * SetRegionCode
     *
     * @param region SetRegion
     *
     * @see switchLib.services.SetRegion
     *
     * @return ResultType
     */
    @:native("setsysSetRegionCode")
    extern public static function setsysSetRegionCode(region:Int):ResultType;

    /**
     * GetNetworkSystemClockContext
     *
     * @param out TimeSystemClockContext
     *
     * @see switchLib.services.TimeSystemClockContext
     *
     * @return ResultType
     */
    @:native("setsysGetNetworkSystemClockContext")
    extern public static function setsysGetNetworkSystemClockContext(out:Pointer<TimeSystemClockContext>):ResultType;

    /**
     * SetNetworkSystemClockContext
     *
     * @param context TimeSystemClockContext
     *
     * @see switchLib.services.TimeSystemClockContext
     *
     * @return ResultType
     */
    @:native("setsysSetNetworkSystemClockContext")
    extern public static function setsysSetNetworkSystemClockContext(context:ConstPointer<TimeSystemClockContext>):ResultType;

    /**
     * IsUserSystemClockAutomaticCorrectionEnabled
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysIsUserSystemClockAutomaticCorrectionEnabled")
    extern public static function setsysIsUserSystemClockAutomaticCorrectionEnabled(out:Pointer<Bool>):ResultType;

    /**
     * SetUserSystemClockAutomaticCorrectionEnabled
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetUserSystemClockAutomaticCorrectionEnabled")
    extern public static function setsysSetUserSystemClockAutomaticCorrectionEnabled(flag:Bool):ResultType;

    /**
     * GetDebugModeFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetDebugModeFlag")
    extern public static function setsysGetDebugModeFlag(out:Pointer<Bool>):ResultType;

    /**
     * GetPrimaryAlbumStorage
     *
     * @param out GetPrimaryAlbumStorage
     *
     * @see GetPrimaryAlbumStorage (switch/services/set.h)
     *
     * @return ResultType
     */
    @:native("setsysGetPrimaryAlbumStorage")
    extern public static function setsysGetPrimaryAlbumStorage(out:Pointer<SetSysPrimaryAlbumStorage>):ResultType;

    /**
     * SetPrimaryAlbumStorage
     *
     * @param storage SetSysPrimaryAlbumStorage
     *
     * @see switchLib.services.SetSysPrimaryAlbumStorage
     *
     * @return ResultType
     */
    @:native("setsysSetPrimaryAlbumStorage")
    extern public static function setsysSetPrimaryAlbumStorage(storage:Int):ResultType;

    /**
     * GetUsb30EnableFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetUsb30EnableFlag")
    extern public static function setsysGetUsb30EnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetUsb30EnableFlag
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetUsb30EnableFlag")
    extern public static function setsysSetUsb30EnableFlag(flag:Bool):ResultType;

    /**
     * Gets the SetBatteryLot.
     *
     * @param out SetBatteryLot
     *
     * @see switchLib.services.SetBatteryLot
     *
     * @return ResultType
     */
    @:native("setsysGetBatteryLot")
    extern public static function setsysGetBatteryLot(out:Pointer<SetBatteryLot>):ResultType;

    /**
     * Gets the system's serial number.
     *
     * @param out SetSysSerialNumber
     *
     * @see switchLib.services.SetSysSerialNumber
     *
     * @return ResultType
     */
    @:native("setsysGetSerialNumber")
    extern public static function setsysGetSerialNumber(out:Pointer<SetSysSerialNumber>):ResultType;

    /**
     * GetNfcEnableFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetNfcEnableFlag")
    extern public static function setsysGetNfcEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetNfcEnableFlag
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetNfcEnableFlag")
    extern public static function setsysSetNfcEnableFlag(flag:Bool):ResultType;

    /**
     * GetSleepSettings
     *
     * @param out SetSysSleepSettings
     *
     * @see switchLib.services.SetSysSleepSettings
     *
     * @return ResultType
     */
    @:native("setsysGetSleepSettings")
    extern public static function setsysGetSleepSettings(out:Pointer<SetSysSleepSettings>):ResultType;

    /**
     * SetSleepSettings
     *
     * @param settings SetSysSleepSettings
     *
     * @see switchLib.services.SetSysSleepSettings
     *
     * @return ResultType
     */
    @:native("setsysSetSleepSettings")
    extern public static function setsysSetSleepSettings(settings:ConstPointer<SetSysSleepSettings>):ResultType;

    /**
     * GetWirelessLanEnableFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetWirelessLanEnableFlag")
    extern public static function setsysGetWirelessLanEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetWirelessLanEnableFlag
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetWirelessLanEnableFlag")
    extern public static function setsysSetWirelessLanEnableFlag(flag:Bool):ResultType;

    /**
     * GetInitialLaunchSettings
     *
     * @param out SetSysInitialLaunchSettings
     *
     * @see switchLib.services.SetSysInitialLaunchSettings
     *
     * @return ResultType
     */
    @:native("setsysGetInitialLaunchSettings")
    extern public static function setsysGetInitialLaunchSettings(out:Pointer<SetSysInitialLaunchSettings>):ResultType;

    /**
     * SetInitialLaunchSettings
     *
     * @param settings SetSysInitialLaunchSettings
     *
     * @see switchLib.services.SetSysInitialLaunchSettings
     *
     * @return ResultType
     */
    @:native("setsysSetInitialLaunchSettings")
    extern public static function setsysSetInitialLaunchSettings(settings:ConstPointer<SetSysInitialLaunchSettings>):ResultType;

    /**
     * Gets the system's nickname.
     *
     * Same as setGetDeviceNickname, which official sw uses instead on [10.1.0+].
     *
     * @param nickname SetSysDeviceNickName
     *
     * @see switchLib.services.Set.setGetDeviceNickname
     * @see switchLib.services.SetSysDeviceNickName
     *
     * @return ResultType
     */
    @:native("setsysGetDeviceNickname")
    extern public static function setsysGetDeviceNickname(nickname:Pointer<SetSysDeviceNickName>):ResultType;

    /**
     * Sets the system's nickname.
     *
     * @param nickname SetSysDeviceNickName
     *
     * @see switchLib.services.SetSysDeviceNickName
     *
     * @return ResultType
     */
    @:native("setsysSetDeviceNickname")
    extern public static function setsysSetDeviceNickname(nickname:ConstPointer<SetSysDeviceNickName>):ResultType;

    /**
     * GetProductModel
     *
     * @param model Output SetSysProductModel.
     *
     * @return ResultType
     */
    @:native("setsysGetProductModel")
    extern public static function setsysGetProductModel(model:Pointer<SetSysProductModel>):ResultType;
    public static inline function setGetSystemProductModel(productModel:Pointer<SetSysProductModel>):ResultType return setsysGetProductModel(productModel);

    /**
     * GetLdnChannel
     *
     * @param out Output LdnChannel.
     *
     * @return ResultType
     */
    @:native("setsysGetLdnChannel")
    extern public static function setsysGetLdnChannel(out:Pointer<Int32>):ResultType;

    /**
     * SetLdnChannel
     *
     * @param channel Input LdnChannel.
     *
     * @return ResultType
     */
    @:native("setsysSetLdnChannel")
    extern public static function setsysSetLdnChannel(channel:Int32):ResultType;

    /**
     * Gets an event that settings will signal on flag change.
     *
     * @param out_event Event to bind. Output event will have autoclear=false.
     *
     * @return ResultType
     */
    @:native("setsysAcquireTelemetryDirtyFlagEventHandle")
    extern public static function setsysAcquireTelemetryDirtyFlagEventHandle(out_event:Pointer<Event>):ResultType;

    /**
     * Gets the settings flags that have changed.
     *
     * @param flags_0 Pointer to populate with first 64 flags.
     * @param flags_1 Pointer to populate with second 64 flags.
     *
     * @return ResultType
     */
    @:native("setsysGetTelemetryDirtyFlags")
    extern public static function setsysGetTelemetryDirtyFlags(flags_0:Pointer<UInt64>, flags_1:Pointer<UInt64>):ResultType;

    /**
     * GetPtmBatteryLot
     *
     * @param out SetBatteryLot
     *
     * @see switchLib.services.SetBatteryLot
     *
     * @return ResultType
     */
    @:native("setsysGetPtmBatteryLot")
    extern public static function setsysGetPtmBatteryLot(out:Pointer<SetBatteryLot>):ResultType;

    /**
     * SetPtmBatteryLot
     *
     * @param lot SetBatteryLot
     *
     * @see switchLib.services.SetBatteryLot
     *
     * @return ResultType
     */
    @:native("setsysSetPtmBatteryLot")
    extern public static function setsysSetPtmBatteryLot(lot:ConstPointer<SetBatteryLot>):ResultType;

    /**
     * GetPtmFuelGaugeParameter
     *
     * @param out SetSysPtmFuelGaugeParameter
     *
     * @see switchLib.services.SetSysPtmFuelGaugeParameter
     *
     * @return ResultType
     */
    @:native("setsysGetPtmFuelGaugeParameter")
    extern public static function setsysGetPtmFuelGaugeParameter(out:Pointer<SetSysPtmFuelGaugeParameter>):ResultType;

    /**
     * SetPtmFuelGaugeParameter
     *
     * @param parameter SetSysPtmFuelGaugeParameter
     *
     * @see switchLib.services.SetSysPtmFuelGaugeParameter
     *
     * @return ResultType
     */
    @:native("setsysSetPtmFuelGaugeParameter")
    extern public static function setsysSetPtmFuelGaugeParameter(parameter:ConstPointer<SetSysPtmFuelGaugeParameter>):ResultType;

    /**
     * GetBluetoothEnableFlag
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetBluetoothEnableFlag")
    extern public static function setsysGetBluetoothEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetBluetoothEnableFlag
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetBluetoothEnableFlag")
    extern public static function setsysSetBluetoothEnableFlag(flag:Bool):ResultType;

    /**
     * GetMiiAuthorId
     *
     * @param out Output MiiAuthorId.
     *
     * @return ResultType
     */
    @:native("setsysGetMiiAuthorId")
    extern public static function setsysGetMiiAuthorId(out:Pointer<Uuid>):ResultType;

    /**
     * SetShutdownRtcValue
     *
     * @param value Input value.
     *
     * @return ResultType
     */
    @:native("setsysSetShutdownRtcValue")
    extern public static function setsysSetShutdownRtcValue(value:UInt64):ResultType;

    /**
     * GetShutdownRtcValue
     *
     * @param out Output value.
     *
     * @return ResultType
     */
    @:native("setsysGetShutdownRtcValue")
    extern public static function setsysGetShutdownRtcValue(out:Pointer<UInt64>):ResultType;

    /**
     * Gets an event that settings will signal on flag change.
     *
     * @param out_event Event to bind. Output event will have autoclear=false.
     *
     * @return ResultType
     */
    @:native("setsysAcquireFatalDirtyFlagEventHandle")
    extern public static function setsysAcquireFatalDirtyFlagEventHandle(out_event:Pointer<Event>):ResultType;

    /**
     * Gets the settings flags that have changed.
     *
     * @param flags_0 Pointer to populate with first 64 flags.
     * @param flags_1 Pointer to populate with second 64 flags.
     *
     * @return ResultType
     */
    @:native("setsysGetFatalDirtyFlags")
    extern public static function setsysGetFatalDirtyFlags(flags_0:Pointer<UInt64>, flags_1:Pointer<UInt64>):ResultType;

    /**
     * GetAutoUpdateEnableFlag
     *
     * Only available on [2.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetAutoUpdateEnableFlag")
    extern public static function setsysGetAutoUpdateEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetAutoUpdateEnableFlag
     *
     * Only available on [2.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetAutoUpdateEnableFlag")
    extern public static function setsysSetAutoUpdateEnableFlag(flag:Bool):ResultType;

    /**
     * GetNxControllerSettings
     *
     * On [13.0.0+] setsysGetNxControllerSettingsEx should be used instead.
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysNxControllerLegacySettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.Set.setsysGetNxControllerSettingsEx
     * @see switchLib.services.SetSysNxControllerLegacySettings
     *
     * @return ResultType
     */
    @:native("setsysGetNxControllerSettings")
    extern public static function setsysGetNxControllerSettings(total_out:Pointer<Int32>, settings:Pointer<SetSysNxControllerLegacySettings>, count:Int32):ResultType;

    /**
     * SetNxControllerSettings
     *
     * On [13.0.0+] setsysSetNxControllerSettingsEx should be used instead.
     *
     * @param settings Input array of SetSysNxControllerLegacySettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.Set.setsysSetNxControllerSettingsEx
     * @see switchLib.services.SetSysNxControllerLegacySettings
     *
     * @return ResultType
     */
    @:native("setsysSetNxControllerSettings")
    extern public static function setsysSetNxControllerSettings(settings:ConstPointer<SetSysNxControllerLegacySettings>, count:Int32):ResultType;

    /**
     * GetBatteryPercentageFlag
     *
     * Only available on [2.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetBatteryPercentageFlag")
    extern public static function setsysGetBatteryPercentageFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetBatteryPercentageFlag
     *
     * Only available on [2.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetBatteryPercentageFlag")
    extern public static function setsysSetBatteryPercentageFlag(flag:Bool):ResultType;

    /**
     * GetExternalRtcResetFlag
     *
     * Only available on [2.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetExternalRtcResetFlag")
    extern public static function setsysGetExternalRtcResetFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetExternalRtcResetFlag
     *
     * Only available on [2.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetExternalRtcResetFlag")
    extern public static function setsysSetExternalRtcResetFlag(flag:Bool):ResultType;

    /**
     * GetUsbFullKeyEnableFlag
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetUsbFullKeyEnableFlag")
    extern public static function setsysGetUsbFullKeyEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetUsbFullKeyEnableFlag
     *
     * Only available on [3.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetUsbFullKeyEnableFlag")
    extern public static function setsysSetUsbFullKeyEnableFlag(flag:Bool):ResultType;

    /**
     * SetExternalSteadyClockInternalOffset
     *
     * Only available on [3.0.0+].
     *
     * @param offset Input offset.
     *
     * @return ResultType
     */
    @:native("setsysSetExternalSteadyClockInternalOffset")
    extern public static function setsysSetExternalSteadyClockInternalOffset(offset:UInt64):ResultType;

    /**
     * GetExternalSteadyClockInternalOffset
     *
     * Only available on [3.0.0+].
     *
     * @param out Output offset.
     *
     * @return ResultType
     */
    @:native("setsysGetExternalSteadyClockInternalOffset")
    extern public static function setsysGetExternalSteadyClockInternalOffset(out:Pointer<UInt64>):ResultType;

    /**
     * GetBacklightSettingsEx
     *
     * Only available on [3.0.0+].
     *
     * @param out SetSysBacklightSettingsEx
     *
     * @see switchLib.services.SetSysBacklightSettingsEx
     *
     * @return ResultType
     */
    @:native("setsysGetBacklightSettingsEx")
    extern public static function setsysGetBacklightSettingsEx(out:Pointer<SetSysBacklightSettingsEx>):ResultType;

    /**
     * SetBacklightSettingsEx
     *
     * Only available on [3.0.0+].
     *
     * @param settings SetSysBacklightSettingsEx
     *
     * @see switchLib.services.SetSysBacklightSettingsEx
     *
     * @return ResultType
     */
    @:native("setsysSetBacklightSettingsEx")
    extern public static function setsysSetBacklightSettingsEx(settings:ConstPointer<SetSysBacklightSettingsEx>):ResultType;

    /**
     * GetHeadphoneVolumeWarningCount
     *
     * Only available on [3.0.0+].
     *
     * @param out Output count.
     *
     * @return ResultType
     */
    @:native("setsysGetHeadphoneVolumeWarningCount")
    extern public static function setsysGetHeadphoneVolumeWarningCount(out:Pointer<UInt32>):ResultType;

    /**
     * SetHeadphoneVolumeWarningCount
     *
     * Only available on [3.0.0+].
     *
     * @param count Input count.
     *
     * @return ResultType
     */
    @:native("setsysSetHeadphoneVolumeWarningCount")
    extern public static function setsysSetHeadphoneVolumeWarningCount(count:UInt32):ResultType;

    /**
     * GetBluetoothAfhEnableFlag
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetBluetoothAfhEnableFlag")
    extern public static function setsysGetBluetoothAfhEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetBluetoothAfhEnableFlag
     *
     * Only available on [3.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetBluetoothAfhEnableFlag")
    extern public static function setsysSetBluetoothAfhEnableFlag(flag:Bool):ResultType;

    /**
     * GetBluetoothBoostEnableFlag
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetBluetoothBoostEnableFlag")
    extern public static function setsysGetBluetoothBoostEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetBluetoothBoostEnableFlag
     *
     * Only available on [3.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetBluetoothBoostEnableFlag")
    extern public static function setsysSetBluetoothBoostEnableFlag(flag:Bool):ResultType;

    /**
     * GetInRepairProcessEnableFlag
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetInRepairProcessEnableFlag")
    extern public static function setsysGetInRepairProcessEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetInRepairProcessEnableFlag
     *
     * Only available on [3.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetInRepairProcessEnableFlag")
    extern public static function setsysSetInRepairProcessEnableFlag(flag:Bool):ResultType;

    /**
     * GetHeadphoneVolumeUpdateFlag
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetHeadphoneVolumeUpdateFlag")
    extern public static function setsysGetHeadphoneVolumeUpdateFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetHeadphoneVolumeUpdateFlag
     *
     * Only available on [3.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetHeadphoneVolumeUpdateFlag")
    extern public static function setsysSetHeadphoneVolumeUpdateFlag(flag:Bool):ResultType;

    /**
     * NeedsToUpdateHeadphoneVolume
     *
     * Only available on [3.0.0-14.1.2].
     *
     * @param a0 Output arg.
     * @param a1 Output arg.
     * @param a2 Output arg.
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysNeedsToUpdateHeadphoneVolume")
    extern public static function setsysNeedsToUpdateHeadphoneVolume(a0:Pointer<UInt8>, a1:Pointer<UInt8>, a2:Pointer<UInt8>, flag:Bool):ResultType;

    /**
     * GetPushNotificationActivityModeOnSleep
     *
     * Only available on [3.0.0+].
     *
     * @param out Output mode.
     *
     * @return ResultType
     */
    @:native("setsysGetPushNotificationActivityModeOnSleep")
    extern public static function setsysGetPushNotificationActivityModeOnSleep(out:Pointer<UInt32>):ResultType;

    /**
     * SetPushNotificationActivityModeOnSleep
     *
     * Only available on [3.0.0+].
     *
     * @param mode Input mode.
     *
     * @return ResultType
     */
    @:native("setsysSetPushNotificationActivityModeOnSleep")
    extern public static function setsysSetPushNotificationActivityModeOnSleep(mode:UInt32):ResultType;

    /**
     * GetServiceDiscoveryControlSettings
     *
     * Only available on [4.0.0+].
     *
     * @param out ServiceDiscoveryControlSettings
     *
     * @see ServiceDiscoveryControlSettings (switch/services/set.h)
     *
     * @return ResultType
     */
    @:native("setsysGetServiceDiscoveryControlSettings")
    extern public static function setsysGetServiceDiscoveryControlSettings(out:Pointer<SetSysServiceDiscoveryControlSettings>):ResultType;

    /**
     * SetServiceDiscoveryControlSettings
     *
     * Only available on [4.0.0+].
     *
     * @param settings ServiceDiscoveryControlSettings
     *
     * @see ServiceDiscoveryControlSettings (switch/services/set.h)
     *
     * @return ResultType
     */
    @:native("setsysSetServiceDiscoveryControlSettings")
    extern public static function setsysSetServiceDiscoveryControlSettings(settings:Int):ResultType;

    /**
     * GetErrorReportSharePermission
     *
     * Only available on [4.0.0+].
     *
     * @param out SetSysErrorReportSharePermission
     *
     * @see switchLib.services.SetSysErrorReportSharePermission
     *
     * @return ResultType
     */
    @:native("setsysGetErrorReportSharePermission")
    extern public static function setsysGetErrorReportSharePermission(out:Pointer<SetSysErrorReportSharePermission>):ResultType;

    /**
     * SetErrorReportSharePermission
     *
     * Only available on [4.0.0+].
     *
     * @param permission SetSysErrorReportSharePermission
     *
     * @see switchLib.services.SetSysErrorReportSharePermission
     *
     * @return ResultType
     */
    @:native("setsysSetErrorReportSharePermission")
    extern public static function setsysSetErrorReportSharePermission(permission:Int):ResultType;

    /**
     * GetAppletLaunchFlags
     *
     * Only available on [4.0.0+].
     *
     * @param out Output AppletLaunchFlags bitmask.
     *
     * @return ResultType
     */
    @:native("setsysGetAppletLaunchFlags")
    extern public static function setsysGetAppletLaunchFlags(out:Pointer<UInt32>):ResultType;

    /**
     * SetAppletLaunchFlags
     *
     * Only available on [4.0.0+].
     *
     * @param flags Input AppletLaunchFlags bitmask.
     *
     * @return ResultType
     */
    @:native("setsysSetAppletLaunchFlags")
    extern public static function setsysSetAppletLaunchFlags(flags:UInt32):ResultType;

    /**
     * GetConsoleSixAxisSensorAccelerationBias
     *
     * Only available on [4.0.0+].
     *
     * @param out SetSysConsoleSixAxisSensorAccelerationBias
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAccelerationBias
     *
     * @return ResultType
     */
    @:native("setsysGetConsoleSixAxisSensorAccelerationBias")
    extern public static function setsysGetConsoleSixAxisSensorAccelerationBias(out:Pointer<SetSysConsoleSixAxisSensorAccelerationBias>):ResultType;

    /**
     * SetConsoleSixAxisSensorAccelerationBias
     *
     * Only available on [4.0.0+].
     *
     * @param bias SetSysConsoleSixAxisSensorAccelerationBias
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAccelerationBias
     *
     * @return ResultType
     */
    @:native("setsysSetConsoleSixAxisSensorAccelerationBias")
    extern public static function setsysSetConsoleSixAxisSensorAccelerationBias(bias:ConstPointer<SetSysConsoleSixAxisSensorAccelerationBias>):ResultType;

    /**
     * GetConsoleSixAxisSensorAngularVelocityBias
     *
     * Only available on [4.0.0+].
     *
     * @param out SetSysConsoleSixAxisSensorAngularVelocityBias
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAngularVelocityBias
     *
     * @return ResultType
     */
    @:native("setsysGetConsoleSixAxisSensorAngularVelocityBias")
    extern public static function setsysGetConsoleSixAxisSensorAngularVelocityBias(out:Pointer<SetSysConsoleSixAxisSensorAngularVelocityBias>):ResultType;

    /**
     * SetConsoleSixAxisSensorAngularVelocityBias
     *
     * Only available on [4.0.0+].
     *
     * @param bias SetSysConsoleSixAxisSensorAngularVelocityBias
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAngularVelocityBias
     *
     * @return ResultType
     */
    @:native("setsysSetConsoleSixAxisSensorAngularVelocityBias")
    extern public static function setsysSetConsoleSixAxisSensorAngularVelocityBias(bias:ConstPointer<SetSysConsoleSixAxisSensorAngularVelocityBias>):ResultType;

    /**
     * GetConsoleSixAxisSensorAccelerationGain
     *
     * Only available on [4.0.0+].
     *
     * @param out SetSysConsoleSixAxisSensorAccelerationGain
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAccelerationGain
     *
     * @return ResultType
     */
    @:native("setsysGetConsoleSixAxisSensorAccelerationGain")
    extern public static function setsysGetConsoleSixAxisSensorAccelerationGain(out:Pointer<SetSysConsoleSixAxisSensorAccelerationGain>):ResultType;

    /**
     * SetConsoleSixAxisSensorAccelerationGain
     *
     * Only available on [4.0.0+].
     *
     * @param gain_ SetSysConsoleSixAxisSensorAccelerationGain
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAccelerationGain
     *
     * @return ResultType
     */
    @:native("setsysSetConsoleSixAxisSensorAccelerationGain")
    extern public static function setsysSetConsoleSixAxisSensorAccelerationGain(gain_:ConstPointer<SetSysConsoleSixAxisSensorAccelerationGain>):ResultType;

    /**
     * GetConsoleSixAxisSensorAngularVelocityGain
     *
     * Only available on [4.0.0+].
     *
     * @param out SetSysConsoleSixAxisSensorAngularVelocityGain
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAngularVelocityGain
     *
     * @return ResultType
     */
    @:native("setsysGetConsoleSixAxisSensorAngularVelocityGain")
    extern public static function setsysGetConsoleSixAxisSensorAngularVelocityGain(out:Pointer<SetSysConsoleSixAxisSensorAngularVelocityGain>):ResultType;

    /**
     * SetConsoleSixAxisSensorAngularVelocityGain
     *
     * Only available on [4.0.0+].
     *
     * @param gain_ SetSysConsoleSixAxisSensorAngularVelocityGain
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAngularVelocityGain
     *
     * @return ResultType
     */
    @:native("setsysSetConsoleSixAxisSensorAngularVelocityGain")
    extern public static function setsysSetConsoleSixAxisSensorAngularVelocityGain(gain_:ConstPointer<SetSysConsoleSixAxisSensorAngularVelocityGain>):ResultType;

    /**
     * GetKeyboardLayout
     *
     * Only available on [4.0.0+].
     *
     * @param out SetKeyboardLayout
     *
     * @see switchLib.services.SetKeyboardLayout
     *
     * @return ResultType
     */
    @:native("setsysGetKeyboardLayout")
    extern public static function setsysGetKeyboardLayout(out:Pointer<SetKeyboardLayout>):ResultType;

    /**
     * SetKeyboardLayout
     *
     * Only available on [4.0.0+].
     *
     * @param layout SetKeyboardLayout
     *
     * @see switchLib.services.SetKeyboardLayout
     *
     * @return ResultType
     */
    @:native("setsysSetKeyboardLayout")
    extern public static function setsysSetKeyboardLayout(layout:Int):ResultType;

    /**
     * GetWebInspectorFlag
     *
     * Only available on [4.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetWebInspectorFlag")
    extern public static function setsysGetWebInspectorFlag(out:Pointer<Bool>):ResultType;

    /**
     * GetAllowedSslHosts
     *
     * Only available on [4.0.0+].
     *
     * @param total_out Total output entries.
     * @param out Output array of SetSysAllowedSslHosts.
     * @param count Size of the hosts array in entries.
     *
     * @see switchLib.services.SetSysAllowedSslHosts
     *
     * @return ResultType
     */
    @:native("setsysGetAllowedSslHosts")
    extern public static function setsysGetAllowedSslHosts(total_out:Pointer<Int32>, out:Pointer<SetSysAllowedSslHosts>, count:Int32):ResultType;

    /**
     * GetHostFsMountPoint
     *
     * Only available on [4.0.0+].
     *
     * @param out SetSysHostFsMountPoint
     *
     * @see switchLib.services.SetSysHostFsMountPoint
     *
     * @return ResultType
     */
    @:native("setsysGetHostFsMountPoint")
    extern public static function setsysGetHostFsMountPoint(out:Pointer<SetSysHostFsMountPoint>):ResultType;

    /**
     * GetRequiresRunRepairTimeReviser
     *
     * Only available on [5.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetRequiresRunRepairTimeReviser")
    extern public static function setsysGetRequiresRunRepairTimeReviser(out:Pointer<Bool>):ResultType;

    /**
     * SetRequiresRunRepairTimeReviser
     *
     * Only available on [5.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetRequiresRunRepairTimeReviser")
    extern public static function setsysSetRequiresRunRepairTimeReviser(flag:Bool):ResultType;

    /**
     * SetBlePairingSettings
     *
     * Only available on [5.0.0+].
     *
     * @param settings Input array of SetSysBlePairingSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysBlePairingSettings
     *
     * @return ResultType
     */
    @:native("setsysSetBlePairingSettings")
    extern public static function setsysSetBlePairingSettings(settings:ConstPointer<SetSysBlePairingSettings>, count:Int32):ResultType;

    /**
     * GetBlePairingSettings
     *
     * Only available on [5.0.0+].
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysBlePairingSettings.
     * @param count Size of the hosts array in entries.
     *
     * @see switchLib.services.SetSysBlePairingSettings
     *
     * @return ResultType
     */
    @:native("setsysGetBlePairingSettings")
    extern public static function setsysGetBlePairingSettings(total_out:Pointer<Int32>, settings:Pointer<SetSysBlePairingSettings>, count:Int32):ResultType;

    /**
     * GetConsoleSixAxisSensorAngularVelocityTimeBias
     *
     * Only available on [5.0.0+].
     *
     * @param out SetSysConsoleSixAxisSensorAngularVelocityTimeBias
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAngularVelocityTimeBias
     *
     * @return ResultType
     */
    @:native("setsysGetConsoleSixAxisSensorAngularVelocityTimeBias")
    extern public static function setsysGetConsoleSixAxisSensorAngularVelocityTimeBias(out:Pointer<SetSysConsoleSixAxisSensorAngularVelocityTimeBias>):ResultType;

    /**
     * SetConsoleSixAxisSensorAngularVelocityTimeBias
     *
     * Only available on [5.0.0+].
     *
     * @param bias SetSysConsoleSixAxisSensorAngularVelocityTimeBias
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAngularVelocityTimeBias
     *
     * @return ResultType
     */
    @:native("setsysSetConsoleSixAxisSensorAngularVelocityTimeBias")
    extern public static function setsysSetConsoleSixAxisSensorAngularVelocityTimeBias(bias:ConstPointer<SetSysConsoleSixAxisSensorAngularVelocityTimeBias>):ResultType;

    /**
     * GetConsoleSixAxisSensorAngularAcceleration
     *
     * Only available on [5.0.0+].
     *
     * @param out SetSysConsoleSixAxisSensorAngularAcceleration
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAngularAcceleration
     *
     * @return ResultType
     */
    @:native("setsysGetConsoleSixAxisSensorAngularAcceleration")
    extern public static function setsysGetConsoleSixAxisSensorAngularAcceleration(out:Pointer<SetSysConsoleSixAxisSensorAngularAcceleration>):ResultType;

    /**
     * SetConsoleSixAxisSensorAngularAcceleration
     *
     * Only available on [5.0.0+].
     *
     * @param acceleration SetSysConsoleSixAxisSensorAngularAcceleration
     *
     * @see switchLib.services.SetSysConsoleSixAxisSensorAngularAcceleration
     *
     * @return ResultType
     */
    @:native("setsysSetConsoleSixAxisSensorAngularAcceleration")
    extern public static function setsysSetConsoleSixAxisSensorAngularAcceleration(acceleration:ConstPointer<SetSysConsoleSixAxisSensorAngularAcceleration>):ResultType;

    /**
     * GetRebootlessSystemUpdateVersion
     *
     * Only available on [5.0.0+].
     *
     * @param out SetSysRebootlessSystemUpdateVersion
     *
     * @see switchLib.services.SetSysRebootlessSystemUpdateVersion
     *
     * @return ResultType
     */
    @:native("setsysGetRebootlessSystemUpdateVersion")
    extern public static function setsysGetRebootlessSystemUpdateVersion(out:Pointer<SetSysRebootlessSystemUpdateVersion>):ResultType;

    /**
     * GetDeviceTimeZoneLocationUpdatedTime
     *
     * Only available on [5.0.0+].
     *
     * @param out TimeSteadyClockTimePoint
     *
     * @see switchLib.services.TimeSteadyClockTimePoint
     *
     * @return ResultType
     */
    @:native("setsysGetDeviceTimeZoneLocationUpdatedTime")
    extern public static function setsysGetDeviceTimeZoneLocationUpdatedTime(out:Pointer<TimeSteadyClockTimePoint>):ResultType;

    /**
     * SetDeviceTimeZoneLocationUpdatedTime
     *
     * Only available on [5.0.0+].
     *
     * @param time_point TimeSteadyClockTimePoint
     *
     * @see switchLib.services.TimeSteadyClockTimePoint
     *
     * @return ResultType
     */
    @:native("setsysSetDeviceTimeZoneLocationUpdatedTime")
    extern public static function setsysSetDeviceTimeZoneLocationUpdatedTime(time_point:ConstPointer<TimeSteadyClockTimePoint>):ResultType;

    /**
     * GetUserSystemClockAutomaticCorrectionUpdatedTime
     *
     * Only available on [6.0.0+].
     *
     * @param out TimeSteadyClockTimePoint
     *
     * @see switchLib.services.TimeSteadyClockTimePoint
     *
     * @return ResultType
     */
    @:native("setsysGetUserSystemClockAutomaticCorrectionUpdatedTime")
    extern public static function setsysGetUserSystemClockAutomaticCorrectionUpdatedTime(out:Pointer<TimeSteadyClockTimePoint>):ResultType;

    /**
     * SetUserSystemClockAutomaticCorrectionUpdatedTime
     *
     * Only available on [6.0.0+].
     *
     * @param time_point TimeSteadyClockTimePoint
     *
     * @see switchLib.services.TimeSteadyClockTimePoint
     *
     * @return ResultType
     */
    @:native("setsysSetUserSystemClockAutomaticCorrectionUpdatedTime")
    extern public static function setsysSetUserSystemClockAutomaticCorrectionUpdatedTime(time_point:ConstPointer<TimeSteadyClockTimePoint>):ResultType;

    /**
     * GetAccountOnlineStorageSettings
     *
     * Only available on [6.0.0+].
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysAccountOnlineStorageSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysAccountOnlineStorageSettings
     *
     * @return ResultType
     */
    @:native("setsysGetAccountOnlineStorageSettings")
    extern public static function setsysGetAccountOnlineStorageSettings(total_out:Pointer<Int32>, settings:Pointer<SetSysAccountOnlineStorageSettings>, count:Int32):ResultType;

    /**
     * SetAccountOnlineStorageSettings
     *
     * Only available on [6.0.0+].
     *
     * @param settings Input array of SetSysAccountOnlineStorageSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysAccountOnlineStorageSettings
     *
     * @return ResultType
     */
    @:native("setsysSetAccountOnlineStorageSettings")
    extern public static function setsysSetAccountOnlineStorageSettings(settings:ConstPointer<SetSysAccountOnlineStorageSettings>, count:Int32):ResultType;

    /**
     * GetPctlReadyFlag
     *
     * Only available on [6.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetPctlReadyFlag")
    extern public static function setsysGetPctlReadyFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetPctlReadyFlag
     *
     * Only available on [6.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetPctlReadyFlag")
    extern public static function setsysSetPctlReadyFlag(flag:Bool):ResultType;

    /**
     * GetAnalogStickUserCalibrationL
     *
     * Only available on [8.1.1+].
     *
     * @param out SetSysAnalogStickUserCalibration
     *
     * @see switchLib.services.SetSysAnalogStickUserCalibration
     *
     * @return ResultType
     */
    @:native("setsysGetAnalogStickUserCalibrationL")
    extern public static function setsysGetAnalogStickUserCalibrationL(out:Pointer<SetSysAnalogStickUserCalibration>):ResultType;

    /**
     * SetAnalogStickUserCalibrationL
     *
     * Only available on [8.1.1+].
     *
     * @param calibration SetSysAnalogStickUserCalibration
     *
     * @see switchLib.services.SetSysAnalogStickUserCalibration
     *
     * @return ResultType
     */
    @:native("setsysSetAnalogStickUserCalibrationL")
    extern public static function setsysSetAnalogStickUserCalibrationL(calibration:ConstPointer<SetSysAnalogStickUserCalibration>):ResultType;

    /**
     * GetAnalogStickUserCalibrationR
     *
     * Only available on [8.1.1+].
     *
     * @param out SetSysAnalogStickUserCalibration
     *
     * @see switchLib.services.SetSysAnalogStickUserCalibration
     *
     * @return ResultType
     */
    @:native("setsysGetAnalogStickUserCalibrationR")
    extern public static function setsysGetAnalogStickUserCalibrationR(out:Pointer<SetSysAnalogStickUserCalibration>):ResultType;

    /**
     * SetAnalogStickUserCalibrationR
     *
     * Only available on [8.1.1+].
     *
     * @param calibration SetSysAnalogStickUserCalibration
     *
     * @see switchLib.services.SetSysAnalogStickUserCalibration
     *
     * @return ResultType
     */
    @:native("setsysSetAnalogStickUserCalibrationR")
    extern public static function setsysSetAnalogStickUserCalibrationR(calibration:ConstPointer<SetSysAnalogStickUserCalibration>):ResultType;

    /**
     * GetPtmBatteryVersion
     *
     * Only available on [6.0.0+].
     *
     * @param out Output version.
     *
     * @return ResultType
     */
    @:native("setsysGetPtmBatteryVersion")
    extern public static function setsysGetPtmBatteryVersion(out:Pointer<UInt8>):ResultType;

    /**
     * SetPtmBatteryVersion
     *
     * Only available on [6.0.0+].
     *
     * @param version Input version.
     *
     * @return ResultType
     */
    @:native("setsysSetPtmBatteryVersion")
    extern public static function setsysSetPtmBatteryVersion(version:UInt8):ResultType;

    /**
     * GetUsb30HostEnableFlag
     *
     * Only available on [6.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetUsb30HostEnableFlag")
    extern public static function setsysGetUsb30HostEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetUsb30HostEnableFlag
     *
     * Only available on [6.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetUsb30HostEnableFlag")
    extern public static function setsysSetUsb30HostEnableFlag(flag:Bool):ResultType;

    /**
     * GetUsb30DeviceEnableFlag
     *
     * Only available on [6.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetUsb30DeviceEnableFlag")
    extern public static function setsysGetUsb30DeviceEnableFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetUsb30DeviceEnableFlag
     *
     * Only available on [6.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetUsb30DeviceEnableFlag")
    extern public static function setsysSetUsb30DeviceEnableFlag(flag:Bool):ResultType;

    /**
     * GetThemeId
     *
     * Only available on [7.0.0+].
     *
     * @param type Input theme id type.
     * @param out SetSysThemeId
     *
     * @see switchLib.services.SetSysThemeId
     *
     * @return ResultType
     */
    @:native("setsysGetThemeId")
    extern public static function setsysGetThemeId(type:Int32, out:Pointer<SetSysThemeId>):ResultType;

    /**
     * SetThemeId
     *
     * Only available on [7.0.0+].
     *
     * @param type Input theme id type.
     * @param theme_id SetSysThemeId
     *
     * @see switchLib.services.SetSysThemeId
     *
     * @return ResultType
     */
    @:native("setsysSetThemeId")
    extern public static function setsysSetThemeId(type:Int32, theme_id:ConstPointer<SetSysThemeId>):ResultType;

    /**
     * GetChineseTraditionalInputMethod
     *
     * Only available on [7.0.0+].
     *
     * @param out SetChineseTraditionalInputMethod
     *
     * @see switchLib.services.SetChineseTraditionalInputMethod
     *
     * @return ResultType
     */
    @:native("setsysGetChineseTraditionalInputMethod")
    extern public static function setsysGetChineseTraditionalInputMethod(out:Pointer<SetChineseTraditionalInputMethod>):ResultType;

    /**
     * SetChineseTraditionalInputMethod
     *
     * Only available on [7.0.0+].
     *
     * @param method SetChineseTraditionalInputMethod
     *
     * @see switchLib.services.SetChineseTraditionalInputMethod
     *
     * @return ResultType
     */
    @:native("setsysSetChineseTraditionalInputMethod")
    extern public static function setsysSetChineseTraditionalInputMethod(method:Int):ResultType;

    /**
     * GetPtmCycleCountReliability
     *
     * Only available on [7.0.0+].
     *
     * @param out SetSysPtmCycleCountReliability
     *
     * @see switchLib.services.SetSysPtmCycleCountReliability
     *
     * @return ResultType
     */
    @:native("setsysGetPtmCycleCountReliability")
    extern public static function setsysGetPtmCycleCountReliability(out:Pointer<SetSysPtmCycleCountReliability>):ResultType;

    /**
     * SetPtmCycleCountReliability
     *
     * Only available on [7.0.0+].
     *
     * @param reliability SetSysPtmCycleCountReliability
     *
     * @see switchLib.services.SetSysPtmCycleCountReliability
     *
     * @return ResultType
     */
    @:native("setsysSetPtmCycleCountReliability")
    extern public static function setsysSetPtmCycleCountReliability(reliability:Int):ResultType;

    /**
     * Gets the SetSysHomeMenuScheme.
     *
     * Only available on [8.1.1+].
     *
     * @param out SetSysHomeMenuScheme
     *
     * @see switchLib.services.SetSysHomeMenuScheme
     *
     * @return ResultType
     */
    @:native("setsysGetHomeMenuScheme")
    extern public static function setsysGetHomeMenuScheme(out:Pointer<SetSysHomeMenuScheme>):ResultType;

    /**
     * GetThemeSettings
     *
     * Only available on [7.0.0+].
     *
     * @param out SetSysThemeSettings
     *
     * @see switchLib.services.SetSysThemeSettings
     *
     * @return ResultType
     */
    @:native("setsysGetThemeSettings")
    extern public static function setsysGetThemeSettings(out:Pointer<SetSysThemeSettings>):ResultType;

    /**
     * SetThemeSettings
     *
     * Only available on [7.0.0+].
     *
     * @param settings SetSysThemeSettings
     *
     * @see switchLib.services.SetSysThemeSettings
     *
     * @return ResultType
     */
    @:native("setsysSetThemeSettings")
    extern public static function setsysSetThemeSettings(settings:ConstPointer<SetSysThemeSettings>):ResultType;

    /**
     * GetThemeKey
     *
     * Only available on [7.0.0+].
     *
     * @param out FsArchiveMacKey
     *
     * @see switchLib.services.FsArchiveMacKey
     *
     * @return ResultType
     */
    @:native("setsysGetThemeKey")
    extern public static function setsysGetThemeKey(out:Pointer<FsArchiveMacKey>):ResultType;

    /**
     * SetThemeKey
     *
     * Only available on [7.0.0+].
     *
     * @param key FsArchiveMacKey
     *
     * @see switchLib.services.FsArchiveMacKey
     *
     * @return ResultType
     */
    @:native("setsysSetThemeKey")
    extern public static function setsysSetThemeKey(key:ConstPointer<FsArchiveMacKey>):ResultType;

    /**
     * GetZoomFlag
     *
     * Only available on [8.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetZoomFlag")
    extern public static function setsysGetZoomFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetZoomFlag
     *
     * Only available on [8.0.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetZoomFlag")
    extern public static function setsysSetZoomFlag(flag:Bool):ResultType;

    /**
     * Returns Terra platform type flag.
     *
     * On [9.0.0+], this is a wrapper for setsysGetPlatFormRegion() == 2.
     *
     * Only available on [8.0.0+].
     *
     * @param out Output flag.
     *
     * @see setsysGetPlatFormRegion (switch/services/set.h)
     *
     * @return ResultType
     */
    @:native("setsysGetT")
    extern public static function setsysGetT(out:Pointer<Bool>):ResultType;

    /**
     * Sets Terra platform type flag.
     *
     * On [9.0.0+], this is a wrapper for setsysSetPlatFormRegion(1 + (IsT & 1)).
     *
     * Only available on [8.0.0+].
     *
     * @param flag Input flag.
     *
     * @see setsysSetPlatFormRegion (switch/services/set.h)
     *
     * @return ResultType
     */
    @:native("setsysSetT")
    extern public static function setsysSetT(flag:Bool):ResultType;

    /**
     * Gets the SetSysPlatformRegion.
     *
     * This is used internally by appletGetSettingsPlatformRegion.
     *
     * Only available on [9.0.0+].
     *
     * @param out SetSysPlatformRegion
     *
     * @see switchLib.services.SetSysPlatformRegion
     * @see switchLib.services.Applet.appletGetSettingsPlatformRegion
     *
     * @return ResultType
     */
    @:native("setsysGetPlatformRegion")
    extern public static function setsysGetPlatformRegion(out:Pointer<SetSysPlatformRegion>):ResultType;

    /**
     * Sets the SetSysPlatformRegion.
     *
     * Only available on [9.0.0+].
     *
     * @param region SetSysPlatformRegion
     *
     * @see switchLib.services.SetSysPlatformRegion
     *
     * @return ResultType
     */
    @:native("setsysSetPlatformRegion")
    extern public static function setsysSetPlatformRegion(region:Int):ResultType;

    /**
     * GetHomeMenuSchemeModel
     *
     * This will throw an error when loading the "settings_debug!{...}" system-setting which is used
     * with this fails.
     *
     * Only available on [9.0.0+].
     *
     * @param out HomeMenuSchemeModel.
     *
     * @return ResultType
     */
    @:native("setsysGetHomeMenuSchemeModel")
    extern public static function setsysGetHomeMenuSchemeModel(out:Pointer<UInt32>):ResultType;

    /**
     * GetMemoryUsageRateFlag
     *
     * Only available on [9.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetMemoryUsageRateFlag")
    extern public static function setsysGetMemoryUsageRateFlag(out:Pointer<Bool>):ResultType;

    /**
     * Gets the SetSysTouchScreenMode.
     *
     * Only available on [9.0.0+].
     *
     * @param out SetSysTouchScreenMode
     *
     * @see switchLib.services.SetSysTouchScreenMode
     *
     * @return ResultType
     */
    @:native("setsysGetTouchScreenMode")
    extern public static function setsysGetTouchScreenMode(out:Pointer<SetSysTouchScreenMode>):ResultType;

    /**
     * Sets the SetSysTouchScreenMode.
     *
     * Only available on [9.0.0+].
     *
     * @param mode SetSysTouchScreenMode
     *
     * @see switchLib.services.SetSysTouchScreenMode
     *
     * @return ResultType
     */
    @:native("setsysSetTouchScreenMode")
    extern public static function setsysSetTouchScreenMode(mode:Int):ResultType;

    /**
     * GetButtonConfigSettingsFull
     *
     * Only available on [10.0.0+].
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysButtonConfigSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysButtonConfigSettings
     *
     * @return ResultType
     */
    @:native("setsysGetButtonConfigSettingsFull")
    extern public static function setsysGetButtonConfigSettingsFull(total_out:Pointer<Int32>, settings:Pointer<SetSysButtonConfigSettings>, count:Int32):ResultType;

    /**
     * SetButtonConfigSettingsFull
     *
     * Only available on [10.0.0+].
     *
     * @param settings Input array of SetSysButtonConfigSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysButtonConfigSettings
     *
     * @return ResultType
     */
    @:native("setsysSetButtonConfigSettingsFull")
    extern public static function setsysSetButtonConfigSettingsFull(settings:ConstPointer<SetSysButtonConfigSettings>, count:Int32):ResultType;

    /**
     * GetButtonConfigSettingsEmbedded
     *
     * Only available on [10.0.0+].
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysButtonConfigSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysButtonConfigSettings
     *
     * @return ResultType
     */
    @:native("setsysGetButtonConfigSettingsEmbedded")
    extern public static function setsysGetButtonConfigSettingsEmbedded(total_out:Pointer<Int32>, settings:Pointer<SetSysButtonConfigSettings>, count:Int32):ResultType;

    /**
     * SetButtonConfigSettingsEmbedded
     *
     * Only available on [10.0.0+].
     *
     * @param settings Input array of SetSysButtonConfigSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysButtonConfigSettings
     *
     * @return ResultType
     */
    @:native("setsysSetButtonConfigSettingsEmbedded")
    extern public static function setsysSetButtonConfigSettingsEmbedded(settings:ConstPointer<SetSysButtonConfigSettings>, count:Int32):ResultType;

    /**
     * GetButtonConfigSettingsLeft
     *
     * Only available on [10.0.0+].
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysButtonConfigSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysButtonConfigSettings
     *
     * @return ResultType
     */
    @:native("setsysGetButtonConfigSettingsLeft")
    extern public static function setsysGetButtonConfigSettingsLeft(total_out:Pointer<Int32>, settings:Pointer<SetSysButtonConfigSettings>, count:Int32):ResultType;

    /**
     * SetButtonConfigSettingsLeft
     *
     * Only available on [10.0.0+].
     *
     * @param settings Input array of SetSysButtonConfigSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysButtonConfigSettings
     *
     * @return ResultType
     */
    @:native("setsysSetButtonConfigSettingsLeft")
    extern public static function setsysSetButtonConfigSettingsLeft(settings:ConstPointer<SetSysButtonConfigSettings>, count:Int32):ResultType;

    /**
     * GetButtonConfigSettingsRight
     *
     * Only available on [10.0.0+].
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysButtonConfigSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysButtonConfigSettings
     *
     * @return ResultType
     */
    @:native("setsysGetButtonConfigSettingsRight")
    extern public static function setsysGetButtonConfigSettingsRight(total_out:Pointer<Int32>, settings:Pointer<SetSysButtonConfigSettings>, count:Int32):ResultType;

    /**
     * SetButtonConfigSettingsRight
     *
     * Only available on [10.0.0+].
     *
     * @param settings Input array of SetSysButtonConfigSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysButtonConfigSettings
     *
     * @return ResultType
     */
    @:native("setsysSetButtonConfigSettingsRight")
    extern public static function setsysSetButtonConfigSettingsRight(settings:ConstPointer<SetSysButtonConfigSettings>, count:Int32):ResultType;

    /**
     * GetButtonConfigRegisteredSettingsEmbedded
     *
     * Only available on [10.0.0+].
     *
     * @param settings SetSysButtonConfigRegisteredSettings
     *
     * @see switchLib.services.SetSysButtonConfigRegisteredSettings
     *
     * @return ResultType
     */
    @:native("setsysGetButtonConfigRegisteredSettingsEmbedded")
    extern public static function setsysGetButtonConfigRegisteredSettingsEmbedded(settings:Pointer<SetSysButtonConfigRegisteredSettings>):ResultType;

    /**
     * SetButtonConfigRegisteredSettingsEmbedded
     *
     * Only available on [10.0.0+].
     *
     * @param settings SetSysButtonConfigRegisteredSettings
     *
     * @see switchLib.services.SetSysButtonConfigRegisteredSettings
     *
     * @return ResultType
     */
    @:native("setsysSetButtonConfigRegisteredSettingsEmbedded")
    extern public static function setsysSetButtonConfigRegisteredSettingsEmbedded(settings:ConstPointer<SetSysButtonConfigRegisteredSettings>):ResultType;

    /**
     * GetButtonConfigRegisteredSettings
     *
     * Only available on [10.0.0+].
     *
     * @param total_out
     * @param settings SetSysButtonConfigRegisteredSettings
     * @param count
     *
     * @see switchLib.services.SetSysButtonConfigRegisteredSettings
     *
     * @return ResultType
     */
    @:native("setsysGetButtonConfigRegisteredSettings")
    extern public static function setsysGetButtonConfigRegisteredSettings(total_out:Pointer<Int32>, settings:Pointer<SetSysButtonConfigRegisteredSettings>, count:Int32):ResultType;

    /**
     * SetButtonConfigRegisteredSettings
     *
     * Only available on [10.0.0+].
     *
     * @param settings SetSysButtonConfigRegisteredSettings
     * @param count
     *
     * @see switchLib.services.SetSysButtonConfigRegisteredSettings
     *
     * @return ResultType
     */
    @:native("setsysSetButtonConfigRegisteredSettings")
    extern public static function setsysSetButtonConfigRegisteredSettings(settings:ConstPointer<SetSysButtonConfigRegisteredSettings>, count:Int32):ResultType;

    /**
     * GetFieldTestingFlag
     *
     * Only available on [10.1.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("setsysGetFieldTestingFlag")
    extern public static function setsysGetFieldTestingFlag(out:Pointer<Bool>):ResultType;

    /**
     * SetFieldTestingFlag
     *
     * Only available on [10.1.0+].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("setsysSetFieldTestingFlag")
    extern public static function setsysSetFieldTestingFlag(flag:Bool):ResultType;

    /**
     * GetNxControllerSettingsEx
     *
     * @param total_out Total output entries.
     * @param settings Output array of SetSysNxControllerSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysNxControllerSettings
     *
     * @return ResultType
     */
    @:native("setsysGetNxControllerSettingsEx")
    extern public static function setsysGetNxControllerSettingsEx(total_out:Pointer<Int32>, settings:Pointer<SetSysNxControllerSettings>, count:Int32):ResultType;

    /**
     * SetNxControllerSettingsEx
     *
     * @param settings Input array of SetSysNxControllerSettings.
     * @param count Size of the settings array in entries.
     *
     * @see switchLib.services.SetSysNxControllerSettings
     *
     * @return ResultType
     */
    @:native("setsysSetNxControllerSettingsEx")
    extern public static function setsysSetNxControllerSettingsEx(settings:ConstPointer<SetSysNxControllerSettings>, count:Int32):ResultType;

    /**
     * Initialize setcal.
     *
     * @return ResultType
     */
    @:native("setcalInitialize")
    extern public static function setcalInitialize():ResultType;

    /**
     * Exit setcal.
     */
    @:native("setcalExit")
    extern public static function setcalExit():Void;

    /**
     * Gets the Service object for the actual setcal service session.
     *
     * @return Pointer<Service>
     */
    @:native("setcalGetServiceSession")
    extern public static function setcalGetServiceSession():Pointer<Service>;

    /**
     * Gets the SetCalBdAddress.
     *
     * @param out SetCalBdAddress
     *
     * @see switchLib.services.SetCalBdAddress
     *
     * @return ResultType
     */
    @:native("setcalGetBdAddress")
    extern public static function setcalGetBdAddress(out:Pointer<SetCalBdAddress>):ResultType;

    /**
     * Gets the SetCalConfigurationId1.
     *
     * @param out SetCalConfigurationId1
     *
     * @see switchLib.services.SetCalConfigurationId1
     *
     * @return ResultType
     */
    @:native("setcalGetConfigurationId1")
    extern public static function setcalGetConfigurationId1(out:Pointer<SetCalConfigurationId1>):ResultType;

    /**
     * Gets the SetCalAccelerometerOffset.
     *
     * @param out SetCalAccelerometerOffset
     *
     * @see switchLib.services.SetCalAccelerometerOffset
     *
     * @return ResultType
     */
    @:native("setcalGetAccelerometerOffset")
    extern public static function setcalGetAccelerometerOffset(out:Pointer<SetCalAccelerometerOffset>):ResultType;

    /**
     * Gets the SetCalAccelerometerScale.
     *
     * @param out SetCalAccelerometerScale
     *
     * @see switchLib.services.SetCalAccelerometerScale
     *
     * @return ResultType
     */
    @:native("setcalGetAccelerometerScale")
    extern public static function setcalGetAccelerometerScale(out:Pointer<SetCalAccelerometerScale>):ResultType;

    /**
     * Gets the SetCalGyroscopeOffset.
     *
     * @param out SetCalGyroscopeOffset
     *
     * @see switchLib.services.SetCalGyroscopeOffset
     *
     * @return ResultType
     */
    @:native("setcalGetGyroscopeOffset")
    extern public static function setcalGetGyroscopeOffset(out:Pointer<SetCalGyroscopeOffset>):ResultType;

    /**
     * Gets the SetCalGyroscopeScale.
     *
     * @param out SetCalGyroscopeScale
     *
     * @see switchLib.services.SetCalGyroscopeScale
     *
     * @return ResultType
     */
    @:native("setcalGetGyroscopeScale")
    extern public static function setcalGetGyroscopeScale(out:Pointer<SetCalGyroscopeScale>):ResultType;

    /**
     * Gets the SetCalMacAddress.
     *
     * @param out SetCalMacAddress
     *
     * @see switchLib.services.SetCalMacAddress
     *
     * @return ResultType
     */
    @:native("setcalGetWirelessLanMacAddress")
    extern public static function setcalGetWirelessLanMacAddress(out:Pointer<SetCalMacAddress>):ResultType;

    /**
     * GetWirelessLanCountryCodeCount
     *
     * @param out_count Output count
     *
     * @return ResultType
     */
    @:native("setcalGetWirelessLanCountryCodeCount")
    extern public static function setcalGetWirelessLanCountryCodeCount(out_count:Pointer<Int32>):ResultType;

    /**
     * GetWirelessLanCountryCodes
     *
     * @param total_out Total output entries.
     * @param codes Output array of SetCalCountryCode.
     * @param count Size of the versions array in entries.
     *
     * @see switchLib.services.SetCalCountryCode
     *
     * @return ResultType
     */
    @:native("setcalGetWirelessLanCountryCodes")
    extern public static function setcalGetWirelessLanCountryCodes(total_out:Pointer<Int32>, codes:Pointer<SetCalCountryCode>, count:Int32):ResultType;

    /**
     * Gets the SetCalSerialNumber.
     *
     * @param out SetCalSerialNumber
     *
     * @see switchLib.services.SetCalSerialNumber
     *
     * @return ResultType
     */
    @:native("setcalGetSerialNumber")
    extern public static function setcalGetSerialNumber(out:Pointer<SetCalSerialNumber>):ResultType;

    /**
     * SetInitialSystemAppletProgramId
     *
     * @param program_id input ProgramId.
     *
     * @return ResultType
     */
    @:native("setcalSetInitialSystemAppletProgramId")
    extern public static function setcalSetInitialSystemAppletProgramId(program_id:UInt64):ResultType;

    /**
     * SetOverlayDispProgramId
     *
     * @param program_id input ProgramId.
     *
     * @return ResultType
     */
    @:native("setcalSetOverlayDispProgramId")
    extern public static function setcalSetOverlayDispProgramId(program_id:UInt64):ResultType;

    /**
     * Gets the SetBatteryLot.
     *
     * @param out SetBatteryLot
     *
     * @see switchLib.services.SetBatteryLot
     *
     * @return ResultType
     */
    @:native("setcalGetBatteryLot")
    extern public static function setcalGetBatteryLot(out:Pointer<SetBatteryLot>):ResultType;

    /**
     * Gets the SetCalEccB233DeviceCertificate.
     *
     * @param out SetCalEccB233DeviceCertificate
     *
     * @see switchLib.services.SetCalEccB233DeviceCertificate
     *
     * @return ResultType
     */
    @:native("setcalGetEciDeviceCertificate")
    extern public static function setcalGetEciDeviceCertificate(out:Pointer<SetCalEccB233DeviceCertificate>):ResultType;

    /**
     * Gets the SetCalRsa2048DeviceCertificate.
     *
     * @param out SetCalRsa2048DeviceCertificate
     *
     * @see switchLib.services.SetCalRsa2048DeviceCertificate
     *
     * @return ResultType
     */
    @:native("setcalGetEticketDeviceCertificate")
    extern public static function setcalGetEticketDeviceCertificate(out:Pointer<SetCalRsa2048DeviceCertificate>):ResultType;

    /**
     * Gets the SetCalSslKey.
     *
     * @param out SetCalSslKey
     *
     * @see switchLib.services.SetCalSslKey
     *
     * @return ResultType
     */
    @:native("setcalGetSslKey")
    extern public static function setcalGetSslKey(out:Pointer<SetCalSslKey>):ResultType;

    /**
     * Gets the SetCalSslCertificate.
     *
     * @param out SetCalSslCertificate
     *
     * @see switchLib.services.SetCalSslCertificate
     *
     * @return ResultType
     */
    @:native("setcalGetSslCertificate")
    extern public static function setcalGetSslCertificate(out:Pointer<SetCalSslCertificate>):ResultType;

    /**
     * Gets the SetCalGameCardKey.
     *
     * @param out SetCalGameCardKey
     *
     * @see switchLib.services.SetCalGameCardKey
     *
     * @return ResultType
     */
    @:native("setcalGetGameCardKey")
    extern public static function setcalGetGameCardKey(out:Pointer<SetCalGameCardKey>):ResultType;

    /**
     * Gets the SetCalGameCardCertificate.
     *
     * @param out SetCalGameCardCertificate
     *
     * @see switchLib.services.SetCalGameCardCertificate
     *
     * @return ResultType
     */
    @:native("setcalGetGameCardCertificate")
    extern public static function setcalGetGameCardCertificate(out:Pointer<SetCalGameCardCertificate>):ResultType;

    /**
     * Gets the SetCalEccB233DeviceKey.
     *
     * @param out SetCalEccB233DeviceKey
     *
     * @see switchLib.services.SetCalEccB233DeviceKey
     *
     * @return ResultType
     */
    @:native("setcalGetEciDeviceKey")
    extern public static function setcalGetEciDeviceKey(out:Pointer<SetCalEccB233DeviceKey>):ResultType;

    /**
     * Gets the SetCalRsa2048DeviceKey.
     *
     * @param out SetCalRsa2048DeviceKey
     *
     * @see switchLib.services.SetCalRsa2048DeviceKey
     *
     * @return ResultType
     */
    @:native("setcalGetEticketDeviceKey")
    extern public static function setcalGetEticketDeviceKey(out:Pointer<SetCalRsa2048DeviceKey>):ResultType;

    /**
     * Gets the SetCalSpeakerParameter.
     *
     * @param out SetCalSpeakerParameter
     *
     * @see switchLib.services.SetCalSpeakerParameter
     *
     * @return ResultType
     */
    @:native("setcalGetSpeakerParameter")
    extern public static function setcalGetSpeakerParameter(out:Pointer<SetCalSpeakerParameter>):ResultType;

    /**
     * GetLcdVendorId
     *
     * Only available on [4.0.0+].
     *
     * @param out_vendor_id Output LcdVendorId.
     *
     * @return ResultType
     */
    @:native("setcalGetLcdVendorId")
    extern public static function setcalGetLcdVendorId(out_vendor_id:Pointer<UInt32>):ResultType;

    /**
     * Gets the SetCalRsa2048DeviceCertificate.
     *
     * Only available on [5.0.0+].
     *
     * @param out SetCalRsa2048DeviceCertificate
     *
     * @see switchLib.services.SetCalRsa2048DeviceCertificate
     *
     * @return ResultType
     */
    @:native("setcalGetEciDeviceCertificate2")
    extern public static function setcalGetEciDeviceCertificate2(out:Pointer<SetCalRsa2048DeviceCertificate>):ResultType;

    /**
     * Gets the SetCalRsa2048DeviceKey.
     *
     * Only available on [5.0.0+].
     *
     * @param out SetCalRsa2048DeviceKey
     *
     * @see switchLib.services.SetCalRsa2048DeviceKey
     *
     * @return ResultType
     */
    @:native("setcalGetEciDeviceKey2")
    extern public static function setcalGetEciDeviceKey2(out:Pointer<SetCalRsa2048DeviceKey>):ResultType;

    /**
     * Gets the SetCalAmiiboKey.
     *
     * Only available on [5.0.0+].
     *
     * @param out SetCalAmiiboKey
     *
     * @see switchLib.services.SetCalAmiiboKey
     *
     * @return ResultType
     */
    @:native("setcalGetAmiiboKey")
    extern public static function setcalGetAmiiboKey(out:Pointer<SetCalAmiiboKey>):ResultType;

    /**
     * Gets the SetCalAmiiboEcqvCertificate.
     *
     * Only available on [5.0.0+].
     *
     * @param out SetCalAmiiboEcqvCertificate
     *
     * @see switchLib.services.SetCalAmiiboEcqvCertificate
     *
     * @return ResultType
     */
    @:native("setcalGetAmiiboEcqvCertificate")
    extern public static function setcalGetAmiiboEcqvCertificate(out:Pointer<SetCalAmiiboEcqvCertificate>):ResultType;

    /**
     * Gets the SetCalAmiiboEcdsaCertificate.
     *
     * Only available on [5.0.0+].
     *
     * @param out SetCalAmiiboEcdsaCertificate
     *
     * @see switchLib.services.SetCalAmiiboEcdsaCertificate
     *
     * @return ResultType
     */
    @:native("setcalGetAmiiboEcdsaCertificate")
    extern public static function setcalGetAmiiboEcdsaCertificate(out:Pointer<SetCalAmiiboEcdsaCertificate>):ResultType;

    /**
     * Gets the SetCalAmiiboEcqvBlsKey.
     *
     * Only available on [5.0.0+].
     *
     * @param out SetCalAmiiboEcqvBlsKey
     *
     * @see switchLib.services.SetCalAmiiboEcqvBlsKey
     *
     * @return ResultType
     */
    @:native("setcalGetAmiiboEcqvBlsKey")
    extern public static function setcalGetAmiiboEcqvBlsKey(out:Pointer<SetCalAmiiboEcqvBlsKey>):ResultType;

    /**
     * Gets the SetCalAmiiboEcqvBlsCertificate.
     *
     * Only available on [5.0.0+].
     *
     * @param out SetCalAmiiboEcqvBlsCertificate
     *
     * @see switchLib.services.SetCalAmiiboEcqvBlsCertificate
     *
     * @return ResultType
     */
    @:native("setcalGetAmiiboEcqvBlsCertificate")
    extern public static function setcalGetAmiiboEcqvBlsCertificate(out:Pointer<SetCalAmiiboEcqvBlsCertificate>):ResultType;

    /**
     * Gets the SetCalAmiiboEcqvBlsRootCertificate.
     *
     * Only available on [5.0.0+].
     *
     * @param out SetCalAmiiboEcqvBlsRootCertificate
     *
     * @see switchLib.services.SetCalAmiiboEcqvBlsRootCertificate
     *
     * @return ResultType
     */
    @:native("setcalGetAmiiboEcqvBlsRootCertificate")
    extern public static function setcalGetAmiiboEcqvBlsRootCertificate(out:Pointer<SetCalAmiiboEcqvBlsRootCertificate>):ResultType;

    /**
     * GetUsbTypeCPowerSourceCircuitVersion
     *
     * Only available on [5.0.0+].
     *
     * @param out_version Output UsbTypeCPowerSourceCircuitVersion.
     *
     * @return ResultType
     */
    @:native("setcalGetUsbTypeCPowerSourceCircuitVersion")
    extern public static function setcalGetUsbTypeCPowerSourceCircuitVersion(out_version:Pointer<UInt8>):ResultType;

    /**
     * GetAnalogStickModuleTypeL
     *
     * Only available on [8.1.1+].
     *
     * @param out_type Output AnalogStickModuleType.
     *
     * @return ResultType
     */
    @:native("setcalGetAnalogStickModuleTypeL")
    extern public static function setcalGetAnalogStickModuleTypeL(out_type:Pointer<UInt8>):ResultType;

    /**
     * Gets the SetCalAnalogStickModelParameter.
     *
     * Only available on [8.1.1+].
     *
     * @param out SetCalAnalogStickModelParameter
     *
     * @see switchLib.services.SetCalAnalogStickModelParameter
     *
     * @return ResultType
     */
    @:native("setcalGetAnalogStickModelParameterL")
    extern public static function setcalGetAnalogStickModelParameterL(out:Pointer<SetCalAnalogStickModelParameter>):ResultType;

    /**
     * Gets the SetCalAnalogStickFactoryCalibration.
     *
     * Only available on [8.1.1+].
     *
     * @param out SetCalAnalogStickFactoryCalibration
     *
     * @see switchLib.services.SetCalAnalogStickFactoryCalibration
     *
     * @return ResultType
     */
    @:native("setcalGetAnalogStickFactoryCalibrationL")
    extern public static function setcalGetAnalogStickFactoryCalibrationL(out:Pointer<SetCalAnalogStickFactoryCalibration>):ResultType;

    /**
     * GetAnalogStickModuleTypeR
     *
     * Only available on [8.1.1+].
     *
     * @param out_type Output AnalogStickModuleType.
     *
     * @return ResultType
     */
    @:native("setcalGetAnalogStickModuleTypeR")
    extern public static function setcalGetAnalogStickModuleTypeR(out_type:Pointer<UInt8>):ResultType;

    /**
     * Gets the SetCalAnalogStickModelParameter.
     *
     * Only available on [8.1.1+].
     *
     * @param out SetCalAnalogStickModelParameter
     *
     * @see switchLib.services.SetCalAnalogStickModelParameter
     *
     * @return ResultType
     */
    @:native("setcalGetAnalogStickModelParameterR")
    extern public static function setcalGetAnalogStickModelParameterR(out:Pointer<SetCalAnalogStickModelParameter>):ResultType;

    /**
     * Gets the SetCalAnalogStickFactoryCalibration.
     *
     * Only available on [8.1.1+].
     *
     * @param out SetCalAnalogStickFactoryCalibration
     *
     * @see switchLib.services.SetCalAnalogStickFactoryCalibration
     *
     * @return ResultType
     */
    @:native("setcalGetAnalogStickFactoryCalibrationR")
    extern public static function setcalGetAnalogStickFactoryCalibrationR(out:Pointer<SetCalAnalogStickFactoryCalibration>):ResultType;

    /**
     * GetConsoleSixAxisSensorModuleType
     *
     * Only available on [8.1.1+].
     *
     * @param out_type Output ConsoleSixAxisSensorModuleType.
     *
     * @return ResultType
     */
    @:native("setcalGetConsoleSixAxisSensorModuleType")
    extern public static function setcalGetConsoleSixAxisSensorModuleType(out_type:Pointer<UInt8>):ResultType;

    /**
     * Gets the SetCalConsoleSixAxisSensorHorizontalOffset.
     *
     * Only available on [8.1.1+].
     *
     * @param out SetCalConsoleSixAxisSensorHorizontalOffset
     *
     * @see switchLib.services.SetCalConsoleSixAxisSensorHorizontalOffset
     *
     * @return ResultType
     */
    @:native("setcalGetConsoleSixAxisSensorHorizontalOffset")
    extern public static function setcalGetConsoleSixAxisSensorHorizontalOffset(out:Pointer<SetCalConsoleSixAxisSensorHorizontalOffset>):ResultType;

    /**
     * GetBatteryVersion
     *
     * Only available on [6.0.0+].
     *
     * @param out_version Output BatteryVersion.
     *
     * @return ResultType
     */
    @:native("setcalGetBatteryVersion")
    extern public static function setcalGetBatteryVersion(out_version:Pointer<UInt8>):ResultType;

    /**
     * GetDeviceId
     *
     * Only available on [10.0.0+].
     *
     * @param out_device_id Output DeviceId.
     *
     * @return ResultType
     */
    @:native("setcalGetDeviceId")
    extern public static function setcalGetDeviceId(out_device_id:Pointer<UInt64>):ResultType;

    /**
     * GetConsoleSixAxisSensorMountType
     *
     * Only available on [10.0.0+].
     *
     * @param out_type Output ConsoleSixAxisSensorMountType.
     *
     * @return ResultType
     */
    @:native("setcalGetConsoleSixAxisSensorMountType")
    extern public static function setcalGetConsoleSixAxisSensorMountType(out_type:Pointer<UInt8>):ResultType;
}

/**
 * ColorSetId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ColorSetId")
extern class ColorSetId {
    /**
     * ColorSetId Light
     */
    @:native("ColorSetId_Light")
    extern public static var ColorSetId_Light(default, never):Int;

    /**
     * ColorSetId Dark
     */
    @:native("ColorSetId_Dark")
    extern public static var ColorSetId_Dark(default, never):Int;
}

/**
 * BatteryLot
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetBatteryLot")
@:structAccess
extern class SetBatteryLot {
    /**
     * BatteryLot string.
     */
    @:native("lot")
    extern public var lot:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAccelerometerOffset structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAccelerometerOffset")
@:structAccess
extern class SetCalAccelerometerOffset {
    /**
     * offset
     */
    @:native("offset")
    extern public var offset:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAccelerometerScale structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAccelerometerScale")
@:structAccess
extern class SetCalAccelerometerScale {
    /**
     * scale
     */
    @:native("scale")
    extern public var scale:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAmiiboEcdsaCertificate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAmiiboEcdsaCertificate")
@:structAccess
extern class SetCalAmiiboEcdsaCertificate {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * cert
     */
    @:native("cert")
    extern public var cert:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAmiiboEcqvBlsCertificate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAmiiboEcqvBlsCertificate")
@:structAccess
extern class SetCalAmiiboEcqvBlsCertificate {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * cert
     */
    @:native("cert")
    extern public var cert:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAmiiboEcqvBlsKey structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAmiiboEcqvBlsKey")
@:structAccess
extern class SetCalAmiiboEcqvBlsKey {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * key
     */
    @:native("key")
    extern public var key:RawPointer<UInt8>;

    /**
     * generation
     */
    @:native("generation")
    extern public var generation:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAmiiboEcqvBlsRootCertificate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAmiiboEcqvBlsRootCertificate")
@:structAccess
extern class SetCalAmiiboEcqvBlsRootCertificate {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * cert
     */
    @:native("cert")
    extern public var cert:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAmiiboEcqvCertificate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAmiiboEcqvCertificate")
@:structAccess
extern class SetCalAmiiboEcqvCertificate {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * cert
     */
    @:native("cert")
    extern public var cert:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAmiiboKey structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAmiiboKey")
@:structAccess
extern class SetCalAmiiboKey {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * key
     */
    @:native("key")
    extern public var key:RawPointer<UInt8>;

    /**
     * generation
     */
    @:native("generation")
    extern public var generation:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAnalogStickFactoryCalibration structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAnalogStickFactoryCalibration")
@:structAccess
extern class SetCalAnalogStickFactoryCalibration {
    /**
     * calibration
     */
    @:native("calibration")
    extern public var calibration:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalAnalogStickModelParameter structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalAnalogStickModelParameter")
@:structAccess
extern class SetCalAnalogStickModelParameter {
    /**
     * parameter
     */
    @:native("parameter")
    extern public var parameter:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalBdAddress structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalBdAddress")
@:structAccess
extern class SetCalBdAddress {
    /**
     * bd_addr
     */
    @:native("bd_addr")
    extern public var bd_addr:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalConfigurationId1 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalConfigurationId1")
@:structAccess
extern class SetCalConfigurationId1 {
    /**
     * cfg
     */
    @:native("cfg")
    extern public var cfg:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalConsoleSixAxisSensorHorizontalOffset structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalConsoleSixAxisSensorHorizontalOffset")
@:structAccess
extern class SetCalConsoleSixAxisSensorHorizontalOffset {
    /**
     * offset
     */
    @:native("offset")
    extern public var offset:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalCountryCode structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalCountryCode")
@:structAccess
extern class SetCalCountryCode {
    /**
     * Country code.
     */
    @:native("code")
    extern public var code:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalEccB233DeviceCertificate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalEccB233DeviceCertificate")
@:structAccess
extern class SetCalEccB233DeviceCertificate {
    /**
     * cert
     */
    @:native("cert")
    extern public var cert:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalEccB233DeviceKey structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalEccB233DeviceKey")
@:structAccess
extern class SetCalEccB233DeviceKey {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * key
     */
    @:native("key")
    extern public var key:RawPointer<UInt8>;

    /**
     * generation
     */
    @:native("generation")
    extern public var generation:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalGameCardCertificate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalGameCardCertificate")
@:structAccess
extern class SetCalGameCardCertificate {
    /**
     * cert
     */
    @:native("cert")
    extern public var cert:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalGameCardKey structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalGameCardKey")
@:structAccess
extern class SetCalGameCardKey {
    /**
     * Size of the entire key.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * key
     */
    @:native("key")
    extern public var key:RawPointer<UInt8>;

    /**
     * generation
     */
    @:native("generation")
    extern public var generation:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalGyroscopeOffset structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalGyroscopeOffset")
@:structAccess
extern class SetCalGyroscopeOffset {
    /**
     * offset
     */
    @:native("offset")
    extern public var offset:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalGyroscopeScale structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalGyroscopeScale")
@:structAccess
extern class SetCalGyroscopeScale {
    /**
     * scale
     */
    @:native("scale")
    extern public var scale:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalMacAddress")
@:structAccess
extern class SetCalMacAddress {
    /**
     * Mac address.
     */
    @:native("addr")
    extern public var addr:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalRsa2048DeviceCertificate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalRsa2048DeviceCertificate")
@:structAccess
extern class SetCalRsa2048DeviceCertificate {
    /**
     * cert
     */
    @:native("cert")
    extern public var cert:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalRsa2048DeviceKey structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalRsa2048DeviceKey")
@:structAccess
extern class SetCalRsa2048DeviceKey {
    /**
     * Size of the entire key.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * key
     */
    @:native("key")
    extern public var key:RawPointer<UInt8>;

    /**
     * generation
     */
    @:native("generation")
    extern public var generation:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalSerialNumber structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalSerialNumber")
@:structAccess
extern class SetCalSerialNumber {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalSpeakerParameter structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalSpeakerParameter")
@:structAccess
extern class SetCalSpeakerParameter {
    /**
     * parameter
     */
    @:native("parameter")
    extern public var parameter:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalSslCertificate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalSslCertificate")
@:structAccess
extern class SetCalSslCertificate {
    /**
     * Size of the certificate data.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * cert
     */
    @:native("cert")
    extern public var cert:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SetCalSslKey structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetCalSslKey")
@:structAccess
extern class SetCalSslKey {
    /**
     * Size of the entire key.
     */
    @:native("size")
    extern public var size:UInt32;
    @:native("key")
    extern public var key:RawPointer<UInt8>;

    /**
     * generation
     */
    @:native("generation")
    extern public var generation:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ChineseTraditionalInputMethod
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetChineseTraditionalInputMethod")
extern class SetChineseTraditionalInputMethod {
    /**
     * SetChineseTraditionalInputMethod Unknown1
     */
    @:native("SetChineseTraditionalInputMethod_Unknown1")
    extern public static var SetChineseTraditionalInputMethod_Unknown1(default, never):Int;

    /**
     * SetChineseTraditionalInputMethod Unknown2
     */
    @:native("SetChineseTraditionalInputMethod_Unknown2")
    extern public static var SetChineseTraditionalInputMethod_Unknown2(default, never):Int;
}

/**
 * KeyboardLayout
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetKeyboardLayout")
extern class SetKeyboardLayout {
    /**
     * SetKeyboardLayout Japanese
     */
    @:native("SetKeyboardLayout_Japanese")
    extern public static var SetKeyboardLayout_Japanese(default, never):Int;

    /**
     * SetKeyboardLayout EnglishUs
     */
    @:native("SetKeyboardLayout_EnglishUs")
    extern public static var SetKeyboardLayout_EnglishUs(default, never):Int;

    /**
     * SetKeyboardLayout EnglishUsInternational
     */
    @:native("SetKeyboardLayout_EnglishUsInternational")
    extern public static var SetKeyboardLayout_EnglishUsInternational(default, never):Int;

    /**
     * SetKeyboardLayout EnglishUk
     */
    @:native("SetKeyboardLayout_EnglishUk")
    extern public static var SetKeyboardLayout_EnglishUk(default, never):Int;

    /**
     * SetKeyboardLayout French
     */
    @:native("SetKeyboardLayout_French")
    extern public static var SetKeyboardLayout_French(default, never):Int;

    /**
     * SetKeyboardLayout FrenchCa
     */
    @:native("SetKeyboardLayout_FrenchCa")
    extern public static var SetKeyboardLayout_FrenchCa(default, never):Int;

    /**
     * SetKeyboardLayout Spanish
     */
    @:native("SetKeyboardLayout_Spanish")
    extern public static var SetKeyboardLayout_Spanish(default, never):Int;

    /**
     * SetKeyboardLayout SpanishLatin
     */
    @:native("SetKeyboardLayout_SpanishLatin")
    extern public static var SetKeyboardLayout_SpanishLatin(default, never):Int;

    /**
     * SetKeyboardLayout German
     */
    @:native("SetKeyboardLayout_German")
    extern public static var SetKeyboardLayout_German(default, never):Int;

    /**
     * SetKeyboardLayout Italian
     */
    @:native("SetKeyboardLayout_Italian")
    extern public static var SetKeyboardLayout_Italian(default, never):Int;

    /**
     * SetKeyboardLayout Portuguese
     */
    @:native("SetKeyboardLayout_Portuguese")
    extern public static var SetKeyboardLayout_Portuguese(default, never):Int;

    /**
     * SetKeyboardLayout Russian
     */
    @:native("SetKeyboardLayout_Russian")
    extern public static var SetKeyboardLayout_Russian(default, never):Int;

    /**
     * SetKeyboardLayout Korean
     */
    @:native("SetKeyboardLayout_Korean")
    extern public static var SetKeyboardLayout_Korean(default, never):Int;

    /**
     * SetKeyboardLayout ChineseSimplified
     */
    @:native("SetKeyboardLayout_ChineseSimplified")
    extern public static var SetKeyboardLayout_ChineseSimplified(default, never):Int;

    /**
     * SetKeyboardLayout ChineseTraditional
     */
    @:native("SetKeyboardLayout_ChineseTraditional")
    extern public static var SetKeyboardLayout_ChineseTraditional(default, never):Int;
}

/**
 * Region codes.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetRegion")
extern class SetRegion {
    /**
     * Japan
     */
    @:native("SetRegion_JPN")
    extern public static var SetRegion_JPN(default, never):Int;

    /**
     * The Americas
     */
    @:native("SetRegion_USA")
    extern public static var SetRegion_USA(default, never):Int;

    /**
     * Europe
     */
    @:native("SetRegion_EUR")
    extern public static var SetRegion_EUR(default, never):Int;

    /**
     * Australia/New Zealand
     */
    @:native("SetRegion_AUS")
    extern public static var SetRegion_AUS(default, never):Int;

    /**
     * Hong Kong/Taiwan/Korea
     */
    @:native("SetRegion_HTK")
    extern public static var SetRegion_HTK(default, never):Int;

    /**
     * China
     */
    @:native("SetRegion_CHN")
    extern public static var SetRegion_CHN(default, never):Int;
}

/**
 * LcdBacklightBrightnessMapping
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysLcdBacklightBrightnessMapping")
@:structAccess
extern class SetSysLcdBacklightBrightnessMapping {
    @:native("brightness_applied_to_backlight")
    extern public var brightness_applied_to_backlight:Float;

    /**
     * ambient_light_sensor_value
     */
    @:native("ambient_light_sensor_value")
    extern public var ambient_light_sensor_value:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UserSelectorSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysUserSelectorSettings")
@:structAccess
extern class SetSysUserSelectorSettings {
    /**
     * Bitmask with SetSysUserSelectorFlag.
     *
     * @see switchLib.services.SetSysUserSelectorFlag
     */
    @:native("flags")
    extern public var flags:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AccountNotificationSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAccountNotificationSettings")
@:structAccess
extern class SetSysAccountNotificationSettings {
    /**
     * AccountUid
     *
     * @see switchLib.services.AccountUid
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * Bitmask with AccountNotificationFlag.
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * SetSysFriendPresenceOverlayPermission
     *
     * @see switchLib.services.SetSysFriendPresenceOverlayPermission
     */
    @:native("friend_presence_overlay_permission")
    extern public var friend_presence_overlay_permission:Int8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AccountOnlineStorageSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAccountOnlineStorageSettings")
@:structAccess
extern class SetSysAccountOnlineStorageSettings {
    /**
     * AccountUid
     *
     * @see switchLib.services.AccountUid
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x10")
    extern public var unk_x10:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x14")
    extern public var unk_x14:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AccountSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAccountSettings")
@:structAccess
extern class SetSysAccountSettings {
    /**
     * settings
     */
    @:native("settings")
    extern public var settings:SetSysUserSelectorSettings;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AllowedSslHosts
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAllowedSslHosts")
@:structAccess
extern class SetSysAllowedSslHosts {
    /**
     * hosts
     */
    @:native("hosts")
    extern public var hosts:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AnalogStickUserCalibration
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAnalogStickUserCalibration")
@:structAccess
extern class SetSysAnalogStickUserCalibration {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x2")
    extern public var unk_x2:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x6")
    extern public var unk_x6:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xA")
    extern public var unk_xA:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xC")
    extern public var unk_xC:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xE")
    extern public var unk_xE:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioDevice
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAudioDevice")
extern class SetSysAudioDevice {
    /**
     * SetSysAudioDevice Console
     */
    @:native("SetSysAudioDevice_Console")
    extern public static var SetSysAudioDevice_Console(default, never):Int;

    /**
     * SetSysAudioDevice Headphone
     */
    @:native("SetSysAudioDevice_Headphone")
    extern public static var SetSysAudioDevice_Headphone(default, never):Int;

    /**
     * SetSysAudioDevice Tv
     */
    @:native("SetSysAudioDevice_Tv")
    extern public static var SetSysAudioDevice_Tv(default, never):Int;
}

/**
 * AudioOutputMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAudioOutputMode")
extern class SetSysAudioOutputMode {
    /**
     * Default value.
     */
    @:native("SetSysAudioOutputMode_Unknown1")
    extern public static var SetSysAudioOutputMode_Unknown1(default, never):Int;
}

/**
 * AudioOutputModeTarget
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAudioOutputModeTarget")
extern class SetSysAudioOutputModeTarget {
    /**
     * SetSysAudioOutputModeTarget Unknown0
     */
    @:native("SetSysAudioOutputModeTarget_Unknown0")
    extern public static var SetSysAudioOutputModeTarget_Unknown0(default, never):Int;

    /**
     * SetSysAudioOutputModeTarget Unknown1
     */
    @:native("SetSysAudioOutputModeTarget_Unknown1")
    extern public static var SetSysAudioOutputModeTarget_Unknown1(default, never):Int;

    /**
     * SetSysAudioOutputModeTarget Unknown2
     */
    @:native("SetSysAudioOutputModeTarget_Unknown2")
    extern public static var SetSysAudioOutputModeTarget_Unknown2(default, never):Int;

    /**
     * SetSysAudioOutputModeTarget Unknown3
     */
    @:native("SetSysAudioOutputModeTarget_Unknown3")
    extern public static var SetSysAudioOutputModeTarget_Unknown3(default, never):Int;
}

/**
 * SetSysAudioVolume structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAudioVolume")
@:structAccess
extern class SetSysAudioVolume {
    /**
     * 0 for Console and Tv, 2 for Headphones.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * From 0-15.
     */
    @:native("volume")
    extern public var volume:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BacklightSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysBacklightSettings")
@:structAccess
extern class SetSysBacklightSettings {
    /**
     * auto_brightness_flags
     */
    @:native("auto_brightness_flags")
    extern public var auto_brightness_flags:UInt32;

    /**
     * screen_brightness
     */
    @:native("screen_brightness")
    extern public var screen_brightness:Float;

    /**
     * brightness_mapping
     */
    @:native("brightness_mapping")
    extern public var brightness_mapping:SetSysLcdBacklightBrightnessMapping;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x14")
    extern public var unk_x14:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x18")
    extern public var unk_x18:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1C")
    extern public var unk_x1C:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x20")
    extern public var unk_x20:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x24")
    extern public var unk_x24:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BacklightSettingsEx
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysBacklightSettingsEx")
@:structAccess
extern class SetSysBacklightSettingsEx {
    /**
     * auto_brightness_flags
     */
    @:native("auto_brightness_flags")
    extern public var auto_brightness_flags:UInt32;

    /**
     * screen_brightness
     */
    @:native("screen_brightness")
    extern public var screen_brightness:Float;

    /**
     * current_brightness_for_vr_mode
     */
    @:native("current_brightness_for_vr_mode")
    extern public var current_brightness_for_vr_mode:Float;

    /**
     * brightness_mapping
     */
    @:native("brightness_mapping")
    extern public var brightness_mapping:SetSysLcdBacklightBrightnessMapping;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x18")
    extern public var unk_x18:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1C")
    extern public var unk_x1C:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x20")
    extern public var unk_x20:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x24")
    extern public var unk_x24:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x28")
    extern public var unk_x28:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BlePairingSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysBlePairingSettings")
@:structAccess
extern class SetSysBlePairingSettings {
    /**
     * address
     */
    @:native("address")
    extern public var address:BtdrvAddress;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x6")
    extern public var unk_x6:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xA")
    extern public var unk_xA:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xB")
    extern public var unk_xB:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xC")
    extern public var unk_xC:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xD")
    extern public var unk_xD:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xE")
    extern public var unk_xE:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xF")
    extern public var unk_xF:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("padding")
    extern public var padding:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BluetoothDevicesSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysBluetoothDevicesSettings")
@:structAccess
extern class SetSysBluetoothDevicesSettings {
    /**
     * BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * [1.0.0-12.1.0] BdName. On 13.0.0+ name2 is used instead.
     */
    @:native("name")
    extern public var name:BtmBdName;

    /**
     * ClassOfDevice
     */
    @:native("class_of_device")
    extern public var class_of_device:BtmClassOfDevice;

    /**
     * LinkKey
     */
    @:native("link_key")
    extern public var link_key:RawPointer<UInt8>;

    /**
     * LinkKeyPresent
     */
    @:native("link_key_present")
    extern public var link_key_present:UInt8;

    /**
     * Version
     */
    @:native("version")
    extern public var version:UInt16;

    /**
     * TrustedServices
     */
    @:native("trusted_services")
    extern public var trusted_services:UInt32;

    /**
     * Vid
     */
    @:native("vid")
    extern public var vid:UInt16;

    /**
     * Pid
     */
    @:native("pid")
    extern public var pid:UInt16;

    /**
     * SubClass
     */
    @:native("sub_class")
    extern public var sub_class:UInt8;

    /**
     * AttributeMask
     */
    @:native("attribute_mask")
    extern public var attribute_mask:UInt8;

    /**
     * DescriptorLength
     */
    @:native("descriptor_length")
    extern public var descriptor_length:UInt16;

    /**
     * Descriptor
     */
    @:native("descriptor")
    extern public var descriptor:RawPointer<UInt8>;

    /**
     * KeyType
     */
    @:native("key_type")
    extern public var key_type:UInt8;

    /**
     * DeviceType
     */
    @:native("device_type")
    extern public var device_type:UInt8;

    /**
     * BrrSize
     */
    @:native("brr_size")
    extern public var brr_size:UInt16;

    /**
     * Brr
     */
    @:native("brr")
    extern public var brr:RawPointer<UInt8>;

    /**
     * [13.0.0+] AudioSourceVolume
     */
    @:native("audio_source_volume")
    extern public var audio_source_volume:UInt8;

    /**
     * [13.0.0+] Name
     */
    @:native("name2")
    extern public var name2:RawPointer<Char>;

    /**
     * [15.0.0+] AudioSinkVolume
     */
    @:native("audio_sink_volume")
    extern public var audio_sink_volume:UInt8;

    /**
     * [14.0.0+] AudioFlags
     */
    @:native("audio_flags")
    extern public var audio_flags:UInt32;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ButtonConfigRegisteredSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysButtonConfigRegisteredSettings")
@:structAccess
extern class SetSysButtonConfigRegisteredSettings {
    /**
     * settings
     */
    @:native("settings")
    extern public var settings:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ButtonConfigSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysButtonConfigSettings")
@:structAccess
extern class SetSysButtonConfigSettings {
    /**
     * settings
     */
    @:native("settings")
    extern public var settings:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ConsoleSixAxisSensorAccelerationBias
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysConsoleSixAxisSensorAccelerationBias")
@:structAccess
extern class SetSysConsoleSixAxisSensorAccelerationBias {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:Float;
    @:native("unk_x4")
    extern public var unk_x4:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ConsoleSixAxisSensorAccelerationGain
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysConsoleSixAxisSensorAccelerationGain")
@:structAccess
extern class SetSysConsoleSixAxisSensorAccelerationGain {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xC")
    extern public var unk_xC:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x10")
    extern public var unk_x10:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x14")
    extern public var unk_x14:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x18")
    extern public var unk_x18:Float;
    @:native("unk_x1C")
    extern public var unk_x1C:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x20")
    extern public var unk_x20:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ConsoleSixAxisSensorAngularAcceleration
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysConsoleSixAxisSensorAngularAcceleration")
@:structAccess
extern class SetSysConsoleSixAxisSensorAngularAcceleration {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xC")
    extern public var unk_xC:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x10")
    extern public var unk_x10:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x14")
    extern public var unk_x14:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x18")
    extern public var unk_x18:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1C")
    extern public var unk_x1C:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x20")
    extern public var unk_x20:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ConsoleSixAxisSensorAngularVelocityBias
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysConsoleSixAxisSensorAngularVelocityBias")
@:structAccess
extern class SetSysConsoleSixAxisSensorAngularVelocityBias {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:Float;
    @:native("unk_x8")
    extern public var unk_x8:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ConsoleSixAxisSensorAngularVelocityGain
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysConsoleSixAxisSensorAngularVelocityGain")
@:structAccess
extern class SetSysConsoleSixAxisSensorAngularVelocityGain {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_xC")
    extern public var unk_xC:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x10")
    extern public var unk_x10:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x14")
    extern public var unk_x14:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x18")
    extern public var unk_x18:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1C")
    extern public var unk_x1C:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x20")
    extern public var unk_x20:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ConsoleSixAxisSensorAngularVelocityTimeBias
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysConsoleSixAxisSensorAngularVelocityTimeBias")
@:structAccess
extern class SetSysConsoleSixAxisSensorAngularVelocityTimeBias {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DataDeletionSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysDataDeletionSettings")
@:structAccess
extern class SetSysDataDeletionSettings {
    /**
     * Bitmask with DataDeletionFlag.
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * Use count.
     */
    @:native("use_count")
    extern public var use_count:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceNickName
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysDeviceNickName")
@:structAccess
extern class SetSysDeviceNickName {
    @:native("nickname")
    extern public var nickname:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Edid
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysEdid")
@:structAccess
extern class SetSysEdid {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ErrorReportSharePermission
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysErrorReportSharePermission")
extern class SetSysErrorReportSharePermission {
    @:native("SetSysErrorReportSharePermission_NotConfirmed")
    extern public static var SetSysErrorReportSharePermission_NotConfirmed(default, never):Int;

    /**
     * SetSysErrorReportSharePermission Granted
     */
    @:native("SetSysErrorReportSharePermission_Granted")
    extern public static var SetSysErrorReportSharePermission_Granted(default, never):Int;

    /**
     * SetSysErrorReportSharePermission Denied
     */
    @:native("SetSysErrorReportSharePermission_Denied")
    extern public static var SetSysErrorReportSharePermission_Denied(default, never):Int;
}

/**
 * EulaVersion
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysEulaVersion")
@:structAccess
extern class SetSysEulaVersion {
    /**
     * version
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * region_code
     */
    @:native("region_code")
    extern public var region_code:Int32;

    /**
     * SetSysEulaVersionClockType
     *
     * @see switchLib.services.SetSysEulaVersionClockType
     */
    @:native("clock_type")
    extern public var clock_type:Int32;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * POSIX timestamp.
     */
    @:native("network_clock_time")
    extern public var network_clock_time:UInt64;

    /**
     * TimeSteadyClockTimePoint
     *
     * @see switchLib.services.TimeSteadyClockTimePoint
     */
    @:native("steady_clock_time")
    extern public var steady_clock_time:TimeSteadyClockTimePoint;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Structure returned by setsysGetFirmwareVersion.
 *
 * @see switchLib.services.Set.setsysGetFirmwareVersion
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysFirmwareVersion")
@:structAccess
extern class SetSysFirmwareVersion {
    @:native("major")
    extern public var major:UInt8;

    /**
     * minor
     */
    @:native("minor")
    extern public var minor:UInt8;

    /**
     * micro
     */
    @:native("micro")
    extern public var micro:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("padding1")
    extern public var padding1:UInt8;

    /**
     * revision_major
     */
    @:native("revision_major")
    extern public var revision_major:UInt8;
    @:native("revision_minor")
    extern public var revision_minor:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("padding2")
    extern public var padding2:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("padding3")
    extern public var padding3:UInt8;
    @:native("platform")
    extern public var platform:RawPointer<Char>;

    /**
     * version_hash
     */
    @:native("version_hash")
    extern public var version_hash:RawPointer<Char>;

    /**
     * display_version
     */
    @:native("display_version")
    extern public var display_version:RawPointer<Char>;

    /**
     * display_title
     */
    @:native("display_title")
    extern public var display_title:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Structure returned by setsysGetFirmwareVersionDigest.
 *
 * @see switchLib.services.Set.setsysGetFirmwareVersionDigest
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysFirmwareVersionDigest")
@:structAccess
extern class SetSysFirmwareVersionDigest {
    /**
     * digest
     */
    @:native("digest")
    extern public var digest:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Output from setsysGetHomeMenuScheme. This contains RGBA8 colors which correspond with the
 * physical shell of the system.
 *
 * @see switchLib.services.Set.setsysGetHomeMenuScheme
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysHomeMenuScheme")
@:structAccess
extern class SetSysHomeMenuScheme {
    /**
     * Main Color.
     */
    @:native("main_color")
    extern public var main_color:UInt32;

    /**
     * Back Color.
     */
    @:native("back_color")
    extern public var back_color:UInt32;

    /**
     * Sub Color.
     */
    @:native("sub_color")
    extern public var sub_color:UInt32;

    /**
     * Bezel Color.
     */
    @:native("bezel_color")
    extern public var bezel_color:UInt32;

    /**
     * Extra Color.
     */
    @:native("extra_color")
    extern public var extra_color:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HostFsMountPoint
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysHostFsMountPoint")
@:structAccess
extern class SetSysHostFsMountPoint {
    /**
     * mount
     */
    @:native("mount")
    extern public var mount:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * InitialLaunchSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysInitialLaunchSettings")
@:structAccess
extern class SetSysInitialLaunchSettings {
    /**
     * Bitmask with InitialLaunchFlag.
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * TimeSteadyClockTimePoint timestamp.
     *
     * @see switchLib.services.TimeSteadyClockTimePoint
     */
    @:native("timestamp")
    extern public var timestamp:TimeSteadyClockTimePoint;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NetworkSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysNetworkSettings")
@:structAccess
extern class SetSysNetworkSettings {
    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;

    /**
     * uuid
     */
    @:native("uuid")
    extern public var uuid:Uuid;

    /**
     * Bitmask with SetSysConnectionFlag.
     *
     * @see switchLib.services.SetSysConnectionFlag
     */
    @:native("connection_flags")
    extern public var connection_flags:UInt32;

    /**
     * wired_flag
     */
    @:native("wired_flag")
    extern public var wired_flag:UInt32;

    /**
     * Bitmask with UseStealthNetworkFlag.
     */
    @:native("connect_to_hidden_network")
    extern public var connect_to_hidden_network:UInt32;
    @:native("access_point_ssid")
    extern public var access_point_ssid:RawPointer<Char>;

    /**
     * access_point_ssid_len
     */
    @:native("access_point_ssid_len")
    extern public var access_point_ssid_len:UInt32;

    /**
     * Bitmask with SetSysAccessPointSecurityType.
     *
     * @see switchLib.services.SetSysAccessPointSecurityType
     */
    @:native("access_point_security_type")
    extern public var access_point_security_type:UInt32;

    /**
     * Bitmask with SetSysAccessPointSecurityStandard.
     *
     * @see switchLib.services.SetSysAccessPointSecurityStandard
     */
    @:native("access_point_security_standard")
    extern public var access_point_security_standard:UInt32;

    /**
     * access_point_passphrase
     */
    @:native("access_point_passphrase")
    extern public var access_point_passphrase:RawPointer<Char>;

    /**
     * access_point_passphrase_len
     */
    @:native("access_point_passphrase_len")
    extern public var access_point_passphrase_len:UInt32;

    /**
     * Bitmask with SetSysAutoSettings.
     *
     * @see switchLib.services.SetSysAutoSettings
     */
    @:native("auto_settings")
    extern public var auto_settings:UInt32;

    /**
     * manual_ip_address
     */
    @:native("manual_ip_address")
    extern public var manual_ip_address:UInt32;

    /**
     * manual_subnet_mask
     */
    @:native("manual_subnet_mask")
    extern public var manual_subnet_mask:UInt32;

    /**
     * manual_gateway
     */
    @:native("manual_gateway")
    extern public var manual_gateway:UInt32;

    /**
     * primary_dns
     */
    @:native("primary_dns")
    extern public var primary_dns:UInt32;

    /**
     * secondary_dns
     */
    @:native("secondary_dns")
    extern public var secondary_dns:UInt32;

    /**
     * Bitmask with SetSysProxyFlags.
     *
     * @see switchLib.services.SetSysProxyFlags
     */
    @:native("proxy_flags")
    extern public var proxy_flags:UInt32;

    /**
     * proxy_server
     */
    @:native("proxy_server")
    extern public var proxy_server:RawPointer<Char>;

    /**
     * proxy_port
     */
    @:native("proxy_port")
    extern public var proxy_port:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("padding1")
    extern public var padding1:UInt16;

    /**
     * proxy_autoauth_user
     */
    @:native("proxy_autoauth_user")
    extern public var proxy_autoauth_user:RawPointer<Char>;

    /**
     * proxy_autoauth_pass
     */
    @:native("proxy_autoauth_pass")
    extern public var proxy_autoauth_pass:RawPointer<Char>;

    /**
     * mtu
     */
    @:native("mtu")
    extern public var mtu:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("padding2")
    extern public var padding2:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NotificationSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysNotificationSettings")
@:structAccess
extern class SetSysNotificationSettings {
    /**
     * Bitmask with NotificationFlag.
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * SetSysNotificationVolume
     *
     * @see switchLib.services.SetSysNotificationVolume
     */
    @:native("volume")
    extern public var volume:Int32;

    /**
     * SetSysNotificationTime
     *
     * @see switchLib.services.SetSysNotificationTime
     */
    @:native("start_time")
    extern public var start_time:SetSysNotificationTime;

    /**
     * SetSysNotificationTime
     *
     * @see switchLib.services.SetSysNotificationTime
     */
    @:native("end_time")
    extern public var end_time:SetSysNotificationTime;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NxControllerLegacySettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysNxControllerLegacySettings")
@:structAccess
extern class SetSysNxControllerLegacySettings {
    /**
     * address
     */
    @:native("address")
    extern public var address:BtdrvAddress;

    /**
     * SetSysControllerType.
     *
     * @see switchLib.services.SetSysControllerType
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * serial
     */
    @:native("serial")
    extern public var serial:RawPointer<Char>;

    /**
     * body_color
     */
    @:native("body_color")
    extern public var body_color:SetSysColor4u8Type;

    /**
     * button_color
     */
    @:native("button_color")
    extern public var button_color:SetSysColor4u8Type;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1F")
    extern public var unk_x1F:RawPointer<UInt8>;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x27")
    extern public var unk_x27:UInt8;

    /**
     * Bitmask with XcdInterfaceType.
     *
     * @see switchLib.services.XcdInterfaceType
     */
    @:native("interface_type")
    extern public var interface_type:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NxControllerSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysNxControllerSettings")
@:structAccess
extern class SetSysNxControllerSettings {
    /**
     * address
     */
    @:native("address")
    extern public var address:BtdrvAddress;

    /**
     * SetSysControllerType.
     *
     * @see switchLib.services.SetSysControllerType
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * serial
     */
    @:native("serial")
    extern public var serial:RawPointer<Char>;

    /**
     * body_color
     */
    @:native("body_color")
    extern public var body_color:SetSysColor4u8Type;

    /**
     * button_color
     */
    @:native("button_color")
    extern public var button_color:SetSysColor4u8Type;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1F")
    extern public var unk_x1F:RawPointer<UInt8>;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x27")
    extern public var unk_x27:UInt8;

    /**
     * Bitmask with XcdInterfaceType.
     *
     * @see switchLib.services.XcdInterfaceType
     */
    @:native("interface_type")
    extern public var interface_type:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x29")
    extern public var unk_x29:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PlatformRegion. Other values not listed here should be handled as "Unknown".
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysPlatformRegion")
extern class SetSysPlatformRegion {
    /**
     * SetSysPlatformRegion Global
     */
    @:native("SetSysPlatformRegion_Global")
    extern public static var SetSysPlatformRegion_Global(default, never):Int;

    /**
     * SetSysPlatformRegion China
     */
    @:native("SetSysPlatformRegion_China")
    extern public static var SetSysPlatformRegion_China(default, never):Int;
}

/**
 * PrimaryAlbumStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysPrimaryAlbumStorage")
extern class SetSysPrimaryAlbumStorage {
    /**
     * SetSysPrimaryAlbumStorage Nand
     */
    @:native("SetSysPrimaryAlbumStorage_Nand")
    extern public static var SetSysPrimaryAlbumStorage_Nand(default, never):Int;

    /**
     * SetSysPrimaryAlbumStorage SdCard
     */
    @:native("SetSysPrimaryAlbumStorage_SdCard")
    extern public static var SetSysPrimaryAlbumStorage_SdCard(default, never):Int;
}

/**
 * PtmCycleCountReliability
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysPtmCycleCountReliability")
extern class SetSysPtmCycleCountReliability {
    /**
     * PtmCycleCountReliability Default
     */
    @:native("PtmCycleCountReliability_Default")
    extern public static var PtmCycleCountReliability_Default(default, never):Int;

    /**
     * PtmCycleCountReliability Unk
     */
    @:native("PtmCycleCountReliability_Unk")
    extern public static var PtmCycleCountReliability_Unk(default, never):Int;
}

/**
 * PtmFuelGaugeParameter
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysPtmFuelGaugeParameter")
@:structAccess
extern class SetSysPtmFuelGaugeParameter {
    /**
     * rcomp0
     */
    @:native("rcomp0")
    extern public var rcomp0:UInt16;

    /**
     * tempc0
     */
    @:native("tempc0")
    extern public var tempc0:UInt16;

    /**
     * fullcap
     */
    @:native("fullcap")
    extern public var fullcap:UInt16;

    /**
     * fullcapnom
     */
    @:native("fullcapnom")
    extern public var fullcapnom:UInt16;

    /**
     * lavgempty
     */
    @:native("lavgempty")
    extern public var lavgempty:UInt16;

    /**
     * qresidual00
     */
    @:native("qresidual00")
    extern public var qresidual00:UInt16;

    /**
     * qresidual10
     */
    @:native("qresidual10")
    extern public var qresidual10:UInt16;

    /**
     * qresidual20
     */
    @:native("qresidual20")
    extern public var qresidual20:UInt16;

    /**
     * qresidual30
     */
    @:native("qresidual30")
    extern public var qresidual30:UInt16;

    /**
     * Normally keeps the cycles reg. Unused and contains stack garbage.
     */
    @:native("cycles")
    extern public var cycles:UInt16;

    /**
     * Keeps track of cycles. The fuel gauge cycles reg is reset if > 2.00 cycles and added here.
     */
    @:native("cycles_actual")
    extern public var cycles_actual:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * RebootlessSystemUpdateVersion. This is the content of the RebootlessSystemUpdateVersion
 * SystemData, in the "/version" file.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysRebootlessSystemUpdateVersion")
@:structAccess
extern class SetSysRebootlessSystemUpdateVersion {
    /**
     * version
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * display_version
     */
    @:native("display_version")
    extern public var display_version:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Structure returned by setsysGetSerialNumber.
 *
 * @see switchLib.services.Set.setsysGetSerialNumber
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysSerialNumber")
@:structAccess
extern class SetSysSerialNumber {
    /**
     * number
     */
    @:native("number")
    extern public var number:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ServiceDiscoveryControlSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysServiceDiscoveryControlSettings")
extern class SetSysServiceDiscoveryControlSettings {
    /**
     * SetSysServiceDiscoveryControlSettings IsChangeEnvironmentIdentifierDisabled
     */
    @:native("SetSysServiceDiscoveryControlSettings_IsChangeEnvironmentIdentifierDisabled")
    extern public static var SetSysServiceDiscoveryControlSettings_IsChangeEnvironmentIdentifierDisabled(default, never):Int;
}

/**
 * SleepSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysSleepSettings")
@:structAccess
extern class SetSysSleepSettings {
    /**
     * Bitmask with SleepFlag.
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * SetSysHandheldSleepPlan
     *
     * @see switchLib.services.SetSysHandheldSleepPlan
     */
    @:native("handheld_sleep_plan")
    extern public var handheld_sleep_plan:Int32;

    /**
     * SetSysConsoleSleepPlan
     *
     * @see switchLib.services.SetSysConsoleSleepPlan
     */
    @:native("console_sleep_plan")
    extern public var console_sleep_plan:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ThemeId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysThemeId")
@:structAccess
extern class SetSysThemeId {
    /**
     * theme_id
     */
    @:native("theme_id")
    extern public var theme_id:RawPointer<UInt64>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ThemeSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysThemeSettings")
@:structAccess
extern class SetSysThemeSettings {
    /**
     * theme_settings
     */
    @:native("theme_settings")
    extern public var theme_settings:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * TouchScreenMode, for "Touch-Screen Sensitivity".
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysTouchScreenMode")
extern class SetSysTouchScreenMode {
    /**
     * Stylus.
     */
    @:native("SetSysTouchScreenMode_Stylus")
    extern public static var SetSysTouchScreenMode_Stylus(default, never):Int;

    /**
     * Standard, the default.
     */
    @:native("SetSysTouchScreenMode_Standard")
    extern public static var SetSysTouchScreenMode_Standard(default, never):Int;
}

/**
 * TvSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysTvSettings")
@:structAccess
extern class SetSysTvSettings {
    /**
     * Bitmask with TvFlag.
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * SetSysTvResolution
     *
     * @see SetSysTvResolution (switch/services/set.h)
     */
    @:native("tv_resolution")
    extern public var tv_resolution:Int32;

    /**
     * SetSysHdmiContentType
     *
     * @see SetSysHdmiContentType (switch/services/set.h)
     */
    @:native("hdmi_content_type")
    extern public var hdmi_content_type:Int32;

    /**
     * SetSysRgbRange
     *
     * @see SetSysRgbRange (switch/services/set.h)
     */
    @:native("rgb_range")
    extern public var rgb_range:Int32;

    /**
     * SetSysCmuMode
     *
     * @see SetSysCmuMode (switch/services/set.h)
     */
    @:native("cmu_mode")
    extern public var cmu_mode:Int32;

    /**
     * Underscan.
     */
    @:native("underscan")
    extern public var underscan:UInt32;

    /**
     * Gamma.
     */
    @:native("gamma")
    extern public var gamma:Float;

    /**
     * Contrast.
     */
    @:native("contrast")
    extern public var contrast:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NotificationTime
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysNotificationTime")
@:structAccess
extern class SetSysNotificationTime {
    /**
     * hour
     */
    @:native("hour")
    extern public var hour:Int32;

    /**
     * minute
     */
    @:native("minute")
    extern public var minute:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ConnectionFlag
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysConnectionFlag")
extern class SetSysConnectionFlag {
    /**
     * SetSysConnectionFlag ConnectAutomaticallyFlag
     */
    @:native("SetSysConnectionFlag_ConnectAutomaticallyFlag")
    extern public static var SetSysConnectionFlag_ConnectAutomaticallyFlag(default, never):Int;

    /**
     * SetSysConnectionFlag Unknown
     */
    @:native("SetSysConnectionFlag_Unknown")
    extern public static var SetSysConnectionFlag_Unknown(default, never):Int;
}

/**
 * AccessPointSecurityType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAccessPointSecurityType")
extern class SetSysAccessPointSecurityType {
    /**
     * SetSysAccessPointSecurityType None
     */
    @:native("SetSysAccessPointSecurityType_None")
    extern public static var SetSysAccessPointSecurityType_None(default, never):Int;

    /**
     * SetSysAccessPointSecurityType Shared
     */
    @:native("SetSysAccessPointSecurityType_Shared")
    extern public static var SetSysAccessPointSecurityType_Shared(default, never):Int;

    /**
     * SetSysAccessPointSecurityType Wpa
     */
    @:native("SetSysAccessPointSecurityType_Wpa")
    extern public static var SetSysAccessPointSecurityType_Wpa(default, never):Int;

    /**
     * SetSysAccessPointSecurityType Wpa2
     */
    @:native("SetSysAccessPointSecurityType_Wpa2")
    extern public static var SetSysAccessPointSecurityType_Wpa2(default, never):Int;
}

/**
 * AccessPointSecurityStandard
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAccessPointSecurityStandard")
extern class SetSysAccessPointSecurityStandard {
    /**
     * SetSysAccessPointSecurityStandard None
     */
    @:native("SetSysAccessPointSecurityStandard_None")
    extern public static var SetSysAccessPointSecurityStandard_None(default, never):Int;

    /**
     * SetSysAccessPointSecurityStandard Wep
     */
    @:native("SetSysAccessPointSecurityStandard_Wep")
    extern public static var SetSysAccessPointSecurityStandard_Wep(default, never):Int;

    /**
     * SetSysAccessPointSecurityStandard Wpa
     */
    @:native("SetSysAccessPointSecurityStandard_Wpa")
    extern public static var SetSysAccessPointSecurityStandard_Wpa(default, never):Int;
}

/**
 * AutoSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysAutoSettings")
extern class SetSysAutoSettings {
    /**
     * SetSysAutoSettings AutoIp
     */
    @:native("SetSysAutoSettings_AutoIp")
    extern public static var SetSysAutoSettings_AutoIp(default, never):Int;

    /**
     * SetSysAutoSettings AutoDns
     */
    @:native("SetSysAutoSettings_AutoDns")
    extern public static var SetSysAutoSettings_AutoDns(default, never):Int;
}

/**
 * ProxyFlags
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysProxyFlags")
extern class SetSysProxyFlags {
    /**
     * SetSysProxyFlags UseProxyFlag
     */
    @:native("SetSysProxyFlags_UseProxyFlag")
    extern public static var SetSysProxyFlags_UseProxyFlag(default, never):Int;

    /**
     * SetSysProxyFlags ProxyAutoAuthenticateFlag
     */
    @:native("SetSysProxyFlags_ProxyAutoAuthenticateFlag")
    extern public static var SetSysProxyFlags_ProxyAutoAuthenticateFlag(default, never):Int;
}

/**
 * UserSelectorFlag
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysUserSelectorFlag")
extern class SetSysUserSelectorFlag {
    /**
     * SetSysUserSelectorFlag SkipsIfSingleUser
     */
    @:native("SetSysUserSelectorFlag_SkipsIfSingleUser")
    extern public static var SetSysUserSelectorFlag_SkipsIfSingleUser(default, never):Int;
}

/**
 * EulaVersionClockType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysEulaVersionClockType")
extern class SetSysEulaVersionClockType {
    /**
     * SetSysEulaVersionClockType NetworkSystemClock
     */
    @:native("SetSysEulaVersionClockType_NetworkSystemClock")
    extern public static var SetSysEulaVersionClockType_NetworkSystemClock(default, never):Int;

    /**
     * SetSysEulaVersionClockType SteadyClock
     */
    @:native("SetSysEulaVersionClockType_SteadyClock")
    extern public static var SetSysEulaVersionClockType_SteadyClock(default, never):Int;
}

/**
 * NotificationVolume
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysNotificationVolume")
extern class SetSysNotificationVolume {
    /**
     * SetSysNotificationVolume Mute
     */
    @:native("SetSysNotificationVolume_Mute")
    extern public static var SetSysNotificationVolume_Mute(default, never):Int;

    /**
     * SetSysNotificationVolume Low
     */
    @:native("SetSysNotificationVolume_Low")
    extern public static var SetSysNotificationVolume_Low(default, never):Int;

    /**
     * SetSysNotificationVolume High
     */
    @:native("SetSysNotificationVolume_High")
    extern public static var SetSysNotificationVolume_High(default, never):Int;
}

/**
 * FriendPresenceOverlayPermission
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysFriendPresenceOverlayPermission")
extern class SetSysFriendPresenceOverlayPermission {
    /**
     * SetSysFriendPresenceOverlayPermission NotConfirmed
     */
    @:native("SetSysFriendPresenceOverlayPermission_NotConfirmed")
    extern public static var SetSysFriendPresenceOverlayPermission_NotConfirmed(default, never):Int;

    /**
     * SetSysFriendPresenceOverlayPermission NoDisplay
     */
    @:native("SetSysFriendPresenceOverlayPermission_NoDisplay")
    extern public static var SetSysFriendPresenceOverlayPermission_NoDisplay(default, never):Int;

    /**
     * SetSysFriendPresenceOverlayPermission FavoriteFriends
     */
    @:native("SetSysFriendPresenceOverlayPermission_FavoriteFriends")
    extern public static var SetSysFriendPresenceOverlayPermission_FavoriteFriends(default, never):Int;

    /**
     * SetSysFriendPresenceOverlayPermission Friends
     */
    @:native("SetSysFriendPresenceOverlayPermission_Friends")
    extern public static var SetSysFriendPresenceOverlayPermission_Friends(default, never):Int;
}

/**
 * HandheldSleepPlan
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysHandheldSleepPlan")
extern class SetSysHandheldSleepPlan {
    /**
     * SetSysHandheldSleepPlan 1Min
     */
    @:native("SetSysHandheldSleepPlan_1Min")
    extern public static var SetSysHandheldSleepPlan_1Min(default, never):Int;

    /**
     * SetSysHandheldSleepPlan 3Min
     */
    @:native("SetSysHandheldSleepPlan_3Min")
    extern public static var SetSysHandheldSleepPlan_3Min(default, never):Int;

    /**
     * SetSysHandheldSleepPlan 5Min
     */
    @:native("SetSysHandheldSleepPlan_5Min")
    extern public static var SetSysHandheldSleepPlan_5Min(default, never):Int;

    /**
     * SetSysHandheldSleepPlan 10Min
     */
    @:native("SetSysHandheldSleepPlan_10Min")
    extern public static var SetSysHandheldSleepPlan_10Min(default, never):Int;

    /**
     * SetSysHandheldSleepPlan 30Min
     */
    @:native("SetSysHandheldSleepPlan_30Min")
    extern public static var SetSysHandheldSleepPlan_30Min(default, never):Int;

    /**
     * SetSysHandheldSleepPlan Never
     */
    @:native("SetSysHandheldSleepPlan_Never")
    extern public static var SetSysHandheldSleepPlan_Never(default, never):Int;
}

/**
 * ConsoleSleepPlan
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysConsoleSleepPlan")
extern class SetSysConsoleSleepPlan {
    /**
     * SetSysConsoleSleepPlan 1Hour
     */
    @:native("SetSysConsoleSleepPlan_1Hour")
    extern public static var SetSysConsoleSleepPlan_1Hour(default, never):Int;

    /**
     * SetSysConsoleSleepPlan 2Hour
     */
    @:native("SetSysConsoleSleepPlan_2Hour")
    extern public static var SetSysConsoleSleepPlan_2Hour(default, never):Int;

    /**
     * SetSysConsoleSleepPlan 3Hour
     */
    @:native("SetSysConsoleSleepPlan_3Hour")
    extern public static var SetSysConsoleSleepPlan_3Hour(default, never):Int;

    /**
     * SetSysConsoleSleepPlan 6Hour
     */
    @:native("SetSysConsoleSleepPlan_6Hour")
    extern public static var SetSysConsoleSleepPlan_6Hour(default, never):Int;

    /**
     * SetSysConsoleSleepPlan 12Hour
     */
    @:native("SetSysConsoleSleepPlan_12Hour")
    extern public static var SetSysConsoleSleepPlan_12Hour(default, never):Int;

    /**
     * SetSysConsoleSleepPlan Never
     */
    @:native("SetSysConsoleSleepPlan_Never")
    extern public static var SetSysConsoleSleepPlan_Never(default, never):Int;
}

/**
 * BlockType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysBlockType")
extern class SetSysBlockType {
    /**
     * SetSysBlockType Audio
     */
    @:native("SetSysBlockType_Audio")
    extern public static var SetSysBlockType_Audio(default, never):Int;

    /**
     * SetSysBlockType Video
     */
    @:native("SetSysBlockType_Video")
    extern public static var SetSysBlockType_Video(default, never):Int;

    /**
     * SetSysBlockType VendorSpecific
     */
    @:native("SetSysBlockType_VendorSpecific")
    extern public static var SetSysBlockType_VendorSpecific(default, never):Int;

    /**
     * SetSysBlockType Speaker
     */
    @:native("SetSysBlockType_Speaker")
    extern public static var SetSysBlockType_Speaker(default, never):Int;
}

/**
 * ControllerType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SetSysControllerType")
extern class SetSysControllerType {
    /**
     * SetSysControllerType JoyConR
     */
    @:native("SetSysControllerType_JoyConR")
    extern public static var SetSysControllerType_JoyConR(default, never):Int;

    /**
     * SetSysControllerType JoyConL
     */
    @:native("SetSysControllerType_JoyConL")
    extern public static var SetSysControllerType_JoyConL(default, never):Int;

    /**
     * SetSysControllerType ProCon
     */
    @:native("SetSysControllerType_ProCon")
    extern public static var SetSysControllerType_ProCon(default, never):Int;
}
