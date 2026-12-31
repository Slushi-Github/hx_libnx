// nfc.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.services.Mii;
import switchLib.kernel.Event;

/**
 * NfcRequiredMcuVersionData structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcRequiredMcuVersionData")
@:structAccess
extern class NfcRequiredMcuVersionData {
    /**
     * version
     */
    @:native("version")
    extern public var version:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcDeviceHandle")
@:structAccess

/**
 * Nfc/Nfp DeviceHandle
 */
extern class NfcDeviceHandle {
    /**
     * Handle.
     */
    @:native("handle")
    extern public var handle:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfcMifareReadBlockData structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcMifareReadBlockData")
@:structAccess
extern class NfcMifareReadBlockData {
    /**
     * data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;

    /**
     * sector_number
     */
    @:native("sector_number")
    extern public var sector_number:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfcMifareReadBlockParameter structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcMifareReadBlockParameter")
@:structAccess
extern class NfcMifareReadBlockParameter {
    /**
     * sector_number
     */
    @:native("sector_number")
    extern public var sector_number:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * sector_key
     */
    @:native("sector_key")
    extern public var sector_key:NfcSectorKey;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfcMifareWriteBlockParameter structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcMifareWriteBlockParameter")
@:structAccess
extern class NfcMifareWriteBlockParameter {
    /**
     * data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;

    /**
     * sector_number
     */
    @:native("sector_number")
    extern public var sector_number:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * sector_key
     */
    @:native("sector_key")
    extern public var sector_key:NfcSectorKey;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfcTagInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcTagInfo")
@:structAccess
extern class NfcTagInfo {
    /**
     * UUID.
     */
    @:native("uid")
    extern public var uid:NfcTagUid;

    /**
     * NfcProtocol
     *
     * @see switchLib.services.NfcProtocol
     */
    @:native("protocol")
    extern public var protocol:UInt32;

    /**
     * NfcTagType
     *
     * @see switchLib.services.NfcTagType
     */
    @:native("tag_type")
    extern public var tag_type:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfpAdminInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpAdminInfo")
@:structAccess
extern class NfpAdminInfo {
    /**
     * application_id
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * access_id
     */
    @:native("access_id")
    extern public var access_id:UInt32;

    /**
     * crc32_change_counter
     */
    @:native("crc32_change_counter")
    extern public var crc32_change_counter:UInt16;
    @:native("flags")
    extern public var flags:UInt8;

    /**
     * tag_type
     */
    @:native("tag_type")
    extern public var tag_type:UInt8;

    /**
     * application_area_version
     */
    @:native("application_area_version")
    extern public var application_area_version:UInt8;
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpCommonInfo")
@:structAccess
extern class NfpCommonInfo {
    /**
     * last_write_date
     */
    @:native("last_write_date")
    extern public var last_write_date:NfpDate;

    /**
     * write_counter
     */
    @:native("write_counter")
    extern public var write_counter:UInt16;
    @:native("version")
    extern public var version:UInt16;

    /**
     * application_area_size
     */
    @:native("application_area_size")
    extern public var application_area_size:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfpData structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpData")
@:structAccess
extern class NfpData {
    /**
     * Tag magic (always 0xA5: https://www.3dbrew.org/wiki/Amiibo#Page_layout).
     */
    @:native("tag_magic")
    extern public var tag_magic:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved1")
    extern public var reserved1:RawPointer<UInt8>;

    /**
     * Incremented every tag write.
     */
    @:native("tag_write_counter")
    extern public var tag_write_counter:UInt16;

    /**
     * CRC32 of some internal 8-byte data.
     */
    @:native("crc32_1")
    extern public var crc32_1:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("reserved2")
    extern public var reserved2:RawPointer<UInt8>;

    /**
     * Updated every write.
     */
    @:native("last_write_date")
    extern public var last_write_date:NfpDate;

    /**
     * Incremented every write, until it maxes out at 0xFFFF.
     */
    @:native("write_counter")
    extern public var write_counter:UInt16;

    /**
     * Version.
     */
    @:native("version")
    extern public var version:UInt16;

    /**
     * Size of the application area.
     */
    @:native("application_area_size")
    extern public var application_area_size:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("reserved3")
    extern public var reserved3:RawPointer<UInt8>;

    /**
     * Ver3StoreData (Mii format used in 3DS).
     */
    @:native("mii_v3")
    extern public var mii_v3:MiiVer3StoreData;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * CRC16 of Ver3StoreData.
     */
    @:native("mii_v3_crc16")
    extern public var mii_v3_crc16:UInt16;

    /**
     * StoreDataExtension
     */
    @:native("mii_store_data_extension")
    extern public var mii_store_data_extension:MiiNfpStoreDataExtension;

    /**
     * Set when the amiibo is first written to.
     */
    @:native("first_write_date")
    extern public var first_write_date:NfpDate;

    /**
     * Font region.
     */
    @:native("font_region")
    extern public var font_region:UInt8;

    /**
     * Normally zero
     */
    @:native("unknown1")
    extern public var unknown1:UInt8;

    /**
     * CRC32 of Ver3StoreData + application_id_byte + unknown1 + StoreDataExtension + unknown2 (0x7E
     * bytes total)
     */
    @:native("crc32_2")
    extern public var crc32_2:UInt32;

    /**
     * Normally zero
     */
    @:native("unknown2")
    extern public var unknown2:RawPointer<UInt32>;

    /**
     * Padding / reserved space.
     */
    @:native("reserved4")
    extern public var reserved4:RawPointer<UInt8>;

    /**
     * Modified application ID (Application ID & 0xFFFFFFFF0FFFFFFF | 0x30000000)
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Application area access ID
     */
    @:native("access_id")
    extern public var access_id:UInt32;

    /**
     * settings_crc32_change_counter
     */
    @:native("settings_crc32_change_counter")
    extern public var settings_crc32_change_counter:UInt16;

    /**
     * NfpAmiiboFlag
     *
     * @see switchLib.services.NfpAmiiboFlag
     */
    @:native("flags")
    extern public var flags:UInt8;

    /**
     * NfcTagType
     *
     * @see switchLib.services.NfcTagType
     */
    @:native("tag_type")
    extern public var tag_type:UInt8;

    /**
     * NfpApplicationAreaVersion
     *
     * @see switchLib.services.NfpApplicationAreaVersion
     */
    @:native("application_area_version")
    extern public var application_area_version:UInt8;

    /**
     * Application ID byte ((Application ID >> 28) & 0xFF)
     */
    @:native("application_id_byte")
    extern public var application_id_byte:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved5")
    extern public var reserved5:RawPointer<UInt8>;

    /**
     * Application area.
     */
    @:native("application_area")
    extern public var application_area:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfpModelInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpModelInfo")
@:structAccess
extern class NfpModelInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfpRegisterInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpRegisterInfo")
@:structAccess
extern class NfpRegisterInfo {
    /**
     * mii
     */
    @:native("mii")
    extern public var mii:MiiCharInfo;

    /**
     * first_write_date
     */
    @:native("first_write_date")
    extern public var first_write_date:NfpDate;

    /**
     * font_region
     */
    @:native("font_region")
    extern public var font_region:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfpRegisterInfoPrivate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpRegisterInfoPrivate")
@:structAccess
extern class NfpRegisterInfoPrivate {
    /**
     * mii_store_data
     */
    @:native("mii_store_data")
    extern public var mii_store_data:MiiStoreData;

    /**
     * first_write_date
     */
    @:native("first_write_date")
    extern public var first_write_date:NfpDate;

    /**
     * font_region
     */
    @:native("font_region")
    extern public var font_region:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfpTagInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpTagInfo")
@:structAccess
extern class NfpTagInfo {
    /**
     * UUID.
     */
    @:native("uid")
    extern public var uid:NfcTagUid;

    /**
     * NfcProtocol
     *
     * @see switchLib.services.NfcProtocol
     */
    @:native("protocol")
    extern public var protocol:UInt32;

    /**
     * NfcTagType
     *
     * @see switchLib.services.NfcTagType
     */
    @:native("tag_type")
    extern public var tag_type:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfpServiceType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpServiceType")
extern class NfpServiceType {
    /**
     * Initializes nfp:user.
     */
    @:native("NfpServiceType_User")
    extern public static var NfpServiceType_User(default, never):Int;

    /**
     * Initializes nfp:dbg.
     */
    @:native("NfpServiceType_Debug")
    extern public static var NfpServiceType_Debug(default, never):Int;

    /**
     * Initializes nfp:sys.
     */
    @:native("NfpServiceType_System")
    extern public static var NfpServiceType_System(default, never):Int;
}

/**
 * NfcServiceType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcServiceType")
extern class NfcServiceType {
    /**
     * Initializes nfc:user.
     */
    @:native("NfcServiceType_User")
    extern public static var NfcServiceType_User(default, never):Int;

    /**
     * Initializes nfc:sys.
     */
    @:native("NfcServiceType_System")
    extern public static var NfcServiceType_System(default, never):Int;
}

/**
 * NfcState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcState")
extern class NfcState {
    /**
     * NfcState NonInitialized
     */
    @:native("NfcState_NonInitialized")
    extern public static var NfcState_NonInitialized(default, never):Int;

    /**
     * NfcState Initialized
     */
    @:native("NfcState_Initialized")
    extern public static var NfcState_Initialized(default, never):Int;
}

/**
 * NfpDeviceState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpDeviceState")
extern class NfpDeviceState {
    /**
     * NfpDeviceState Initialized
     */
    @:native("NfpDeviceState_Initialized")
    extern public static var NfpDeviceState_Initialized(default, never):Int;

    /**
     * NfpDeviceState SearchingForTag
     */
    @:native("NfpDeviceState_SearchingForTag")
    extern public static var NfpDeviceState_SearchingForTag(default, never):Int;

    /**
     * NfpDeviceState TagFound
     */
    @:native("NfpDeviceState_TagFound")
    extern public static var NfpDeviceState_TagFound(default, never):Int;
    @:native("NfpDeviceState_TagRemoved")
    extern public static var NfpDeviceState_TagRemoved(default, never):Int;

    /**
     * NfpDeviceState TagMounted
     */
    @:native("NfpDeviceState_TagMounted")
    extern public static var NfpDeviceState_TagMounted(default, never):Int;

    /**
     * NfpDeviceState Unavailable
     */
    @:native("NfpDeviceState_Unavailable")
    extern public static var NfpDeviceState_Unavailable(default, never):Int;
}

/**
 * NfcDeviceState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcDeviceState")
extern class NfcDeviceState {
    /**
     * NfcDeviceState Initialized
     */
    @:native("NfcDeviceState_Initialized")
    extern public static var NfcDeviceState_Initialized(default, never):Int;

    /**
     * NfcDeviceState SearchingForTag
     */
    @:native("NfcDeviceState_SearchingForTag")
    extern public static var NfcDeviceState_SearchingForTag(default, never):Int;

    /**
     * NfcDeviceState TagFound
     */
    @:native("NfcDeviceState_TagFound")
    extern public static var NfcDeviceState_TagFound(default, never):Int;

    /**
     * NfcDeviceState TagRemoved
     */
    @:native("NfcDeviceState_TagRemoved")
    extern public static var NfcDeviceState_TagRemoved(default, never):Int;
    @:native("NfcDeviceState_TagMounted")
    extern public static var NfcDeviceState_TagMounted(default, never):Int;
}

/**
 * NfcMifareDeviceState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcMifareDeviceState")
extern class NfcMifareDeviceState {
    /**
     * NfcMifareDeviceState Initialized
     */
    @:native("NfcMifareDeviceState_Initialized")
    extern public static var NfcMifareDeviceState_Initialized(default, never):Int;

    /**
     * NfcMifareDeviceState SearchingForTag
     */
    @:native("NfcMifareDeviceState_SearchingForTag")
    extern public static var NfcMifareDeviceState_SearchingForTag(default, never):Int;

    /**
     * NfcMifareDeviceState TagFound
     */
    @:native("NfcMifareDeviceState_TagFound")
    extern public static var NfcMifareDeviceState_TagFound(default, never):Int;

    /**
     * NfcMifareDeviceState TagRemoved
     */
    @:native("NfcMifareDeviceState_TagRemoved")
    extern public static var NfcMifareDeviceState_TagRemoved(default, never):Int;

    /**
     * NfcMifareDeviceState TagMounted
     */
    @:native("NfcMifareDeviceState_TagMounted")
    extern public static var NfcMifareDeviceState_TagMounted(default, never):Int;

    /**
     * NfcMifareDeviceState Unavailable
     */
    @:native("NfcMifareDeviceState_Unavailable")
    extern public static var NfcMifareDeviceState_Unavailable(default, never):Int;
}

/**
 * NfpApplicationAreaVersion structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpApplicationAreaVersion")
extern class NfpApplicationAreaVersion {
    /**
     * Application area created by a 3DS game.
     */
    @:native("NfpApplicationAreaVersion_3DS")
    extern public static var NfpApplicationAreaVersion_3DS(default, never):Int;

    /**
     * Application area created by a Wii U game.
     */
    @:native("NfpApplicationAreaVersion_WiiU")
    extern public static var NfpApplicationAreaVersion_WiiU(default, never):Int;

    /**
     * Application area created by a (new?) 3DS game.
     */
    @:native("NfpApplicationAreaVersion_3DSv2")
    extern public static var NfpApplicationAreaVersion_3DSv2(default, never):Int;

    /**
     * Application area created by a Switch game.
     */
    @:native("NfpApplicationAreaVersion_Switch")
    extern public static var NfpApplicationAreaVersion_Switch(default, never):Int;

    /**
     * Invalid value (application area not created).
     */
    @:native("NfpApplicationAreaVersion_Invalid")
    extern public static var NfpApplicationAreaVersion_Invalid(default, never):Int;
}

/**
 * NfpDeviceType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpDeviceType")
extern class NfpDeviceType {
    /**
     * NfpDeviceType Amiibo
     */
    @:native("NfpDeviceType_Amiibo")
    extern public static var NfpDeviceType_Amiibo(default, never):Int;
}

/**
 * NfpMountTarget structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpMountTarget")
extern class NfpMountTarget {
    /**
     * NfpMountTarget Rom
     */
    @:native("NfpMountTarget_Rom")
    extern public static var NfpMountTarget_Rom(default, never):Int;
    @:native("NfpMountTarget_Ram")
    extern public static var NfpMountTarget_Ram(default, never):Int;

    /**
     * NfpMountTarget All
     */
    @:native("NfpMountTarget_All")
    extern public static var NfpMountTarget_All(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcProtocol")
extern class NfcProtocol {
    /**
     * NfcProtocol None
     */
    @:native("NfcProtocol_None")
    extern public static var NfcProtocol_None(default, never):Int;

    /**
     * ISO14443A
     */
    @:native("NfcProtocol_TypeA")
    extern public static var NfcProtocol_TypeA(default, never):Int;

    /**
     * ISO14443B
     */
    @:native("NfcProtocol_TypeB")
    extern public static var NfcProtocol_TypeB(default, never):Int;

    /**
     * Sony FeliCa
     */
    @:native("NfcProtocol_TypeF")
    extern public static var NfcProtocol_TypeF(default, never):Int;

    /**
     * NfcProtocol All
     */
    @:native("NfcProtocol_All")
    extern public static var NfcProtocol_All(default, never):Int;
}

/**
 * NfcTagType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcTagType")
extern class NfcTagType {
    /**
     * NfcTagType None
     */
    @:native("NfcTagType_None")
    extern public static var NfcTagType_None(default, never):Int;

    /**
     * ISO14443A RW. Topaz
     */
    @:native("NfcTagType_Type1")
    extern public static var NfcTagType_Type1(default, never):Int;

    /**
     * ISO14443A RW. Ultralight, NTAGX, ST25TN
     */
    @:native("NfcTagType_Type2")
    extern public static var NfcTagType_Type2(default, never):Int;

    /**
     * ISO14443A RW/RO. Sony FeliCa
     */
    @:native("NfcTagType_Type3")
    extern public static var NfcTagType_Type3(default, never):Int;

    /**
     * ISO14443A RW/RO. DESFire
     */
    @:native("NfcTagType_Type4A")
    extern public static var NfcTagType_Type4A(default, never):Int;

    /**
     * ISO14443B RW/RO. DESFire
     */
    @:native("NfcTagType_Type4B")
    extern public static var NfcTagType_Type4B(default, never):Int;

    /**
     * ISO15693 RW/RO. SLI, SLIX, ST25TV
     */
    @:native("NfcTagType_Type5")
    extern public static var NfcTagType_Type5(default, never):Int;

    /**
     * Mifare clasic. Skylanders
     */
    @:native("NfcTagType_Mifare")
    extern public static var NfcTagType_Mifare(default, never):Int;

    /**
     * NfcTagType All
     */
    @:native("NfcTagType_All")
    extern public static var NfcTagType_All(default, never):Int;
}

/**
 * NfcMifareCommand structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcMifareCommand")
extern class NfcMifareCommand {
    /**
     * NfcMifareCommand Read
     */
    @:native("NfcMifareCommand_Read")
    extern public static var NfcMifareCommand_Read(default, never):Int;

    /**
     * NfcMifareCommand AuthA
     */
    @:native("NfcMifareCommand_AuthA")
    extern public static var NfcMifareCommand_AuthA(default, never):Int;

    /**
     * NfcMifareCommand AuthB
     */
    @:native("NfcMifareCommand_AuthB")
    extern public static var NfcMifareCommand_AuthB(default, never):Int;

    /**
     * NfcMifareCommand Write
     */
    @:native("NfcMifareCommand_Write")
    extern public static var NfcMifareCommand_Write(default, never):Int;

    /**
     * NfcMifareCommand Transfer
     */
    @:native("NfcMifareCommand_Transfer")
    extern public static var NfcMifareCommand_Transfer(default, never):Int;

    /**
     * NfcMifareCommand Decrement
     */
    @:native("NfcMifareCommand_Decrement")
    extern public static var NfcMifareCommand_Decrement(default, never):Int;

    /**
     * NfcMifareCommand Increment
     */
    @:native("NfcMifareCommand_Increment")
    extern public static var NfcMifareCommand_Increment(default, never):Int;

    /**
     * NfcMifareCommand Store
     */
    @:native("NfcMifareCommand_Store")
    extern public static var NfcMifareCommand_Store(default, never):Int;
}

/**
 * NfpAmiiboFlag structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpAmiiboFlag")
extern class NfpAmiiboFlag {
    /**
     * Initialized in system settings.
     */
    @:native("NfpAmiiboFlag_Valid")
    extern public static var NfpAmiiboFlag_Valid(default, never):Int;

    /**
     * Application area exists.
     */
    @:native("NfpAmiiboFlag_ApplicationAreaExists")
    extern public static var NfpAmiiboFlag_ApplicationAreaExists(default, never):Int;
}

/**
 * NfpBreakType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpBreakType")
extern class NfpBreakType {
    /**
     * NfpBreakType Flush
     */
    @:native("NfpBreakType_Flush")
    extern public static var NfpBreakType_Flush(default, never):Int;

    /**
     * NfpBreakType Break1
     */
    @:native("NfpBreakType_Break1")
    extern public static var NfpBreakType_Break1(default, never):Int;

    /**
     * NfpBreakType Break2
     */
    @:native("NfpBreakType_Break2")
    extern public static var NfpBreakType_Break2(default, never):Int;
}

/**
 * NfcTagUid structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcTagUid")
@:structAccess
extern class NfcTagUid {
    /**
     * UUID.
     */
    @:native("uid") extern public var uid:RawPointer<UInt8>;
    @:native("uid_length") extern public var uid_length:UInt8;
    @:native("reserved") extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfpDate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfpDate")
@:structAccess
extern class NfpDate {
    /**
     * year
     */
    @:native("year")
    extern public var year:UInt16;

    /**
     * month
     */
    @:native("month")
    extern public var month:UInt8;

    /**
     * day
     */
    @:native("day")
    extern public var day:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NfcSectorKey structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NfcSectorKey")
@:structAccess
extern class NfcSectorKey {
    /**
     * mifare_command
     */
    @:native("mifare_command")
    extern public var mifare_command:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unknown")
    extern public var unknown:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved1")
    extern public var reserved1:RawPointer<UInt8>;
    @:native("sector_key")
    extern public var sector_key:RawPointer<UInt8>;

    /**
     * Padding / reserved space.
     */
    @:native("reserved2")
    extern public var reserved2:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author averne
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Nfc {
    /**
     * Initialize nfp:*.
     *
     * @param service_type
     *
     * @return ResultType
     */
    @:native("nfpInitialize")
    extern public static function nfpInitialize(service_type:Int):ResultType;

    /**
     * Exit nfp:*.
     */
    @:native("nfpExit")
    extern public static function nfpExit():Void;

    /**
     * Initialize nfc:*.
     *
     * @param service_type
     *
     * @return ResultType
     */
    @:native("nfcInitialize")
    extern public static function nfcInitialize(service_type:Int):ResultType;

    /**
     * Exit nfc:*.
     */
    @:native("nfcExit")
    extern public static function nfcExit():Void;

    /**
     * Initialize nfc:mf:u.
     *
     * @return ResultType
     */
    @:native("nfcMfInitialize")
    extern public static function nfcMfInitialize():ResultType;

    /**
     * Exit nfc:mf:u.
     */
    @:native("nfcMfExit")
    extern public static function nfcMfExit():Void;

    /**
     * Gets the Service object for the actual nfp:* service session.
     *
     * @return Pointer<Service>
     */
    @:native("nfpGetServiceSession")
    extern public static function nfpGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for the interface from nfp:*.
     *
     * @return Pointer<Service>
     */
    @:native("nfpGetServiceSession_Interface")
    extern public static function nfpGetServiceSession_Interface():Pointer<Service>;

    /**
     * Gets the Service object for the actual nfc:* service session.
     *
     * @return Pointer<Service>
     */
    @:native("nfcGetServiceSession")
    extern public static function nfcGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for the interface from nfc:*.
     *
     * @return Pointer<Service>
     */
    @:native("nfcGetServiceSession_Interface")
    extern public static function nfcGetServiceSession_Interface():Pointer<Service>;

    /**
     * Gets the Service object for the actual nfc:mf:u service session.
     *
     * @return Pointer<Service>
     */
    @:native("nfcMfGetServiceSession")
    extern public static function nfcMfGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for the interface from nfc:mf:u.
     *
     * @return Pointer<Service>
     */
    @:native("nfcMfGetServiceSession_Interface")
    extern public static function nfcMfGetServiceSession_Interface():Pointer<Service>;

    /**
     * @param total_out
     * @param out
     * @param count
     *
     * @return ResultType
     */
    @:native("nfpListDevices")
    extern public static function nfpListDevices(total_out:Pointer<Int32>, out:Pointer<NfcDeviceHandle>, count:Int32):ResultType;

    /**
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfpStartDetection")
    extern public static function nfpStartDetection(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfpStopDetection")
    extern public static function nfpStopDetection(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * @param handle
     * @param device_type
     * @param mount_target
     *
     * @return ResultType
     */
    @:native("nfpMount")
    extern public static function nfpMount(handle:ConstPointer<NfcDeviceHandle>, device_type:Int, mount_target:Int):ResultType;

    /**
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfpUnmount")
    extern public static function nfpUnmount(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param total_out
     * @param out
     * @param count
     *
     * @return ResultType
     */
    @:native("nfcListDevices")
    extern public static function nfcListDevices(total_out:Pointer<Int32>, out:Pointer<NfcDeviceHandle>, count:Int32):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     * @param protocol
     *
     * @return ResultType
     */
    @:native("nfcStartDetection")
    extern public static function nfcStartDetection(handle:ConstPointer<NfcDeviceHandle>, protocol:Int):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfcStopDetection")
    extern public static function nfcStopDetection(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * @param total_out
     * @param out
     * @param count
     *
     * @return ResultType
     */
    @:native("nfcMfListDevices")
    extern public static function nfcMfListDevices(total_out:Pointer<Int32>, out:Pointer<NfcDeviceHandle>, count:Int32):ResultType;

    /**
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfcMfStartDetection")
    extern public static function nfcMfStartDetection(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfcMfStopDetection")
    extern public static function nfcMfStopDetection(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * Not available with ::NfpServiceType_System.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param app_id
     *
     * @return ResultType
     */
    @:native("nfpOpenApplicationArea")
    extern public static function nfpOpenApplicationArea(handle:ConstPointer<NfcDeviceHandle>, app_id:UInt32):ResultType;

    /**
     * Not available with ::NfpServiceType_System.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram, and the application area to be
     * opened.
     *
     * @param handle
     * @param buf
     * @param buf_size
     * @param out_size
     *
     * @return ResultType
     */
    @:native("nfpGetApplicationArea")
    extern public static function nfpGetApplicationArea(handle:ConstPointer<NfcDeviceHandle>, buf:CppVoid, buf_size:SizeT, out_size:Pointer<UInt32>):ResultType;

    /**
     * Not available with ::NfpServiceType_System.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram, and the application area to be
     * opened.
     *
     * @param handle
     * @param buf
     * @param buf_size
     *
     * @return ResultType
     */
    @:native("nfpSetApplicationArea")
    extern public static function nfpSetApplicationArea(handle:ConstPointer<NfcDeviceHandle>, buf:ConstPointer<CppVoid>, buf_size:SizeT):ResultType;

    /**
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfpFlush")
    extern public static function nfpFlush(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfpRestore")
    extern public static function nfpRestore(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * Not available with ::NfpServiceType_System.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param app_id
     * @param buf
     * @param buf_size
     *
     * @return ResultType
     */
    @:native("nfpCreateApplicationArea")
    extern public static function nfpCreateApplicationArea(handle:ConstPointer<NfcDeviceHandle>, app_id:UInt32, buf:ConstPointer<CppVoid>, buf_size:SizeT):ResultType;

    /**
     * Not available with ::NfpServiceType_System.
     * Only available with [3.0.0+].
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram, and the application area to be
     * opened.
     *
     * @param handle
     * @param app_id
     * @param buf
     * @param buf_size
     *
     * @return ResultType
     */
    @:native("nfpRecreateApplicationArea")
    extern public static function nfpRecreateApplicationArea(handle:ConstPointer<NfcDeviceHandle>, app_id:UInt32, buf:ConstPointer<CppVoid>, buf_size:SizeT):ResultType;

    /**
     * Not available with ::NfpServiceType_System.
     *
     * @param handle
     * @param out_app_area_size
     *
     * @return ResultType
     */
    @:native("nfpGetApplicationAreaSize")
    extern public static function nfpGetApplicationAreaSize(handle:ConstPointer<NfcDeviceHandle>, out_app_area_size:Pointer<UInt32>):ResultType;

    /**
     * Not available with ::NfpServiceType_User.
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfpDeleteApplicationArea")
    extern public static function nfpDeleteApplicationArea(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * Not available with ::NfpServiceType_User.
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpExistsApplicationArea")
    extern public static function nfpExistsApplicationArea(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<Bool>):ResultType;

    /**
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetTagInfo")
    extern public static function nfpGetTagInfo(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfpTagInfo>):ResultType;

    /**
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetRegisterInfo")
    extern public static function nfpGetRegisterInfo(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfpRegisterInfo>):ResultType;

    /**
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetCommonInfo")
    extern public static function nfpGetCommonInfo(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfpCommonInfo>):ResultType;

    /**
     * Requires the amiibo to be mounted with ::NfpMountTarget_Rom.
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetModelInfo")
    extern public static function nfpGetModelInfo(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfpModelInfo>):ResultType;

    /**
     * Not available with ::NfpServiceType_User.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetAdminInfo")
    extern public static function nfpGetAdminInfo(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfpAdminInfo>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfcGetTagInfo")
    extern public static function nfcGetTagInfo(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfcTagInfo>):ResultType;

    /**
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfcMfGetTagInfo")
    extern public static function nfcMfGetTagInfo(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfcTagInfo>):ResultType;

    /**
     * Returned event will have autoclear off.
     *
     * @param handle
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nfpAttachActivateEvent")
    extern public static function nfpAttachActivateEvent(handle:ConstPointer<NfcDeviceHandle>, out_event:Pointer<Event>):ResultType;

    /**
     * Returned event will have autoclear off.
     *
     * @param handle
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nfpAttachDeactivateEvent")
    extern public static function nfpAttachDeactivateEvent(handle:ConstPointer<NfcDeviceHandle>, out_event:Pointer<Event>):ResultType;

    /**
     * Returned event will have autoclear off.
     * Only available with [4.0.0+].
     *
     * @param handle
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nfcAttachActivateEvent")
    extern public static function nfcAttachActivateEvent(handle:ConstPointer<NfcDeviceHandle>, out_event:Pointer<Event>):ResultType;

    /**
     * Returned event will have autoclear off.
     * Only available with [4.0.0+].
     *
     * @param handle
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nfcAttachDeactivateEvent")
    extern public static function nfcAttachDeactivateEvent(handle:ConstPointer<NfcDeviceHandle>, out_event:Pointer<Event>):ResultType;

    /**
     * Returned event will have autoclear off.
     *
     * @param handle
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nfcMfAttachActivateEvent")
    extern public static function nfcMfAttachActivateEvent(handle:ConstPointer<NfcDeviceHandle>, out_event:Pointer<Event>):ResultType;

    /**
     * Returned event will have autoclear off.
     *
     * @param handle
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nfcMfAttachDeactivateEvent")
    extern public static function nfcMfAttachDeactivateEvent(handle:ConstPointer<NfcDeviceHandle>, out_event:Pointer<Event>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetState")
    extern public static function nfpGetState(out:Pointer<NfcState>):ResultType;

    /**
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetDeviceState")
    extern public static function nfpGetDeviceState(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfpDeviceState>):ResultType;

    /**
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetNpadId")
    extern public static function nfpGetNpadId(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<UInt32>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("nfcGetState")
    extern public static function nfcGetState(out:Pointer<NfcState>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfcGetDeviceState")
    extern public static function nfcGetDeviceState(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfcDeviceState>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfcGetNpadId")
    extern public static function nfcGetNpadId(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<UInt32>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("nfcMfGetState")
    extern public static function nfcMfGetState(out:Pointer<NfcState>):ResultType;

    /**
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfcMfGetDeviceState")
    extern public static function nfcMfGetDeviceState(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfcMifareDeviceState>):ResultType;

    /**
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfcMfGetNpadId")
    extern public static function nfcMfGetNpadId(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<UInt32>):ResultType;

    /**
     * Returned event will have autoclear on.
     * Only available with [3.0.0+].
     *
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nfpAttachAvailabilityChangeEvent")
    extern public static function nfpAttachAvailabilityChangeEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Returned event will have autoclear on.
     * Only available with [4.0.0+].
     *
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nfcAttachAvailabilityChangeEvent")
    extern public static function nfcAttachAvailabilityChangeEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Returned event will have autoclear on.
     *
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nfcMfAttachAvailabilityChangeEvent")
    extern public static function nfcMfAttachAvailabilityChangeEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Not available with ::NfpServiceType_User.
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfpFormat")
    extern public static function nfpFormat(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * Not available with ::NfpServiceType_User.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetRegisterInfoPrivate")
    extern public static function nfpGetRegisterInfoPrivate(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfpRegisterInfoPrivate>):ResultType;

    /**
     * Not available with ::NfpServiceType_User.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param register_info_private
     *
     * @return ResultType
     */
    @:native("nfpSetRegisterInfoPrivate")
    extern public static function nfpSetRegisterInfoPrivate(handle:ConstPointer<NfcDeviceHandle>, register_info_private:ConstPointer<NfpRegisterInfoPrivate>):ResultType;

    /**
     * Not available with ::NfpServiceType_User.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfpDeleteRegisterInfo")
    extern public static function nfpDeleteRegisterInfo(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * Only available with ::NfpServiceType_Debug.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("nfpGetAll")
    extern public static function nfpGetAll(handle:ConstPointer<NfcDeviceHandle>, out:Pointer<NfpData>):ResultType;

    /**
     * Only available with ::NfpServiceType_Debug.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param nfp_data
     *
     * @return ResultType
     */
    @:native("nfpSetAll")
    extern public static function nfpSetAll(handle:ConstPointer<NfcDeviceHandle>, nfp_data:ConstPointer<NfpData>):ResultType;

    /**
     * Only available with ::NfpServiceType_Debug.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfpFlushDebug")
    extern public static function nfpFlushDebug(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * Only available with ::NfpServiceType_Debug.
     * Requires the amiibo to be mounted with ::NfpMountTarget_Ram.
     *
     * @param handle
     * @param break_type
     *
     * @return ResultType
     */
    @:native("nfpBreakTag")
    extern public static function nfpBreakTag(handle:ConstPointer<NfcDeviceHandle>, break_type:Int):ResultType;

    /**
     * Only available with ::NfpServiceType_Debug.
     *
     * @param handle
     * @param out_buf
     * @param buf_size
     * @param out_size
     *
     * @return ResultType
     */
    @:native("nfpReadBackupData")
    extern public static function nfpReadBackupData(handle:ConstPointer<NfcDeviceHandle>, out_buf:CppVoid, buf_size:SizeT, out_size:Pointer<UInt32>):ResultType;

    /**
     * Only available with ::NfpServiceType_Debug.
     *
     * @param handle
     * @param buf
     * @param buf_size
     *
     * @return ResultType
     */
    @:native("nfpWriteBackupData")
    extern public static function nfpWriteBackupData(handle:ConstPointer<NfcDeviceHandle>, buf:ConstPointer<CppVoid>, buf_size:SizeT):ResultType;

    /**
     * Only available with ::NfpServiceType_Debug.
     *
     * @param handle
     * @param write_type
     * @param buf
     * @param buf_size
     *
     * @return ResultType
     */
    @:native("nfpWriteNtf")
    extern public static function nfpWriteNtf(handle:ConstPointer<NfcDeviceHandle>, write_type:UInt32, buf:ConstPointer<CppVoid>, buf_size:SizeT):ResultType;

    /**
     * This uses nfc:*.
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("nfcIsNfcEnabled")
    extern public static function nfcIsNfcEnabled(out:Pointer<Bool>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     * @param out_block_data
     * @param read_block_parameter
     * @param count
     *
     * @return ResultType
     */
    @:native("nfcReadMifare")
    extern public static function nfcReadMifare(handle:ConstPointer<NfcDeviceHandle>, out_block_data:Pointer<NfcMifareReadBlockData>, read_block_parameter:ConstPointer<NfcMifareReadBlockParameter>, count:Int32):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     * @param write_block_parameter
     * @param count
     *
     * @return ResultType
     */
    @:native("nfcWriteMifare")
    extern public static function nfcWriteMifare(handle:ConstPointer<NfcDeviceHandle>, write_block_parameter:ConstPointer<NfcMifareWriteBlockParameter>, count:Int32):ResultType;

    /**
     * @param handle
     * @param out_block_data
     * @param read_block_parameter
     * @param count
     *
     * @return ResultType
     */
    @:native("nfcMfReadMifare")
    extern public static function nfcMfReadMifare(handle:ConstPointer<NfcDeviceHandle>, out_block_data:Pointer<NfcMifareReadBlockData>, read_block_parameter:ConstPointer<NfcMifareReadBlockParameter>, count:Int32):ResultType;

    /**
     * @param handle
     * @param write_block_parameter
     * @param count
     *
     * @return ResultType
     */
    @:native("nfcMfWriteMifare")
    extern public static function nfcMfWriteMifare(handle:ConstPointer<NfcDeviceHandle>, write_block_parameter:ConstPointer<NfcMifareWriteBlockParameter>, count:Int32):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     * @param timeout
     * @param cmd_buf
     * @param cmd_buf_size
     * @param reply_buf
     * @param reply_buf_size
     * @param out_size
     *
     * @return ResultType
     */
    @:native("nfcSendCommandByPassThrough")
    extern public static function nfcSendCommandByPassThrough(handle:ConstPointer<NfcDeviceHandle>, timeout:UInt64, cmd_buf:ConstPointer<CppVoid>, cmd_buf_size:SizeT, reply_buf:CppVoid, reply_buf_size:SizeT, out_size:Pointer<UInt64>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfcKeepPassThroughSession")
    extern public static function nfcKeepPassThroughSession(handle:ConstPointer<NfcDeviceHandle>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param handle
     *
     * @return ResultType
     */
    @:native("nfcReleasePassThroughSession")
    extern public static function nfcReleasePassThroughSession(handle:ConstPointer<NfcDeviceHandle>):ResultType;
}
