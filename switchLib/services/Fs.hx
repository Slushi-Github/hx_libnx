// fs.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.Types;
import switchLib.sf.Service;
import switchLib.services.Acc;
import switchLib.kernel.Event;
import switchLib.services.Ncm;

/**
 * FsRightsId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsRightsId")
@:structAccess
extern class FsRightsId {
    /**
     * c
     */
    @:native("c")
    extern public var c:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsFileSystem structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsFileSystem")
@:structAccess
extern class FsFileSystem {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsFile structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsFile")
@:structAccess
extern class FsFile {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsDir structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsDir")
@:structAccess
extern class FsDir {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsStorage structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsStorage")
@:structAccess
extern class FsStorage {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsSaveDataInfoReader structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataInfoReader")
@:structAccess
extern class FsSaveDataInfoReader {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsEventNotifier")
@:structAccess
extern class FsEventNotifier {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsDeviceOperator structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsDeviceOperator")
@:structAccess
extern class FsDeviceOperator {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Directory entry.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsDirectoryEntry")
@:structAccess
extern class FsDirectoryEntry {
    /**
     * Entry name.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * See FsDirEntryType.
     */
    @:native("type")
    extern public var type:Int8;

    /**
     * ?
     */
    @:native("pad2")
    extern public var pad2:RawPointer<UInt8>;

    /**
     * File size.
     */
    @:native("file_size")
    extern public var file_size:Int64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SaveDataAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataAttribute")
@:structAccess
extern class FsSaveDataAttribute {
    /**
     * ApplicationId of the savedata to access when accessing other programs' savedata via SaveData,
     * otherwise FS_SAVEDATA_CURRENT_APPLICATIONID.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * AccountUid for the user-specific savedata to access, otherwise 0 for common savedata.
     *
     * @see switchLib.services.AccountUid
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * SystemSaveDataId, 0 for ::FsSaveDataType_Account.
     */
    @:native("system_save_data_id")
    extern public var system_save_data_id:UInt64;

    /**
     * FsSaveDataType
     *
     * @see switchLib.services.FsSaveDataType
     */
    @:native("save_data_type")
    extern public var save_data_type:UInt8;

    /**
     * FsSaveDataRank
     *
     * @see switchLib.services.FsSaveDataRank
     */
    @:native("save_data_rank")
    extern public var save_data_rank:UInt8;

    /**
     * SaveDataIndex
     */
    @:native("save_data_index")
    extern public var save_data_index:UInt16;

    /**
     * Padding.
     */
    @:native("pad_x24")
    extern public var pad_x24:UInt32;

    /**
     * 0 for ::FsSaveDataType_System/::FsSaveDataType_Account.
     */
    @:native("unk_x28")
    extern public var unk_x28:UInt64;

    /**
     * 0 for ::FsSaveDataType_System/::FsSaveDataType_Account.
     */
    @:native("unk_x30")
    extern public var unk_x30:UInt64;

    /**
     * 0 for ::FsSaveDataType_System/::FsSaveDataType_Account.
     */
    @:native("unk_x38")
    extern public var unk_x38:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SaveDataExtraData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataExtraData")
@:structAccess
extern class FsSaveDataExtraData {
    /**
     * FsSaveDataAttribute
     *
     * @see switchLib.services.FsSaveDataAttribute
     */
    @:native("attr")
    extern public var attr:FsSaveDataAttribute;

    /**
     * ProgramId of the owner of this save data. 0 for ::FsSaveDataType_System.
     */
    @:native("owner_id")
    extern public var owner_id:UInt64;

    /**
     * POSIX timestamp.
     */
    @:native("timestamp")
    extern public var timestamp:UInt64;

    /**
     * FsSaveDataFlags
     *
     * @see switchLib.services.FsSaveDataFlags
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * Normally 0. Possibly unused?
     */
    @:native("unk_x54")
    extern public var unk_x54:UInt32;

    /**
     * Usable save data size.
     */
    @:native("data_size")
    extern public var data_size:Int64;

    /**
     * Journal size of the save data.
     */
    @:native("journal_size")
    extern public var journal_size:Int64;

    /**
     * Id of the latest commit.
     */
    @:native("commit_id")
    extern public var commit_id:UInt64;

    /**
     * Uninitialized.
     */
    @:native("unused")
    extern public var unused:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SaveDataMetaInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataMetaInfo")
@:structAccess
extern class FsSaveDataMetaInfo {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * FsSaveDataMetaType
     *
     * @see switchLib.services.FsSaveDataMetaType
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SaveDataCreationInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataCreationInfo")
@:structAccess
extern class FsSaveDataCreationInfo {
    /**
     * Size of the save data.
     */
    @:native("save_data_size")
    extern public var save_data_size:Int64;

    /**
     * Journal size of the save data.
     */
    @:native("journal_size")
    extern public var journal_size:Int64;

    /**
     * AvailableSize
     */
    @:native("available_size")
    extern public var available_size:UInt64;

    /**
     * ProgramId of the owner of this save data. 0 for ::FsSaveDataType_System.
     */
    @:native("owner_id")
    extern public var owner_id:UInt64;

    /**
     * FsSaveDataFlags
     *
     * @see switchLib.services.FsSaveDataFlags
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * FsSaveDataSpaceId
     *
     * @see switchLib.services.FsSaveDataSpaceId
     */
    @:native("save_data_space_id")
    extern public var save_data_space_id:UInt8;

    /**
     * 0 for ::FsSaveDataType_System.
     */
    @:native("unk")
    extern public var unk:UInt8;

    /**
     * Uninitialized for ::FsSaveDataType_System.
     */
    @:native("padding")
    extern public var padding:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SaveDataInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataInfo")
@:structAccess
extern class FsSaveDataInfo {
    /**
     * SaveDataId
     */
    @:native("save_data_id")
    extern public var save_data_id:UInt64;

    /**
     * FsSaveDataSpaceId
     *
     * @see switchLib.services.FsSaveDataSpaceId
     */
    @:native("save_data_space_id")
    extern public var save_data_space_id:UInt8;

    /**
     * FsSaveDataType
     *
     * @see switchLib.services.FsSaveDataType
     */
    @:native("save_data_type")
    extern public var save_data_type:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * FsSave::userID
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * FsSaveDataAttribute::system_save_data_id
     */
    @:native("system_save_data_id")
    extern public var system_save_data_id:UInt64;

    /**
     * ApplicationId for ::FsSaveDataType_Account.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Raw saveimage size.
     */
    @:native("size")
    extern public var size:UInt64;

    /**
     * SaveDataIndex
     */
    @:native("save_data_index")
    extern public var save_data_index:UInt16;

    /**
     * FsSaveDataRank
     *
     * @see switchLib.services.FsSaveDataRank
     */
    @:native("save_data_rank")
    extern public var save_data_rank:UInt8;

    /**
     * Unknown. Usually zeros?
     */
    @:native("unk_x3b")
    extern public var unk_x3b:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SaveDataFilter
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataFilter")
@:structAccess
extern class FsSaveDataFilter {
    /**
     * Filter by FsSaveDataAttribute::application_id
     *
     * @see switchLib.services.FsSaveDataAttribute
     */
    @:native("filter_by_application_id")
    extern public var filter_by_application_id:Bool;

    /**
     * Filter by FsSaveDataAttribute::save_data_type
     *
     * @see switchLib.services.FsSaveDataAttribute
     */
    @:native("filter_by_save_data_type")
    extern public var filter_by_save_data_type:Bool;

    /**
     * Filter by FsSaveDataAttribute::uid
     *
     * @see switchLib.services.FsSaveDataAttribute
     */
    @:native("filter_by_user_id")
    extern public var filter_by_user_id:Bool;

    /**
     * Filter by FsSaveDataAttribute::system_save_data_id
     *
     * @see switchLib.services.FsSaveDataAttribute
     */
    @:native("filter_by_system_save_data_id")
    extern public var filter_by_system_save_data_id:Bool;

    /**
     * Filter by FsSaveDataAttribute::save_data_index
     *
     * @see switchLib.services.FsSaveDataAttribute
     */
    @:native("filter_by_index")
    extern public var filter_by_index:Bool;

    /**
     * FsSaveDataRank
     *
     * @see switchLib.services.FsSaveDataRank
     */
    @:native("save_data_rank")
    extern public var save_data_rank:UInt8;

    /**
     * Padding
     */
    @:native("padding")
    extern public var padding:RawPointer<UInt8>;

    /**
     * FsSaveDataAttribute
     *
     * @see switchLib.services.FsSaveDataAttribute
     */
    @:native("attr")
    extern public var attr:FsSaveDataAttribute;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsTimeStampRaw structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsTimeStampRaw")
@:structAccess
extern class FsTimeStampRaw {
    /**
     * POSIX timestamp.
     */
    @:native("created")
    extern public var created:UInt64;

    /**
     * POSIX timestamp.
     */
    @:native("modified")
    extern public var modified:UInt64;

    /**
     * POSIX timestamp.
     */
    @:native("accessed")
    extern public var accessed:UInt64;

    /**
     * 0x1 when the timestamps are set.
     */
    @:native("is_valid")
    extern public var is_valid:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("padding")
    extern public var padding:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This is nn::fssystem::ArchiveMacKey. Used by setsysGetThemeKey and setsysSetThemeKey. Does not
 * appear to be in use elsewhere.
 *
 * @see switchLib.services.Set.setsysGetThemeKey
 * @see switchLib.services.Set.setsysSetThemeKey
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsArchiveMacKey")
@:structAccess
extern class FsArchiveMacKey {
    /**
     * key
     */
    @:native("key")
    extern public var key:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Returned by fsFsGetEntryType.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsDirEntryType")
extern class FsDirEntryType {
    /**
     * Entry is a directory.
     */
    @:native("FsDirEntryType_Dir")
    extern public static var FsDirEntryType_Dir(default, never):Int;

    /**
     * Entry is a file.
     */
    @:native("FsDirEntryType_File")
    extern public static var FsDirEntryType_File(default, never):Int;
}

/**
 * For use with fsFsOpenFile.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsOpenMode")
extern class FsOpenMode {
    /**
     * Open for reading.
     */
    @:native("FsOpenMode_Read")
    extern public static var FsOpenMode_Read(default, never):Int;

    /**
     * Open for writing.
     */
    @:native("FsOpenMode_Write")
    extern public static var FsOpenMode_Write(default, never):Int;

    /**
     * Append file.
     */
    @:native("FsOpenMode_Append")
    extern public static var FsOpenMode_Append(default, never):Int;
}

/**
 * For use with fsFsCreateFile.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsCreateOption")
extern class FsCreateOption {
    /**
     * Creates a ConcatenationFile (dir with archive bit) instead of file.
     */
    @:native("FsCreateOption_BigFile")
    extern public static var FsCreateOption_BigFile(default, never):Int;
}

/**
 * For use with fsFsOpenDirectory.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsDirOpenMode")
extern class FsDirOpenMode {
    /**
     * Enable reading directory entries.
     */
    @:native("FsDirOpenMode_ReadDirs")
    extern public static var FsDirOpenMode_ReadDirs(default, never):Int;

    /**
     * Enable reading file entries.
     */
    @:native("FsDirOpenMode_ReadFiles")
    extern public static var FsDirOpenMode_ReadFiles(default, never):Int;

    /**
     * Causes result entries to not contain filesize information (always 0).
     */
    @:native("FsDirOpenMode_NoFileSize")
    extern public static var FsDirOpenMode_NoFileSize(default, never):Int;
}

/**
 * For use with fsFileRead.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsReadOption")
extern class FsReadOption {
    /**
     * No option.
     */
    @:native("FsReadOption_None")
    extern public static var FsReadOption_None(default, never):Int;
}

/**
 * For use with fsFileWrite.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsWriteOption")
extern class FsWriteOption {
    /**
     * No option.
     */
    @:native("FsWriteOption_None")
    extern public static var FsWriteOption_None(default, never):Int;

    /**
     * Forces a flush after write.
     */
    @:native("FsWriteOption_Flush")
    extern public static var FsWriteOption_Flush(default, never):Int;
}

/**
 * FsContentStorageId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsContentStorageId")
extern class FsContentStorageId {
    /**
     * System
     */
    @:native("FsContentStorageId_System")
    extern public static var FsContentStorageId_System(default, never):Int;

    /**
     * User
     */
    @:native("FsContentStorageId_User")
    extern public static var FsContentStorageId_User(default, never):Int;

    /**
     * SdCard
     */
    @:native("FsContentStorageId_SdCard")
    extern public static var FsContentStorageId_SdCard(default, never):Int;

    /**
     * [16.0.0+] System0
     */
    @:native("FsContentStorageId_System0")
    extern public static var FsContentStorageId_System0(default, never):Int;
}

/**
 * FsCustomStorageId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsCustomStorageId")
extern class FsCustomStorageId {
    /**
     * FsCustomStorageId System
     */
    @:native("FsCustomStorageId_System")
    extern public static var FsCustomStorageId_System(default, never):Int;
    @:native("FsCustomStorageId_SdCard")
    extern public static var FsCustomStorageId_SdCard(default, never):Int;
}

/**
 * ImageDirectoryId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsImageDirectoryId")
extern class FsImageDirectoryId {
    /**
     * FsImageDirectoryId Nand
     */
    @:native("FsImageDirectoryId_Nand")
    extern public static var FsImageDirectoryId_Nand(default, never):Int;

    /**
     * FsImageDirectoryId Sd
     */
    @:native("FsImageDirectoryId_Sd")
    extern public static var FsImageDirectoryId_Sd(default, never):Int;
}

/**
 * SaveDataSpaceId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataSpaceId")
extern class FsSaveDataSpaceId {
    /**
     * System
     */
    @:native("FsSaveDataSpaceId_System")
    extern public static var FsSaveDataSpaceId_System(default, never):Int;

    /**
     * User
     */
    @:native("FsSaveDataSpaceId_User")
    extern public static var FsSaveDataSpaceId_User(default, never):Int;

    /**
     * SdSystem
     */
    @:native("FsSaveDataSpaceId_SdSystem")
    extern public static var FsSaveDataSpaceId_SdSystem(default, never):Int;

    /**
     * [3.0.0+] Temporary
     */
    @:native("FsSaveDataSpaceId_Temporary")
    extern public static var FsSaveDataSpaceId_Temporary(default, never):Int;

    /**
     * [4.0.0+] SdUser
     */
    @:native("FsSaveDataSpaceId_SdUser")
    extern public static var FsSaveDataSpaceId_SdUser(default, never):Int;

    /**
     * [3.0.0+] ProperSystem
     */
    @:native("FsSaveDataSpaceId_ProperSystem")
    extern public static var FsSaveDataSpaceId_ProperSystem(default, never):Int;

    /**
     * [3.0.0+] SafeMode
     */
    @:native("FsSaveDataSpaceId_SafeMode")
    extern public static var FsSaveDataSpaceId_SafeMode(default, never):Int;

    /**
     * Pseudo value for fsOpenSaveDataInfoReader().
     */
    @:native("FsSaveDataSpaceId_All")
    extern public static var FsSaveDataSpaceId_All(default, never):Int;
}

/**
 * SaveDataType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataType")
extern class FsSaveDataType {
    /**
     * System
     */
    @:native("FsSaveDataType_System")
    extern public static var FsSaveDataType_System(default, never):Int;

    /**
     * Account
     */
    @:native("FsSaveDataType_Account")
    extern public static var FsSaveDataType_Account(default, never):Int;

    /**
     * Bcat
     */
    @:native("FsSaveDataType_Bcat")
    extern public static var FsSaveDataType_Bcat(default, never):Int;

    /**
     * Device
     */
    @:native("FsSaveDataType_Device")
    extern public static var FsSaveDataType_Device(default, never):Int;

    /**
     * [3.0.0+] Temporary
     */
    @:native("FsSaveDataType_Temporary")
    extern public static var FsSaveDataType_Temporary(default, never):Int;

    /**
     * [3.0.0+] Cache
     */
    @:native("FsSaveDataType_Cache")
    extern public static var FsSaveDataType_Cache(default, never):Int;

    /**
     * [4.0.0+] SystemBcat
     */
    @:native("FsSaveDataType_SystemBcat")
    extern public static var FsSaveDataType_SystemBcat(default, never):Int;
}

/**
 * SaveDataRank
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataRank")
extern class FsSaveDataRank {
    /**
     * Primary
     */
    @:native("FsSaveDataRank_Primary")
    extern public static var FsSaveDataRank_Primary(default, never):Int;

    /**
     * Secondary
     */
    @:native("FsSaveDataRank_Secondary")
    extern public static var FsSaveDataRank_Secondary(default, never):Int;
}

/**
 * SaveDataFlags
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataFlags")
extern class FsSaveDataFlags {
    /**
     * FsSaveDataFlags KeepAfterResettingSystemSaveData
     */
    @:native("FsSaveDataFlags_KeepAfterResettingSystemSaveData")
    extern public static var FsSaveDataFlags_KeepAfterResettingSystemSaveData(default, never):Int;

    /**
     * FsSaveDataFlags KeepAfterRefurbishment
     */
    @:native("FsSaveDataFlags_KeepAfterRefurbishment")
    extern public static var FsSaveDataFlags_KeepAfterRefurbishment(default, never):Int;

    /**
     * FsSaveDataFlags KeepAfterResettingSystemSaveDataWithoutUserSaveData
     */
    @:native("FsSaveDataFlags_KeepAfterResettingSystemSaveDataWithoutUserSaveData")
    extern public static var FsSaveDataFlags_KeepAfterResettingSystemSaveDataWithoutUserSaveData(default, never):Int;

    /**
     * FsSaveDataFlags NeedsSecureDelete
     */
    @:native("FsSaveDataFlags_NeedsSecureDelete")
    extern public static var FsSaveDataFlags_NeedsSecureDelete(default, never):Int;
}

/**
 * SaveDataMetaType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsSaveDataMetaType")
extern class FsSaveDataMetaType {
    /**
     * FsSaveDataMetaType None
     */
    @:native("FsSaveDataMetaType_None")
    extern public static var FsSaveDataMetaType_None(default, never):Int;

    /**
     * FsSaveDataMetaType Thumbnail
     */
    @:native("FsSaveDataMetaType_Thumbnail")
    extern public static var FsSaveDataMetaType_Thumbnail(default, never):Int;
    @:native("FsSaveDataMetaType_ExtensionContext")
    extern public static var FsSaveDataMetaType_ExtensionContext(default, never):Int;
}

/**
 * FsGameCardAttribute structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsGameCardAttribute")
extern class FsGameCardAttribute {
    /**
     * Causes the cartridge to automatically start on bootup
     */
    @:native("FsGameCardAttribute_AutoBootFlag")
    extern public static var FsGameCardAttribute_AutoBootFlag(default, never):Int;

    /**
     * Causes NS to throw an error on attempt to load the cartridge
     */
    @:native("FsGameCardAttribute_HistoryEraseFlag")
    extern public static var FsGameCardAttribute_HistoryEraseFlag(default, never):Int;

    /**
     * [4.0.0+] Indicates that this gamecard is a repair tool.
     */
    @:native("FsGameCardAttribute_RepairToolFlag")
    extern public static var FsGameCardAttribute_RepairToolFlag(default, never):Int;

    /**
     * [9.0.0+] DifferentRegionCupToTerraDeviceFlag
     */
    @:native("FsGameCardAttribute_DifferentRegionCupToTerraDeviceFlag")
    extern public static var FsGameCardAttribute_DifferentRegionCupToTerraDeviceFlag(default, never):Int;

    /**
     * [9.0.0+] DifferentRegionCupToGlobalDeviceFlag
     */
    @:native("FsGameCardAttribute_DifferentRegionCupToGlobalDeviceFlag")
    extern public static var FsGameCardAttribute_DifferentRegionCupToGlobalDeviceFlag(default, never):Int;
}

/**
 * FsGameCardPartition structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsGameCardPartition")
extern class FsGameCardPartition {
    /**
     * FsGameCardPartition Update
     */
    @:native("FsGameCardPartition_Update")
    extern public static var FsGameCardPartition_Update(default, never):Int;

    /**
     * FsGameCardPartition Normal
     */
    @:native("FsGameCardPartition_Normal")
    extern public static var FsGameCardPartition_Normal(default, never):Int;

    /**
     * FsGameCardPartition Secure
     */
    @:native("FsGameCardPartition_Secure")
    extern public static var FsGameCardPartition_Secure(default, never):Int;

    /**
     * [4.0.0+]
     */
    @:native("FsGameCardPartition_Logo")
    extern public static var FsGameCardPartition_Logo(default, never):Int;
}

/**
 * FsGameCardHandle structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsGameCardHandle")
@:structAccess
extern class FsGameCardHandle {
    /**
     * value
     */
    @:native("value")
    extern public var value:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsGameCardUpdatePartitionInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsGameCardUpdatePartitionInfo")
@:structAccess
extern class FsGameCardUpdatePartitionInfo {
    /**
     * version
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * + @oaram[in] id Player controller, must be <8.
     */
    @:native("id")
    extern public var id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsRangeInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsRangeInfo")
@:structAccess
extern class FsRangeInfo {
    /**
     * Contains bitflags describing how data is AES encrypted.
     */
    @:native("aes_ctr_key_type")
    extern public var aes_ctr_key_type:UInt32;

    /**
     * Contains bitflags describing how data is emulated.
     */
    @:native("speed_emulation_type")
    extern public var speed_emulation_type:UInt32;
    @:native("reserved")
    extern public var reserved:RawPointer<UInt32>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsOperationId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsOperationId")
extern class FsOperationId {
    /**
     * Fill range with zero for supported file/storage.
     */
    @:native("FsOperationId_Clear")
    extern public static var FsOperationId_Clear(default, never):Int;

    /**
     * Clears signature for supported file/storage.
     */
    @:native("FsOperationId_ClearSignature")
    extern public static var FsOperationId_ClearSignature(default, never):Int;

    /**
     * Invalidates cache for supported file/storage.
     */
    @:native("FsOperationId_InvalidateCache")
    extern public static var FsOperationId_InvalidateCache(default, never):Int;

    /**
     * Retrieves information on data for supported file/storage.
     */
    @:native("FsOperationId_QueryRange")
    extern public static var FsOperationId_QueryRange(default, never):Int;
}

/**
 * BisPartitionId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsBisPartitionId")
extern class FsBisPartitionId {
    /**
     * FsBisPartitionId BootPartition1Root
     */
    @:native("FsBisPartitionId_BootPartition1Root")
    extern public static var FsBisPartitionId_BootPartition1Root(default, never):Int;

    /**
     * FsBisPartitionId BootPartition2Root
     */
    @:native("FsBisPartitionId_BootPartition2Root")
    extern public static var FsBisPartitionId_BootPartition2Root(default, never):Int;

    /**
     * FsBisPartitionId UserDataRoot
     */
    @:native("FsBisPartitionId_UserDataRoot")
    extern public static var FsBisPartitionId_UserDataRoot(default, never):Int;

    /**
     * FsBisPartitionId BootConfigAndPackage2Part1
     */
    @:native("FsBisPartitionId_BootConfigAndPackage2Part1")
    extern public static var FsBisPartitionId_BootConfigAndPackage2Part1(default, never):Int;

    /**
     * FsBisPartitionId BootConfigAndPackage2Part2
     */
    @:native("FsBisPartitionId_BootConfigAndPackage2Part2")
    extern public static var FsBisPartitionId_BootConfigAndPackage2Part2(default, never):Int;

    /**
     * FsBisPartitionId BootConfigAndPackage2Part3
     */
    @:native("FsBisPartitionId_BootConfigAndPackage2Part3")
    extern public static var FsBisPartitionId_BootConfigAndPackage2Part3(default, never):Int;

    /**
     * FsBisPartitionId BootConfigAndPackage2Part4
     */
    @:native("FsBisPartitionId_BootConfigAndPackage2Part4")
    extern public static var FsBisPartitionId_BootConfigAndPackage2Part4(default, never):Int;

    /**
     * FsBisPartitionId BootConfigAndPackage2Part5
     */
    @:native("FsBisPartitionId_BootConfigAndPackage2Part5")
    extern public static var FsBisPartitionId_BootConfigAndPackage2Part5(default, never):Int;

    /**
     * FsBisPartitionId BootConfigAndPackage2Part6
     */
    @:native("FsBisPartitionId_BootConfigAndPackage2Part6")
    extern public static var FsBisPartitionId_BootConfigAndPackage2Part6(default, never):Int;

    /**
     * FsBisPartitionId CalibrationBinary
     */
    @:native("FsBisPartitionId_CalibrationBinary")
    extern public static var FsBisPartitionId_CalibrationBinary(default, never):Int;
    @:native("FsBisPartitionId_CalibrationFile")
    extern public static var FsBisPartitionId_CalibrationFile(default, never):Int;

    /**
     * FsBisPartitionId SafeMode
     */
    @:native("FsBisPartitionId_SafeMode")
    extern public static var FsBisPartitionId_SafeMode(default, never):Int;

    /**
     * FsBisPartitionId User
     */
    @:native("FsBisPartitionId_User")
    extern public static var FsBisPartitionId_User(default, never):Int;

    /**
     * FsBisPartitionId System
     */
    @:native("FsBisPartitionId_System")
    extern public static var FsBisPartitionId_System(default, never):Int;
    @:native("FsBisPartitionId_SystemProperEncryption")
    extern public static var FsBisPartitionId_SystemProperEncryption(default, never):Int;

    /**
     * FsBisPartitionId SystemProperPartition
     */
    @:native("FsBisPartitionId_SystemProperPartition")
    extern public static var FsBisPartitionId_SystemProperPartition(default, never):Int;

    /**
     * FsBisPartitionId SignedSystemPartitionOnSafeMode
     */
    @:native("FsBisPartitionId_SignedSystemPartitionOnSafeMode")
    extern public static var FsBisPartitionId_SignedSystemPartitionOnSafeMode(default, never):Int;

    /**
     * FsBisPartitionId DeviceTreeBlob
     */
    @:native("FsBisPartitionId_DeviceTreeBlob")
    extern public static var FsBisPartitionId_DeviceTreeBlob(default, never):Int;

    /**
     * FsBisPartitionId System0
     */
    @:native("FsBisPartitionId_System0")
    extern public static var FsBisPartitionId_System0(default, never):Int;
}

/**
 * FileSystemType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsFileSystemType")
extern class FsFileSystemType {
    /**
     * Logo
     */
    @:native("FsFileSystemType_Logo")
    extern public static var FsFileSystemType_Logo(default, never):Int;

    /**
     * ContentControl
     */
    @:native("FsFileSystemType_ContentControl")
    extern public static var FsFileSystemType_ContentControl(default, never):Int;

    /**
     * ContentManual
     */
    @:native("FsFileSystemType_ContentManual")
    extern public static var FsFileSystemType_ContentManual(default, never):Int;

    /**
     * ContentMeta
     */
    @:native("FsFileSystemType_ContentMeta")
    extern public static var FsFileSystemType_ContentMeta(default, never):Int;

    /**
     * ContentData
     */
    @:native("FsFileSystemType_ContentData")
    extern public static var FsFileSystemType_ContentData(default, never):Int;

    /**
     * ApplicationPackage
     */
    @:native("FsFileSystemType_ApplicationPackage")
    extern public static var FsFileSystemType_ApplicationPackage(default, never):Int;

    /**
     * [4.0.0+] RegisteredUpdate
     */
    @:native("FsFileSystemType_RegisteredUpdate")
    extern public static var FsFileSystemType_RegisteredUpdate(default, never):Int;
}

/**
 * FileSystemQueryId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsFileSystemQueryId")
extern class FsFileSystemQueryId {
    /**
     * [4.0.0+]
     */
    @:native("FsFileSystemQueryId_SetConcatenationFileAttribute")
    extern public static var FsFileSystemQueryId_SetConcatenationFileAttribute(default, never):Int;

    /**
     * [8.0.0+]
     */
    @:native("FsFileSystemQueryId_IsValidSignedSystemPartitionOnSdCard")
    extern public static var FsFileSystemQueryId_IsValidSignedSystemPartitionOnSdCard(default, never):Int;
}

/**
 * FileSystemAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsFileSystemAttribute")
@:structAccess
extern class FsFileSystemAttribute {
    /**
     * directory_name_length_max_has_value
     */
    @:native("directory_name_length_max_has_value")
    extern public var directory_name_length_max_has_value:Bool;

    /**
     * file_name_length_max_has_value
     */
    @:native("file_name_length_max_has_value")
    extern public var file_name_length_max_has_value:Bool;

    /**
     * directory_path_length_max_has_value
     */
    @:native("directory_path_length_max_has_value")
    extern public var directory_path_length_max_has_value:Bool;

    /**
     * file_path_length_max_has_value
     */
    @:native("file_path_length_max_has_value")
    extern public var file_path_length_max_has_value:Bool;

    /**
     * utf16_create_directory_path_length_max_has_value
     */
    @:native("utf16_create_directory_path_length_max_has_value")
    extern public var utf16_create_directory_path_length_max_has_value:Bool;

    /**
     * utf16_delete_directory_path_length_max_has_value
     */
    @:native("utf16_delete_directory_path_length_max_has_value")
    extern public var utf16_delete_directory_path_length_max_has_value:Bool;

    /**
     * utf16_rename_source_directory_path_length_max_has_value
     */
    @:native("utf16_rename_source_directory_path_length_max_has_value")
    extern public var utf16_rename_source_directory_path_length_max_has_value:Bool;

    /**
     * utf16_rename_destination_directory_path_length_max_has_value
     */
    @:native("utf16_rename_destination_directory_path_length_max_has_value")
    extern public var utf16_rename_destination_directory_path_length_max_has_value:Bool;

    /**
     * utf16_open_directory_path_length_max_has_value
     */
    @:native("utf16_open_directory_path_length_max_has_value")
    extern public var utf16_open_directory_path_length_max_has_value:Bool;

    /**
     * utf16_directory_name_length_max_has_value
     */
    @:native("utf16_directory_name_length_max_has_value")
    extern public var utf16_directory_name_length_max_has_value:Bool;

    /**
     * utf16_file_name_length_max_has_value
     */
    @:native("utf16_file_name_length_max_has_value")
    extern public var utf16_file_name_length_max_has_value:Bool;

    /**
     * utf16_directory_path_length_max_has_value
     */
    @:native("utf16_directory_path_length_max_has_value")
    extern public var utf16_directory_path_length_max_has_value:Bool;

    /**
     * utf16_file_path_length_max_has_value
     */
    @:native("utf16_file_path_length_max_has_value")
    extern public var utf16_file_path_length_max_has_value:Bool;

    /**
     * Padding / reserved space.
     */
    @:native("reserved1")
    extern public var reserved1:RawPointer<UInt8>;

    /**
     * directory_name_length_max
     */
    @:native("directory_name_length_max")
    extern public var directory_name_length_max:Int32;

    /**
     * file_name_length_max
     */
    @:native("file_name_length_max")
    extern public var file_name_length_max:Int32;

    /**
     * directory_path_length_max
     */
    @:native("directory_path_length_max")
    extern public var directory_path_length_max:Int32;

    /**
     * file_path_length_max
     */
    @:native("file_path_length_max")
    extern public var file_path_length_max:Int32;

    /**
     * utf16_create_directory_path_length_max
     */
    @:native("utf16_create_directory_path_length_max")
    extern public var utf16_create_directory_path_length_max:Int32;

    /**
     * utf16_delete_directory_path_length_max
     */
    @:native("utf16_delete_directory_path_length_max")
    extern public var utf16_delete_directory_path_length_max:Int32;

    /**
     * utf16_rename_source_directory_path_length_max
     */
    @:native("utf16_rename_source_directory_path_length_max")
    extern public var utf16_rename_source_directory_path_length_max:Int32;

    /**
     * utf16_rename_destination_directory_path_length_max
     */
    @:native("utf16_rename_destination_directory_path_length_max")
    extern public var utf16_rename_destination_directory_path_length_max:Int32;

    /**
     * utf16_open_directory_path_length_max
     */
    @:native("utf16_open_directory_path_length_max")
    extern public var utf16_open_directory_path_length_max:Int32;

    /**
     * utf16_directory_name_length_max
     */
    @:native("utf16_directory_name_length_max")
    extern public var utf16_directory_name_length_max:Int32;

    /**
     * utf16_file_name_length_max
     */
    @:native("utf16_file_name_length_max")
    extern public var utf16_file_name_length_max:Int32;

    /**
     * utf16_directory_path_length_max
     */
    @:native("utf16_directory_path_length_max")
    extern public var utf16_directory_path_length_max:Int32;

    /**
     * utf16_file_path_length_max
     */
    @:native("utf16_file_path_length_max")
    extern public var utf16_file_path_length_max:Int32;

    /**
     * Padding / reserved space.
     */
    @:native("reserved2")
    extern public var reserved2:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsPriority
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsPriority")
extern class FsPriority {
    /**
     * FsPriority Normal
     */
    @:native("FsPriority_Normal")
    extern public static var FsPriority_Normal(default, never):Int;

    /**
     * FsPriority Realtime
     */
    @:native("FsPriority_Realtime")
    extern public static var FsPriority_Realtime(default, never):Int;

    /**
     * FsPriority Low
     */
    @:native("FsPriority_Low")
    extern public static var FsPriority_Low(default, never):Int;

    /**
     * FsPriority Background
     */
    @:native("FsPriority_Background")
    extern public static var FsPriority_Background(default, never):Int;
}

/**
 * FsContentAttributes
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsContentAttributes")
extern class FsContentAttributes {
    @:native("FsContentAttributes_None")
    extern public static var FsContentAttributes_None(default, never):Int;

    /**
     * FsContentAttributes All
     */
    @:native("FsContentAttributes_All")
    extern public static var FsContentAttributes_All(default, never):Int;
}

/**
 * For use with fsOpenHostFileSystemWithOption
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsMountHostOption")
extern class FsMountHostOption {
    /**
     * Host filesystem will be case insensitive.
     */
    @:native("FsMountHostOptionFlag_None")
    extern public static var FsMountHostOptionFlag_None(default, never):Int;

    /**
     * Host filesystem will be pseudo case sensitive.
     */
    @:native("FsMountHostOptionFlag_PseudoCaseSensitive")
    extern public static var FsMountHostOptionFlag_PseudoCaseSensitive(default, never):Int;
}

/**
 * FsStorageErrorInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsStorageErrorInfo")
@:structAccess
extern class FsStorageErrorInfo {
    @:native("num_activation_failures")
    extern public var num_activation_failures:UInt32;

    /**
     * num_activation_error_corrections
     */
    @:native("num_activation_error_corrections")
    extern public var num_activation_error_corrections:UInt32;

    /**
     * num_read_write_failures
     */
    @:native("num_read_write_failures")
    extern public var num_read_write_failures:UInt32;

    /**
     * num_read_write_error_corrections
     */
    @:native("num_read_write_error_corrections")
    extern public var num_read_write_error_corrections:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FatFatError
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FatFatError")
@:structAccess
extern class FatFatError {
    @:native("error")
    extern public var error:Int32;

    /**
     * extra_error
     */
    @:native("extra_error")
    extern public var extra_error:Int32;

    /**
     * drive_id
     */
    @:native("drive_id")
    extern public var drive_id:Int32;

    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FatFatReportInfo1
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FatFatReportInfo1")
@:structAccess
extern class FatFatReportInfo1 {
    /**
     * open_file_peak_count
     */
    @:native("open_file_peak_count")
    extern public var open_file_peak_count:UInt16;

    /**
     * open_directory_peak_count
     */
    @:native("open_directory_peak_count")
    extern public var open_directory_peak_count:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FatFatReportInfo2
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FatFatReportInfo2")
@:structAccess
extern class FatFatReportInfo2 {
    /**
     * open_unique_file_entry_peak_count
     */
    @:native("open_unique_file_entry_peak_count")
    extern public var open_unique_file_entry_peak_count:UInt16;

    /**
     * open_unique_directory_entry_peak_count
     */
    @:native("open_unique_directory_entry_peak_count")
    extern public var open_unique_directory_entry_peak_count:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FatFatSafeInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FatFatSafeInfo")
@:structAccess
extern class FatFatSafeInfo {
    /**
     * result
     */
    @:native("result")
    extern public var result:UInt32;

    /**
     * error_number
     */
    @:native("error_number")
    extern public var error_number:UInt32;

    /**
     * safe_error_number
     */
    @:native("safe_error_number")
    extern public var safe_error_number:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsFileSystemProxyErrorInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsFileSystemProxyErrorInfo")
@:structAccess
extern class FsFileSystemProxyErrorInfo {
    @:native("rom_fs_remount_for_data_corruption_count")
    extern public var rom_fs_remount_for_data_corruption_count:UInt32;

    /**
     * rom_fs_unrecoverable_data_corruption_by_remount_count
     */
    @:native("rom_fs_unrecoverable_data_corruption_by_remount_count")
    extern public var rom_fs_unrecoverable_data_corruption_by_remount_count:UInt32;

    /**
     * fat_fs_error
     */
    @:native("fat_fs_error")
    extern public var fat_fs_error:FatFatError;

    /**
     * rom_fs_recovered_by_invalidate_cache_count
     */
    @:native("rom_fs_recovered_by_invalidate_cache_count")
    extern public var rom_fs_recovered_by_invalidate_cache_count:UInt32;

    /**
     * save_data_index_count
     */
    @:native("save_data_index_count")
    extern public var save_data_index_count:UInt32;

    /**
     * bis_system_fat_report_info_1
     */
    @:native("bis_system_fat_report_info_1")
    extern public var bis_system_fat_report_info_1:FatFatReportInfo1;

    /**
     * bis_user_fat_report_info_1
     */
    @:native("bis_user_fat_report_info_1")
    extern public var bis_user_fat_report_info_1:FatFatReportInfo1;

    /**
     * sd_card_fat_report_info_1
     */
    @:native("sd_card_fat_report_info_1")
    extern public var sd_card_fat_report_info_1:FatFatReportInfo1;

    /**
     * bis_system_fat_report_info_2
     */
    @:native("bis_system_fat_report_info_2")
    extern public var bis_system_fat_report_info_2:FatFatReportInfo2;

    /**
     * bis_user_fat_report_info_2
     */
    @:native("bis_user_fat_report_info_2")
    extern public var bis_user_fat_report_info_2:FatFatReportInfo2;

    /**
     * sd_card_fat_report_info_2
     */
    @:native("sd_card_fat_report_info_2")
    extern public var sd_card_fat_report_info_2:FatFatReportInfo2;

    /**
     * rom_fs_deep_retry_start_count
     */
    @:native("rom_fs_deep_retry_start_count")
    extern public var rom_fs_deep_retry_start_count:UInt32;

    /**
     * rom_fs_unrecoverable_by_game_card_access_failed_count
     */
    @:native("rom_fs_unrecoverable_by_game_card_access_failed_count")
    extern public var rom_fs_unrecoverable_by_game_card_access_failed_count:UInt32;
    @:native("bis_system_fat_safe_info")
    extern public var bis_system_fat_safe_info:FatFatSafeInfo;

    /**
     * bis_user_fat_safe_info
     */
    @:native("bis_user_fat_safe_info")
    extern public var bis_user_fat_safe_info:FatFatSafeInfo;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsMemoryReportInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsMemoryReportInfo")
@:structAccess
extern class FsMemoryReportInfo {
    /**
     * pooled_buffer_peak_free_size
     */
    @:native("pooled_buffer_peak_free_size")
    extern public var pooled_buffer_peak_free_size:UInt64;
    @:native("pooled_buffer_retried_count")
    extern public var pooled_buffer_retried_count:UInt64;

    /**
     * pooled_buffer_reduce_allocation_count
     */
    @:native("pooled_buffer_reduce_allocation_count")
    extern public var pooled_buffer_reduce_allocation_count:UInt64;

    /**
     * buffer_manager_peak_free_size
     */
    @:native("buffer_manager_peak_free_size")
    extern public var buffer_manager_peak_free_size:UInt64;

    /**
     * buffer_manager_retried_count
     */
    @:native("buffer_manager_retried_count")
    extern public var buffer_manager_retried_count:UInt64;

    /**
     * exp_heap_peak_free_size
     */
    @:native("exp_heap_peak_free_size")
    extern public var exp_heap_peak_free_size:UInt64;

    /**
     * buffer_pool_peak_free_size
     */
    @:native("buffer_pool_peak_free_size")
    extern public var buffer_pool_peak_free_size:UInt64;

    /**
     * patrol_read_allocate_buffer_success_count
     */
    @:native("patrol_read_allocate_buffer_success_count")
    extern public var patrol_read_allocate_buffer_success_count:UInt64;

    /**
     * patrol_read_allocate_buffer_failure_count
     */
    @:native("patrol_read_allocate_buffer_failure_count")
    extern public var patrol_read_allocate_buffer_failure_count:UInt64;
    @:native("buffer_manager_peak_total_allocatable_size")
    extern public var buffer_manager_peak_total_allocatable_size:UInt64;

    /**
     * buffer_pool_max_allocate_size
     */
    @:native("buffer_pool_max_allocate_size")
    extern public var buffer_pool_max_allocate_size:UInt64;

    /**
     * pooled_buffer_failed_ideal_allocation_count_on_async_access
     */
    @:native("pooled_buffer_failed_ideal_allocation_count_on_async_access")
    extern public var pooled_buffer_failed_ideal_allocation_count_on_async_access:UInt64;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsGameCardErrorReportInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsGameCardErrorReportInfo")
@:structAccess
extern class FsGameCardErrorReportInfo {
    /**
     * game_card_crc_error_num
     */
    @:native("game_card_crc_error_num")
    extern public var game_card_crc_error_num:UInt16;
    @:native("reserved1")
    extern public var reserved1:UInt16;

    /**
     * asic_crc_error_num
     */
    @:native("asic_crc_error_num")
    extern public var asic_crc_error_num:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("reserved2")
    extern public var reserved2:UInt16;

    /**
     * refresh_num
     */
    @:native("refresh_num")
    extern public var refresh_num:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("reserved3")
    extern public var reserved3:UInt16;

    /**
     * retry_limit_out_num
     */
    @:native("retry_limit_out_num")
    extern public var retry_limit_out_num:UInt16;

    /**
     * timeout_retry_num
     */
    @:native("timeout_retry_num")
    extern public var timeout_retry_num:UInt16;

    /**
     * asic_reinitialize_failure_detail
     */
    @:native("asic_reinitialize_failure_detail")
    extern public var asic_reinitialize_failure_detail:UInt16;

    /**
     * insertion_count
     */
    @:native("insertion_count")
    extern public var insertion_count:UInt16;

    /**
     * removal_count
     */
    @:native("removal_count")
    extern public var removal_count:UInt16;

    /**
     * asic_reinitialize_num
     */
    @:native("asic_reinitialize_num")
    extern public var asic_reinitialize_num:UInt16;

    /**
     * initialize_count
     */
    @:native("initialize_count")
    extern public var initialize_count:UInt32;

    /**
     * asic_reinitialize_failure_num
     */
    @:native("asic_reinitialize_failure_num")
    extern public var asic_reinitialize_failure_num:UInt16;

    /**
     * awaken_failure_num
     */
    @:native("awaken_failure_num")
    extern public var awaken_failure_num:UInt16;
    @:native("reserved4")
    extern public var reserved4:UInt16;

    /**
     * refresh_succeeded_count
     */
    @:native("refresh_succeeded_count")
    extern public var refresh_succeeded_count:UInt16;

    /**
     * last_read_error_page_address
     */
    @:native("last_read_error_page_address")
    extern public var last_read_error_page_address:UInt32;

    /**
     * last_read_error_page_count
     */
    @:native("last_read_error_page_count")
    extern public var last_read_error_page_count:UInt32;

    /**
     * awaken_count
     */
    @:native("awaken_count")
    extern public var awaken_count:UInt32;
    @:native("read_count_from_insert")
    extern public var read_count_from_insert:UInt32;

    /**
     * read_count_from_awaken
     */
    @:native("read_count_from_awaken")
    extern public var read_count_from_awaken:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("reserved5")
    extern public var reserved5:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author plutoo
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Fs {
    /**
     * Initialize fsp-srv. Used automatically during app startup.
     *
     * @return ResultType
     */
    @:native("fsInitialize")
    extern public static function fsInitialize():ResultType;

    /**
     * Exit fsp-srv. Used automatically during app exit.
     */
    @:native("fsExit")
    extern public static function fsExit():Void;

    /**
     * Gets the Service object for the actual fsp-srv service session.
     *
     * @return Pointer<Service>
     */
    @:native("fsGetServiceSession")
    extern public static function fsGetServiceSession():Pointer<Service>;

    /**
     * [5.0.0+] Configures the FsPriority of all filesystem commands issued within the current
     * thread.
     *
     * @param prio
     *
     * @see switchLib.services.FsPriority
     */
    @:native("fsSetPriority")
    extern public static function fsSetPriority(prio:Int):Void;

    /**
     * Mount requested filesystem type from content file
     *
     * @param out
     * @param fsType
     * @param contentPath
     *
     * @return ResultType
     */
    @:native("fsOpenFileSystem")
    extern public static function fsOpenFileSystem(out:Pointer<FsFileSystem>, fsType:Int, contentPath:ConstCharStar):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsOpenDataFileSystemByCurrentProcess")
    extern public static function fsOpenDataFileSystemByCurrentProcess(out:Pointer<FsFileSystem>):ResultType;

    /**
     * @param out
     * @param id
     * @param fsType
     *
     * @return ResultType
     */
    @:native("fsOpenFileSystemWithPatch")
    extern public static function fsOpenFileSystemWithPatch(out:Pointer<FsFileSystem>, id:UInt64, fsType:Int):ResultType;

    /**
     * @param out
     * @param id
     * @param fsType
     * @param contentPath
     * @param attr
     *
     * @return ResultType
     */
    @:native("fsOpenFileSystemWithId")
    extern public static function fsOpenFileSystemWithId(out:Pointer<FsFileSystem>, id:UInt64, fsType:Int, contentPath:ConstCharStar, attr:Int):ResultType;

    /**
     * @param out
     * @param program_id
     *
     * @return ResultType
     */
    @:native("fsOpenDataFileSystemByProgramId")
    extern public static function fsOpenDataFileSystemByProgramId(out:Pointer<FsFileSystem>, program_id:UInt64):ResultType;

    /**
     * @param out
     * @param partitionId
     * @param string
     *
     * @return ResultType
     */
    @:native("fsOpenBisFileSystem")
    extern public static function fsOpenBisFileSystem(out:Pointer<FsFileSystem>, partitionId:Int, string:ConstCharStar):ResultType;

    /**
     * @param out
     * @param partitionId
     *
     * @return ResultType
     */
    @:native("fsOpenBisStorage")
    extern public static function fsOpenBisStorage(out:Pointer<FsStorage>, partitionId:Int):ResultType;

    /**
     * Do not call this directly, see fs_dev.h.
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("fsOpenSdCardFileSystem")
    extern public static function fsOpenSdCardFileSystem(out:Pointer<FsFileSystem>):ResultType;

    /**
     * @param out
     * @param path
     *
     * @return ResultType
     */
    @:native("fsOpenHostFileSystem")
    extern public static function fsOpenHostFileSystem(out:Pointer<FsFileSystem>, path:ConstCharStar):ResultType;

    /**
     * @param out
     * @param path
     * @param flags
     *
     * @return ResultType
     */
    @:native("fsOpenHostFileSystemWithOption")
    extern public static function fsOpenHostFileSystemWithOption(out:Pointer<FsFileSystem>, path:ConstCharStar, flags:UInt32):ResultType;

    /**
     * @param application_id
     *
     * @return ResultType
     */
    @:native("fsDeleteSaveDataFileSystem")
    extern public static function fsDeleteSaveDataFileSystem(application_id:UInt64):ResultType;

    /**
     * @param attr
     * @param creation_info
     * @param meta
     *
     * @return ResultType
     */
    @:native("fsCreateSaveDataFileSystem")
    extern public static function fsCreateSaveDataFileSystem(attr:ConstPointer<FsSaveDataAttribute>, creation_info:ConstPointer<FsSaveDataCreationInfo>, meta:ConstPointer<FsSaveDataMetaInfo>):ResultType;

    /**
     * @param attr
     * @param creation_info
     *
     * @return ResultType
     */
    @:native("fsCreateSaveDataFileSystemBySystemSaveDataId")
    extern public static function fsCreateSaveDataFileSystemBySystemSaveDataId(attr:ConstPointer<FsSaveDataAttribute>, creation_info:ConstPointer<FsSaveDataCreationInfo>):ResultType;

    /**
     * @param save_data_space_id
     * @param saveID
     *
     * @return ResultType
     */
    @:native("fsDeleteSaveDataFileSystemBySaveDataSpaceId")
    extern public static function fsDeleteSaveDataFileSystemBySaveDataSpaceId(save_data_space_id:Int, saveID:UInt64):ResultType;

    /**
     * @param save_data_space_id
     * @param attr
     *
     * @return ResultType
     */
    @:native("fsDeleteSaveDataFileSystemBySaveDataAttribute")
    extern public static function fsDeleteSaveDataFileSystemBySaveDataAttribute(save_data_space_id:Int, attr:ConstPointer<FsSaveDataAttribute>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsIsExFatSupported")
    extern public static function fsIsExFatSupported(out:Pointer<Bool>):ResultType;

    /**
     * @param out
     * @param handle
     * @param partition
     *
     * @return ResultType
     */
    @:native("fsOpenGameCardFileSystem")
    extern public static function fsOpenGameCardFileSystem(out:Pointer<FsFileSystem>, handle:ConstPointer<FsGameCardHandle>, partition:Int):ResultType;

    /**
     * @param save_data_space_id
     * @param saveID
     * @param dataSize
     * @param journalSize
     *
     * @return ResultType
     */
    @:native("fsExtendSaveDataFileSystem")
    extern public static function fsExtendSaveDataFileSystem(save_data_space_id:Int, saveID:UInt64, dataSize:Int64, journalSize:Int64):ResultType;

    /**
     * @param out
     * @param save_data_space_id
     * @param attr
     *
     * @return ResultType
     */
    @:native("fsOpenSaveDataFileSystem")
    extern public static function fsOpenSaveDataFileSystem(out:Pointer<FsFileSystem>, save_data_space_id:Int, attr:ConstPointer<FsSaveDataAttribute>):ResultType;

    /**
     * @param out
     * @param save_data_space_id
     * @param attr
     *
     * @return ResultType
     */
    @:native("fsOpenSaveDataFileSystemBySystemSaveDataId")
    extern public static function fsOpenSaveDataFileSystemBySystemSaveDataId(out:Pointer<FsFileSystem>, save_data_space_id:Int, attr:ConstPointer<FsSaveDataAttribute>):ResultType;

    /**
     * @param out
     * @param save_data_space_id
     * @param attr
     *
     * @return ResultType
     */
    @:native("fsOpenReadOnlySaveDataFileSystem")
    extern public static function fsOpenReadOnlySaveDataFileSystem(out:Pointer<FsFileSystem>, save_data_space_id:Int, attr:ConstPointer<FsSaveDataAttribute>):ResultType;

    /**
     * @param buf
     * @param len
     * @param save_data_space_id
     * @param saveID
     *
     * @return ResultType
     */
    @:native("fsReadSaveDataFileSystemExtraDataBySaveDataSpaceId")
    extern public static function fsReadSaveDataFileSystemExtraDataBySaveDataSpaceId(buf:Pointer<CppVoid>, len:SizeT, save_data_space_id:Int, saveID:UInt64):ResultType;

    /**
     * @param buf
     * @param len
     * @param saveID
     *
     * @return ResultType
     */
    @:native("fsReadSaveDataFileSystemExtraData")
    extern public static function fsReadSaveDataFileSystemExtraData(buf:Pointer<CppVoid>, len:SizeT, saveID:UInt64):ResultType;

    /**
     * @param buf
     * @param len
     * @param save_data_space_id
     * @param saveID
     *
     * @return ResultType
     */
    @:native("fsWriteSaveDataFileSystemExtraData")
    extern public static function fsWriteSaveDataFileSystemExtraData(buf:ConstPointer<CppVoid>, len:SizeT, save_data_space_id:Int, saveID:UInt64):ResultType;

    /**
     * @param out
     * @param save_data_space_id
     *
     * @return ResultType
     */
    @:native("fsOpenSaveDataInfoReader")
    extern public static function fsOpenSaveDataInfoReader(out:Pointer<FsSaveDataInfoReader>, save_data_space_id:Int):ResultType;

    /**
     * @param out
     * @param save_data_space_id
     * @param save_data_filter
     *
     * @return ResultType
     */
    @:native("fsOpenSaveDataInfoReaderWithFilter")
    extern public static function fsOpenSaveDataInfoReaderWithFilter(out:Pointer<FsSaveDataInfoReader>, save_data_space_id:Int, save_data_filter:ConstPointer<FsSaveDataFilter>):ResultType;

    /**
     * @param out
     * @param image_directory_id
     *
     * @return ResultType
     */
    @:native("fsOpenImageDirectoryFileSystem")
    extern public static function fsOpenImageDirectoryFileSystem(out:Pointer<FsFileSystem>, image_directory_id:Int):ResultType;

    /**
     * @param out
     * @param content_storage_id
     *
     * @return ResultType
     */
    @:native("fsOpenContentStorageFileSystem")
    extern public static function fsOpenContentStorageFileSystem(out:Pointer<FsFileSystem>, content_storage_id:Int):ResultType;

    /**
     * @param out
     * @param custom_storage_id
     *
     * @return ResultType
     */
    @:native("fsOpenCustomStorageFileSystem")
    extern public static function fsOpenCustomStorageFileSystem(out:Pointer<FsFileSystem>, custom_storage_id:Int):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsOpenDataStorageByCurrentProcess")
    extern public static function fsOpenDataStorageByCurrentProcess(out:Pointer<FsStorage>):ResultType;

    /**
     * @param out
     * @param program_id
     *
     * @return ResultType
     */
    @:native("fsOpenDataStorageByProgramId")
    extern public static function fsOpenDataStorageByProgramId(out:Pointer<FsStorage>, program_id:UInt64):ResultType;

    /**
     * @param out
     * @param dataId
     * @param storageId
     *
     * @return ResultType
     */
    @:native("fsOpenDataStorageByDataId")
    extern public static function fsOpenDataStorageByDataId(out:Pointer<FsStorage>, dataId:UInt64, storageId:NcmStorageId):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsOpenPatchDataStorageByCurrentProcess")
    extern public static function fsOpenPatchDataStorageByCurrentProcess(out:Pointer<FsStorage>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsOpenDeviceOperator")
    extern public static function fsOpenDeviceOperator(out:Pointer<FsDeviceOperator>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsOpenSdCardDetectionEventNotifier")
    extern public static function fsOpenSdCardDetectionEventNotifier(out:Pointer<FsEventNotifier>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsIsSignedSystemPartitionOnSdCardValid")
    extern public static function fsIsSignedSystemPartitionOnSdCardValid(out:Pointer<Bool>):ResultType;

    /**
     * @param out
     * @param path
     * @param attr
     *
     * @return ResultType
     */
    @:native("fsGetProgramId")
    extern public static function fsGetProgramId(out:Pointer<UInt64>, path:ConstCharStar, attr:Int):ResultType;

    /**
     * Retrieves the rights id corresponding to the content path. Only available on [2.0.0-15.0.1].
     *
     * @param path
     * @param out_rights_id
     *
     * @return ResultType
     */
    @:native("fsGetRightsIdByPath")
    extern public static function fsGetRightsIdByPath(path:ConstCharStar, out_rights_id:Pointer<FsRightsId>):ResultType;

    /**
     * Retrieves the rights id and key generation corresponding to the content path. Only available
     * on [3.0.0+], attr is ignored before [16.0.0].
     *
     * @param path
     * @param attr
     * @param out_key_generation
     * @param out_rights_id
     *
     * @return ResultType
     */
    @:native("fsGetRightsIdAndKeyGenerationByPath")
    extern public static function fsGetRightsIdAndKeyGenerationByPath(path:ConstCharStar, attr:Int, out_key_generation:Pointer<UInt8>, out_rights_id:Pointer<FsRightsId>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsGetContentStorageInfoIndex")
    extern public static function fsGetContentStorageInfoIndex(out:Pointer<Int32>):ResultType;

    /**
     * @return ResultType
     */
    @:native("fsDisableAutoSaveDataCreation")
    extern public static function fsDisableAutoSaveDataCreation():ResultType;

    /**
     * @param mode
     *
     * @return ResultType
     */
    @:native("fsSetGlobalAccessLogMode")
    extern public static function fsSetGlobalAccessLogMode(mode:UInt32):ResultType;

    /**
     * @param out_mode
     *
     * @return ResultType
     */
    @:native("fsGetGlobalAccessLogMode")
    extern public static function fsGetGlobalAccessLogMode(out_mode:Pointer<UInt32>):ResultType;

    /**
     * @param log
     * @param size
     *
     * @return ResultType
     */
    @:native("fsOutputAccessLogToSdCard")
    extern public static function fsOutputAccessLogToSdCard(log:ConstCharStar, size:SizeT):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsGetAndClearErrorInfo")
    extern public static function fsGetAndClearErrorInfo(out:Pointer<FsFileSystemProxyErrorInfo>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("fsGetAndClearMemoryReportInfo")
    extern public static function fsGetAndClearMemoryReportInfo(out:Pointer<FsMemoryReportInfo>):ResultType;

    /**
     * Only available on [7.0.0+].
     *
     * @param out_program_index
     * @param out_program_count
     *
     * @return ResultType
     */
    @:native("fsGetProgramIndexForAccessLog")
    extern public static function fsGetProgramIndexForAccessLog(out_program_index:Pointer<UInt32>, out_program_count:Pointer<UInt32>):ResultType;

    /**
     * @param application_id
     * @param owner_id
     * @param size
     * @param flags
     *
     * @return ResultType
     */
    @:native("fsCreate_TemporaryStorage")
    extern public static function fsCreate_TemporaryStorage(application_id:UInt64, owner_id:UInt64, size:Int64, flags:UInt32):ResultType;

    /**
     * @param save_data_space_id
     * @param system_save_data_id
     * @param uid
     * @param owner_id
     * @param size
     * @param journal_size
     * @param flags
     *
     * @return ResultType
     */
    @:native("fsCreate_SystemSaveDataWithOwner")
    extern public static function fsCreate_SystemSaveDataWithOwner(save_data_space_id:Int, system_save_data_id:UInt64, uid:AccountUid, owner_id:UInt64, size:Int64, journal_size:Int64, flags:UInt32):ResultType;

    /**
     * @param save_data_space_id
     * @param system_save_data_id
     * @param size
     * @param journal_size
     * @param flags
     *
     * @return ResultType
     */
    @:native("fsCreate_SystemSaveData")
    extern public static function fsCreate_SystemSaveData(save_data_space_id:Int, system_save_data_id:UInt64, size:Int64, journal_size:Int64, flags:UInt32):ResultType;

    /**
     * Wrapper for fsOpenSaveDataFileSystem.
     * See FsSaveDataAttribute for application_id and uid.
     *
     * @param out
     * @param application_id
     * @param uid
     *
     * @see switchLib.services.FsSaveDataAttribute
     *
     * @return ResultType
     */
    @:native("fsOpen_SaveData")
    extern public static function fsOpen_SaveData(out:Pointer<FsFileSystem>, application_id:UInt64, uid:AccountUid):ResultType;

    /**
     * Wrapper for fsOpenReadOnlySaveDataFileSystem.
     * Only available on [2.0.0+].
     * See FsSaveDataAttribute for application_id and uid.
     *
     * @param out
     * @param application_id
     * @param uid
     *
     * @see switchLib.services.FsSaveDataAttribute
     *
     * @return ResultType
     */
    @:native("fsOpen_SaveDataReadOnly")
    extern public static function fsOpen_SaveDataReadOnly(out:Pointer<FsFileSystem>, application_id:UInt64, uid:AccountUid):ResultType;

    /**
     * Wrapper for fsOpenSaveDataFileSystem, for opening BcatSaveData.
     *
     * @param out
     * @param application_id
     *
     * @return ResultType
     */
    @:native("fsOpen_BcatSaveData")
    extern public static function fsOpen_BcatSaveData(out:Pointer<FsFileSystem>, application_id:UInt64):ResultType;

    /**
     * Wrapper for fsOpenSaveDataFileSystem, for opening DeviceSaveData.
     * See FsSaveDataAttribute for application_id.
     *
     * @param out
     * @param application_id
     *
     * @see switchLib.services.FsSaveDataAttribute
     *
     * @return ResultType
     */
    @:native("fsOpen_DeviceSaveData")
    extern public static function fsOpen_DeviceSaveData(out:Pointer<FsFileSystem>, application_id:UInt64):ResultType;

    /**
     * Wrapper for fsOpenSaveDataFileSystem, for opening TemporaryStorage.
     * Only available on [3.0.0+].
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("fsOpen_TemporaryStorage")
    extern public static function fsOpen_TemporaryStorage(out:Pointer<FsFileSystem>):ResultType;

    /**
     * Wrapper for fsOpenSaveDataFileSystem, for opening CacheStorage.
     * Only available on [3.0.0+].
     * See FsSaveDataAttribute for application_id.
     *
     * @param out
     * @param application_id
     * @param save_data_index
     *
     * @see switchLib.services.FsSaveDataAttribute
     *
     * @return ResultType
     */
    @:native("fsOpen_CacheStorage")
    extern public static function fsOpen_CacheStorage(out:Pointer<FsFileSystem>, application_id:UInt64, save_data_index:UInt16):ResultType;

    /**
     * Wrapper for fsOpenSaveDataFileSystemBySystemSaveDataId, for opening SystemSaveData.
     * WARNING: You can brick when writing to SystemSaveData, if the data is corrupted etc.
     *
     * @param out
     * @param save_data_space_id
     * @param system_save_data_id
     * @param uid
     *
     * @return ResultType
     */
    @:native("fsOpen_SystemSaveData")
    extern public static function fsOpen_SystemSaveData(out:Pointer<FsFileSystem>, save_data_space_id:Int, system_save_data_id:UInt64, uid:AccountUid):ResultType;

    /**
     * Wrapper for fsOpenSaveDataFileSystemBySystemSaveDataId, for opening SystemBcatSaveData.
     * Only available on [4.0.0+].
     *
     * @param out
     * @param system_save_data_id
     *
     * @return ResultType
     */
    @:native("fsOpen_SystemBcatSaveData")
    extern public static function fsOpen_SystemBcatSaveData(out:Pointer<FsFileSystem>, system_save_data_id:UInt64):ResultType;

    /**
     * @param fs
     * @param path
     * @param size
     * @param option
     *
     * @return ResultType
     */
    @:native("fsFsCreateFile")
    extern public static function fsFsCreateFile(fs:Pointer<FsFileSystem>, path:ConstCharStar, size:Int64, option:UInt32):ResultType;

    /**
     * @param fs
     * @param path
     *
     * @return ResultType
     */
    @:native("fsFsDeleteFile")
    extern public static function fsFsDeleteFile(fs:Pointer<FsFileSystem>, path:ConstCharStar):ResultType;

    /**
     * @param fs
     * @param path
     *
     * @return ResultType
     */
    @:native("fsFsCreateDirectory")
    extern public static function fsFsCreateDirectory(fs:Pointer<FsFileSystem>, path:ConstCharStar):ResultType;

    /**
     * @param fs
     * @param path
     *
     * @return ResultType
     */
    @:native("fsFsDeleteDirectory")
    extern public static function fsFsDeleteDirectory(fs:Pointer<FsFileSystem>, path:ConstCharStar):ResultType;

    /**
     * @param fs
     * @param path
     *
     * @return ResultType
     */
    @:native("fsFsDeleteDirectoryRecursively")
    extern public static function fsFsDeleteDirectoryRecursively(fs:Pointer<FsFileSystem>, path:ConstCharStar):ResultType;

    /**
     * @param fs
     * @param cur_path
     * @param new_path
     *
     * @return ResultType
     */
    @:native("fsFsRenameFile")
    extern public static function fsFsRenameFile(fs:Pointer<FsFileSystem>, cur_path:ConstCharStar, new_path:ConstCharStar):ResultType;

    /**
     * @param fs
     * @param cur_path
     * @param new_path
     *
     * @return ResultType
     */
    @:native("fsFsRenameDirectory")
    extern public static function fsFsRenameDirectory(fs:Pointer<FsFileSystem>, cur_path:ConstCharStar, new_path:ConstCharStar):ResultType;

    /**
     * @param fs
     * @param path
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFsGetEntryType")
    extern public static function fsFsGetEntryType(fs:Pointer<FsFileSystem>, path:ConstCharStar, out:Pointer<FsDirEntryType>):ResultType;

    /**
     * @param fs
     * @param path
     * @param mode
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFsOpenFile")
    extern public static function fsFsOpenFile(fs:Pointer<FsFileSystem>, path:ConstCharStar, mode:UInt32, out:Pointer<FsFile>):ResultType;

    /**
     * @param fs
     * @param path
     * @param mode
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFsOpenDirectory")
    extern public static function fsFsOpenDirectory(fs:Pointer<FsFileSystem>, path:ConstCharStar, mode:UInt32, out:Pointer<FsDir>):ResultType;

    /**
     * @param fs
     *
     * @return ResultType
     */
    @:native("fsFsCommit")
    extern public static function fsFsCommit(fs:Pointer<FsFileSystem>):ResultType;

    /**
     * @param fs
     * @param path
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFsGetFreeSpace")
    extern public static function fsFsGetFreeSpace(fs:Pointer<FsFileSystem>, path:ConstCharStar, out:Pointer<Int64>):ResultType;

    /**
     * @param fs
     * @param path
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFsGetTotalSpace")
    extern public static function fsFsGetTotalSpace(fs:Pointer<FsFileSystem>, path:ConstCharStar, out:Pointer<Int64>):ResultType;

    /**
     * @param fs
     * @param path
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFsGetFileTimeStampRaw")
    extern public static function fsFsGetFileTimeStampRaw(fs:Pointer<FsFileSystem>, path:ConstCharStar, out:Pointer<FsTimeStampRaw>):ResultType;

    /**
     * @param fs
     * @param path
     *
     * @return ResultType
     */
    @:native("fsFsCleanDirectoryRecursively")
    extern public static function fsFsCleanDirectoryRecursively(fs:Pointer<FsFileSystem>, path:ConstCharStar):ResultType;

    /**
     * @param fs
     * @param out
     * @param out_size
     * @param input
     * @param in_size
     * @param path
     * @param query_id
     *
     * @return ResultType
     */
    @:native("fsFsQueryEntry")
    extern public static function fsFsQueryEntry(fs:Pointer<FsFileSystem>, out:Pointer<CppVoid>, out_size:SizeT, input:ConstPointer<CppVoid>, in_size:SizeT, path:ConstCharStar, query_id:Int):ResultType;

    /**
     * @param fs
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFsGetFileSystemAttribute")
    extern public static function fsFsGetFileSystemAttribute(fs:Pointer<FsFileSystem>, out:Pointer<FsFileSystemAttribute>):ResultType;

    /**
     * @param fs
     */
    @:native("fsFsClose")
    extern public static function fsFsClose(fs:Pointer<FsFileSystem>):Void;

    /**
     * Uses fsFsQueryEntry to set the archive bit on the specified absolute directory path.
     * This will cause HOS to treat the directory as if it were a file containing the directory's
     * concatenated contents.
     *
     * @param fs
     * @param path
     *
     * @see switchLib.services.Fs.fsFsQueryEntry
     *
     * @return ResultType
     */
    @:native("fsFsSetConcatenationFileAttribute")
    extern public static function fsFsSetConcatenationFileAttribute(fs:Pointer<FsFileSystem>, path:ConstCharStar):ResultType;

    /**
     * Wrapper for fsFsQueryEntry with FsFileSystemQueryId_IsValidSignedSystemPartitionOnSdCard.
     * Only available on [8.0.0+].
     *
     * @param fs
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFsIsValidSignedSystemPartitionOnSdCard")
    extern public static function fsFsIsValidSignedSystemPartitionOnSdCard(fs:Pointer<FsFileSystem>, out:Pointer<Bool>):ResultType;

    /**
     * @param f
     * @param off
     * @param buf
     * @param read_size
     * @param option
     * @param bytes_read
     *
     * @return ResultType
     */
    @:native("fsFileRead")
    extern public static function fsFileRead(f:Pointer<FsFile>, off:Int64, buf:Pointer<CppVoid>, read_size:UInt64, option:UInt32, bytes_read:Pointer<UInt64>):ResultType;

    /**
     * @param f
     * @param off
     * @param buf
     * @param write_size
     * @param option
     *
     * @return ResultType
     */
    @:native("fsFileWrite")
    extern public static function fsFileWrite(f:Pointer<FsFile>, off:Int64, buf:ConstPointer<CppVoid>, write_size:UInt64, option:UInt32):ResultType;

    /**
     * @param f
     *
     * @return ResultType
     */
    @:native("fsFileFlush")
    extern public static function fsFileFlush(f:Pointer<FsFile>):ResultType;

    /**
     * @param f
     * @param sz
     *
     * @return ResultType
     */
    @:native("fsFileSetSize")
    extern public static function fsFileSetSize(f:Pointer<FsFile>, sz:Int64):ResultType;

    /**
     * @param f
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFileGetSize")
    extern public static function fsFileGetSize(f:Pointer<FsFile>, out:Pointer<Int64>):ResultType;

    /**
     * @param f
     * @param op_id
     * @param off
     * @param len
     * @param out
     *
     * @return ResultType
     */
    @:native("fsFileOperateRange")
    extern public static function fsFileOperateRange(f:Pointer<FsFile>, op_id:Int, off:Int64, len:Int64, out:Pointer<FsRangeInfo>):ResultType;

    /**
     * @param f
     */
    @:native("fsFileClose")
    extern public static function fsFileClose(f:Pointer<FsFile>):Void;

    /**
     * @param d
     * @param total_entries
     * @param max_entries
     * @param buf
     *
     * @return ResultType
     */
    @:native("fsDirRead")
    extern public static function fsDirRead(d:Pointer<FsDir>, total_entries:Pointer<Int64>, max_entries:SizeT, buf:Pointer<FsDirectoryEntry>):ResultType;

    /**
     * @param d
     * @param count
     *
     * @return ResultType
     */
    @:native("fsDirGetEntryCount")
    extern public static function fsDirGetEntryCount(d:Pointer<FsDir>, count:Pointer<Int64>):ResultType;

    /**
     * @param d
     */
    @:native("fsDirClose")
    extern public static function fsDirClose(d:Pointer<FsDir>):Void;

    /**
     * @param s
     * @param off
     * @param buf
     * @param read_size
     *
     * @return ResultType
     */
    @:native("fsStorageRead")
    extern public static function fsStorageRead(s:Pointer<FsStorage>, off:Int64, buf:Pointer<CppVoid>, read_size:UInt64):ResultType;

    /**
     * @param s
     * @param off
     * @param buf
     * @param write_size
     *
     * @return ResultType
     */
    @:native("fsStorageWrite")
    extern public static function fsStorageWrite(s:Pointer<FsStorage>, off:Int64, buf:ConstPointer<CppVoid>, write_size:UInt64):ResultType;

    /**
     * @param s
     *
     * @return ResultType
     */
    @:native("fsStorageFlush")
    extern public static function fsStorageFlush(s:Pointer<FsStorage>):ResultType;

    /**
     * @param s
     * @param sz
     *
     * @return ResultType
     */
    @:native("fsStorageSetSize")
    extern public static function fsStorageSetSize(s:Pointer<FsStorage>, sz:Int64):ResultType;

    /**
     * @param s
     * @param out
     *
     * @return ResultType
     */
    @:native("fsStorageGetSize")
    extern public static function fsStorageGetSize(s:Pointer<FsStorage>, out:Pointer<Int64>):ResultType;

    /**
     * @param s
     * @param op_id
     * @param off
     * @param len
     * @param out
     *
     * @return ResultType
     */
    @:native("fsStorageOperateRange")
    extern public static function fsStorageOperateRange(s:Pointer<FsStorage>, op_id:Int, off:Int64, len:Int64, out:Pointer<FsRangeInfo>):ResultType;

    /**
     * @param s
     */
    @:native("fsStorageClose")
    extern public static function fsStorageClose(s:Pointer<FsStorage>):Void;

    /**
     * Read FsSaveDataInfo data into the buf array.
     *
     * @param s
     * @param buf
     * @param max_entries
     * @param total_entries
     *
     * @return ResultType
     */
    @:native("fsSaveDataInfoReaderRead")
    extern public static function fsSaveDataInfoReaderRead(s:Pointer<FsSaveDataInfoReader>, buf:Pointer<FsSaveDataInfo>, max_entries:SizeT, total_entries:Pointer<Int64>):ResultType;

    /**
     * @param s
     */
    @:native("fsSaveDataInfoReaderClose")
    extern public static function fsSaveDataInfoReaderClose(s:Pointer<FsSaveDataInfoReader>):Void;

    /**
     * @param e
     * @param out
     * @param autoclear
     *
     * @return ResultType
     */
    @:native("fsEventNotifierGetEventHandle")
    extern public static function fsEventNotifierGetEventHandle(e:Pointer<FsEventNotifier>, out:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * @param e
     */
    @:native("fsEventNotifierClose")
    extern public static function fsEventNotifierClose(e:Pointer<FsEventNotifier>):Void;

    /**
     * @param d
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorIsSdCardInserted")
    extern public static function fsDeviceOperatorIsSdCardInserted(d:Pointer<FsDeviceOperator>, out:Pointer<Bool>):ResultType;

    /**
     * @param d
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetSdCardSpeedMode")
    extern public static function fsDeviceOperatorGetSdCardSpeedMode(d:Pointer<FsDeviceOperator>, out:Pointer<Int64>):ResultType;

    /**
     * @param d
     * @param dst
     * @param dst_size
     * @param size
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetSdCardCid")
    extern public static function fsDeviceOperatorGetSdCardCid(d:Pointer<FsDeviceOperator>, dst:Pointer<CppVoid>, dst_size:SizeT, size:Int64):ResultType;

    /**
     * @param d
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetSdCardUserAreaSize")
    extern public static function fsDeviceOperatorGetSdCardUserAreaSize(d:Pointer<FsDeviceOperator>, out:Pointer<Int64>):ResultType;

    /**
     * @param d
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetSdCardProtectedAreaSize")
    extern public static function fsDeviceOperatorGetSdCardProtectedAreaSize(d:Pointer<FsDeviceOperator>, out:Pointer<Int64>):ResultType;

    /**
     * @param d
     * @param out
     * @param out_log_size
     * @param dst
     * @param dst_size
     * @param size
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetAndClearSdCardErrorInfo")
    extern public static function fsDeviceOperatorGetAndClearSdCardErrorInfo(d:Pointer<FsDeviceOperator>, out:Pointer<FsStorageErrorInfo>, out_log_size:Pointer<Int64>, dst:Pointer<CppVoid>, dst_size:SizeT, size:Int64):ResultType;

    /**
     * @param d
     * @param dst
     * @param dst_size
     * @param size
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetMmcCid")
    extern public static function fsDeviceOperatorGetMmcCid(d:Pointer<FsDeviceOperator>, dst:Pointer<CppVoid>, dst_size:SizeT, size:Int64):ResultType;

    /**
     * @param d
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetMmcSpeedMode")
    extern public static function fsDeviceOperatorGetMmcSpeedMode(d:Pointer<FsDeviceOperator>, out:Pointer<Int64>):ResultType;

    /**
     * @param d
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetMmcPatrolCount")
    extern public static function fsDeviceOperatorGetMmcPatrolCount(d:Pointer<FsDeviceOperator>, out:Pointer<UInt32>):ResultType;

    /**
     * @param d
     * @param out
     * @param out_log_size
     * @param dst
     * @param dst_size
     * @param size
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetAndClearMmcErrorInfo")
    extern public static function fsDeviceOperatorGetAndClearMmcErrorInfo(d:Pointer<FsDeviceOperator>, out:Pointer<FsStorageErrorInfo>, out_log_size:Pointer<Int64>, dst:Pointer<CppVoid>, dst_size:SizeT, size:Int64):ResultType;

    /**
     * @param d
     * @param dst
     * @param dst_size
     * @param size
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetMmcExtendedCsd")
    extern public static function fsDeviceOperatorGetMmcExtendedCsd(d:Pointer<FsDeviceOperator>, dst:Pointer<CppVoid>, dst_size:SizeT, size:Int64):ResultType;

    /**
     * @param d
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorIsGameCardInserted")
    extern public static function fsDeviceOperatorIsGameCardInserted(d:Pointer<FsDeviceOperator>, out:Pointer<Bool>):ResultType;

    /**
     * @param d
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetGameCardHandle")
    extern public static function fsDeviceOperatorGetGameCardHandle(d:Pointer<FsDeviceOperator>, out:Pointer<FsGameCardHandle>):ResultType;

    /**
     * @param d
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetGameCardUpdatePartitionInfo")
    extern public static function fsDeviceOperatorGetGameCardUpdatePartitionInfo(d:Pointer<FsDeviceOperator>, handle:ConstPointer<FsGameCardHandle>, out:Pointer<FsGameCardUpdatePartitionInfo>):ResultType;

    /**
     * @param d
     * @param handle
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetGameCardAttribute")
    extern public static function fsDeviceOperatorGetGameCardAttribute(d:Pointer<FsDeviceOperator>, handle:ConstPointer<FsGameCardHandle>, out:Pointer<UInt8>):ResultType;

    /**
     * @param d
     * @param handle
     * @param dst
     * @param dst_size
     * @param out_size
     * @param size
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetGameCardDeviceCertificate")
    extern public static function fsDeviceOperatorGetGameCardDeviceCertificate(d:Pointer<FsDeviceOperator>, handle:ConstPointer<FsGameCardHandle>, dst:Pointer<CppVoid>, dst_size:SizeT, out_size:Pointer<Int64>, size:Int64):ResultType;

    /**
     * @param d
     * @param dst
     * @param dst_size
     * @param size
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetGameCardIdSet")
    extern public static function fsDeviceOperatorGetGameCardIdSet(d:Pointer<FsDeviceOperator>, dst:Pointer<CppVoid>, dst_size:SizeT, size:Int64):ResultType;

    /**
     * @param d
     * @param out
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetGameCardErrorReportInfo")
    extern public static function fsDeviceOperatorGetGameCardErrorReportInfo(d:Pointer<FsDeviceOperator>, out:Pointer<FsGameCardErrorReportInfo>):ResultType;

    /**
     * @param d
     * @param dst
     * @param dst_size
     * @param size
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorGetGameCardDeviceId")
    extern public static function fsDeviceOperatorGetGameCardDeviceId(d:Pointer<FsDeviceOperator>, dst:Pointer<CppVoid>, dst_size:SizeT, size:Int64):ResultType;

    /**
     * @param d
     * @param handle
     * @param dst
     * @param dst_size
     * @param seed
     * @param seed_size
     * @param value
     * @param value_size
     *
     * @return ResultType
     */
    @:native("fsDeviceOperatorChallengeCardExistence")
    extern public static function fsDeviceOperatorChallengeCardExistence(d:Pointer<FsDeviceOperator>, handle:ConstPointer<FsGameCardHandle>, dst:Pointer<CppVoid>, dst_size:SizeT, seed:Pointer<CppVoid>, seed_size:SizeT, value:Pointer<CppVoid>, value_size:SizeT):ResultType;

    /**
     * @param d
     */
    @:native("fsDeviceOperatorClose")
    extern public static function fsDeviceOperatorClose(d:Pointer<FsDeviceOperator>):Void;
}
