// hidbus.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.services.Hid;

/**
 * HidbusDataAccessorHeader
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusDataAccessorHeader")
@:structAccess
extern class HidbusDataAccessorHeader {
    /**
     * Result.
     */
    @:native("res")
    extern public var res:ResultType;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * Latest entry.
     */
    @:native("latest_entry")
    extern public var latest_entry:UInt64;

    /**
     * Total entries.
     */
    @:native("total_entries")
    extern public var total_entries:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusJoyDisableSixAxisPollingDataAccessorEntryData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyDisableSixAxisPollingDataAccessorEntryData")
@:structAccess
extern class HidbusJoyDisableSixAxisPollingDataAccessorEntryData {
    /**
     * Size of data.
     */
    @:native("out_size")
    extern public var out_size:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusJoyDisableSixAxisPollingDataAccessorEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyDisableSixAxisPollingDataAccessorEntry")
@:structAccess
extern class HidbusJoyDisableSixAxisPollingDataAccessorEntry {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * HidbusJoyDisableSixAxisPollingDataAccessorEntryData
     *
     * @see switchLib.services.HidbusJoyDisableSixAxisPollingDataAccessorEntryData
     */
    @:native("data")
    extern public var data:HidbusJoyDisableSixAxisPollingDataAccessorEntryData;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusJoyEnableSixAxisPollingDataAccessorEntryData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyEnableSixAxisPollingDataAccessorEntryData")
@:structAccess
extern class HidbusJoyEnableSixAxisPollingDataAccessorEntryData {
    /**
     * Size of data.
     */
    @:native("out_size")
    extern public var out_size:UInt8;

    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusJoyEnableSixAxisPollingDataAccessorEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyEnableSixAxisPollingDataAccessorEntry")
@:structAccess
extern class HidbusJoyEnableSixAxisPollingDataAccessorEntry {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * HidbusJoyEnableSixAxisPollingDataAccessorEntryData
     *
     * @see switchLib.services.HidbusJoyEnableSixAxisPollingDataAccessorEntryData
     */
    @:native("data")
    extern public var data:HidbusJoyEnableSixAxisPollingDataAccessorEntryData;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusJoyButtonOnlyPollingDataAccessorEntryData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyButtonOnlyPollingDataAccessorEntryData")
@:structAccess
extern class HidbusJoyButtonOnlyPollingDataAccessorEntryData {
    /**
     * Size of data.
     */
    @:native("out_size")
    extern public var out_size:UInt8;

    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusJoyButtonOnlyPollingDataAccessorEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyButtonOnlyPollingDataAccessorEntry")
@:structAccess
extern class HidbusJoyButtonOnlyPollingDataAccessorEntry {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * HidbusJoyEnableSixAxisPollingDataAccessorEntryData
     *
     * @see switchLib.services.HidbusJoyEnableSixAxisPollingDataAccessorEntryData
     */
    @:native("data")
    extern public var data:HidbusJoyButtonOnlyPollingDataAccessorEntryData;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusJoyDisableSixAxisPollingDataAccessor
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyDisableSixAxisPollingDataAccessor")
@:structAccess
extern class HidbusJoyDisableSixAxisPollingDataAccessor {
    /**
     * HidbusDataAccessorHeader
     *
     * @see switchLib.services.HidbusDataAccessorHeader
     */
    @:native("hdr")
    extern public var hdr:HidbusDataAccessorHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusJoyEnableSixAxisPollingDataAccessor
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyEnableSixAxisPollingDataAccessor")
@:structAccess
extern class HidbusJoyEnableSixAxisPollingDataAccessor {
    /**
     * HidbusDataAccessorHeader
     *
     * @see switchLib.services.HidbusDataAccessorHeader
     */
    @:native("hdr")
    extern public var hdr:HidbusDataAccessorHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusJoyButtonOnlyPollingDataAccessor
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyButtonOnlyPollingDataAccessor")
@:structAccess
extern class HidbusJoyButtonOnlyPollingDataAccessor {
    /**
     * HidbusDataAccessorHeader
     *
     * @see switchLib.services.HidbusDataAccessorHeader
     */
    @:native("hdr")
    extern public var hdr:HidbusDataAccessorHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Common data for HidbusStatusManagerEntry*.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusStatusManagerEntryCommon")
@:structAccess
extern class HidbusStatusManagerEntryCommon {
    /**
     * IsConnected
     */
    @:native("is_connected")
    extern public var is_connected:UInt8;

    /**
     * IsConnectedResult
     */
    @:native("is_connected_result")
    extern public var is_connected_result:ResultType;

    /**
     * Flag indicating whether a device is enabled (hidbusEnableExternalDevice).
     *
     * @see switchLib.services.HidBus.hidbusEnableExternalDevice
     */
    @:native("is_enabled")
    extern public var is_enabled:UInt8;

    /**
     * Flag indicating whether this entry is valid.
     */
    @:native("is_in_focus")
    extern public var is_in_focus:UInt8;

    /**
     * Flag indicating whether polling is enabled (hidbusEnableJoyPollingReceiveMode).
     *
     * @see switchLib.services.HidBus.hidbusEnableJoyPollingReceiveMode
     */
    @:native("is_polling_mode")
    extern public var is_polling_mode:UInt8;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:UInt8;

    /**
     * HidbusJoyPollingMode
     *
     * @see switchLib.services.HidbusJoyPollingMode
     */
    @:native("polling_mode")
    extern public var polling_mode:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusStatusManagerEntry on 5.x.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusStatusManagerEntryV5")
@:structAccess
extern class HidbusStatusManagerEntryV5 {
    /**
     * HidbusStatusManagerEntryCommon
     *
     * @see switchLib.services.HidbusStatusManagerEntryCommon
     */
    @:native("common")
    extern public var common:HidbusStatusManagerEntryCommon;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidbusStatusManagerEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusStatusManagerEntry")
@:structAccess
extern class HidbusStatusManagerEntry {
    /**
     * HidbusStatusManagerEntryCommon
     *
     * @see switchLib.services.HidbusStatusManagerEntryCommon
     */
    @:native("common")
    extern public var common:HidbusStatusManagerEntryCommon;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * StatusManager on 5.x.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusStatusManagerV5")
@:structAccess
extern class HidbusStatusManagerV5 {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * StatusManager
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusStatusManager")
@:structAccess
extern class HidbusStatusManager {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BusType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusBusType")
extern class HidbusBusType {
    /**
     * LeftJoyRail
     */
    @:native("HidbusBusType_LeftJoyRail")
    extern public static var HidbusBusType_LeftJoyRail(default, never):Int;

    /**
     * RightJoyRail
     */
    @:native("HidbusBusType_RightJoyRail")
    extern public static var HidbusBusType_RightJoyRail(default, never):Int;

    /**
     * [6.0.0+] RightLarkRail (for microphone).
     */
    @:native("HidbusBusType_RightLarkRail")
    extern public static var HidbusBusType_RightLarkRail(default, never):Int;
}

/**
 * JoyPollingMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyPollingMode")
extern class HidbusJoyPollingMode {
    /**
     * SixAxisSensorDisable
     */
    @:native("HidbusJoyPollingMode_SixAxisSensorDisable")
    extern public static var HidbusJoyPollingMode_SixAxisSensorDisable(default, never):Int;

    /**
     * JoyEnableSixAxisPollingData
     */
    @:native("HidbusJoyPollingMode_SixAxisSensorEnable")
    extern public static var HidbusJoyPollingMode_SixAxisSensorEnable(default, never):Int;

    /**
     * [6.0.0+] ButtonOnly
     */
    @:native("HidbusJoyPollingMode_ButtonOnly")
    extern public static var HidbusJoyPollingMode_ButtonOnly(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class HidBus {
    /**
     * Gets the Service object for the actual hidbus service session. This object must be closed by
     * the user once finished using cmds with this.
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("hidbusGetServiceSession")
    extern public static function hidbusGetServiceSession(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the SharedMemory addr (HidbusStatusManagerV5 on 5.x, otherwise HidbusStatusManager).
     * Only valid when at least one BusHandle is currently initialized (hidbusInitialize).
     *
     * @see switchLib.services.HidbusStatusManagerV5
     * @see switchLib.services.HidbusStatusManager
     * @see switchLib.services.HidBus.hidbusInitialize
     *
     * @return Pointer<Void>
     */
    @:native("hidbusGetSharedmemAddr")
    extern public static function hidbusGetSharedmemAddr():Pointer<Void>;

    /**
     * GetBusHandle
     *
     * @param handle HidbusBusHandle
     * @param flag Output flag indicating whether the handle is valid.
     * @param id HidNpadIdType
     * @param bus_type HidbusBusType
     *
     * @see switchLib.services.HidbusBusHandle
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidbusBusType
     *
     * @return ResultType
     */
    @:native("hidbusGetBusHandle")
    extern public static function hidbusGetBusHandle(handle:Pointer<HidbusBusHandle>, flag:Pointer<Bool>, id:Int, bus_type:Int):ResultType;

    /**
     * Initialize
     *
     * @param handle HidbusBusHandle
     *
     * @see switchLib.services.HidbusBusHandle
     *
     * @return ResultType
     */
    @:native("hidbusInitialize")
    extern public static function hidbusInitialize(handle:HidbusBusHandle):ResultType;

    /**
     * Finalize
     *
     * @param handle HidbusBusHandle
     *
     * @see switchLib.services.HidbusBusHandle
     *
     * @return ResultType
     */
    @:native("hidbusFinalize")
    extern public static function hidbusFinalize(handle:HidbusBusHandle):ResultType;

    /**
     * EnableExternalDevice
     *
     * This uses hidLaShowControllerFirmwareUpdate if needed.
     *
     * @param handle HidbusBusHandle
     * @param flag Whether to enable the device (true = enable, false = disable). When false, this
     * will internally use hidbusDisableJoyPollingReceiveMode if needed.
     * @param device_id ExternalDeviceId which must match the connected device. Only used when flag
     * is set.
     *
     * @see hidLaShowControllerFirmwareUpdate (switch/applets/hid_la.h)
     * @see switchLib.services.HidbusBusHandle
     * @see switchLib.services.HidBus.hidbusDisableJoyPollingReceiveMode
     *
     * @return ResultType
     */
    @:native("hidbusEnableExternalDevice")
    extern public static function hidbusEnableExternalDevice(handle:HidbusBusHandle, flag:Bool, device_id:UInt32):ResultType;

    /**
     * SendAndReceive
     *
     * @param handle HidbusBusHandle
     * @param inbuf Input buffer, containing the command data.
     * @param inbuf_size Input buffer size, must be <0x26.
     * @param outbuf Output buffer, containing the command reply data.
     * @param outbuf_size Output buffer max size.
     * @param out_size Actual output size.
     *
     * @see switchLib.services.HidbusBusHandle
     *
     * @return ResultType
     */
    @:native("hidbusSendAndReceive")
    extern public static function hidbusSendAndReceive(handle:HidbusBusHandle, inbuf:ConstPointer<CppVoid>, inbuf_size:SizeT, outbuf:CppVoid, outbuf_size:SizeT, out_size:Pointer<UInt64>):ResultType;

    /**
     * EnableJoyPollingReceiveMode
     *
     * @param handle HidbusBusHandle
     * @param inbuf Input buffer, containing the command data.
     * @param inbuf_size Input buffer size, must be <0x26.
     * @param workbuf TransferMemory buffer, must be 0x1000-byte aligned. This buffer must not be
     * written to until after hidbusDisableJoyPollingReceiveMode is used.
     * @param workbuf_size TransferMemory buffer size, must be 0x1000-byte aligned.
     * @param polling_mode HidbusJoyPollingMode
     *
     * @see switchLib.services.HidbusBusHandle
     * @see switchLib.services.HidBus.hidbusDisableJoyPollingReceiveMode
     * @see switchLib.services.HidbusJoyPollingMode
     *
     * @return ResultType
     */
    @:native("hidbusEnableJoyPollingReceiveMode")
    extern public static function hidbusEnableJoyPollingReceiveMode(handle:HidbusBusHandle, inbuf:ConstPointer<CppVoid>, inbuf_size:SizeT, workbuf:CppVoid, workbuf_size:SizeT, polling_mode:Int):ResultType;

    /**
     * DisableJoyPollingReceiveMode
     *
     * This can also be used via hidbusEnableExternalDevice with flag=false.
     *
     * @param handle HidbusBusHandle
     *
     * @see switchLib.services.HidBus.hidbusEnableExternalDevice
     * @see switchLib.services.HidbusBusHandle
     *
     * @return ResultType
     */
    @:native("hidbusDisableJoyPollingReceiveMode")
    extern public static function hidbusDisableJoyPollingReceiveMode(handle:HidbusBusHandle):ResultType;

    /**
     * GetJoyPollingReceivedData
     *
     * @param handle HidbusBusHandle
     * @param recv_data Output array of HidbusJoyPollingReceivedData.
     * @param count Total entries for the recv_data array. The maximum is 0xa. Official apps use
     * range 0x1-0x9.
     *
     * @see switchLib.services.HidbusBusHandle
     * @see switchLib.services.HidbusJoyPollingReceivedData
     *
     * @return ResultType
     */
    @:native("hidbusGetJoyPollingReceivedData")
    extern public static function hidbusGetJoyPollingReceivedData(handle:HidbusBusHandle, recv_data:Pointer<HidbusJoyPollingReceivedData>, count:Int32):ResultType;
}

/**
 * BusHandle
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusBusHandle")
@:structAccess
extern class HidbusBusHandle {
    /**
     * AbstractedPadId
     */
    @:native("abstracted_pad_id")
    extern public var abstracted_pad_id:UInt32;

    /**
     * InternalIndex
     */
    @:native("internal_index")
    extern public var internal_index:UInt8;

    /**
     * PlayerNumber
     */
    @:native("player_number")
    extern public var player_number:UInt8;

    /**
     * BusTypeId
     */
    @:native("bus_type_id")
    extern public var bus_type_id:UInt8;

    /**
     * IsValid
     */
    @:native("is_valid")
    extern public var is_valid:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * JoyPollingReceivedData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidbusJoyPollingReceivedData")
@:structAccess
extern class HidbusJoyPollingReceivedData {
    /**
     * Data.
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;

    /**
     * Size of data.
     */
    @:native("out_size")
    extern public var out_size:UInt64;

    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
