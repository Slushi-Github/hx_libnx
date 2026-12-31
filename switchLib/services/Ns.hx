// ns.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.*;
import switchLib.*;
import switchLib.applets.*;
import switchLib.sf.*;
import switchLib.*;
import switchLib.services.Acc;
import switchLib.kernel.Tmem;
import switchLib.Nacp;
import switchLib.services.Async;
import switchLib.services.Ncm;
import switchLib.services.Fs;
import switchLib.applets.Error;

/**
 * EulaDataPath
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsEulaDataPath")
@:structAccess
extern class NsEulaDataPath {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ShellEvent
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsShellEvent")
extern class NsShellEvent {
    /**
     * None
     */
    @:native("NsShellEvent_None")
    extern public static var NsShellEvent_None(default, never):Int;

    /**
     * Exit
     */
    @:native("NsShellEvent_Exit")
    extern public static var NsShellEvent_Exit(default, never):Int;

    /**
     * Start
     */
    @:native("NsShellEvent_Start")
    extern public static var NsShellEvent_Start(default, never):Int;

    /**
     * Crash
     */
    @:native("NsShellEvent_Crash")
    extern public static var NsShellEvent_Crash(default, never):Int;

    /**
     * Debug
     */
    @:native("NsShellEvent_Debug")
    extern public static var NsShellEvent_Debug(default, never):Int;
}

/**
 * ApplicationControlSource
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationControlSource")
extern class NsApplicationControlSource {
    /**
     * Returns data from cache.
     */
    @:native("NsApplicationControlSource_CacheOnly")
    extern public static var NsApplicationControlSource_CacheOnly(default, never):Int;

    /**
     * Returns data from storage if not present in cache.
     */
    @:native("NsApplicationControlSource_Storage")
    extern public static var NsApplicationControlSource_Storage(default, never):Int;

    /**
     * Returns data from storage without using cache.
     */
    @:native("NsApplicationControlSource_StorageOnly")
    extern public static var NsApplicationControlSource_StorageOnly(default, never):Int;
}

/**
 * BackgroundNetworkUpdateState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsBackgroundNetworkUpdateState")
extern class NsBackgroundNetworkUpdateState {
    /**
     * No sysupdate task exists.
     */
    @:native("NsBackgroundNetworkUpdateState_None")
    extern public static var NsBackgroundNetworkUpdateState_None(default, never):Int;

    /**
     * Sysupdate download in progress.
     */
    @:native("NsBackgroundNetworkUpdateState_Downloading")
    extern public static var NsBackgroundNetworkUpdateState_Downloading(default, never):Int;

    /**
     * Sysupdate ready, pending install.
     */
    @:native("NsBackgroundNetworkUpdateState_Ready")
    extern public static var NsBackgroundNetworkUpdateState_Ready(default, never):Int;
}

/**
 * LatestSystemUpdate
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsLatestSystemUpdate")
extern class NsLatestSystemUpdate {
    /**
     * UpToDate
     */
    @:native("NsLatestSystemUpdate_UpToDate")
    extern public static var NsLatestSystemUpdate_UpToDate(default, never):Int;

    /**
     * Downloaded
     */
    @:native("NsLatestSystemUpdate_Downloaded")
    extern public static var NsLatestSystemUpdate_Downloaded(default, never):Int;

    /**
     * NeedsDownload
     */
    @:native("NsLatestSystemUpdate_NeedsDownload")
    extern public static var NsLatestSystemUpdate_NeedsDownload(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Ns {
    /**
     * Initialize ns services. Uses ns:am on pre-3.0.0, ns:am2 on [3.0.0+].
     *
     * @return ResultType
     */
    @:native("nsInitialize")
    extern public static function nsInitialize():ResultType;

    /**
     * Exit ns services.
     */
    @:native("nsExit")
    extern public static function nsExit():Void;

    /**
     * Gets the Service object for the actual ns:* service session. Only initialized on [3.0.0+], on
     * pre-3.0.0 see nsGetServiceSession_ApplicationManagerInterface.
     *
     * @see switchLib.services.Ns.nsGetServiceSession_ApplicationManagerInterface
     *
     * @return Pointer<Service>
     */
    @:native("nsGetServiceSession_GetterInterface")
    extern public static function nsGetServiceSession_GetterInterface():Pointer<Service>;

    /**
     * Gets the Service object for IApplicationManagerInterface. Only initialized on pre-3.0.0, on
     * [3.0.0+] use nsGetApplicationManagerInterface.
     *
     * @see switchLib.services.Ns.nsGetApplicationManagerInterface
     *
     * @return Pointer<Service>
     */
    @:native("nsGetServiceSession_ApplicationManagerInterface")
    extern public static function nsGetServiceSession_ApplicationManagerInterface():Pointer<Service>;

    /**
     * Gets the Service object for IDynamicRightsInterface via the cmd for that.
     * Only available on [6.0.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetDynamicRightsInterface")
    extern public static function nsGetDynamicRightsInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IReadOnlyApplicationControlDataInterface via the cmd for that.
     * Only available on [5.1.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetReadOnlyApplicationControlDataInterface")
    extern public static function nsGetReadOnlyApplicationControlDataInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IReadOnlyApplicationRecordInterface via the cmd for that.
     * Only available on [5.0.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetReadOnlyApplicationRecordInterface")
    extern public static function nsGetReadOnlyApplicationRecordInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IECommerceInterface via the cmd for that.
     * Only available on [4.0.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetECommerceInterface")
    extern public static function nsGetECommerceInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IApplicationVersionInterface via the cmd for that.
     * Only available on [4.0.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetApplicationVersionInterface")
    extern public static function nsGetApplicationVersionInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IFactoryResetInterface via the cmd for that.
     * Only available on [3.0.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetFactoryResetInterface")
    extern public static function nsGetFactoryResetInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IAccountProxyInterface via the cmd for that.
     * Only available on [3.0.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetAccountProxyInterface")
    extern public static function nsGetAccountProxyInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IApplicationManagerInterface via the cmd for that.
     * Only available on [3.0.0+], on prior sysvers use
     * nsGetServiceSession_ApplicationManagerInterface.
     *
     * @param srv_out
     *
     * @see switchLib.services.Ns.nsGetServiceSession_ApplicationManagerInterface
     *
     * @return ResultType
     */
    @:native("nsGetApplicationManagerInterface")
    extern public static function nsGetApplicationManagerInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IDownloadTaskInterface via the cmd for that.
     * Only available on [3.0.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetDownloadTaskInterface")
    extern public static function nsGetDownloadTaskInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IContentManagementInterface via the cmd for that.
     * Only available on [3.0.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetContentManagementInterface")
    extern public static function nsGetContentManagementInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IDocumentInterface via the cmd for that.
     * Only available on [3.0.0+].
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("nsGetDocumentInterface")
    extern public static function nsGetDocumentInterface(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the NsApplicationControlData for the specified application.
     *
     * Uses nsGetReadOnlyApplicationControlDataInterface on [5.1.0+], otherwise
     * IApplicationManagerInterface is used.
     *
     * @param source Source, official sw uses ::NsApplicationControlSource_Storage.
     * @param application_id ApplicationId.
     * @param buffer NsApplicationControlData
     * @param size Size of the buffer.
     * @param actual_size Actual output size.
     *
     * @see switchLib.services.NsApplicationControlData
     * @see switchLib.services.Ns.nsGetReadOnlyApplicationControlDataInterface
     *
     * @return ResultType
     */
    @:native("nsGetApplicationControlData")
    extern public static function nsGetApplicationControlData(source:Int, application_id:UInt64, buffer:Pointer<NsApplicationControlData>, size:SizeT, actual_size:Pointer<UInt64>):ResultType;

    /**
     * Gets the NsApplicationControlData for the specified application.
     *
     * Only available on [19.0.0+].
     *
     * @param source Source, official sw uses ::NsApplicationControlSource_Storage.
     * @param application_id ApplicationId.
     * @param buffer NsApplicationControlData
     * @param size Size of the buffer.
     * @param flag1 Default is 0. 0xFF speeds up execution.
     * @param flag2 Default is 0.
     * @param actual_size Actual output size.
     * @param unk Returned with size, always 0.
     *
     * @see switchLib.services.NsApplicationControlData
     *
     * @return ResultType
     */
    @:native("nsGetApplicationControlData2")
    extern public static function nsGetApplicationControlData2(source:Int, application_id:UInt64, buffer:Pointer<NsApplicationControlData>, size:SizeT, flag1:UInt8, flag2:UInt8, actual_size:Pointer<UInt64>, unk:Pointer<UInt32>):ResultType;

    /**
     * GetApplicationDesiredLanguage. Selects a NacpLanguageEntry to use from the specified
     * NacpStruct.
     *
     * Uses nsGetReadOnlyApplicationControlDataInterface on [5.1.0+], otherwise
     * IApplicationManagerInterface is used.
     *
     * @param nacp NacpStruct
     * @param langentry NacpLanguageEntry
     *
     * @see switchLib.NacpLanguageEntry
     * @see switchLib.NacpStruct
     * @see switchLib.services.Ns.nsGetReadOnlyApplicationControlDataInterface
     *
     * @return ResultType
     */
    @:native("nsGetApplicationDesiredLanguage")
    extern public static function nsGetApplicationDesiredLanguage(nacp:Pointer<NacpStruct>, langentry:Pointer<Pointer<NacpLanguageEntry>>):ResultType;

    /**
     * RequestLinkDevice
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * Only available on [4.0.0+].
     *
     * @param a AsyncResult
     * @param uid AccountUid
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncResult
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsRequestLinkDevice")
    extern public static function nsRequestLinkDevice(a:Pointer<AsyncResult>, uid:AccountUid):ResultType;

    /**
     * RequestSyncRights
     *
     * Only available on [6.0.0+].
     *
     * @param a AsyncResult
     *
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("nsRequestSyncRights")
    extern public static function nsRequestSyncRights(a:Pointer<AsyncResult>):ResultType;

    /**
     * RequestUnlinkDevice
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * Only available on [6.0.0+].
     *
     * @param a AsyncResult
     * @param uid AccountUid
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncResult
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsRequestUnlinkDevice")
    extern public static function nsRequestUnlinkDevice(a:Pointer<AsyncResult>, uid:AccountUid):ResultType;

    /**
     * ResetToFactorySettings
     *
     * Uses nsGetFactoryResetInterface on [3.0.0+], otherwise IApplicationManagerInterface is used.
     *
     * @see switchLib.services.Ns.nsGetFactoryResetInterface
     *
     * @return ResultType
     */
    @:native("nsResetToFactorySettings")
    extern public static function nsResetToFactorySettings():ResultType;

    /**
     * ResetToFactorySettingsWithoutUserSaveData
     *
     * Uses nsGetFactoryResetInterface on [3.0.0+], otherwise IApplicationManagerInterface is used.
     *
     * @see switchLib.services.Ns.nsGetFactoryResetInterface
     *
     * @return ResultType
     */
    @:native("nsResetToFactorySettingsWithoutUserSaveData")
    extern public static function nsResetToFactorySettingsWithoutUserSaveData():ResultType;

    /**
     * ResetToFactorySettingsForRefurbishment
     *
     * Uses nsGetFactoryResetInterface on [3.0.0+], otherwise IApplicationManagerInterface is used.
     *
     * Only available on [2.0.0+].
     *
     * @see switchLib.services.Ns.nsGetFactoryResetInterface
     *
     * @return ResultType
     */
    @:native("nsResetToFactorySettingsForRefurbishment")
    extern public static function nsResetToFactorySettingsForRefurbishment():ResultType;

    /**
     * ResetToFactorySettingsWithPlatformRegion
     *
     * Only available on [9.1.0+].
     *
     * @return ResultType
     */
    @:native("nsResetToFactorySettingsWithPlatformRegion")
    extern public static function nsResetToFactorySettingsWithPlatformRegion():ResultType;

    /**
     * ResetToFactorySettingsWithPlatformRegionAuthentication
     *
     * Only available on [9.1.0+].
     *
     * @return ResultType
     */
    @:native("nsResetToFactorySettingsWithPlatformRegionAuthentication")
    extern public static function nsResetToFactorySettingsWithPlatformRegionAuthentication():ResultType;

    /**
     * Gets an listing of NsApplicationRecord.
     *
     * @param records Output array of NsApplicationRecord.
     * @param count Size of the records array in entries.
     * @param entry_offset Starting entry offset.
     * @param out_entrycount Total output entries.
     *
     * @see switchLib.services.NsApplicationRecord
     *
     * @return ResultType
     */
    @:native("nsListApplicationRecord")
    extern public static function nsListApplicationRecord(records:Pointer<NsApplicationRecord>, count:Int32, entry_offset:Int32, out_entrycount:Pointer<Int32>):ResultType;

    /**
     * GetApplicationRecordUpdateSystemEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("nsGetApplicationRecordUpdateSystemEvent")
    extern public static function nsGetApplicationRecordUpdateSystemEvent(out_event:Pointer<Event>):ResultType;

    /**
     * GetApplicationViewDeprecated
     *
     * On [3.0.0+] you should generally use nsGetApplicationView instead.
     *
     * @param views Output array of NsApplicationViewDeprecated.
     * @param application_ids Input array of ApplicationIds.
     * @param count Size of the input/output arrays in entries.
     *
     * @see switchLib.services.Ns.nsGetApplicationView
     * @see switchLib.services.NsApplicationViewDeprecated
     *
     * @return ResultType
     */
    @:native("nsGetApplicationViewDeprecated")
    extern public static function nsGetApplicationViewDeprecated(views:Pointer<NsApplicationViewDeprecated>, application_ids:ConstPointer<UInt64>, count:Int32):ResultType;

    /**
     * DeleteApplicationEntity
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsDeleteApplicationEntity")
    extern public static function nsDeleteApplicationEntity(application_id:UInt64):ResultType;

    /**
     * DeleteApplicationCompletely
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsDeleteApplicationCompletely")
    extern public static function nsDeleteApplicationCompletely(application_id:UInt64):ResultType;

    /**
     * DeleteRedundantApplicationEntity
     *
     * @return ResultType
     */
    @:native("nsDeleteRedundantApplicationEntity")
    extern public static function nsDeleteRedundantApplicationEntity():ResultType;

    /**
     * IsApplicationEntityMovable
     *
     * @param application_id ApplicationId.
     * @param storage_id NcmStorageId
     * @param out Output flag.
     *
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("nsIsApplicationEntityMovable")
    extern public static function nsIsApplicationEntityMovable(application_id:UInt64, storage_id:NcmStorageId, out:Pointer<Bool>):ResultType;

    /**
     * MoveApplicationEntity
     *
     * Only available on [1.0.0-9.2.0].
     *
     * @param application_id ApplicationId.
     * @param storage_id NcmStorageId
     *
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("nsMoveApplicationEntity")
    extern public static function nsMoveApplicationEntity(application_id:UInt64, storage_id:NcmStorageId):ResultType;

    /**
     * RequestApplicationUpdateInfo
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * @param a AsyncValue. The data that can be read from this is u8 ApplicationUpdateInfo. qlaunch
     * just checks whether this is 0.
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("nsRequestApplicationUpdateInfo")
    extern public static function nsRequestApplicationUpdateInfo(a:Pointer<AsyncValue>, application_id:UInt64):ResultType;

    /**
     * CancelApplicationDownload
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsCancelApplicationDownload")
    extern public static function nsCancelApplicationDownload(application_id:UInt64):ResultType;

    /**
     * ResumeApplicationDownload
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsResumeApplicationDownload")
    extern public static function nsResumeApplicationDownload(application_id:UInt64):ResultType;

    /**
     * CheckApplicationLaunchVersion
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsCheckApplicationLaunchVersion")
    extern public static function nsCheckApplicationLaunchVersion(application_id:UInt64):ResultType;

    /**
     * CalculateApplicationApplyDeltaRequiredSize
     *
     * @param application_id ApplicationId.
     * @param storage_id Output NcmStorageId.
     * @param size Output size.
     *
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("nsCalculateApplicationDownloadRequiredSize")
    extern public static function nsCalculateApplicationDownloadRequiredSize(application_id:UInt64, storage_id:Pointer<NcmStorageId>, size:Pointer<Int64>):ResultType;

    /**
     * CleanupSdCard
     *
     * @return ResultType
     */
    @:native("nsCleanupSdCard")
    extern public static function nsCleanupSdCard():ResultType;

    /**
     * GetSdCardMountStatusChangedEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @return ResultType
     */
    @:native("nsGetSdCardMountStatusChangedEvent")
    extern public static function nsGetSdCardMountStatusChangedEvent(out_event:Pointer<Event>):ResultType;

    /**
     * GetGameCardUpdateDetectionEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @return ResultType
     */
    @:native("nsGetGameCardUpdateDetectionEvent")
    extern public static function nsGetGameCardUpdateDetectionEvent(out_event:Pointer<Event>):ResultType;

    /**
     * DisableApplicationAutoDelete
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsDisableApplicationAutoDelete")
    extern public static function nsDisableApplicationAutoDelete(application_id:UInt64):ResultType;

    /**
     * EnableApplicationAutoDelete
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsEnableApplicationAutoDelete")
    extern public static function nsEnableApplicationAutoDelete(application_id:UInt64):ResultType;

    /**
     * SetApplicationTerminateResult
     *
     * @param application_id ApplicationId.
     * @param res Result.
     *
     * @return ResultType
     */
    @:native("nsSetApplicationTerminateResult")
    extern public static function nsSetApplicationTerminateResult(application_id:UInt64, res:Result):ResultType;

    /**
     * ClearApplicationTerminateResult
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsClearApplicationTerminateResult")
    extern public static function nsClearApplicationTerminateResult(application_id:UInt64):ResultType;

    /**
     * GetLastSdCardMountUnexpectedResult
     *
     * @return ResultType
     */
    @:native("nsGetLastSdCardMountUnexpectedResult")
    extern public static function nsGetLastSdCardMountUnexpectedResult():ResultType;

    /**
     * Opens a NsRequestServerStopper.
     *
     * Only available on [2.0.0+].
     *
     * @param r NsRequestServerStopper
     *
     * @see switchLib.services.NsRequestServerStopper
     *
     * @return ResultType
     */
    @:native("nsGetRequestServerStopper")
    extern public static function nsGetRequestServerStopper(r:Pointer<NsRequestServerStopper>):ResultType;

    /**
     * CancelApplicationApplyDelta
     *
     * Only available on [3.0.0+].
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsCancelApplicationApplyDelta")
    extern public static function nsCancelApplicationApplyDelta(application_id:UInt64):ResultType;

    /**
     * ResumeApplicationApplyDelta
     *
     * Only available on [3.0.0+].
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsResumeApplicationApplyDelta")
    extern public static function nsResumeApplicationApplyDelta(application_id:UInt64):ResultType;

    /**
     * CalculateApplicationApplyDeltaRequiredSize
     *
     * Only available on [3.0.0+].
     *
     * @param application_id ApplicationId.
     * @param storage_id Output NcmStorageId.
     * @param size Output size.
     *
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("nsCalculateApplicationApplyDeltaRequiredSize")
    extern public static function nsCalculateApplicationApplyDeltaRequiredSize(application_id:UInt64, storage_id:Pointer<NcmStorageId>, size:Pointer<Int64>):ResultType;

    /**
     * ResumeAll
     *
     * Only available on [3.0.0+].
     *
     * @return ResultType
     */
    @:native("nsResumeAll")
    extern public static function nsResumeAll():ResultType;

    /**
     * Temporarily mounts the specified fs ContentStorage, then uses fs
     * GetTotalSpaceSize/GetFreeSpaceSize with that mounted ContentStorage.
     *
     * Only available on [3.0.0+].
     *
     * @param storage_id NcmStorageId, must be ::NcmStorageId_BuiltInUser or ::NcmStorageId_SdCard.
     * @param total_space_size Output from GetTotalSpaceSize.
     * @param free_space_size Output from GetFreeSpaceSize.
     *
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("nsGetStorageSize")
    extern public static function nsGetStorageSize(storage_id:NcmStorageId, total_space_size:Pointer<Int64>, free_space_size:Pointer<Int64>):ResultType;

    /**
     * RequestUpdateApplication2
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * Only available on [4.0.0+].
     *
     * @param a AsyncResult
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("nsRequestUpdateApplication2")
    extern public static function nsRequestUpdateApplication2(a:Pointer<AsyncResult>, application_id:UInt64):ResultType;

    /**
     * DeleteUserSaveDataAll
     *
     * @param p NsProgressMonitorForDeleteUserSaveDataAll
     * @param uid AccountUid
     *
     * @see switchLib.services.NsProgressMonitorForDeleteUserSaveDataAll
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsDeleteUserSaveDataAll")
    extern public static function nsDeleteUserSaveDataAll(p:Pointer<NsProgressMonitorForDeleteUserSaveDataAll>, uid:AccountUid):ResultType;

    /**
     * DeleteUserSystemSaveData
     *
     * @param uid AccountUid
     * @param system_save_data_id SystemSaveDataId
     *
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsDeleteUserSystemSaveData")
    extern public static function nsDeleteUserSystemSaveData(uid:AccountUid, system_save_data_id:UInt64):ResultType;

    /**
     * DeleteSaveData
     *
     * Only available on [6.0.0+].
     *
     * @param save_data_space_id FsSaveDataSpaceId
     * @param save_data_id SaveDataId
     *
     * @see switchLib.services.FsSaveDataSpaceId
     *
     * @return ResultType
     */
    @:native("nsDeleteSaveData")
    extern public static function nsDeleteSaveData(save_data_space_id:Int, save_data_id:UInt64):ResultType;

    /**
     * UnregisterNetworkServiceAccount
     *
     * @param uid AccountUid
     *
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsUnregisterNetworkServiceAccount")
    extern public static function nsUnregisterNetworkServiceAccount(uid:AccountUid):ResultType;

    /**
     * UnregisterNetworkServiceAccountWithUserSaveDataDeletion
     *
     * Only available on [6.0.0+].
     *
     * @param uid AccountUid
     *
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsUnregisterNetworkServiceAccountWithUserSaveDataDeletion")
    extern public static function nsUnregisterNetworkServiceAccountWithUserSaveDataDeletion(uid:AccountUid):ResultType;

    /**
     * RequestDownloadApplicationControlData
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * @param a AsyncResult
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("nsRequestDownloadApplicationControlData")
    extern public static function nsRequestDownloadApplicationControlData(a:Pointer<AsyncResult>, application_id:UInt64):ResultType;

    /**
     * ListApplicationTitle
     *
     * The data available with asyncValueGet is a s32 for the offset within the buffer where the
     * output data is located, asyncValueGetSize returns the total byte-size of the data located
     * here. The data located here is the NacpLanguageEntry for each specified ApplicationId.
     *
     * Only available on [8.0.0+].
     *
     * @param a AsyncValue
     * @param source Source, qlaunch uses ::NsApplicationControlSource_Storage.
     * @param application_ids Input array of ApplicationIds.
     * @param count Size of the application_ids array in entries.
     * @param buffer 0x1000-byte aligned buffer for TransferMemory. This buffer must not be accessed
     * until the async operation finishes.
     * @param size 0x1000-byte aligned buffer size for TransferMemory. This must be at least:
     * count*sizeof(NacpLanguageEntry) + count*sizeof(u64) + count*sizeof(NsApplicationControlData).
     *
     * @see switchLib.services.Async.asyncValueGet
     * @see switchLib.services.Async.asyncValueGetSize
     * @see switchLib.NacpLanguageEntry
     * @see switchLib.services.AsyncValue
     * @see switchLib.services.NsApplicationControlData
     *
     * @return ResultType
     */
    @:native("nsListApplicationTitle")
    extern public static function nsListApplicationTitle(a:Pointer<AsyncValue>, source:Int, application_ids:ConstPointer<UInt64>, count:Int32, buffer:CppVoid, size:SizeT):ResultType;

    /**
     * ListApplicationIcon
     *
     * The data available with asyncValueGet is a s32 for the offset within the buffer where the
     * output data is located, asyncValueGetSize returns the total byte-size of the data located
     * here. This data is: an u64 for total entries, an array of u64s for each icon size, then the
     * icon JPEGs for the specified ApplicationIds.
     *
     * Only available on [8.0.0+].
     *
     * @param a AsyncValue
     * @param source Source.
     * @param application_ids Input array of ApplicationIds.
     * @param count Size of the application_ids array in entries.
     * @param buffer 0x1000-byte aligned buffer for TransferMemory. This buffer must not be accessed
     * until the async operation finishes.
     * @param size 0x1000-byte aligned buffer size for TransferMemory. This must be at least: 0x4 +
     * count*sizeof(u64) + count*sizeof(NsApplicationControlData::icon) + count*sizeof(u64) +
     * sizeof(NsApplicationControlData).
     *
     * @see switchLib.services.Async.asyncValueGet
     * @see switchLib.services.Async.asyncValueGetSize
     * @see switchLib.services.AsyncValue
     * @see switchLib.services.NsApplicationControlData
     *
     * @return ResultType
     */
    @:native("nsListApplicationIcon")
    extern public static function nsListApplicationIcon(a:Pointer<AsyncValue>, source:Int, application_ids:ConstPointer<UInt64>, count:Int32, buffer:CppVoid, size:SizeT):ResultType;

    /**
     * RequestCheckGameCardRegistration
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * Only available on [2.0.0+].
     *
     * @param a AsyncResult
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("nsRequestCheckGameCardRegistration")
    extern public static function nsRequestCheckGameCardRegistration(a:Pointer<AsyncResult>, application_id:UInt64):ResultType;

    /**
     * RequestGameCardRegistrationGoldPoint
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * Only available on [2.0.0+].
     *
     * @param a AsyncValue. The data that can be read from this is 4-bytes.
     * @param uid AccountUid
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncValue
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsRequestGameCardRegistrationGoldPoint")
    extern public static function nsRequestGameCardRegistrationGoldPoint(a:Pointer<AsyncValue>, uid:AccountUid, application_id:UInt64):ResultType;

    /**
     * RequestRegisterGameCard
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * Only available on [2.0.0+].
     *
     * @param a AsyncResult
     * @param uid AccountUid
     * @param application_id ApplicationId.
     * @param inval Input value.
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncResult
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsRequestRegisterGameCard")
    extern public static function nsRequestRegisterGameCard(a:Pointer<AsyncResult>, uid:AccountUid, application_id:UInt64, inval:Int32):ResultType;

    /**
     * GetGameCardMountFailureEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * Only available on [3.0.0+].
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @return ResultType
     */
    @:native("nsGetGameCardMountFailureEvent")
    extern public static function nsGetGameCardMountFailureEvent(out_event:Pointer<Event>):ResultType;

    /**
     * IsGameCardInserted
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("nsIsGameCardInserted")
    extern public static function nsIsGameCardInserted(out:Pointer<Bool>):ResultType;

    /**
     * EnsureGameCardAccess
     *
     * Only available on [3.0.0+].
     *
     * @return ResultType
     */
    @:native("nsEnsureGameCardAccess")
    extern public static function nsEnsureGameCardAccess():ResultType;

    /**
     * GetLastGameCardMountFailureResult
     *
     * Only available on [3.0.0+].
     *
     * @return ResultType
     */
    @:native("nsGetLastGameCardMountFailureResult")
    extern public static function nsGetLastGameCardMountFailureResult():ResultType;

    /**
     * ListApplicationIdOnGameCard
     *
     * Only available on [5.0.0+].
     *
     * @param application_ids Output array of ApplicationIds.
     * @param count Size of the application_ids array in entries.
     * @param total_out Total output entries.
     *
     * @return ResultType
     */
    @:native("nsListApplicationIdOnGameCard")
    extern public static function nsListApplicationIdOnGameCard(application_ids:Pointer<UInt64>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * TouchApplication
     *
     * Only available on [2.0.0+].
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsTouchApplication")
    extern public static function nsTouchApplication(application_id:UInt64):ResultType;

    /**
     * IsApplicationUpdateRequested
     *
     * Only available on [2.0.0+].
     *
     * @param application_id ApplicationId.
     * @param flag Output flag, indicating whether out is valid.
     * @param out Output value.
     *
     * @return ResultType
     */
    @:native("nsIsApplicationUpdateRequested")
    extern public static function nsIsApplicationUpdateRequested(application_id:UInt64, flag:Pointer<Bool>, out:Pointer<UInt32>):ResultType;

    /**
     * WithdrawApplicationUpdateRequest
     *
     * Only available on [2.0.0+].
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("nsWithdrawApplicationUpdateRequest")
    extern public static function nsWithdrawApplicationUpdateRequest(application_id:UInt64):ResultType;

    /**
     * RequestVerifyAddOnContentsRights
     *
     * Only available on [3.0.0-9.2.0].
     *
     * @param a NsProgressAsyncResult
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.NsProgressAsyncResult
     *
     * @return ResultType
     */
    @:native("nsRequestVerifyAddOnContentsRights")
    extern public static function nsRequestVerifyAddOnContentsRights(a:Pointer<NsProgressAsyncResult>, application_id:UInt64):ResultType;

    /**
     * RequestVerifyApplication
     *
     * On pre-5.0.0 this uses cmd RequestVerifyApplicationDeprecated, otherwise cmd
     * RequestVerifyApplication is used.
     *
     * @param a NsProgressAsyncResult. The data available with nsProgressAsyncResultGetProgress is
     * basically the same as NsSystemUpdateProgress.
     * @param application_id ApplicationId.
     * @param unk Unknown. A default value of 0x7 can be used (which is what qlaunch uses). Only
     * used on [5.0.0+].
     * @param buffer 0x1000-byte aligned buffer for TransferMemory. This buffer must not be accessed
     * until the async operation finishes.
     * @param size 0x1000-byte aligned buffer size for TransferMemory. qlaunch uses size 0x100000.
     *
     * @see switchLib.services.NsProgressAsyncResult
     * @see switchLib.services.Ns.nsProgressAsyncResultGetProgress
     * @see switchLib.services.NsSystemUpdateProgress
     *
     * @return ResultType
     */
    @:native("nsRequestVerifyApplication")
    extern public static function nsRequestVerifyApplication(a:Pointer<NsProgressAsyncResult>, application_id:UInt64, unk:UInt32, buffer:CppVoid, size:SizeT):ResultType;

    /**
     * IsAnyApplicationEntityInstalled
     *
     * Only available on [2.0.0+].
     *
     * @param application_id ApplicationId.
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("nsIsAnyApplicationEntityInstalled")
    extern public static function nsIsAnyApplicationEntityInstalled(application_id:UInt64, out:Pointer<Bool>):ResultType;

    /**
     * CleanupUnavailableAddOnContents
     *
     * Only available on [6.0.0+].
     *
     * @param application_id ApplicationId.
     * @param uid AccountUid
     *
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsCleanupUnavailableAddOnContents")
    extern public static function nsCleanupUnavailableAddOnContents(application_id:UInt64, uid:AccountUid):ResultType;

    /**
     * EstimateSizeToMove
     *
     * Only available on [10.0.0+].
     *
     * @param storage_ids Array of u8 NcmStorageId.
     * @param count Size of the storage_ids array in entries.
     * @param storage_id storage_id NcmStorageId
     * @param flags Flags
     * @param application_id ApplicationId.
     * @param out Output value.
     *
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("nsEstimateSizeToMove")
    extern public static function nsEstimateSizeToMove(storage_ids:Pointer<UInt8>, count:Int32, storage_id:NcmStorageId, flags:UInt32, application_id:UInt64, out:Pointer<Int64>):ResultType;

    /**
     * FormatSdCard
     *
     * Only available on [2.0.0+].
     *
     * @return ResultType
     */
    @:native("nsFormatSdCard")
    extern public static function nsFormatSdCard():ResultType;

    /**
     * NeedsSystemUpdateToFormatSdCard
     *
     * Only available on [2.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("nsNeedsSystemUpdateToFormatSdCard")
    extern public static function nsNeedsSystemUpdateToFormatSdCard(out:Pointer<Bool>):ResultType;

    /**
     * GetLastSdCardFormatUnexpectedResult
     *
     * Only available on [2.0.0+].
     *
     * @return ResultType
     */
    @:native("nsGetLastSdCardFormatUnexpectedResult")
    extern public static function nsGetLastSdCardFormatUnexpectedResult():ResultType;

    /**
     * GetApplicationView
     *
     * Only available on [3.0.0+], on prior system-versions use nsGetApplicationViewDeprecated
     * instead.
     *
     * @param views Output array of NsApplicationView.
     * @param application_ids Input array of ApplicationIds.
     * @param count Size of the input/output arrays in entries.
     *
     * @see switchLib.services.Ns.nsGetApplicationViewDeprecated
     * @see switchLib.services.NsApplicationView
     *
     * @return ResultType
     */
    @:native("nsGetApplicationView")
    extern public static function nsGetApplicationView(views:Pointer<NsApplicationView>, application_ids:ConstPointer<UInt64>, count:Int32):ResultType;

    /**
     * GetApplicationViewDownloadErrorContext
     *
     * Only available on [4.0.0+].
     *
     * @param application_id ApplicationId
     * @param context ErrorContext
     *
     * @see switchLib.applets.ErrorContext
     *
     * @return ResultType
     */
    @:native("nsGetApplicationViewDownloadErrorContext")
    extern public static function nsGetApplicationViewDownloadErrorContext(application_id:UInt64, context:Pointer<ErrorContext>):ResultType;

    /**
     * GetApplicationViewWithPromotionInfo
     *
     * Only available on [8.0.0+].
     *
     * @param out Output array of NsApplicationViewWithPromotionInfo.
     * @param application_ids Input array of ApplicationIds.
     * @param count Size of the input/output arrays in entries.
     *
     * @see switchLib.services.NsApplicationViewWithPromotionInfo
     *
     * @return ResultType
     */
    @:native("nsGetApplicationViewWithPromotionInfo")
    extern public static function nsGetApplicationViewWithPromotionInfo(out:Pointer<NsApplicationViewWithPromotionInfo>, application_ids:ConstPointer<UInt64>, count:Int32):ResultType;

    /**
     * RequestDownloadApplicationPrepurchasedRights
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * Only available on [4.0.0+].
     *
     * @param a AsyncResult
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("nsRequestDownloadApplicationPrepurchasedRights")
    extern public static function nsRequestDownloadApplicationPrepurchasedRights(a:Pointer<AsyncResult>, application_id:UInt64):ResultType;

    /**
     * Generates a NsSystemDeliveryInfo using the currently installed SystemUpdate meta.
     *
     * Only available on [4.0.0+].
     *
     * @param info NsSystemDeliveryInfo
     *
     * @see switchLib.services.NsSystemDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsGetSystemDeliveryInfo")
    extern public static function nsGetSystemDeliveryInfo(info:Pointer<NsSystemDeliveryInfo>):ResultType;

    /**
     * SelectLatestSystemDeliveryInfo
     *
     * This selects the NsSystemDeliveryInfo with the latest version from sys_list, using minimum
     * versions determined from app_list/state and base_info, etc.
     *
     * Only available on [4.0.0+].
     *
     * @param sys_list Input array of NsSystemDeliveryInfo.
     * @param sys_count Size of the sys_list array in entries.
     * @param base_info NsSystemDeliveryInfo
     * @param app_list Input array of NsApplicationDeliveryInfo. This can be NULL.
     * @param app_count Size of the app_list array in entries. This can be 0.
     * @param index Output index for the selected entry in sys_list, -1 if none found.
     *
     * @see switchLib.services.NsSystemDeliveryInfo
     * @see switchLib.services.NsApplicationDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsSelectLatestSystemDeliveryInfo")
    extern public static function nsSelectLatestSystemDeliveryInfo(sys_list:ConstPointer<NsSystemDeliveryInfo>, sys_count:Int32, base_info:ConstPointer<NsSystemDeliveryInfo>, app_list:ConstPointer<NsApplicationDeliveryInfo>, app_count:Int32, index:Pointer<Int32>):ResultType;

    /**
     * VerifyDeliveryProtocolVersion
     *
     * Only available on [4.0.0+].
     *
     * @param info NsSystemDeliveryInfo
     *
     * @see switchLib.services.NsSystemDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsVerifyDeliveryProtocolVersion")
    extern public static function nsVerifyDeliveryProtocolVersion(info:ConstPointer<NsSystemDeliveryInfo>):ResultType;

    /**
     * Generates NsApplicationDeliveryInfo for the specified ApplicationId.
     *
     * Only available on [4.0.0+].
     *
     * @param info Output array of NsApplicationDeliveryInfo.
     * @param count Size of the array in entries.
     * @param application_id ApplicationId
     * @param attr ApplicationDeliveryAttributeTag bitmask.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.NsApplicationDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsGetApplicationDeliveryInfo")
    extern public static function nsGetApplicationDeliveryInfo(info:Pointer<NsApplicationDeliveryInfo>, count:Int32, application_id:UInt64, attr:UInt32, total_out:Pointer<Int32>):ResultType;

    /**
     * HasAllContentsToDeliver
     *
     * Only available on [4.0.0+].
     *
     * @param info Input array of NsApplicationDeliveryInfo.
     * @param count Size of the array in entries. Must be value 1.
     * @param out Output flag.
     *
     * @see switchLib.services.NsApplicationDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsHasAllContentsToDeliver")
    extern public static function nsHasAllContentsToDeliver(info:ConstPointer<NsApplicationDeliveryInfo>, count:Int32, out:Pointer<Bool>):ResultType;

    /**
     * Both NsApplicationDeliveryInfo are validated, then the application_version in the
     * first/second NsApplicationDeliveryInfo are compared.
     *
     * Only available on [4.0.0+].
     *
     * @param info0 First input array of NsApplicationDeliveryInfo.
     * @param count0 Size of the info0 array in entries. Must be value 1.
     * @param info1 Second input array of NsApplicationDeliveryInfo.
     * @param count1 Size of the info1 array in entries. Must be value 1.
     * @param out Comparison result: -1 for less than, 0 for equal, and 1 for higher than.
     *
     * @see switchLib.services.NsApplicationDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsCompareApplicationDeliveryInfo")
    extern public static function nsCompareApplicationDeliveryInfo(info0:ConstPointer<NsApplicationDeliveryInfo>, count0:Int32, info1:ConstPointer<NsApplicationDeliveryInfo>, count1:Int32, out:Pointer<Int32>):ResultType;

    /**
     * CanDeliverApplication
     *
     * Only available on [4.0.0+].
     *
     * @param info0 First input array of NsApplicationDeliveryInfo.
     * @param count0 Size of the info0 array in entries. Must be value <=1, when 0 this will return
     * 0 with out set to 0.
     * @param info1 Second input array of NsApplicationDeliveryInfo.
     * @param count1 Size of the info1 array in entries. Must be value 1.
     * @param out Output flag.
     *
     * @see switchLib.services.NsApplicationDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsCanDeliverApplication")
    extern public static function nsCanDeliverApplication(info0:ConstPointer<NsApplicationDeliveryInfo>, count0:Int32, info1:ConstPointer<NsApplicationDeliveryInfo>, count1:Int32, out:Pointer<Bool>):ResultType;

    /**
     * ListContentMetaKeyToDeliverApplication
     *
     * Only available on [4.0.0+].
     *
     * @param meta Output array of NcmContentMetaKey.
     * @param meta_count Size of the meta array in entries. Must be at least 1, only 1 entry will be
     * returned.
     * @param meta_index Meta entry index. An output NcmContentMetaKey will not be returned when
     * this value is larger than 0.
     * @param info Input array of NsApplicationDeliveryInfo.
     * @param info_count Size of the info array in entries. Must be value 1.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.NcmContentMetaKey
     * @see switchLib.services.NsApplicationDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsListContentMetaKeyToDeliverApplication")
    extern public static function nsListContentMetaKeyToDeliverApplication(meta:Pointer<NcmContentMetaKey>, meta_count:Int32, meta_index:Int32, info:ConstPointer<NsApplicationDeliveryInfo>, info_count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * After validation, this sets the output bool by comparing system-version fields in the
     * NsSystemDeliveryInfo / info-array and with a state field, etc.
     *
     * Only available on [4.0.0+].
     *
     * @param info Input array of NsApplicationDeliveryInfo.
     * @param count Size of the info array in entries. Must be value 1.
     * @param sys_info NsSystemDeliveryInfo
     * @param out Output flag.
     *
     * @see switchLib.services.NsSystemDeliveryInfo
     * @see switchLib.services.NsApplicationDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsNeedsSystemUpdateToDeliverApplication")
    extern public static function nsNeedsSystemUpdateToDeliverApplication(info:ConstPointer<NsApplicationDeliveryInfo>, count:Int32, sys_info:ConstPointer<NsSystemDeliveryInfo>, out:Pointer<Bool>):ResultType;

    /**
     * EstimateRequiredSize
     *
     * Only available on [4.0.0+].
     *
     * @param meta Input array of NcmContentMetaKey.
     * @param count Size of the meta array in entries. When less than 1, this will return 0 with out
     * set to 0.
     * @param out Output size.
     *
     * @see switchLib.services.NcmContentMetaKey
     *
     * @return ResultType
     */
    @:native("nsEstimateRequiredSize")
    extern public static function nsEstimateRequiredSize(meta:ConstPointer<NcmContentMetaKey>, count:Int32, out:Pointer<Int64>):ResultType;

    /**
     * RequestReceiveApplication
     *
     * This is the Application version of nssuControlRequestReceiveSystemUpdate, see the notes for
     * that.
     *
     * Only available on [4.0.0+].
     *
     * @param a AsyncResult
     * @param addr Server IPv4 address.
     * @param port Socket port. qlaunch uses value 55556.
     * @param application_id ApplicationId
     * @param meta Input array of NcmContentMetaKey. The ::NcmContentMetaType must match
     * ::NcmContentMetaType_Patch.
     * @param count Size of the meta array in entries.
     * @param storage_id NcmStorageId. qlaunch uses ::NcmStorageId_Any.
     *
     * @see switchLib.services.Ns.nssuControlRequestReceiveSystemUpdate
     * @see switchLib.services.AsyncResult
     * @see switchLib.services.NcmContentMetaKey
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("nsRequestReceiveApplication")
    extern public static function nsRequestReceiveApplication(a:Pointer<AsyncResult>, addr:UInt32, port:UInt16, application_id:UInt64, meta:ConstPointer<NcmContentMetaKey>, count:Int32, storage_id:NcmStorageId):ResultType;

    /**
     * CommitReceiveApplication
     *
     * Only available on [4.0.0+].
     *
     * @param application_id ApplicationId
     *
     * @return ResultType
     */
    @:native("nsCommitReceiveApplication")
    extern public static function nsCommitReceiveApplication(application_id:UInt64):ResultType;

    /**
     * GetReceiveApplicationProgress
     *
     * Only available on [4.0.0+].
     *
     * @param application_id ApplicationId
     * @param out NsReceiveApplicationProgress
     *
     * @see switchLib.services.NsReceiveApplicationProgress
     *
     * @return ResultType
     */
    @:native("nsGetReceiveApplicationProgress")
    extern public static function nsGetReceiveApplicationProgress(application_id:UInt64, out:Pointer<NsReceiveApplicationProgress>):ResultType;

    /**
     * RequestSendApplication
     *
     * This is the Application version of nssuRequestSendSystemUpdate, see the notes for that.
     *
     * Only available on [4.0.0+].
     *
     * @param a AsyncResult
     * @param addr Client IPv4 address.
     * @param port Socket port. qlaunch uses value 55556.
     * @param application_id ApplicationId
     * @param meta Input array of NcmContentMetaKey. The ::NcmContentMetaType must match
     * ::NcmContentMetaType_Patch.
     * @param count Size of the meta array in entries.
     *
     * @see switchLib.services.Ns.nssuRequestSendSystemUpdate
     * @see switchLib.services.AsyncResult
     * @see switchLib.services.NcmContentMetaKey
     *
     * @return ResultType
     */
    @:native("nsRequestSendApplication")
    extern public static function nsRequestSendApplication(a:Pointer<AsyncResult>, addr:UInt32, port:UInt16, application_id:UInt64, meta:ConstPointer<NcmContentMetaKey>, count:Int32):ResultType;

    /**
     * GetSendApplicationProgress
     *
     * Only available on [4.0.0+].
     *
     * @param application_id ApplicationId
     * @param out NsSendApplicationProgress
     *
     * @see switchLib.services.NsSendApplicationProgress
     *
     * @return ResultType
     */
    @:native("nsGetSendApplicationProgress")
    extern public static function nsGetSendApplicationProgress(application_id:UInt64, out:Pointer<NsSendApplicationProgress>):ResultType;

    /**
     * Both NsSystemDeliveryInfo are validated, then the system_update_version in the first/second
     * NsSystemDeliveryInfo are compared.
     *
     * Only available on [4.0.0+].
     *
     * @param info0 First NsSystemDeliveryInfo.
     * @param info1 Second NsSystemDeliveryInfo.
     * @param out Comparison result: -1 for less than, 0 for equal, and 1 for higher than.
     *
     * @see switchLib.services.NsSystemDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsCompareSystemDeliveryInfo")
    extern public static function nsCompareSystemDeliveryInfo(info0:ConstPointer<NsSystemDeliveryInfo>, info1:ConstPointer<NsSystemDeliveryInfo>, out:Pointer<Int32>):ResultType;

    /**
     * ListNotCommittedContentMeta
     *
     * Only available on [4.0.0+].
     *
     * @param meta Output array of NcmContentMetaKey.
     * @param count Size of the meta array in entries.
     * @param application_id ApplicationId
     * @param unk Unknown.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.NcmContentMetaKey
     *
     * @return ResultType
     */
    @:native("nsListNotCommittedContentMeta")
    extern public static function nsListNotCommittedContentMeta(meta:Pointer<NcmContentMetaKey>, count:Int32, application_id:UInt64, unk:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * This extracts data from the input array for hashing with SHA256, with validation being done
     * when handling each entry.
     *
     * Only available on [5.0.0+].
     *
     * @param info Input array of NsApplicationDeliveryInfo.
     * @param count Size of the array in entries.
     * @param out_hash Output 0x20-byte SHA256 hash.
     *
     * @see switchLib.services.NsApplicationDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nsGetApplicationDeliveryInfoHash")
    extern public static function nsGetApplicationDeliveryInfoHash(info:ConstPointer<NsApplicationDeliveryInfo>, count:Int32, out_hash:Pointer<UInt8>):ResultType;

    /**
     * GetApplicationTerminateResult
     *
     * Only available on [6.0.0+].
     *
     * @param application_id ApplicationId.
     * @param res Output Result.
     *
     * @return ResultType
     */
    @:native("nsGetApplicationTerminateResult")
    extern public static function nsGetApplicationTerminateResult(application_id:UInt64, res:Pointer<Result>):ResultType;

    /**
     * GetApplicationRightsOnClient
     *
     * Only available on [6.0.0+].
     *
     * @param rights Output array of NsApplicationRightsOnClient.
     * @param count Size of the rights array in entries. qlaunch uses value 3 for this.
     * @param application_id ApplicationId
     * @param uid AccountUid, can optionally be all-zero.
     * @param flags Flags. Official sw hard-codes this to value 0x3.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.NsApplicationRightsOnClient
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsGetApplicationRightsOnClient")
    extern public static function nsGetApplicationRightsOnClient(rights:Pointer<NsApplicationRightsOnClient>, count:Int32, application_id:UInt64, uid:AccountUid, flags:UInt32, total_out:Pointer<Int32>):ResultType;

    /**
     * RequestNoDownloadRightsErrorResolution
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * Only available on [9.0.0+].
     *
     * @param a AsyncValue. The data that can be read from this is u8
     * NoDownloadRightsErrorResolution.
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("nsRequestNoDownloadRightsErrorResolution")
    extern public static function nsRequestNoDownloadRightsErrorResolution(a:Pointer<AsyncValue>, application_id:UInt64):ResultType;

    /**
     * RequestResolveNoDownloadRightsError
     *
     * nifmInitialize must be used prior to this. Before using the cmd, this calls
     * nifmIsAnyInternetRequestAccepted with the output from nifmGetClientId, an error is returned
     * when that returns false.
     *
     * Only available on [9.0.0+].
     *
     * @param a AsyncValue. The data that can be read from this is u8
     * NoDownloadRightsErrorResolution.
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.Nifm.nifmInitialize
     * @see switchLib.services.Nifm.nifmIsAnyInternetRequestAccepted
     * @see switchLib.services.Nifm.nifmGetClientId
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("nsRequestResolveNoDownloadRightsError")
    extern public static function nsRequestResolveNoDownloadRightsError(a:Pointer<AsyncValue>, application_id:UInt64):ResultType;

    /**
     * GetPromotionInfo
     *
     * Only available on [8.0.0+].
     *
     * @param promotion NsPromotionInfo
     * @param application_id ApplicationId.
     * @param uid AccountUid
     *
     * @see switchLib.services.NsPromotionInfo
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("nsGetPromotionInfo")
    extern public static function nsGetPromotionInfo(promotion:Pointer<NsPromotionInfo>, application_id:UInt64, uid:AccountUid):ResultType;

    /**
     * ClearTaskStatusList
     *
     * Uses nsGetDownloadTaskInterface on [3.0.0+], otherwise IApplicationManagerInterface is used.
     *
     * Only available on [2.0.0+].
     *
     * @see switchLib.services.Ns.nsGetDownloadTaskInterface
     *
     * @return ResultType
     */
    @:native("nsClearTaskStatusList")
    extern public static function nsClearTaskStatusList():ResultType;

    /**
     * RequestDownloadTaskList
     *
     * Uses nsGetDownloadTaskInterface on [3.0.0+], otherwise IApplicationManagerInterface is used.
     *
     * Only available on [2.0.0+].
     *
     * @see switchLib.services.Ns.nsGetDownloadTaskInterface
     *
     * @return ResultType
     */
    @:native("nsRequestDownloadTaskList")
    extern public static function nsRequestDownloadTaskList():ResultType;

    /**
     * RequestEnsureDownloadTask
     *
     * Uses nsGetDownloadTaskInterface on [3.0.0+], otherwise IApplicationManagerInterface is used.
     *
     * Only available on [2.0.0+].
     *
     * @param a AsyncResult
     *
     * @see switchLib.services.Ns.nsGetDownloadTaskInterface
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("nsRequestEnsureDownloadTask")
    extern public static function nsRequestEnsureDownloadTask(a:Pointer<AsyncResult>):ResultType;

    /**
     * ListDownloadTaskStatus
     *
     * Uses nsGetDownloadTaskInterface on [3.0.0+], otherwise IApplicationManagerInterface is used.
     *
     * Only available on [2.0.0+].
     *
     * @param tasks Output array of NsDownloadTaskStatus.
     * @param count Size of the tasks array in entries. A maximum of 0x100 tasks can be stored in
     * state.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Ns.nsGetDownloadTaskInterface
     * @see switchLib.services.NsDownloadTaskStatus
     *
     * @return ResultType
     */
    @:native("nsListDownloadTaskStatus")
    extern public static function nsListDownloadTaskStatus(tasks:Pointer<NsDownloadTaskStatus>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * RequestDownloadTaskListData
     *
     * Uses nsGetDownloadTaskInterface on [3.0.0+], otherwise IApplicationManagerInterface is used.
     *
     * Only available on [2.0.0+].
     *
     * @param a AsyncValue
     *
     * @see switchLib.services.Ns.nsGetDownloadTaskInterface
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("nsRequestDownloadTaskListData")
    extern public static function nsRequestDownloadTaskListData(a:Pointer<AsyncValue>):ResultType;

    /**
     * TryCommitCurrentApplicationDownloadTask
     *
     * Only available on [4.0.0+].
     *
     * @return ResultType
     */
    @:native("nsTryCommitCurrentApplicationDownloadTask")
    extern public static function nsTryCommitCurrentApplicationDownloadTask():ResultType;

    /**
     * EnableAutoCommit
     *
     * Only available on [4.0.0+].
     *
     * @return ResultType
     */
    @:native("nsEnableAutoCommit")
    extern public static function nsEnableAutoCommit():ResultType;

    /**
     * DisableAutoCommit
     *
     * Only available on [4.0.0+].
     *
     * @return ResultType
     */
    @:native("nsDisableAutoCommit")
    extern public static function nsDisableAutoCommit():ResultType;

    /**
     * TriggerDynamicCommitEvent
     *
     * Only available on [4.0.0+].
     *
     * @return ResultType
     */
    @:native("nsTriggerDynamicCommitEvent")
    extern public static function nsTriggerDynamicCommitEvent():ResultType;

    /**
     * CalculateApplicationOccupiedSize
     *
     * Uses nsGetContentManagementInterface on [3.0.0+], otherwise IApplicationManagerInterface is
     * used.
     *
     * @param application_id ApplicationId.
     * @param out NsApplicationOccupiedSize
     *
     * @see switchLib.services.Ns.nsGetContentManagementInterface
     * @see switchLib.services.NsApplicationOccupiedSize
     *
     * @return ResultType
     */
    @:native("nsCalculateApplicationOccupiedSize")
    extern public static function nsCalculateApplicationOccupiedSize(application_id:UInt64, out:Pointer<NsApplicationOccupiedSize>):ResultType;

    /**
     * CheckSdCardMountStatus
     *
     * Uses nsGetContentManagementInterface on [3.0.0+], otherwise IApplicationManagerInterface is
     * used.
     *
     * @see switchLib.services.Ns.nsGetContentManagementInterface
     *
     * @return ResultType
     */
    @:native("nsCheckSdCardMountStatus")
    extern public static function nsCheckSdCardMountStatus():ResultType;

    /**
     * Returns the total storage capacity (used + free) from content manager services.
     *
     * Uses nsGetContentManagementInterface on [3.0.0+], otherwise IApplicationManagerInterface is
     * used.
     *
     * @param storage_id NcmStorageId. Must be ::NcmStorageId_SdCard.
     * @param size Pointer to output the total storage size to.
     *
     * @see switchLib.services.Ns.nsGetContentManagementInterface
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("nsGetTotalSpaceSize")
    extern public static function nsGetTotalSpaceSize(storage_id:NcmStorageId, size:Pointer<Int64>):ResultType;

    /**
     * Returns the available storage capacity from content manager services.
     *
     * Uses nsGetContentManagementInterface on [3.0.0+], otherwise IApplicationManagerInterface is
     * used.
     *
     * @param storage_id NcmStorageId. Must be ::NcmStorageId_SdCard.
     * @param size Pointer to output the free storage size to.
     *
     * @see switchLib.services.Ns.nsGetContentManagementInterface
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("nsGetFreeSpaceSize")
    extern public static function nsGetFreeSpaceSize(storage_id:NcmStorageId, size:Pointer<Int64>):ResultType;

    /**
     * CountApplicationContentMeta
     *
     * Uses nsGetContentManagementInterface on [3.0.0+], otherwise IApplicationManagerInterface is
     * used.
     *
     * Only available on [2.0.0+].
     *
     * @param application_id ApplicationId.
     * @param out Output count.
     *
     * @see switchLib.services.Ns.nsGetContentManagementInterface
     *
     * @return ResultType
     */
    @:native("nsCountApplicationContentMeta")
    extern public static function nsCountApplicationContentMeta(application_id:UInt64, out:Pointer<Int32>):ResultType;

    /**
     * Gets an listing of NsApplicationContentMetaStatus.
     *
     * Uses nsGetContentManagementInterface on [3.0.0+], otherwise IApplicationManagerInterface is
     * used.
     *
     * Only available on [2.0.0+].
     *
     * @param application_id ApplicationId.
     * @param index Starting entry index.
     * @param list Output array of NsApplicationContentMetaStatus.
     * @param count Size of the list array in entries.
     * @param out_entrycount Total output entries.
     *
     * @see switchLib.services.NsApplicationContentMetaStatus
     * @see switchLib.services.Ns.nsGetContentManagementInterface
     *
     * @return ResultType
     */
    @:native("nsListApplicationContentMetaStatus")
    extern public static function nsListApplicationContentMetaStatus(application_id:UInt64, index:Int32, list:Pointer<NsApplicationContentMetaStatus>, count:Int32, out_entrycount:Pointer<Int32>):ResultType;

    /**
     * IsAnyApplicationRunning
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("nsIsAnyApplicationRunning")
    extern public static function nsIsAnyApplicationRunning(out:Pointer<Bool>):ResultType;

    /**
     * Close a NsRequestServerStopper.
     *
     * @param r NsRequestServerStopper
     *
     * @see switchLib.services.NsRequestServerStopper
     */
    @:native("nsRequestServerStopperClose")
    extern public static function nsRequestServerStopperClose(r:Pointer<NsRequestServerStopper>):Void;

    /**
     * Close a NsProgressMonitorForDeleteUserSaveDataAll. When initialized this will use
     * nsProgressMonitorForDeleteUserSaveDataAllIsFinished, throwing errors on failure / when the
     * operation isn't finished (without closing the object).
     *
     * Cancelling the operation before it's finished is not supported by
     * NsProgressMonitorForDeleteUserSaveDataAll.
     *
     * @param p NsProgressMonitorForDeleteUserSaveDataAll
     *
     * @see switchLib.services.NsProgressMonitorForDeleteUserSaveDataAll
     * @see switchLib.services.Ns.nsProgressMonitorForDeleteUserSaveDataAllIsFinished
     *
     * @return ResultType
     */
    @:native("nsProgressMonitorForDeleteUserSaveDataAllClose")
    extern public static function nsProgressMonitorForDeleteUserSaveDataAllClose(p:Pointer<NsProgressMonitorForDeleteUserSaveDataAll>):ResultType;

    /**
     * GetSystemEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param p
     * @param out_event Output Event with autoclear=false.
     *
     * @return ResultType
     */
    @:native("nsProgressMonitorForDeleteUserSaveDataAllGetSystemEvent")
    extern public static function nsProgressMonitorForDeleteUserSaveDataAllGetSystemEvent(p:Pointer<NsProgressMonitorForDeleteUserSaveDataAll>, out_event:Pointer<Event>):ResultType;

    /**
     * IsFinished
     *
     * @param p NsProgressMonitorForDeleteUserSaveDataAll
     * @param out Whether the operation finished.
     *
     * @see switchLib.services.NsProgressMonitorForDeleteUserSaveDataAll
     *
     * @return ResultType
     */
    @:native("nsProgressMonitorForDeleteUserSaveDataAllIsFinished")
    extern public static function nsProgressMonitorForDeleteUserSaveDataAllIsFinished(p:Pointer<NsProgressMonitorForDeleteUserSaveDataAll>, out:Pointer<Bool>):ResultType;

    /**
     * GetResult
     *
     * @param p NsProgressMonitorForDeleteUserSaveDataAll
     *
     * @see switchLib.services.NsProgressMonitorForDeleteUserSaveDataAll
     *
     * @return ResultType
     */
    @:native("nsProgressMonitorForDeleteUserSaveDataAllGetResult")
    extern public static function nsProgressMonitorForDeleteUserSaveDataAllGetResult(p:Pointer<NsProgressMonitorForDeleteUserSaveDataAll>):ResultType;

    /**
     * GetProgress
     *
     * @param p NsProgressMonitorForDeleteUserSaveDataAll
     * @param progress Output NsProgressForDeleteUserSaveDataAll.
     *
     * @see switchLib.services.NsProgressMonitorForDeleteUserSaveDataAll
     * @see switchLib.services.NsProgressForDeleteUserSaveDataAll
     *
     * @return ResultType
     */
    @:native("nsProgressMonitorForDeleteUserSaveDataAllGetProgress")
    extern public static function nsProgressMonitorForDeleteUserSaveDataAllGetProgress(p:Pointer<NsProgressMonitorForDeleteUserSaveDataAll>, progress:Pointer<NsProgressForDeleteUserSaveDataAll>):ResultType;

    /**
     * Close a NsProgressAsyncResult.
     *
     * When the object is initialized, this uses nsProgressAsyncResultCancel then
     * nsProgressAsyncResultWait with timeout=UINT64_MAX.
     *
     * @param a NsProgressAsyncResult
     *
     * @see switchLib.services.NsProgressAsyncResult
     * @see switchLib.services.Ns.nsProgressAsyncResultCancel
     * @see switchLib.services.Ns.nsProgressAsyncResultWait
     */
    @:native("nsProgressAsyncResultClose")
    extern public static function nsProgressAsyncResultClose(a:Pointer<NsProgressAsyncResult>):Void;

    /**
     * Waits for the async operation to finish using the specified timeout.
     *
     * @param a NsProgressAsyncResult
     * @param timeout Timeout in nanoseconds. UINT64_MAX for no timeout.
     *
     * @see switchLib.services.NsProgressAsyncResult
     *
     * @return ResultType
     */
    @:native("nsProgressAsyncResultWait")
    extern public static function nsProgressAsyncResultWait(a:Pointer<NsProgressAsyncResult>, timeout:UInt64):ResultType;

    /**
     * Gets the Result.
     *
     * Prior to using the cmd, this uses nsProgressAsyncResultWait with timeout=UINT64_MAX.
     *
     * @param a NsProgressAsyncResult
     *
     * @see switchLib.services.Ns.nsProgressAsyncResultWait
     * @see switchLib.services.NsProgressAsyncResult
     *
     * @return ResultType
     */
    @:native("nsProgressAsyncResultGet")
    extern public static function nsProgressAsyncResultGet(a:Pointer<NsProgressAsyncResult>):ResultType;

    /**
     * Cancels the async operation.
     *
     * Used automatically by nsProgressAsyncResultClose.
     *
     * @param a NsProgressAsyncResult
     *
     * @see switchLib.services.Ns.nsProgressAsyncResultClose
     * @see switchLib.services.NsProgressAsyncResult
     *
     * @return ResultType
     */
    @:native("nsProgressAsyncResultCancel")
    extern public static function nsProgressAsyncResultCancel(a:Pointer<NsProgressAsyncResult>):ResultType;

    /**
     * Gets the progress.
     *
     * @param a NsProgressAsyncResult
     * @param buffer Output buffer.
     * @param size Output buffer size.
     *
     * @see switchLib.services.NsProgressAsyncResult
     *
     * @return ResultType
     */
    @:native("nsProgressAsyncResultGetProgress")
    extern public static function nsProgressAsyncResultGetProgress(a:Pointer<NsProgressAsyncResult>, buffer:CppVoid, size:SizeT):ResultType;

    /**
     * GetDetailResult
     *
     * @param a NsProgressAsyncResult
     *
     * @see switchLib.services.NsProgressAsyncResult
     *
     * @return ResultType
     */
    @:native("nsProgressAsyncResultGetDetailResult")
    extern public static function nsProgressAsyncResultGetDetailResult(a:Pointer<NsProgressAsyncResult>):ResultType;

    /**
     * Gets the ErrorContext.
     *
     * Only available on [4.0.0+].
     *
     * @param a NsProgressAsyncResult
     * @param context ErrorContext
     *
     * @see switchLib.applets.ErrorContext
     * @see switchLib.services.NsProgressAsyncResult
     *
     * @return ResultType
     */
    @:native("nsProgressAsyncResultGetErrorContext")
    extern public static function nsProgressAsyncResultGetErrorContext(a:Pointer<NsProgressAsyncResult>, context:Pointer<ErrorContext>):ResultType;

    /**
     * Initialize ns:vm. On pre-3.0.0 this must be used with nsInitialize.
     *
     * @see switchLib.services.Ns.nsInitialize
     *
     * @return ResultType
     */
    @:native("nsvmInitialize")
    extern public static function nsvmInitialize():ResultType;

    /**
     * Exit ns:vm.
     */
    @:native("nsvmExit")
    extern public static function nsvmExit():Void;

    /**
     * Gets the Service object for ns:vm. This is only initialized on [3.0.0+].
     *
     * @return Pointer<Service>
     */
    @:native("nsvmGetServiceSession")
    extern public static function nsvmGetServiceSession():Pointer<Service>;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("nsvmNeedsUpdateVulnerability")
    extern public static function nsvmNeedsUpdateVulnerability(out:Pointer<Bool>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("nsvmGetSafeSystemVersion")
    extern public static function nsvmGetSafeSystemVersion(out:Pointer<NcmContentMetaKey>):ResultType;

    /**
     * Initialize ns:dev.
     *
     * @return ResultType
     */
    @:native("nsdevInitialize")
    extern public static function nsdevInitialize():ResultType;

    /**
     * Initialize ns:dev.
     */
    @:native("nsdevExit")
    extern public static function nsdevExit():Void;

    /**
     * Gets the Service object for ns:dev.
     *
     * @return Pointer<Service>
     */
    @:native("nsdevGetServiceSession")
    extern public static function nsdevGetServiceSession():Pointer<Service>;

    /**
     * @param out_pid
     * @param properties
     * @param flags
     *
     * @return ResultType
     */
    @:native("nsdevLaunchProgram")
    extern public static function nsdevLaunchProgram(out_pid:Pointer<UInt64>, properties:ConstPointer<NsLaunchProperties>, flags:UInt32):ResultType;

    /**
     * @param pid
     *
     * @return ResultType
     */
    @:native("nsdevTerminateProcess")
    extern public static function nsdevTerminateProcess(pid:UInt64):ResultType;

    /**
     * @param tid
     *
     * @return ResultType
     */
    @:native("nsdevTerminateProgram")
    extern public static function nsdevTerminateProgram(tid:UInt64):ResultType;

    /**
     * @param out_event
     *
     * @return ResultType
     */
    @:native("nsdevGetShellEvent")
    extern public static function nsdevGetShellEvent(out_event:Pointer<Event>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("nsdevGetShellEventInfo")
    extern public static function nsdevGetShellEventInfo(out:Pointer<NsShellEventInfo>):ResultType;

    /**
     * @return ResultType
     */
    @:native("nsdevTerminateApplication")
    extern public static function nsdevTerminateApplication():ResultType;

    /**
     * @param out
     * @param path
     * @param path_len
     *
     * @return ResultType
     */
    @:native("nsdevPrepareLaunchProgramFromHost")
    extern public static function nsdevPrepareLaunchProgramFromHost(out:Pointer<NsLaunchProperties>, path:ConstCharStar, path_len:SizeT):ResultType;

    /**
     * @param out_pid
     * @param application_id
     * @param flags
     *
     * @return ResultType
     */
    @:native("nsdevLaunchApplicationForDevelop")
    extern public static function nsdevLaunchApplicationForDevelop(out_pid:Pointer<UInt64>, application_id:UInt64, flags:UInt32):ResultType;

    /**
     * @param out_pid
     * @param path
     * @param path_len
     * @param flags
     *
     * @return ResultType
     */
    @:native("nsdevLaunchApplicationFromHost")
    extern public static function nsdevLaunchApplicationFromHost(out_pid:Pointer<UInt64>, path:ConstCharStar, path_len:SizeT, flags:UInt32):ResultType;

    /**
     * @param out_pid
     * @param application_id
     * @param flags
     * @param app_storage_id
     * @param patch_storage_id
     *
     * @return ResultType
     */
    @:native("nsdevLaunchApplicationWithStorageIdForDevelop")
    extern public static function nsdevLaunchApplicationWithStorageIdForDevelop(out_pid:Pointer<UInt64>, application_id:UInt64, flags:UInt32, app_storage_id:UInt8, patch_storage_id:UInt8):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("nsdevIsSystemMemoryResourceLimitBoosted")
    extern public static function nsdevIsSystemMemoryResourceLimitBoosted(out:Pointer<Bool>):ResultType;

    /**
     * @param out_pid
     *
     * @return ResultType
     */
    @:native("nsdevGetRunningApplicationProcessIdForDevelop")
    extern public static function nsdevGetRunningApplicationProcessIdForDevelop(out_pid:Pointer<UInt64>):ResultType;

    /**
     * @param can_be_active
     *
     * @return ResultType
     */
    @:native("nsdevSetCurrentApplicationRightsEnvironmentCanBeActiveForDevelop")
    extern public static function nsdevSetCurrentApplicationRightsEnvironmentCanBeActiveForDevelop(can_be_active:Bool):ResultType;

    /**
     * Initialize ns:su.
     *
     * @return ResultType
     */
    @:native("nssuInitialize")
    extern public static function nssuInitialize():ResultType;

    /**
     * Exit ns:su.
     */
    @:native("nssuExit")
    extern public static function nssuExit():Void;

    /**
     * Gets the Service object for ns:su.
     *
     * @return Pointer<Service>
     */
    @:native("nssuGetServiceSession")
    extern public static function nssuGetServiceSession():Pointer<Service>;

    /**
     * Gets the NsBackgroundNetworkUpdateState.
     *
     * Internally this uses nim commands ListSystemUpdateTask and GetSystemUpdateTaskInfo to
     * determine the output state.
     *
     * @param out NsBackgroundNetworkUpdateState
     *
     * @see switchLib.services.NsBackgroundNetworkUpdateState
     *
     * @return ResultType
     */
    @:native("nssuGetBackgroundNetworkUpdateState")
    extern public static function nssuGetBackgroundNetworkUpdateState(out:Pointer<NsBackgroundNetworkUpdateState>):ResultType;

    /**
     * Opens a NsSystemUpdateControl.
     *
     * Only 1 NsSystemUpdateControl can be open at a time.
     *
     * @param c NsSystemUpdateControl
     *
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuOpenSystemUpdateControl")
    extern public static function nssuOpenSystemUpdateControl(c:Pointer<NsSystemUpdateControl>):ResultType;

    /**
     * Uses nim ListSystemUpdateTask, then uses the task with DestroySystemUpdateTask if it exists.
     * Then this runs ExFat handling, updates state, and sets the same state flag as
     * nssuRequestBackgroundNetworkUpdate.
     *
     * Only usable when a NsSystemUpdateControl isn't open.
     *
     * @see switchLib.services.Ns.nssuRequestBackgroundNetworkUpdate
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuNotifyExFatDriverRequired")
    extern public static function nssuNotifyExFatDriverRequired():ResultType;

    /**
     * ClearExFatDriverStatusForDebug
     *
     * @return ResultType
     */
    @:native("nssuClearExFatDriverStatusForDebug")
    extern public static function nssuClearExFatDriverStatusForDebug():ResultType;

    /**
     * RequestBackgroundNetworkUpdate
     *
     * Only usable when a NsSystemUpdateControl isn't open.
     *
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuRequestBackgroundNetworkUpdate")
    extern public static function nssuRequestBackgroundNetworkUpdate():ResultType;

    /**
     * This checks whether a sysupdate is needed with the input NcmContentMetaKey using NCM
     * commands, if not this will just return 0. Otherwise, this will then run code which is
     * identical to nssuRequestBackgroundNetworkUpdate.
     *
     * Only usable when a NsSystemUpdateControl isn't open.
     *
     * @param key NcmContentMetaKey
     *
     * @see switchLib.services.NcmContentMetaKey
     * @see switchLib.services.Ns.nssuRequestBackgroundNetworkUpdate
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuNotifyBackgroundNetworkUpdate")
    extern public static function nssuNotifyBackgroundNetworkUpdate(key:ConstPointer<NcmContentMetaKey>):ResultType;

    /**
     * NotifyExFatDriverDownloadedForDebug
     *
     * @return ResultType
     */
    @:native("nssuNotifyExFatDriverDownloadedForDebug")
    extern public static function nssuNotifyExFatDriverDownloadedForDebug():ResultType;

    /**
     * Gets an Event which can be signaled by nssuNotifySystemUpdateForContentDelivery.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.Ns.nssuNotifySystemUpdateForContentDelivery
     *
     * @return ResultType
     */
    @:native("nssuGetSystemUpdateNotificationEventForContentDelivery")
    extern public static function nssuGetSystemUpdateNotificationEventForContentDelivery(out_event:Pointer<Event>):ResultType;

    /**
     * Signals the event returned by nssuGetSystemUpdateNotificationEventForContentDelivery.
     *
     * @see switchLib.services.Ns.nssuGetSystemUpdateNotificationEventForContentDelivery
     *
     * @return ResultType
     */
    @:native("nssuNotifySystemUpdateForContentDelivery")
    extern public static function nssuNotifySystemUpdateForContentDelivery():ResultType;

    /**
     * This does shutdown preparation.
     *
     * This is used by am-sysmodule, so generally there's no need to use this.
     *
     * Only available on [3.0.0+].
     *
     * @return ResultType
     */
    @:native("nssuPrepareShutdown")
    extern public static function nssuPrepareShutdown():ResultType;

    /**
     * This uses nim ListSystemUpdateTask, then when a task is returned uses it with
     * DestroySystemUpdateTask.
     *
     * Only available on [4.0.0+].
     *
     * @return ResultType
     */
    @:native("nssuDestroySystemUpdateTask")
    extern public static function nssuDestroySystemUpdateTask():ResultType;

    /**
     * RequestSendSystemUpdate
     *
     * addr/port are little-endian.
     *
     * Only available on [4.0.0+].
     *
     * @param a AsyncResult
     * @param addr Client IPv4 address.
     * @param port Socket port. qlaunch uses value 55556.
     * @param info NsSystemDeliveryInfo
     *
     * @see switchLib.services.AsyncResult
     * @see switchLib.services.NsSystemDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nssuRequestSendSystemUpdate")
    extern public static function nssuRequestSendSystemUpdate(a:Pointer<AsyncResult>, addr:UInt32, port:UInt16, info:Pointer<NsSystemDeliveryInfo>):ResultType;

    /**
     * GetSendSystemUpdateProgress
     *
     * Only available on [4.0.0+].
     *
     * @param out NsSystemUpdateProgress
     *
     * @see switchLib.services.NsSystemUpdateProgress
     *
     * @return ResultType
     */
    @:native("nssuGetSendSystemUpdateProgress")
    extern public static function nssuGetSendSystemUpdateProgress(out:Pointer<NsSystemUpdateProgress>):ResultType;

    /**
     * Close a NsSystemUpdateControl.
     *
     * @param c NsSystemUpdateControl
     *
     * @see switchLib.services.NsSystemUpdateControl
     */
    @:native("nssuControlClose")
    extern public static function nssuControlClose(c:Pointer<NsSystemUpdateControl>):Void;

    /**
     * Gets whether a network sysupdate was downloaded, with install pending.
     *
     * @param c NsSystemUpdateControl
     * @param out Output flag.
     *
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlHasDownloaded")
    extern public static function nssuControlHasDownloaded(c:Pointer<NsSystemUpdateControl>, out:Pointer<Bool>):ResultType;

    /**
     * RequestCheckLatestUpdate
     *
     * @param c NsSystemUpdateControl
     * @param a AsyncValue. The data that can be read from this is u8 NsLatestSystemUpdate.
     *
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.AsyncValue
     * @see switchLib.services.NsLatestSystemUpdate
     *
     * @return ResultType
     */
    @:native("nssuControlRequestCheckLatestUpdate")
    extern public static function nssuControlRequestCheckLatestUpdate(c:Pointer<NsSystemUpdateControl>, a:Pointer<AsyncValue>):ResultType;

    /**
     * RequestDownloadLatestUpdate
     *
     * @param c NsSystemUpdateControl
     * @param a AsyncResult
     *
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("nssuControlRequestDownloadLatestUpdate")
    extern public static function nssuControlRequestDownloadLatestUpdate(c:Pointer<NsSystemUpdateControl>, a:Pointer<AsyncResult>):ResultType;

    /**
     * GetDownloadProgress
     *
     * @param c NsSystemUpdateControl
     * @param out NsSystemUpdateProgress
     *
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.NsSystemUpdateProgress
     *
     * @return ResultType
     */
    @:native("nssuControlGetDownloadProgress")
    extern public static function nssuControlGetDownloadProgress(c:Pointer<NsSystemUpdateControl>, out:Pointer<NsSystemUpdateProgress>):ResultType;

    /**
     * ApplyDownloadedUpdate
     *
     * @param c NsSystemUpdateControl
     *
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlApplyDownloadedUpdate")
    extern public static function nssuControlApplyDownloadedUpdate(c:Pointer<NsSystemUpdateControl>):ResultType;

    /**
     * RequestPrepareCardUpdate
     *
     * @param c NsSystemUpdateControl
     * @param a AsyncResult
     *
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("nssuControlRequestPrepareCardUpdate")
    extern public static function nssuControlRequestPrepareCardUpdate(c:Pointer<NsSystemUpdateControl>, a:Pointer<AsyncResult>):ResultType;

    /**
     * GetPrepareCardUpdateProgress
     *
     * nssuControlSetupCardUpdate / nssuControlSetupCardUpdateViaSystemUpdater must have been used
     * at some point prior to using this.
     *
     * @param c NsSystemUpdateControl
     * @param out NsSystemUpdateProgress
     *
     * @see switchLib.services.Ns.nssuControlSetupCardUpdate
     * @see switchLib.services.Ns.nssuControlSetupCardUpdateViaSystemUpdater
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.NsSystemUpdateProgress
     *
     * @return ResultType
     */
    @:native("nssuControlGetPrepareCardUpdateProgress")
    extern public static function nssuControlGetPrepareCardUpdateProgress(c:Pointer<NsSystemUpdateControl>, out:Pointer<NsSystemUpdateProgress>):ResultType;

    /**
     * HasPreparedCardUpdate
     *
     * nssuControlSetupCardUpdate / nssuControlSetupCardUpdateViaSystemUpdater must have been used
     * at some point prior to using this.
     *
     * @param c NsSystemUpdateControl
     * @param out Output flag.
     *
     * @see switchLib.services.Ns.nssuControlSetupCardUpdate
     * @see switchLib.services.Ns.nssuControlSetupCardUpdateViaSystemUpdater
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlHasPreparedCardUpdate")
    extern public static function nssuControlHasPreparedCardUpdate(c:Pointer<NsSystemUpdateControl>, out:Pointer<Bool>):ResultType;

    /**
     * ApplyCardUpdate
     *
     * nssuControlSetupCardUpdate / nssuControlSetupCardUpdateViaSystemUpdater must have been used
     * at some point prior to using this.
     *
     * @param c NsSystemUpdateControl
     *
     * @see switchLib.services.Ns.nssuControlSetupCardUpdate
     * @see switchLib.services.Ns.nssuControlSetupCardUpdateViaSystemUpdater
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlApplyCardUpdate")
    extern public static function nssuControlApplyCardUpdate(c:Pointer<NsSystemUpdateControl>):ResultType;

    /**
     * Gets the filesize for the specified DownloadedEulaData.
     *
     * This mounts the Eula SystemData, then uses the file "<mountname>:/<input path>".
     *
     * @param c NsSystemUpdateControl
     * @param path EulaData path.
     * @param filesize Output filesize.
     *
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlGetDownloadedEulaDataSize")
    extern public static function nssuControlGetDownloadedEulaDataSize(c:Pointer<NsSystemUpdateControl>, path:ConstCharStar, filesize:Pointer<UInt64>):ResultType;

    /**
     * Gets the specified DownloadedEulaData.
     *
     * See the note for nssuControlGetDownloadedEulaDataSize.
     *
     * @param c NsSystemUpdateControl
     * @param path EulaData path.
     * @param buffer Output buffer.
     * @param size Size of the output buffer, must be at least the output size from
     * nssuControlGetDownloadedEulaDataSize.
     * @param filesize Output filesize.
     *
     * @see switchLib.services.Ns.nssuControlGetDownloadedEulaDataSize
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlGetDownloadedEulaData")
    extern public static function nssuControlGetDownloadedEulaData(c:Pointer<NsSystemUpdateControl>, path:ConstCharStar, buffer:CppVoid, size:SizeT, filesize:Pointer<UInt64>):ResultType;

    /**
     * SetupCardUpdate
     *
     * @param c NsSystemUpdateControl
     * @param buffer TransferMemory buffer, when NULL this is automatically allocated.
     * @param size TransferMemory buffer size, see NSSU_CARDUPDATE_TMEM_SIZE_DEFAULT.
     *
     * @see switchLib.services.NsSystemUpdateControl
     * @see NSSU_CARDUPDATE_TMEM_SIZE_DEFAULT (switch/services/ns.h)
     *
     * @return ResultType
     */
    @:native("nssuControlSetupCardUpdate")
    extern public static function nssuControlSetupCardUpdate(c:Pointer<NsSystemUpdateControl>, buffer:CppVoid, size:SizeT):ResultType;

    /**
     * Gets the filesize for the specified PreparedCardUpdateEulaData.
     *
     * See the note for nssuControlGetDownloadedEulaDataSize.
     *
     * @param c NsSystemUpdateControl
     * @param path EulaData path.
     * @param filesize Output filesize.
     *
     * @see switchLib.services.Ns.nssuControlGetDownloadedEulaDataSize
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlGetPreparedCardUpdateEulaDataSize")
    extern public static function nssuControlGetPreparedCardUpdateEulaDataSize(c:Pointer<NsSystemUpdateControl>, path:ConstCharStar, filesize:Pointer<UInt64>):ResultType;

    /**
     * Gets the specified PreparedCardUpdateEulaData.
     *
     * See the note for nssuControlGetDownloadedEulaDataSize.
     *
     * @param c NsSystemUpdateControl
     * @param path EulaData path.
     * @param buffer Output buffer.
     * @param size Size of the output buffer, must be at least the output size from
     * nssuControlGetPreparedCardUpdateEulaDataSize.
     * @param filesize Output filesize.
     *
     * @see switchLib.services.Ns.nssuControlGetDownloadedEulaDataSize
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.Ns.nssuControlGetPreparedCardUpdateEulaDataSize
     *
     * @return ResultType
     */
    @:native("nssuControlGetPreparedCardUpdateEulaData")
    extern public static function nssuControlGetPreparedCardUpdateEulaData(c:Pointer<NsSystemUpdateControl>, path:ConstCharStar, buffer:CppVoid, size:SizeT, filesize:Pointer<UInt64>):ResultType;

    /**
     * SetupCardUpdateViaSystemUpdater
     *
     * Same as nssuControlSetupCardUpdate, except this doesn't run the code for fs cmds
     * GetGameCardHandle/GetGameCardUpdatePartitionInfo, and uses fs OpenRegisteredUpdatePartition
     * instead of OpenGameCardFileSystem.
     *
     * Only available on [4.0.0+].
     *
     * @param c NsSystemUpdateControl
     * @param buffer TransferMemory buffer, when NULL this is automatically allocated.
     * @param size TransferMemory buffer size, see NSSU_CARDUPDATE_TMEM_SIZE_DEFAULT.
     *
     * @see switchLib.services.Ns.nssuControlSetupCardUpdate
     * @see switchLib.services.NsSystemUpdateControl
     * @see NSSU_CARDUPDATE_TMEM_SIZE_DEFAULT (switch/services/ns.h)
     *
     * @return ResultType
     */
    @:native("nssuControlSetupCardUpdateViaSystemUpdater")
    extern public static function nssuControlSetupCardUpdateViaSystemUpdater(c:Pointer<NsSystemUpdateControl>, buffer:CppVoid, size:SizeT):ResultType;

    /**
     * HasReceived
     *
     * Only available on [4.0.0+].
     *
     * @param c NsSystemUpdateControl
     * @param out Output flag.
     *
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlHasReceived")
    extern public static function nssuControlHasReceived(c:Pointer<NsSystemUpdateControl>, out:Pointer<Bool>):ResultType;

    /**
     * RequestReceiveSystemUpdate
     *
     * addr/port are little-endian.
     *
     * Only available on [4.0.0+].
     *
     * @param c NsSystemUpdateControl
     * @param a AsyncResult
     * @param addr Server IPv4 address.
     * @param port Socket port. qlaunch uses value 55556.
     * @param info NsSystemDeliveryInfo
     *
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.AsyncResult
     * @see switchLib.services.NsSystemDeliveryInfo
     *
     * @return ResultType
     */
    @:native("nssuControlRequestReceiveSystemUpdate")
    extern public static function nssuControlRequestReceiveSystemUpdate(c:Pointer<NsSystemUpdateControl>, a:Pointer<AsyncResult>, addr:UInt32, port:UInt16, info:Pointer<NsSystemDeliveryInfo>):ResultType;

    /**
     * GetReceiveProgress
     *
     * Only available on [4.0.0+].
     *
     * @param c NsSystemUpdateControl
     * @param out NsSystemUpdateProgress
     *
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.NsSystemUpdateProgress
     *
     * @return ResultType
     */
    @:native("nssuControlGetReceiveProgress")
    extern public static function nssuControlGetReceiveProgress(c:Pointer<NsSystemUpdateControl>, out:Pointer<NsSystemUpdateProgress>):ResultType;

    /**
     * ApplyReceivedUpdate
     *
     * Only available on [4.0.0+].
     *
     * @param c NsSystemUpdateControl
     *
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlApplyReceivedUpdate")
    extern public static function nssuControlApplyReceivedUpdate(c:Pointer<NsSystemUpdateControl>):ResultType;

    /**
     * Gets the filesize for the specified ReceivedEulaData.
     *
     * See the note for nssuControlGetDownloadedEulaDataSize.
     *
     * Only available on [4.0.0+].
     *
     * @param c NsSystemUpdateControl
     * @param path EulaData path.
     * @param filesize Output filesize.
     *
     * @see switchLib.services.Ns.nssuControlGetDownloadedEulaDataSize
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlGetReceivedEulaDataSize")
    extern public static function nssuControlGetReceivedEulaDataSize(c:Pointer<NsSystemUpdateControl>, path:ConstCharStar, filesize:Pointer<UInt64>):ResultType;

    /**
     * Gets the specified ReceivedEulaData.
     *
     * See the note for nssuControlGetDownloadedEulaDataSize.
     *
     * Only available on [4.0.0+].
     *
     * @param c NsSystemUpdateControl
     * @param path EulaData path.
     * @param buffer Output buffer.
     * @param size Size of the output buffer, must be at least the output size from
     * nssuControlGetReceivedEulaDataSize.
     * @param filesize Output filesize.
     *
     * @see switchLib.services.Ns.nssuControlGetDownloadedEulaDataSize
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.Ns.nssuControlGetReceivedEulaDataSize
     *
     * @return ResultType
     */
    @:native("nssuControlGetReceivedEulaData")
    extern public static function nssuControlGetReceivedEulaData(c:Pointer<NsSystemUpdateControl>, path:ConstCharStar, buffer:CppVoid, size:SizeT, filesize:Pointer<UInt64>):ResultType;

    /**
     * Does setup for ReceiveSystemUpdate by using the same nim cmds as nssuDestroySystemUpdateTask.
     *
     * qlaunch uses this before nssuControlRequestReceiveSystemUpdate.
     *
     * Only available on [4.0.0+].
     *
     * @param c NsSystemUpdateControl
     *
     * @see switchLib.services.Ns.nssuDestroySystemUpdateTask
     * @see switchLib.services.Ns.nssuControlRequestReceiveSystemUpdate
     * @see switchLib.services.NsSystemUpdateControl
     *
     * @return ResultType
     */
    @:native("nssuControlSetupToReceiveSystemUpdate")
    extern public static function nssuControlSetupToReceiveSystemUpdate(c:Pointer<NsSystemUpdateControl>):ResultType;

    /**
     * RequestCheckLatestUpdateIncludesRebootlessUpdate
     *
     * Only available on [6.0.0+].
     *
     * @param c NsSystemUpdateControl
     * @param a AsyncValue
     *
     * @see switchLib.services.NsSystemUpdateControl
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("nssuControlRequestCheckLatestUpdateIncludesRebootlessUpdate")
    extern public static function nssuControlRequestCheckLatestUpdateIncludesRebootlessUpdate(c:Pointer<NsSystemUpdateControl>, a:Pointer<AsyncValue>):ResultType;
}

/**
 * NsApplicationContentMetaStatus
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationContentMetaStatus")
@:structAccess
extern class NsApplicationContentMetaStatus {
    /**
     * NcmContentMetaType
     *
     * @see switchLib.services.NcmContentMetaType
     */
    @:native("meta_type")
    extern public var meta_type:UInt8;

    /**
     * NcmStorageId
     *
     * @see switchLib.services.NcmStorageId
     */
    @:native("storageID")
    extern public var storageID:UInt8;

    /**
     * RightsCheck.
     */
    @:native("rights_check")
    extern public var rights_check:UInt8;

    /**
     * Reserved.
     */
    @:native("reserved")
    extern public var reserved:UInt8;

    /**
     * Application version.
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * ApplicationId.
     */
    @:native("application_id")
    extern public var application_id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationControlData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationControlData")
@:structAccess
extern class NsApplicationControlData {
    /**
     * NacpStruct
     *
     * @see switchLib.NacpStruct
     */
    @:native("nacp")
    extern public var nacp:NacpStruct;

    /**
     * JPEG
     */
    @:native("icon")
    extern public var icon:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationDeliveryInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationDeliveryInfo")
@:structAccess
extern class NsApplicationDeliveryInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationOccupiedSize
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationOccupiedSize")
@:structAccess
extern class NsApplicationOccupiedSize {
    /**
     * Unknown.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationRecord
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationRecord")
@:structAccess
extern class NsApplicationRecord {
    /**
     * ApplicationId.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * LastEvent.
     */
    @:native("last_event")
    extern public var last_event:UInt8;

    /**
     * Attributes.
     */
    @:native("attributes")
    extern public var attributes:UInt8;

    /**
     * Reserved.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * LastUpdated.
     */
    @:native("last_updated")
    extern public var last_updated:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NsApplicationRightsOnClient
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationRightsOnClient")
@:structAccess
extern class NsApplicationRightsOnClient {
    /**
     * ApplicationId.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * AccountUid
     *
     * @see switchLib.services.AccountUid
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * qlaunch uses bit0-bit4 and bit7 from here.
     */
    @:native("flags_x18")
    extern public var flags_x18:UInt8;

    /**
     * qlaunch uses bit0 from here.
     */
    @:native("flags_x19")
    extern public var flags_x19:UInt8;

    /**
     * Unknown.
     */
    @:native("unk_x1a")
    extern public var unk_x1a:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationView
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationView")
@:structAccess
extern class NsApplicationView {
    /**
     * ApplicationId.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Unknown.
     */
    @:native("unk_x8")
    extern public var unk_x8:RawPointer<UInt8>;

    /**
     * Flags.
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x10")
    extern public var unk_x10:RawPointer<UInt8>;

    /**
     * Unknown.
     */
    @:native("unk_x20")
    extern public var unk_x20:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x24")
    extern public var unk_x24:UInt16;

    /**
     * Unknown.
     */
    @:native("unk_x26")
    extern public var unk_x26:RawPointer<UInt8>;

    /**
     * Unknown.
     */
    @:native("unk_x28")
    extern public var unk_x28:RawPointer<UInt8>;

    /**
     * Unknown.
     */
    @:native("unk_x30")
    extern public var unk_x30:RawPointer<UInt8>;

    /**
     * Unknown.
     */
    @:native("unk_x40")
    extern public var unk_x40:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x44")
    extern public var unk_x44:UInt8;

    /**
     * Unknown.
     */
    @:native("unk_x45")
    extern public var unk_x45:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationViewDeprecated. The below comments are for the NsApplicationView to
 * NsApplicationViewDeprecated conversion done by nsGetApplicationViewDeprecated on newer
 * system-versions.
 *
 * @see switchLib.services.NsApplicationView
 * @see switchLib.services.Ns.nsGetApplicationViewDeprecated
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationViewDeprecated")
@:structAccess
extern class NsApplicationViewDeprecated {
    /**
     * Same as NsApplicationView::application_id.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Same as NsApplicationView::unk_x8.
     */
    @:native("unk_x8")
    extern public var unk_x8:RawPointer<UInt8>;

    /**
     * Same as NsApplicationView::flags.
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * Same as NsApplicationView::unk_x10.
     */
    @:native("unk_x10")
    extern public var unk_x10:RawPointer<UInt8>;

    /**
     * Same as NsApplicationView::unk_x20.
     */
    @:native("unk_x20")
    extern public var unk_x20:UInt32;

    /**
     * Same as NsApplicationView::unk_x24.
     */
    @:native("unk_x24")
    extern public var unk_x24:UInt16;

    /**
     * Cleared to zero.
     */
    @:native("unk_x26")
    extern public var unk_x26:RawPointer<UInt8>;

    /**
     * Same as NsApplicationView::unk_x30.
     */
    @:native("unk_x28")
    extern public var unk_x28:RawPointer<UInt8>;

    /**
     * Same as NsApplicationView::unk_x40.
     */
    @:native("unk_x38")
    extern public var unk_x38:UInt32;

    /**
     * Same as NsApplicationView::unk_x44.
     */
    @:native("unk_x3c")
    extern public var unk_x3c:UInt8;

    /**
     * Cleared to zero.
     */
    @:native("unk_x3d")
    extern public var unk_x3d:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NsApplicationViewWithPromotionInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsApplicationViewWithPromotionInfo")
@:structAccess
extern class NsApplicationViewWithPromotionInfo {
    /**
     * NsApplicationView
     *
     * @see switchLib.services.NsApplicationView
     */
    @:native("view")
    extern public var view:NsApplicationView;

    /**
     * NsPromotionInfo
     *
     * @see switchLib.services.NsPromotionInfo
     */
    @:native("promotion")
    extern public var promotion:NsPromotionInfo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DownloadTaskStatus
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsDownloadTaskStatus")
@:structAccess
extern class NsDownloadTaskStatus {
    /**
     * Unknown.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LaunchProperties
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsLaunchProperties")
@:structAccess
extern class NsLaunchProperties {
    /**
     * program_id.
     */
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * Program version.
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * NcmStorageId
     *
     * @see switchLib.services.NcmStorageId
     */
    @:native("storageID")
    extern public var storageID:UInt8;

    /**
     * Index.
     */
    @:native("index")
    extern public var index:UInt8;

    /**
     * Whether this is an Application.
     */
    @:native("is_application")
    extern public var is_application:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ProgressAsyncResult
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsProgressAsyncResult")
@:structAccess
extern class NsProgressAsyncResult {
    /**
     * IProgressAsyncResult
     */
    @:native("s")
    extern public var s:Service;

    /**
     * Event with autoclear=false.
     */
    @:native("event")
    extern public var event:Event;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ProgressForDeleteUserSaveDataAll
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsProgressForDeleteUserSaveDataAll")
@:structAccess
extern class NsProgressForDeleteUserSaveDataAll {
    /**
     * Unknown.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ProgressMonitorForDeleteUserSaveDataAll
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsProgressMonitorForDeleteUserSaveDataAll")
@:structAccess
extern class NsProgressMonitorForDeleteUserSaveDataAll {
    /**
     * IProgressMonitorForDeleteUserSaveDataAll
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NsPromotionInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsPromotionInfo")
@:structAccess
extern class NsPromotionInfo {
    /**
     * POSIX timestamp for the promotion start.
     */
    @:native("start_timestamp")
    extern public var start_timestamp:UInt64;

    /**
     * POSIX timestamp for the promotion end.
     */
    @:native("end_timestamp")
    extern public var end_timestamp:UInt64;

    /**
     * Remaining time until the promotion ends, in nanoseconds ({end_timestamp - current_time}
     * converted to nanoseconds).
     */
    @:native("remaining_time")
    extern public var remaining_time:Int64;

    /**
     * Not set, left at zero.
     */
    @:native("unk_x18")
    extern public var unk_x18:RawPointer<UInt8>;

    /**
     * Flags. Bit0: whether the PromotionInfo is valid (including bit1). Bit1 clear: remaining_time
     * is set.
     */
    @:native("flags")
    extern public var flags:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NsReceiveApplicationProgress structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsReceiveApplicationProgress")
@:structAccess
extern class NsReceiveApplicationProgress {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * RequestServerStopper
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsRequestServerStopper")
@:structAccess
extern class NsRequestServerStopper {
    /**
     * IRequestServerStopper
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NsSendApplicationProgress structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsSendApplicationProgress")
@:structAccess
extern class NsSendApplicationProgress {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ShellEventInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsShellEventInfo")
@:structAccess
extern class NsShellEventInfo {
    /**
     * NsShellEvent
     *
     * @see switchLib.services.NsShellEvent
     */
    @:native("event")
    extern public var event:Int;

    /**
     * processID.
     */
    @:native("process_id")
    extern public var process_id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SystemDeliveryInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsSystemDeliveryInfo")
@:structAccess
extern class NsSystemDeliveryInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SystemUpdateControl
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsSystemUpdateControl")
@:structAccess
extern class NsSystemUpdateControl {
    /**
     * ISystemUpdateControl
     */
    @:native("s")
    extern public var s:Service;

    /**
     * TransferMemory for SetupCardUpdate/SetupCardUpdateViaSystemUpdater.
     */
    @:native("tmem")
    extern public var tmem:TransferMemory;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SystemUpdateProgress. Commands which have this as output will return 0 with the output cleared,
 * when no task is available.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NsSystemUpdateProgress")
@:structAccess
extern class NsSystemUpdateProgress {
    /**
     * Current size. This value can be larger than total_size when the async operation is finishing.
     * When total_size is <=0, this current_size field may contain a progress value for when the
     * total_size is not yet determined.
     */
    @:native("current_size")
    extern public var current_size:Int64;

    /**
     * Total size, this field is only valid when >0.
     */
    @:native("total_size")
    extern public var total_size:Int64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
