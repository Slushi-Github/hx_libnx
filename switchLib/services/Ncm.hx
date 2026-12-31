// ncm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.Types;
import switchLib.services.Fs;

/**
 * @author Adubbz & zhuowei
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Ncm {
    /**
     * Initialize ncm.
     *
     * @return ResultType
     */
    @:native("ncmInitialize")
    extern public static function ncmInitialize():ResultType;

    /**
     * Exit ncm.
     */
    @:native("ncmExit")
    extern public static function ncmExit():Void;

    /**
     * Gets the Service object for the actual ncm service session.
     *
     * @return Pointer<Service>
     */
    @:native("ncmGetServiceSession")
    extern public static function ncmGetServiceSession():Pointer<Service>;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmCreateContentStorage")
    extern public static function ncmCreateContentStorage(storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmCreateContentMetaDatabase")
    extern public static function ncmCreateContentMetaDatabase(storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmVerifyContentStorage")
    extern public static function ncmVerifyContentStorage(storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmVerifyContentMetaDatabase")
    extern public static function ncmVerifyContentMetaDatabase(storage_id:NcmStorageId):ResultType;

    /**
     * @param out_content_storage
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmOpenContentStorage")
    extern public static function ncmOpenContentStorage(out_content_storage:Pointer<NcmContentStorage>, storage_id:NcmStorageId):ResultType;

    /**
     * @param out_content_meta_database
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmOpenContentMetaDatabase")
    extern public static function ncmOpenContentMetaDatabase(out_content_meta_database:Pointer<NcmContentMetaDatabase>, storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmCloseContentStorageForcibly")
    extern public static function ncmCloseContentStorageForcibly(storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmCloseContentMetaDatabaseForcibly")
    extern public static function ncmCloseContentMetaDatabaseForcibly(storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmCleanupContentMetaDatabase")
    extern public static function ncmCleanupContentMetaDatabase(storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmActivateContentStorage")
    extern public static function ncmActivateContentStorage(storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmInactivateContentStorage")
    extern public static function ncmInactivateContentStorage(storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmActivateContentMetaDatabase")
    extern public static function ncmActivateContentMetaDatabase(storage_id:NcmStorageId):ResultType;

    /**
     * @param storage_id
     *
     * @return ResultType
     */
    @:native("ncmInactivateContentMetaDatabase")
    extern public static function ncmInactivateContentMetaDatabase(storage_id:NcmStorageId):ResultType;

    /**
     * @return ResultType
     */
    @:native("ncmInvalidateRightsIdCache")
    extern public static function ncmInvalidateRightsIdCache():ResultType;

    /**
     * @param fs_storage_id
     *
     * @return ResultType
     */
    @:native("ncmActivateFsContentStorage")
    extern public static function ncmActivateFsContentStorage(fs_storage_id:Int):ResultType;

    /**
     * @param cs
     */
    @:native("ncmContentStorageClose")
    extern public static function ncmContentStorageClose(cs:Pointer<NcmContentStorage>):Void;

    /**
     * @param cs
     * @param out_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGeneratePlaceHolderId")
    extern public static function ncmContentStorageGeneratePlaceHolderId(cs:Pointer<NcmContentStorage>, out_id:Pointer<NcmPlaceHolderId>):ResultType;

    /**
     * @param cs
     * @param content_id
     * @param placeholder_id
     * @param size
     *
     * @return ResultType
     */
    @:native("ncmContentStorageCreatePlaceHolder")
    extern public static function ncmContentStorageCreatePlaceHolder(cs:Pointer<NcmContentStorage>, content_id:ConstPointer<NcmContentId>, placeholder_id:ConstPointer<NcmPlaceHolderId>, size:Int64):ResultType;

    /**
     * @param cs
     * @param placeholder_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageDeletePlaceHolder")
    extern public static function ncmContentStorageDeletePlaceHolder(cs:Pointer<NcmContentStorage>, placeholder_id:ConstPointer<NcmPlaceHolderId>):ResultType;

    /**
     * @param cs
     * @param out
     * @param placeholder_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageHasPlaceHolder")
    extern public static function ncmContentStorageHasPlaceHolder(cs:Pointer<NcmContentStorage>, out:Pointer<Bool>, placeholder_id:ConstPointer<NcmPlaceHolderId>):ResultType;

    /**
     * @param cs
     * @param placeholder_id
     * @param offset
     * @param data
     * @param data_size
     *
     * @return ResultType
     */
    @:native("ncmContentStorageWritePlaceHolder")
    extern public static function ncmContentStorageWritePlaceHolder(cs:Pointer<NcmContentStorage>, placeholder_id:ConstPointer<NcmPlaceHolderId>, offset:UInt64, data:ConstPointer<CppVoid>, data_size:SizeT):ResultType;

    /**
     * @param cs
     * @param content_id
     * @param placeholder_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageRegister")
    extern public static function ncmContentStorageRegister(cs:Pointer<NcmContentStorage>, content_id:ConstPointer<NcmContentId>, placeholder_id:ConstPointer<NcmPlaceHolderId>):ResultType;

    /**
     * @param cs
     * @param content_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageDelete")
    extern public static function ncmContentStorageDelete(cs:Pointer<NcmContentStorage>, content_id:ConstPointer<NcmContentId>):ResultType;

    /**
     * @param cs
     * @param out
     * @param content_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageHas")
    extern public static function ncmContentStorageHas(cs:Pointer<NcmContentStorage>, out:Pointer<Bool>, content_id:ConstPointer<NcmContentId>):ResultType;

    /**
     * @param cs
     * @param out_path
     * @param out_size
     * @param content_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetPath")
    extern public static function ncmContentStorageGetPath(cs:Pointer<NcmContentStorage>, out_path:Pointer<Char>, out_size:SizeT, content_id:ConstPointer<NcmContentId>):ResultType;

    /**
     * @param cs
     * @param out_path
     * @param out_size
     * @param placeholder_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetPlaceHolderPath")
    extern public static function ncmContentStorageGetPlaceHolderPath(cs:Pointer<NcmContentStorage>, out_path:Pointer<Char>, out_size:SizeT, placeholder_id:ConstPointer<NcmPlaceHolderId>):ResultType;

    /**
     * @param cs
     *
     * @return ResultType
     */
    @:native("ncmContentStorageCleanupAllPlaceHolder")
    extern public static function ncmContentStorageCleanupAllPlaceHolder(cs:Pointer<NcmContentStorage>):ResultType;

    /**
     * @param cs
     * @param out_ids
     * @param count
     * @param out_count
     *
     * @return ResultType
     */
    @:native("ncmContentStorageListPlaceHolder")
    extern public static function ncmContentStorageListPlaceHolder(cs:Pointer<NcmContentStorage>, out_ids:Pointer<NcmPlaceHolderId>, count:Int32, out_count:Pointer<Int32>):ResultType;

    /**
     * @param cs
     * @param out_count
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetContentCount")
    extern public static function ncmContentStorageGetContentCount(cs:Pointer<NcmContentStorage>, out_count:Pointer<Int32>):ResultType;

    /**
     * @param cs
     * @param out_ids
     * @param count
     * @param out_count
     * @param start_offset
     *
     * @return ResultType
     */
    @:native("ncmContentStorageListContentId")
    extern public static function ncmContentStorageListContentId(cs:Pointer<NcmContentStorage>, out_ids:Pointer<NcmContentId>, count:Int32, out_count:Pointer<Int32>, start_offset:Int32):ResultType;

    /**
     * @param cs
     * @param out_size
     * @param content_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetSizeFromContentId")
    extern public static function ncmContentStorageGetSizeFromContentId(cs:Pointer<NcmContentStorage>, out_size:Pointer<Int64>, content_id:ConstPointer<NcmContentId>):ResultType;

    /**
     * @param cs
     *
     * @return ResultType
     */
    @:native("ncmContentStorageDisableForcibly")
    extern public static function ncmContentStorageDisableForcibly(cs:Pointer<NcmContentStorage>):ResultType;

    /**
     * @param cs
     * @param placeholder_id
     * @param old_content_id
     * @param new_content_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageRevertToPlaceHolder")
    extern public static function ncmContentStorageRevertToPlaceHolder(cs:Pointer<NcmContentStorage>, placeholder_id:ConstPointer<NcmPlaceHolderId>, old_content_id:ConstPointer<NcmContentId>, new_content_id:ConstPointer<NcmContentId>):ResultType;

    /**
     * @param cs
     * @param placeholder_id
     * @param size
     *
     * @return ResultType
     */
    @:native("ncmContentStorageSetPlaceHolderSize")
    extern public static function ncmContentStorageSetPlaceHolderSize(cs:Pointer<NcmContentStorage>, placeholder_id:ConstPointer<NcmPlaceHolderId>, size:Int64):ResultType;

    /**
     * @param cs
     * @param out_data
     * @param out_data_size
     * @param content_id
     * @param offset
     *
     * @return ResultType
     */
    @:native("ncmContentStorageReadContentIdFile")
    extern public static function ncmContentStorageReadContentIdFile(cs:Pointer<NcmContentStorage>, out_data:CppVoid, out_data_size:SizeT, content_id:ConstPointer<NcmContentId>, offset:Int64):ResultType;

    /**
     * @param cs
     * @param out_rights_id
     * @param placeholder_id
     * @param attr
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetRightsIdFromPlaceHolderId")
    extern public static function ncmContentStorageGetRightsIdFromPlaceHolderId(cs:Pointer<NcmContentStorage>, out_rights_id:Pointer<NcmRightsId>, placeholder_id:ConstPointer<NcmPlaceHolderId>, attr:Int):ResultType;

    /**
     * @param cs
     * @param out_rights_id
     * @param content_id
     * @param attr
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetRightsIdFromContentId")
    extern public static function ncmContentStorageGetRightsIdFromContentId(cs:Pointer<NcmContentStorage>, out_rights_id:Pointer<NcmRightsId>, content_id:ConstPointer<NcmContentId>, attr:Int):ResultType;

    /**
     * @param cs
     * @param content_id
     * @param offset
     * @param data
     * @param data_size
     *
     * @return ResultType
     */
    @:native("ncmContentStorageWriteContentForDebug")
    extern public static function ncmContentStorageWriteContentForDebug(cs:Pointer<NcmContentStorage>, content_id:ConstPointer<NcmContentId>, offset:Int64, data:ConstPointer<CppVoid>, data_size:SizeT):ResultType;

    /**
     * @param cs
     * @param out_size
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetFreeSpaceSize")
    extern public static function ncmContentStorageGetFreeSpaceSize(cs:Pointer<NcmContentStorage>, out_size:Pointer<Int64>):ResultType;

    /**
     * @param cs
     * @param out_size
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetTotalSpaceSize")
    extern public static function ncmContentStorageGetTotalSpaceSize(cs:Pointer<NcmContentStorage>, out_size:Pointer<Int64>):ResultType;

    /**
     * @param cs
     *
     * @return ResultType
     */
    @:native("ncmContentStorageFlushPlaceHolder")
    extern public static function ncmContentStorageFlushPlaceHolder(cs:Pointer<NcmContentStorage>):ResultType;

    /**
     * @param cs
     * @param out_size
     * @param placeholder_id
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetSizeFromPlaceHolderId")
    extern public static function ncmContentStorageGetSizeFromPlaceHolderId(cs:Pointer<NcmContentStorage>, out_size:Pointer<Int64>, placeholder_id:ConstPointer<NcmPlaceHolderId>):ResultType;

    /**
     * @param cs
     *
     * @return ResultType
     */
    @:native("ncmContentStorageRepairInvalidFileAttribute")
    extern public static function ncmContentStorageRepairInvalidFileAttribute(cs:Pointer<NcmContentStorage>):ResultType;

    /**
     * @param cs
     * @param out_rights_id
     * @param placeholder_id
     * @param cache_content_id
     * @param attr
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetRightsIdFromPlaceHolderIdWithCache")
    extern public static function ncmContentStorageGetRightsIdFromPlaceHolderIdWithCache(cs:Pointer<NcmContentStorage>, out_rights_id:Pointer<NcmRightsId>, placeholder_id:ConstPointer<NcmPlaceHolderId>, cache_content_id:ConstPointer<NcmContentId>, attr:Int):ResultType;

    /**
     * @param cs
     * @param content_id
     * @param path
     *
     * @return ResultType
     */
    @:native("ncmContentStorageRegisterPath")
    extern public static function ncmContentStorageRegisterPath(cs:Pointer<NcmContentStorage>, content_id:ConstPointer<NcmContentId>, path:ConstCharStar):ResultType;

    /**
     * @param cs
     *
     * @return ResultType
     */
    @:native("ncmContentStorageClearRegisteredPath")
    extern public static function ncmContentStorageClearRegisteredPath(cs:Pointer<NcmContentStorage>):ResultType;

    /**
     * @param cs
     * @param out
     * @param content_id
     * @param attr
     *
     * @return ResultType
     */
    @:native("ncmContentStorageGetProgramId")
    extern public static function ncmContentStorageGetProgramId(cs:Pointer<NcmContentStorage>, out:Pointer<UInt64>, content_id:ConstPointer<NcmContentId>, attr:Int):ResultType;

    /**
     * @param db
     */
    @:native("ncmContentMetaDatabaseClose")
    extern public static function ncmContentMetaDatabaseClose(db:Pointer<NcmContentMetaDatabase>):Void;

    /**
     * @param db
     * @param key
     * @param data
     * @param data_size
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseSet")
    extern public static function ncmContentMetaDatabaseSet(db:Pointer<NcmContentMetaDatabase>, key:ConstPointer<NcmContentMetaKey>, data:ConstPointer<CppVoid>, data_size:UInt64):ResultType;

    /**
     * @param db
     * @param key
     * @param out_size
     * @param out_data
     * @param out_data_size
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGet")
    extern public static function ncmContentMetaDatabaseGet(db:Pointer<NcmContentMetaDatabase>, key:ConstPointer<NcmContentMetaKey>, out_size:Pointer<UInt64>, out_data:CppVoid, out_data_size:UInt64):ResultType;

    /**
     * @param db
     * @param key
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseRemove")
    extern public static function ncmContentMetaDatabaseRemove(db:Pointer<NcmContentMetaDatabase>, key:ConstPointer<NcmContentMetaKey>):ResultType;

    /**
     * @param db
     * @param out_content_id
     * @param key
     * @param type
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGetContentIdByType")
    extern public static function ncmContentMetaDatabaseGetContentIdByType(db:Pointer<NcmContentMetaDatabase>, out_content_id:Pointer<NcmContentId>, key:ConstPointer<NcmContentMetaKey>, type:NcmContentType):ResultType;

    /**
     * @param db
     * @param out_entries_written
     * @param out_info
     * @param count
     * @param key
     * @param start_index
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseListContentInfo")
    extern public static function ncmContentMetaDatabaseListContentInfo(db:Pointer<NcmContentMetaDatabase>, out_entries_written:Pointer<Int32>, out_info:Pointer<NcmContentInfo>, count:Int32, key:ConstPointer<NcmContentMetaKey>, start_index:Int32):ResultType;

    /**
     * @param db
     * @param out_entries_total
     * @param out_entries_written
     * @param out_keys
     * @param count
     * @param meta_type
     * @param id
     * @param id_min
     * @param id_max
     * @param install_type
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseList")
    extern public static function ncmContentMetaDatabaseList(db:Pointer<NcmContentMetaDatabase>, out_entries_total:Pointer<Int32>, out_entries_written:Pointer<Int32>, out_keys:Pointer<NcmContentMetaKey>, count:Int32, meta_type:NcmContentMetaType, id:UInt64, id_min:UInt64, id_max:UInt64, install_type:NcmContentInstallType):ResultType;

    /**
     * @param db
     * @param out_key
     * @param id
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGetLatestContentMetaKey")
    extern public static function ncmContentMetaDatabaseGetLatestContentMetaKey(db:Pointer<NcmContentMetaDatabase>, out_key:Pointer<NcmContentMetaKey>, id:UInt64):ResultType;

    /**
     * @param db
     * @param out_entries_total
     * @param out_entries_written
     * @param out_keys
     * @param count
     * @param meta_type
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseListApplication")
    extern public static function ncmContentMetaDatabaseListApplication(db:Pointer<NcmContentMetaDatabase>, out_entries_total:Pointer<Int32>, out_entries_written:Pointer<Int32>, out_keys:Pointer<NcmApplicationContentMetaKey>, count:Int32, meta_type:NcmContentMetaType):ResultType;

    /**
     * @param db
     * @param out
     * @param key
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseHas")
    extern public static function ncmContentMetaDatabaseHas(db:Pointer<NcmContentMetaDatabase>, out:Pointer<Bool>, key:ConstPointer<NcmContentMetaKey>):ResultType;

    /**
     * @param db
     * @param out
     * @param keys
     * @param count
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseHasAll")
    extern public static function ncmContentMetaDatabaseHasAll(db:Pointer<NcmContentMetaDatabase>, out:Pointer<Bool>, keys:ConstPointer<NcmContentMetaKey>, count:Int32):ResultType;

    /**
     * @param db
     * @param out_size
     * @param key
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGetSize")
    extern public static function ncmContentMetaDatabaseGetSize(db:Pointer<NcmContentMetaDatabase>, out_size:Pointer<UInt64>, key:ConstPointer<NcmContentMetaKey>):ResultType;

    /**
     * @param db
     * @param out_version
     * @param key
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGetRequiredSystemVersion")
    extern public static function ncmContentMetaDatabaseGetRequiredSystemVersion(db:Pointer<NcmContentMetaDatabase>, out_version:Pointer<UInt32>, key:ConstPointer<NcmContentMetaKey>):ResultType;

    /**
     * @param db
     * @param out_patch_id
     * @param key
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGetPatchContentMetaId")
    extern public static function ncmContentMetaDatabaseGetPatchContentMetaId(db:Pointer<NcmContentMetaDatabase>, out_patch_id:Pointer<UInt64>, key:ConstPointer<NcmContentMetaKey>):ResultType;

    /**
     * @param db
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseDisableForcibly")
    extern public static function ncmContentMetaDatabaseDisableForcibly(db:Pointer<NcmContentMetaDatabase>):ResultType;

    /**
     * @param db
     * @param out_orphaned
     * @param content_ids
     * @param count
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseLookupOrphanContent")
    extern public static function ncmContentMetaDatabaseLookupOrphanContent(db:Pointer<NcmContentMetaDatabase>, out_orphaned:Pointer<Bool>, content_ids:ConstPointer<NcmContentId>, count:Int32):ResultType;

    /**
     * @param db
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseCommit")
    extern public static function ncmContentMetaDatabaseCommit(db:Pointer<NcmContentMetaDatabase>):ResultType;

    /**
     * @param db
     * @param out
     * @param key
     * @param content_id
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseHasContent")
    extern public static function ncmContentMetaDatabaseHasContent(db:Pointer<NcmContentMetaDatabase>, out:Pointer<Bool>, key:ConstPointer<NcmContentMetaKey>, content_id:ConstPointer<NcmContentId>):ResultType;

    /**
     * @param db
     * @param out_entries_written
     * @param out_meta_info
     * @param count
     * @param key
     * @param start_index
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseListContentMetaInfo")
    extern public static function ncmContentMetaDatabaseListContentMetaInfo(db:Pointer<NcmContentMetaDatabase>, out_entries_written:Pointer<Int32>, out_meta_info:CppVoid, count:Int32, key:ConstPointer<NcmContentMetaKey>, start_index:Int32):ResultType;

    /**
     * @param db
     * @param key
     * @param out
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGetAttributes")
    extern public static function ncmContentMetaDatabaseGetAttributes(db:Pointer<NcmContentMetaDatabase>, key:ConstPointer<NcmContentMetaKey>, out:Pointer<UInt8>):ResultType;

    /**
     * @param db
     * @param out_version
     * @param key
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGetRequiredApplicationVersion")
    extern public static function ncmContentMetaDatabaseGetRequiredApplicationVersion(db:Pointer<NcmContentMetaDatabase>, out_version:Pointer<UInt32>, key:ConstPointer<NcmContentMetaKey>):ResultType;

    /**
     * @param db
     * @param out_content_id
     * @param key
     * @param type
     * @param id_offset
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGetContentIdByTypeAndIdOffset")
    extern public static function ncmContentMetaDatabaseGetContentIdByTypeAndIdOffset(db:Pointer<NcmContentMetaDatabase>, out_content_id:Pointer<NcmContentId>, key:ConstPointer<NcmContentMetaKey>, type:NcmContentType, id_offset:UInt8):ResultType;

    /**
     * @param db
     * @param out
     * @param key
     *
     * @return ResultType
     */
    @:native("ncmContentMetaDatabaseGetPlatform")
    extern public static function ncmContentMetaDatabaseGetPlatform(db:Pointer<NcmContentMetaDatabase>, out:Pointer<UInt8>, key:ConstPointer<NcmContentMetaKey>):ResultType;
}

/**
 * ContentMetaDatabase
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentMetaDatabase")
@:structAccess
extern class NcmContentMetaDatabase {
    /**
     * IContentMetaDatabase
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ContentStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentStorage")
@:structAccess
extern class NcmContentStorage {
    /**
     * IContentStorage
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * RightsId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmRightsId")
@:structAccess
extern class NcmRightsId {
    /**
     * rights_id
     */
    @:native("rights_id")
    extern public var rights_id:FsRightsId;

    /**
     * [3.0.0+]
     */
    @:native("key_generation")
    extern public var key_generation:UInt8;

    /**
     * [3.0.0+]
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmApplicationContentMetaKey structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmApplicationContentMetaKey")
@:structAccess
extern class NcmApplicationContentMetaKey {
    /**
     * key
     */
    @:native("key")
    extern public var key:NcmContentMetaKey;

    /**
     * application_id
     */
    @:native("application_id")
    extern public var application_id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmContentId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentId")
@:structAccess
extern class NcmContentId {
    /**
     * c
     */
    @:native("c")
    extern public var c:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmContentInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentInfo")
@:structAccess
extern class NcmContentInfo {
    /**
     * content_id
     */
    @:native("content_id")
    extern public var content_id:NcmContentId;

    /**
     * size_low
     */
    @:native("size_low")
    extern public var size_low:UInt32;

    /**
     * size_high
     */
    @:native("size_high")
    extern public var size_high:UInt8;

    /**
     * attr
     */
    @:native("attr")
    extern public var attr:UInt8;

    /**
     * content_type
     */
    @:native("content_type")
    extern public var content_type:UInt8;

    /**
     * id_offset
     */
    @:native("id_offset")
    extern public var id_offset:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmContentInstallType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentInstallType")
@:structAccess
extern class NcmContentInstallType {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmContentMetaKey structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentMetaKey")
@:structAccess
extern class NcmContentMetaKey {
    /**
     * + @oaram[in] id Player controller, must be <8.
     */
    @:native("id")
    extern public var id:UInt64;

    /**
     * version
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * type
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * install_type
     */
    @:native("install_type")
    extern public var install_type:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("padding")
    extern public var padding:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmContentMetaType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentMetaType")
@:structAccess
extern class NcmContentMetaType {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmContentType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentType")
@:structAccess
extern class NcmContentType {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmPlaceHolderId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmPlaceHolderId")
@:structAccess
extern class NcmPlaceHolderId {
    /**
     * uuid
     */
    @:native("uuid")
    extern public var uuid:Uuid;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmProgramLocation structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmProgramLocation")
@:structAccess
extern class NcmProgramLocation {
    /**
     * program_id
     */
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * storageID
     */
    @:native("storageID")
    extern public var storageID:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NcmStorageId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmStorageId")
@:structAccess
extern class NcmStorageId {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
