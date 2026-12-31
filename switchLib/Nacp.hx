// nacp.h

package switchLib;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.*;

/**
 * Nacp structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Nacp {
    /**
     * Get the NacpLanguageEntry from the input nacp corresponding to the current system language
     * (this may fallback to other languages when needed). Output langentry is NULL if none found /
     * content of entry is empty.
     * If you're using ns you may want to use nsGetApplicationDesiredLanguage instead.
     *
     * @param nacp
     * @param langentry
     *
     * @see switchLib.services.Ns.nsGetApplicationDesiredLanguage
     *
     * @return ResultType
     */
    @:native("nacpGetLanguageEntry")
    extern public static function nacpGetLanguageEntry(nacp:Pointer<NacpStruct>, langentry:Pointer<Pointer<NacpLanguageEntry>>):ResultType;
}

/**
 * Language entry. These strings are UTF-8.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NacpLanguageEntry")
@:structAccess
extern class NacpLanguageEntry {
    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;

    /**
     * author
     */
    @:native("author")
    extern public var author:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationNeighborDetectionGroupConfiguration
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NacpApplicationNeighborDetectionGroupConfiguration")
@:structAccess
extern class NacpApplicationNeighborDetectionGroupConfiguration {
    /**
     * GroupId
     */
    @:native("group_id")
    extern public var group_id:UInt64;
    @:native("key")
    extern public var key:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NeighborDetectionClientConfiguration
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NacpNeighborDetectionClientConfiguration")
@:structAccess
extern class NacpNeighborDetectionClientConfiguration {
    /**
     * SendGroupConfiguration
     */
    @:native("send_group_configuration")
    extern public var send_group_configuration:NacpApplicationNeighborDetectionGroupConfiguration;

    /**
     * ReceivableGroupConfigurations
     */
    @:native("receivable_group_configurations")
    extern public var receivable_group_configurations:RawPointer<NacpApplicationNeighborDetectionGroupConfiguration>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationJitConfiguration
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NacpApplicationJitConfiguration")
@:structAccess
extern class NacpApplicationJitConfiguration {
    /**
     * Flags
     */
    @:native("flags")
    extern public var flags:UInt64;

    /**
     * MemorySize
     */
    @:native("memory_size")
    extern public var memory_size:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ns ApplicationControlProperty
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NacpStruct")
@:structAccess
extern class NacpStruct {
    /**
     * NacpLanguageEntry
     *
     * @see switchLib.NacpLanguageEntry
     */
    @:native("lang")
    extern public var lang:RawPointer<NacpLanguageEntry>;

    /**
     * Isbn
     */
    @:native("isbn")
    extern public var isbn:RawPointer<UInt8>;

    /**
     * StartupUserAccount
     */
    @:native("startup_user_account")
    extern public var startup_user_account:UInt8;

    /**
     * UserAccountSwitchLock
     */
    @:native("user_account_switch_lock")
    extern public var user_account_switch_lock:UInt8;

    /**
     * AddOnContentRegistrationType
     */
    @:native("add_on_content_registration_type")
    extern public var add_on_content_registration_type:UInt8;

    /**
     * AttributeFlag
     */
    @:native("attribute_flag")
    extern public var attribute_flag:UInt32;

    /**
     * SupportedLanguageFlag
     */
    @:native("supported_language_flag")
    extern public var supported_language_flag:UInt32;

    /**
     * ParentalControlFlag
     */
    @:native("parental_control_flag")
    extern public var parental_control_flag:UInt32;

    /**
     * Screenshot
     */
    @:native("screenshot")
    extern public var screenshot:UInt8;

    /**
     * VideoCapture
     */
    @:native("video_capture")
    extern public var video_capture:UInt8;

    /**
     * DataLossConfirmation
     */
    @:native("data_loss_confirmation")
    extern public var data_loss_confirmation:UInt8;

    /**
     * PlayLogPolicy
     */
    @:native("play_log_policy")
    extern public var play_log_policy:UInt8;

    /**
     * PresenceGroupId
     */
    @:native("presence_group_id")
    extern public var presence_group_id:UInt64;

    /**
     * RatingAge
     */
    @:native("rating_age")
    extern public var rating_age:RawPointer<Int8>;

    /**
     * DisplayVersion
     */
    @:native("display_version")
    extern public var display_version:RawPointer<Char>;

    /**
     * AddOnContentBaseId
     */
    @:native("add_on_content_base_id")
    extern public var add_on_content_base_id:UInt64;

    /**
     * SaveDataOwnerId
     */
    @:native("save_data_owner_id")
    extern public var save_data_owner_id:UInt64;

    /**
     * UserAccountSaveDataSize
     */
    @:native("user_account_save_data_size")
    extern public var user_account_save_data_size:UInt64;

    /**
     * UserAccountSaveDataJournalSize
     */
    @:native("user_account_save_data_journal_size")
    extern public var user_account_save_data_journal_size:UInt64;

    /**
     * DeviceSaveDataSize
     */
    @:native("device_save_data_size")
    extern public var device_save_data_size:UInt64;

    /**
     * DeviceSaveDataJournalSize
     */
    @:native("device_save_data_journal_size")
    extern public var device_save_data_journal_size:UInt64;

    /**
     * BcatDeliveryCacheStorageSize
     */
    @:native("bcat_delivery_cache_storage_size")
    extern public var bcat_delivery_cache_storage_size:UInt64;

    /**
     * ApplicationErrorCodeCategory
     */
    @:native("application_error_code_category")
    extern public var application_error_code_category:UInt64;

    /**
     * LocalCommunicationId
     */
    @:native("local_communication_id")
    extern public var local_communication_id:RawPointer<UInt64>;

    /**
     * LogoType
     */
    @:native("logo_type")
    extern public var logo_type:UInt8;

    /**
     * LogoHandling
     */
    @:native("logo_handling")
    extern public var logo_handling:UInt8;

    /**
     * RuntimeAddOnContentInstall
     */
    @:native("runtime_add_on_content_install")
    extern public var runtime_add_on_content_install:UInt8;

    /**
     * RuntimeParameterDelivery
     */
    @:native("runtime_parameter_delivery")
    extern public var runtime_parameter_delivery:UInt8;

    /**
     * Reserved
     */
    @:native("reserved_x30f4")
    extern public var reserved_x30f4:RawPointer<UInt8>;

    /**
     * CrashReport
     */
    @:native("crash_report")
    extern public var crash_report:UInt8;

    /**
     * Hdcp
     */
    @:native("hdcp")
    extern public var hdcp:UInt8;

    /**
     * SeedForPseudoDeviceId
     */
    @:native("pseudo_device_id_seed")
    extern public var pseudo_device_id_seed:UInt64;

    /**
     * BcatPassphrase
     */
    @:native("bcat_passphrase")
    extern public var bcat_passphrase:RawPointer<Char>;

    /**
     * StartupUserAccountOption
     */
    @:native("startup_user_account_option")
    extern public var startup_user_account_option:UInt8;

    /**
     * ReservedForUserAccountSaveDataOperation
     */
    @:native("reserved_for_user_account_save_data_operation")
    extern public var reserved_for_user_account_save_data_operation:RawPointer<UInt8>;

    /**
     * UserAccountSaveDataSizeMax
     */
    @:native("user_account_save_data_size_max")
    extern public var user_account_save_data_size_max:UInt64;

    /**
     * UserAccountSaveDataJournalSizeMax
     */
    @:native("user_account_save_data_journal_size_max")
    extern public var user_account_save_data_journal_size_max:UInt64;

    /**
     * DeviceSaveDataSizeMax
     */
    @:native("device_save_data_size_max")
    extern public var device_save_data_size_max:UInt64;

    /**
     * DeviceSaveDataJournalSizeMax
     */
    @:native("device_save_data_journal_size_max")
    extern public var device_save_data_journal_size_max:UInt64;

    /**
     * TemporaryStorageSize
     */
    @:native("temporary_storage_size")
    extern public var temporary_storage_size:UInt64;

    /**
     * CacheStorageSize
     */
    @:native("cache_storage_size")
    extern public var cache_storage_size:UInt64;

    /**
     * CacheStorageJournalSize
     */
    @:native("cache_storage_journal_size")
    extern public var cache_storage_journal_size:UInt64;

    /**
     * CacheStorageDataAndJournalSizeMax
     */
    @:native("cache_storage_data_and_journal_size_max")
    extern public var cache_storage_data_and_journal_size_max:UInt64;

    /**
     * CacheStorageIndexMax
     */
    @:native("cache_storage_index_max")
    extern public var cache_storage_index_max:UInt16;

    /**
     * Reserved
     */
    @:native("reserved_x318a")
    extern public var reserved_x318a:RawPointer<UInt8>;

    /**
     * PlayLogQueryableApplicationId
     */
    @:native("play_log_queryable_application_id")
    extern public var play_log_queryable_application_id:RawPointer<UInt64>;

    /**
     * PlayLogQueryCapability
     */
    @:native("play_log_query_capability")
    extern public var play_log_query_capability:UInt8;

    /**
     * RepairFlag
     */
    @:native("repair_flag")
    extern public var repair_flag:UInt8;

    /**
     * ProgramIndex
     */
    @:native("program_index")
    extern public var program_index:UInt8;

    /**
     * RequiredNetworkServiceLicenseOnLaunchFlag
     */
    @:native("required_network_service_license_on_launch")
    extern public var required_network_service_license_on_launch:UInt8;

    /**
     * Reserved
     */
    @:native("reserved_x3214")
    extern public var reserved_x3214:UInt32;

    /**
     * NeighborDetectionClientConfiguration
     */
    @:native("neighbor_detection_client_configuration")
    extern public var neighbor_detection_client_configuration:NacpNeighborDetectionClientConfiguration;

    /**
     * JitConfiguration
     */
    @:native("jit_configuration")
    extern public var jit_configuration:NacpApplicationJitConfiguration;

    /**
     * Reserved
     */
    @:native("reserved_x33c0")
    extern public var reserved_x33c0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
