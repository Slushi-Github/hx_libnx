// btm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Event;
import switchLib.services.BtDrv;
import switchLib.services.BtmTypes;
import switchLib.sf.Service;
import switchLib.services.BtdrvTypes;
import switchLib.services.Set;

/**
 * BtmAudioDevice structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmAudioDevice")
@:structAccess
extern class BtmAudioDevice {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtmBleDataPath structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmBleDataPath")
@:structAccess
extern class BtmBleDataPath {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * uuid
     */
    @:native("uuid")
    extern public var uuid:BtdrvGattAttributeUuid;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtmGattCharacteristic structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmGattCharacteristic")
@:structAccess
extern class BtmGattCharacteristic {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;

    /**
     * uuid
     */
    @:native("uuid")
    extern public var uuid:BtdrvGattAttributeUuid;

    /**
     * This might result in the kernel freeing the object.
     */
    @:native("handle")
    extern public var handle:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1A")
    extern public var unk_x1A:RawPointer<UInt8>;

    /**
     * instance_id
     */
    @:native("instance_id")
    extern public var instance_id:UInt16;

    /**
     * properties
     */
    @:native("properties")
    extern public var properties:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1F")
    extern public var unk_x1F:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtmGattDescriptor structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmGattDescriptor")
@:structAccess
extern class BtmGattDescriptor {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;

    /**
     * uuid
     */
    @:native("uuid")
    extern public var uuid:BtdrvGattAttributeUuid;

    /**
     * This might result in the kernel freeing the object.
     */
    @:native("handle")
    extern public var handle:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1A")
    extern public var unk_x1A:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtmGattService structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmGattService")
@:structAccess
extern class BtmGattService {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;

    /**
     * uuid
     */
    @:native("uuid")
    extern public var uuid:BtdrvGattAttributeUuid;

    /**
     * This might result in the kernel freeing the object.
     */
    @:native("handle")
    extern public var handle:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1A")
    extern public var unk_x1A:RawPointer<UInt8>;

    /**
     * instance_id
     */
    @:native("instance_id")
    extern public var instance_id:UInt16;

    /**
     * end_group_handle
     */
    @:native("end_group_handle")
    extern public var end_group_handle:UInt16;

    /**
     * primary_service
     */
    @:native("primary_service")
    extern public var primary_service:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Btm {
    /**
     * AcquireAwakeReqEvent
     *
     * Only available on [2.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmAcquireAwakeReqEvent")
    extern public static function btmAcquireAwakeReqEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AcquireBleConnectionEvent
     *
     * Only available on [5.1.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmAcquireBleConnectionEvent")
    extern public static function btmAcquireBleConnectionEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AcquireBleMtuConfigEvent
     *
     * Only available on [5.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmAcquireBleMtuConfigEvent")
    extern public static function btmAcquireBleMtuConfigEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AcquireBlePairingEvent
     *
     * Only available on [5.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmAcquireBlePairingEvent")
    extern public static function btmAcquireBlePairingEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AcquireBleScanEvent
     *
     * Only available on [5.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmAcquireBleScanEvent")
    extern public static function btmAcquireBleScanEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AcquireBleServiceDiscoveryEvent
     *
     * Only available on [5.1.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmAcquireBleServiceDiscoveryEvent")
    extern public static function btmAcquireBleServiceDiscoveryEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AcquireDeviceConditionEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmAcquireDeviceConditionEvent")
    extern public static function btmAcquireDeviceConditionEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AcquireDeviceInfoEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmAcquireDeviceInfoEvent")
    extern public static function btmAcquireDeviceInfoEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AcquireLlrStateEvent
     *
     * Only available on [4.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmAcquireLlrStateEvent")
    extern public static function btmAcquireLlrStateEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AddDeviceInfo
     *
     * @param info BtmDeviceInfo
     *
     * @see switchLib.services.BtmDeviceInfo
     *
     * @return ResultType
     */
    @:native("btmAddDeviceInfo")
    extern public static function btmAddDeviceInfo(info:ConstPointer<BtmDeviceInfo>):ResultType;

    /**
     * BleConnect
     *
     * Only available on [5.0.0+].
     *
     * The BtdrvAddress must not be already connected. A maximum of 4 devices can be connected.
     *
     * @param addr BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmBleConnect")
    extern public static function btmBleConnect(addr:BtdrvAddress):ResultType;

    /**
     * BleDisconnect
     *
     * Only available on [5.0.0+].
     *
     * @param connection_handle This must match a BtdrvBleConnectionInfo::id from
     * btmBleGetConnectionState. [5.1.0+] 0xFFFFFFFF is invalid.
     *
     * @see switchLib.services.Btm.btmBleGetConnectionState
     *
     * @return ResultType
     */
    @:native("btmBleDisconnect")
    extern public static function btmBleDisconnect(connection_handle:UInt32):ResultType;

    /**
     * BleGetConnectionState
     *
     * Only available on [5.0.0+].
     *
     * @param info Output array of BtdrvBleConnectionInfo.
     * @param count Size of the info array in entries. Other cmds which use this internally use
     * count=4.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.BtdrvBleConnectionInfo
     *
     * @return ResultType
     */
    @:native("btmBleGetConnectionState")
    extern public static function btmBleGetConnectionState(info:Pointer<BtdrvBleConnectionInfo>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * BleGetGattClientConditionList
     *
     * Only available on [5.0.0+].
     *
     * @param list BtmGattClientConditionList
     *
     * @see switchLib.services.BtmGattClientConditionList
     *
     * @return ResultType
     */
    @:native("btmBleGetGattClientConditionList")
    extern public static function btmBleGetGattClientConditionList(list:Pointer<BtmGattClientConditionList>):ResultType;

    /**
     * BleGetPairedAddresses
     *
     * Only available on [5.1.0+].
     *
     * @param param BtdrvBleAdvertisePacketParameter
     * @param addrs Output array of BtdrvAddress.
     * @param count Size of the addrs array in entries.
     * @param total_out Total output entries. The max is 10.
     *
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmBleGetPairedAddresses")
    extern public static function btmBleGetPairedAddresses(param:BtdrvBleAdvertisePacketParameter, addrs:Pointer<BtdrvAddress>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * BleOverrideConnection
     *
     * Only available on [5.1.0+].
     *
     * @param id Same as btmBleDisconnect.
     *
     * @see switchLib.services.Btm.btmBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmBleOverrideConnection")
    extern public static function btmBleOverrideConnection(id:UInt32):ResultType;

    /**
     * BlePairDevice
     *
     * Only available on [5.1.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.Btm.btmBleDisconnect
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmBlePairDevice")
    extern public static function btmBlePairDevice(connection_handle:UInt32, param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * BleUnPairDevice
     *
     * Only available on [5.1.0+].
     *
     * @param addr BtdrvAddress
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.BtdrvAddress
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmBleUnPairDevice")
    extern public static function btmBleUnPairDevice(addr:BtdrvAddress, param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * BleUnpairDeviceOnBoth
     *
     * Only available on [5.1.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.Btm.btmBleDisconnect
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmBleUnpairDeviceOnBoth")
    extern public static function btmBleUnpairDeviceOnBoth(connection_handle:UInt32, param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * ConfigureBleMtu
     *
     * Only available on [5.0.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param mtu MTU
     *
     * @see switchLib.services.Btm.btmBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmConfigureBleMtu")
    extern public static function btmConfigureBleMtu(connection_handle:UInt32, mtu:UInt16):ResultType;

    /**
     * DisableRadio
     *
     * @return ResultType
     */
    @:native("btmDisableRadio")
    extern public static function btmDisableRadio():ResultType;

    /**
     * EnableRadio
     *
     * @return ResultType
     */
    @:native("btmEnableRadio")
    extern public static function btmEnableRadio():ResultType;

    /**
     * EnableSlotSaving
     *
     * Only available on [4.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("btmEnableSlotSaving")
    extern public static function btmEnableSlotSaving(flag:Bool):ResultType;

    /**
     * Exit btm.
     */
    @:native("btmExit")
    extern public static function btmExit():Void;

    /**
     * This is similar to btmGetGattIncludedServices except this only returns 1 BtmGattService.
     *
     * Only available on [5.0.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param attribute_handle AttributeHandle
     * @param service BtmGattService
     * @param flag Whether a BtmGattService was returned.
     *
     * @see switchLib.services.Btm.btmGetGattIncludedServices
     * @see switchLib.services.BtmGattService
     * @see switchLib.services.Btm.btmBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmGetBelongingService")
    extern public static function btmGetBelongingService(connection_handle:UInt32, attribute_handle:UInt16, service:Pointer<BtmGattService>, flag:Pointer<Bool>):ResultType;

    /**
     * GetBleMtu
     *
     * Only available on [5.0.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param out Output MTU.
     *
     * @see switchLib.services.Btm.btmBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmGetBleMtu")
    extern public static function btmGetBleMtu(connection_handle:UInt32, out:Pointer<UInt16>):ResultType;

    /**
     * GetBleScanParameterGeneral
     *
     * Only available on [5.1.0+].
     *
     * @param parameter_id Must be value 0x1 or 0xFFFF.
     * @param out BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmGetBleScanParameterGeneral")
    extern public static function btmGetBleScanParameterGeneral(parameter_id:UInt16, out:Pointer<BtdrvBleAdvertisePacketParameter>):ResultType;

    /**
     * GetBleScanParameterSmartDevice
     *
     * Only available on [5.1.0+].
     *
     * @param parameter_id Must be value 0x2.
     * @param out BtdrvGattAttributeUuid. The first 4-bytes is always 0.
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     *
     * @return ResultType
     */
    @:native("btmGetBleScanParameterSmartDevice")
    extern public static function btmGetBleScanParameterSmartDevice(parameter_id:UInt16, out:Pointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * GetBleScanResultsForGeneral
     *
     * Only available on [5.1.0+].
     *
     * @param results Output array of BtdrvBleScanResult.
     * @param count Size of the results array in entries. The max is 10.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.BtdrvBleScanResult
     *
     * @return ResultType
     */
    @:native("btmGetBleScanResultsForGeneral")
    extern public static function btmGetBleScanResultsForGeneral(results:Pointer<BtdrvBleScanResult>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * GetBleScanResultsForSmartDevice
     *
     * Only available on [5.1.0+].
     *
     * @param results Output array of BtdrvBleScanResult.
     * @param count Size of the results array in entries. The max is 10.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.BtdrvBleScanResult
     *
     * @return ResultType
     */
    @:native("btmGetBleScanResultsForSmartDevice")
    extern public static function btmGetBleScanResultsForSmartDevice(results:Pointer<BtdrvBleScanResult>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * GetDeviceCondition [13.0.0+]
     *
     * @param profile BtmProfile, when not ::BtmProfile_None entries are only returned which match
     * this profile.
     * @param out BtmConnectedDeviceV13
     * @param count Size of the out array in entries.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.BtmProfile
     * @see switchLib.services.BtmConnectedDeviceV13
     *
     * @return ResultType
     */
    @:native("btmGetDeviceCondition")
    extern public static function btmGetDeviceCondition(profile:Int, out:Pointer<BtmConnectedDeviceV13>, count:SizeT, total_out:Pointer<Int32>):ResultType;

    /**
     * GetDeviceInfo [13.0.0+]
     *
     * @param profile BtmProfile, when not ::BtmProfile_None entries are only returned which match
     * this profile.
     * @param out BtmDeviceInfoV13
     * @param count Size of the out array in entries.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.BtmProfile
     * @see switchLib.services.BtmDeviceInfoV13
     *
     * @return ResultType
     */
    @:native("btmGetDeviceInfo")
    extern public static function btmGetDeviceInfo(profile:Int, out:Pointer<BtmDeviceInfoV13>, count:SizeT, total_out:Pointer<Int32>):ResultType;

    /**
     * GetGattCharacteristics
     *
     * Only available on [5.0.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param service_handle This controls which BtmGattCharacteristic entries to return.
     * @param characteristics BtmGattCharacteristic
     * @param count Size of the characteristics array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btm.btmBleDisconnect
     * @see switchLib.services.BtmGattCharacteristic
     *
     * @return ResultType
     */
    @:native("btmGetGattCharacteristics")
    extern public static function btmGetGattCharacteristics(connection_handle:UInt32, service_handle:UInt16, characteristics:Pointer<BtmGattCharacteristic>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * GetGattDescriptors
     *
     * Only available on [5.0.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param char_handle Characteristic handle. This controls which BtmGattDescriptor entries to
     * return.
     * @param descriptors BtmGattDescriptor
     * @param count Size of the descriptors array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btm.btmBleDisconnect
     * @see switchLib.services.BtmGattDescriptor
     *
     * @return ResultType
     */
    @:native("btmGetGattDescriptors")
    extern public static function btmGetGattDescriptors(connection_handle:UInt32, char_handle:UInt16, descriptors:Pointer<BtmGattDescriptor>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * Same as btmGetGattServices except this only returns BtmGattService entries where various
     * checks pass with u16 fields.
     *
     * Only available on [5.0.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param service_handle ServiceHandle
     * @param services BtmGattService
     * @param count Size of the services array in entries. The max is 100.
     * @param out Output value.
     *
     * @see switchLib.services.Btm.btmGetGattServices
     * @see switchLib.services.BtmGattService
     * @see switchLib.services.Btm.btmBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmGetGattIncludedServices")
    extern public static function btmGetGattIncludedServices(connection_handle:UInt32, service_handle:UInt16, services:Pointer<BtmGattService>, count:UInt8, out:Pointer<UInt8>):ResultType;

    /**
     * Same as btmGetGattServices except this only returns the BtmGattService which matches the
     * input BtdrvGattAttributeUuid.
     *
     * Only available on [5.0.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param uuid BtdrvGattAttributeUuid
     * @param service BtmGattService
     * @param flag Whether a BtmGattService was returned.
     *
     * @see switchLib.services.Btm.btmGetGattServices
     * @see switchLib.services.BtmGattService
     * @see switchLib.services.BtdrvGattAttributeUuid
     * @see switchLib.services.Btm.btmBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmGetGattService")
    extern public static function btmGetGattService(connection_handle:UInt32, uuid:ConstPointer<BtdrvGattAttributeUuid>, service:Pointer<BtmGattService>, flag:Pointer<Bool>):ResultType;

    /**
     * GetGattServices
     *
     * Only available on [5.0.0+].
     *
     * @param connection_handle Same as btmBleDisconnect.
     * @param services Output array of BtmGattService.
     * @param count Size of the services array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btm.btmBleDisconnect
     * @see switchLib.services.BtmGattService
     *
     * @return ResultType
     */
    @:native("btmGetGattServices")
    extern public static function btmGetGattServices(connection_handle:UInt32, services:Pointer<BtmGattService>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * GetHostDeviceProperty
     *
     * @param out BtmHostDeviceProperty
     *
     * @see switchLib.services.BtmHostDeviceProperty
     *
     * @return ResultType
     */
    @:native("btmGetHostDeviceProperty")
    extern public static function btmGetHostDeviceProperty(out:Pointer<BtmHostDeviceProperty>):ResultType;

    /**
     * Gets the Service object for the actual btm service session.
     *
     * @return Pointer<Service>
     */
    @:native("btmGetServiceSession")
    extern public static function btmGetServiceSession():Pointer<Service>;

    /**
     * GetState
     *
     * @param out BtmState
     *
     * @see switchLib.services.BtmState
     *
     * @return ResultType
     */
    @:native("btmGetState")
    extern public static function btmGetState(out:Pointer<BtmState>):ResultType;

    /**
     * HidDisconnect
     *
     * @param addr BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmHidDisconnect")
    extern public static function btmHidDisconnect(addr:BtdrvAddress):ResultType;

    /**
     * HidSetRetransmissionMode
     *
     * @param addr BtdrvAddress
     * @param list BtmZeroRetransmissionList
     *
     * @see switchLib.services.BtdrvAddress
     * @see switchLib.services.BtmZeroRetransmissionList
     *
     * @return ResultType
     */
    @:native("btmHidSetRetransmissionMode")
    extern public static function btmHidSetRetransmissionMode(addr:BtdrvAddress, list:ConstPointer<BtmZeroRetransmissionList>):ResultType;

    /**
     * IncreaseDeviceInfoOrder
     *
     * @param addr BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmIncreaseDeviceInfoOrder")
    extern public static function btmIncreaseDeviceInfoOrder(addr:BtdrvAddress):ResultType;

    /**
     * Initialize btm.
     *
     * @return ResultType
     */
    @:native("btmInitialize")
    extern public static function btmInitialize():ResultType;

    /**
     * IsLlrStarted
     *
     * Only available on [4.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("btmIsLlrStarted")
    extern public static function btmIsLlrStarted(out:Pointer<Bool>):ResultType;

    /**
     * GetDeviceCondition [1.0.0-12.1.0]
     *
     * @param out BtmDeviceCondition
     *
     * @see switchLib.services.BtmDeviceCondition
     *
     * @return ResultType
     */
    @:native("btmLegacyGetDeviceCondition")
    extern public static function btmLegacyGetDeviceCondition(out:Pointer<BtmDeviceCondition>):ResultType;

    /**
     * GetDeviceInfo [1.0.0-12.1.0]
     *
     * @param out BtmDeviceInfoList
     *
     * @see switchLib.services.BtmDeviceInfoList
     *
     * @return ResultType
     */
    @:native("btmLegacyGetDeviceInfo")
    extern public static function btmLegacyGetDeviceInfo(out:Pointer<BtmDeviceInfoList>):ResultType;

    /**
     * LlrNotify
     *
     * @param addr BtdrvAddress
     * @param unk [9.0.0+] Unknown
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmLlrNotify")
    extern public static function btmLlrNotify(addr:BtdrvAddress, unk:Int32):ResultType;

    /**
     * ProtectDeviceInfo
     *
     * Only available on [5.0.0+].
     *
     * @param addr BtdrvAddress
     * @param flag Flag
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmProtectDeviceInfo")
    extern public static function btmProtectDeviceInfo(addr:BtdrvAddress, flag:Bool):ResultType;

    /**
     * RegisterAppletResourceUserId
     *
     * Only available on [5.0.0+].
     *
     * @param AppletResourceUserId AppletResourceUserId
     * @param unk Unknown
     *
     * @return ResultType
     */
    @:native("btmRegisterAppletResourceUserId")
    extern public static function btmRegisterAppletResourceUserId(AppletResourceUserId:UInt64, unk:UInt32):ResultType;

    /**
     * RegisterBleGattDataPath
     *
     * Only available on [5.0.0+].
     *
     * @param path BtmBleDataPath
     *
     * @see switchLib.services.BtmBleDataPath
     *
     * @return ResultType
     */
    @:native("btmRegisterBleGattDataPath")
    extern public static function btmRegisterBleGattDataPath(path:ConstPointer<BtmBleDataPath>):ResultType;

    /**
     * RemoveDeviceInfo
     *
     * @param addr BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmRemoveDeviceInfo")
    extern public static function btmRemoveDeviceInfo(addr:BtdrvAddress):ResultType;

    /**
     * SetAppletResourceUserId
     *
     * Only available on [5.0.0+].
     *
     * @param AppletResourceUserId AppletResourceUserId
     *
     * @return ResultType
     */
    @:native("btmSetAppletResourceUserId")
    extern public static function btmSetAppletResourceUserId(AppletResourceUserId:UInt64):ResultType;

    /**
     * SetBluetoothMode
     *
     * Only available on pre-9.0.0.
     *
     * @param mode BtmBluetoothMode
     *
     * @see switchLib.services.BtmBluetoothMode
     *
     * @return ResultType
     */
    @:native("btmSetBluetoothMode")
    extern public static function btmSetBluetoothMode(mode:Int):ResultType;

    /**
     * SetBurstMode
     *
     * @param addr BtdrvAddress
     * @param flag Flag
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmSetBurstMode")
    extern public static function btmSetBurstMode(addr:BtdrvAddress, flag:Bool):ResultType;

    /**
     * SetSlotMode
     *
     * @param list BtmDeviceSlotModeList
     *
     * @see switchLib.services.BtmDeviceSlotModeList
     *
     * @return ResultType
     */
    @:native("btmSetSlotMode")
    extern public static function btmSetSlotMode(list:ConstPointer<BtmDeviceSlotModeList>):ResultType;

    /**
     * SetWlanMode
     *
     * @param mode BtmWlanMode
     *
     * @see switchLib.services.BtmWlanMode
     *
     * @return ResultType
     */
    @:native("btmSetWlanMode")
    extern public static function btmSetWlanMode(mode:Int):ResultType;

    /**
     * StartBleScanForGeneral
     *
     * Only available on [5.1.0+].
     *
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmStartBleScanForGeneral")
    extern public static function btmStartBleScanForGeneral(param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * StartBleScanForPaired
     *
     * Only available on [5.1.0+].
     *
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmStartBleScanForPaired")
    extern public static function btmStartBleScanForPaired(param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * StartBleScanForSmartDevice
     *
     * Only available on [5.1.0+].
     *
     * @param uuid BtdrvGattAttributeUuid
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     *
     * @return ResultType
     */
    @:native("btmStartBleScanForSmartDevice")
    extern public static function btmStartBleScanForSmartDevice(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * StopBleScanForGeneral
     *
     * Only available on [5.1.0+].
     *
     * @return ResultType
     */
    @:native("btmStopBleScanForGeneral")
    extern public static function btmStopBleScanForGeneral():ResultType;

    /**
     * StopBleScanForPaired
     *
     * Only available on [5.1.0+].
     *
     * @return ResultType
     */
    @:native("btmStopBleScanForPaired")
    extern public static function btmStopBleScanForPaired():ResultType;

    /**
     * StopBleScanForSmartDevice
     *
     * Only available on [5.1.0+].
     *
     * @return ResultType
     */
    @:native("btmStopBleScanForSmartDevice")
    extern public static function btmStopBleScanForSmartDevice():ResultType;

    /**
     * UnregisterAppletResourceUserId
     *
     * Only available on [5.0.0+].
     *
     * @param AppletResourceUserId AppletResourceUserId
     *
     * @return ResultType
     */
    @:native("btmUnregisterAppletResourceUserId")
    extern public static function btmUnregisterAppletResourceUserId(AppletResourceUserId:UInt64):ResultType;

    /**
     * UnregisterBleGattDataPath
     *
     * Only available on [5.0.0+].
     *
     * @param path BtmBleDataPath
     *
     * @see switchLib.services.BtmBleDataPath
     *
     * @return ResultType
     */
    @:native("btmUnregisterBleGattDataPath")
    extern public static function btmUnregisterBleGattDataPath(path:ConstPointer<BtmBleDataPath>):ResultType;

    /**
     * @param out_event
     * @param autoclear
     *
     * @return ResultType
     */
    @:native("btdrvAcquireAudioConnectionStateChangedEvent")
    extern public static function btdrvAcquireAudioConnectionStateChangedEvent(out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * @param out_event
     * @param autoclear
     *
     * @return ResultType
     */
    @:native("btdrvAcquireAudioControlInputStateChangedEvent")
    extern public static function btdrvAcquireAudioControlInputStateChangedEvent(out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * @param out_event
     * @param autoclear
     *
     * @return ResultType
     */
    @:native("btdrvAcquireAudioEvent")
    extern public static function btdrvAcquireAudioEvent(out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * @param audio_handle
     * @param out_event
     * @param autoclear
     *
     * @return ResultType
     */
    @:native("btdrvAcquireAudioOutBufferAvailableEvent")
    extern public static function btdrvAcquireAudioOutBufferAvailableEvent(audio_handle:UInt32, out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * @param audio_handle
     * @param out_event
     * @param autoclear
     *
     * @return ResultType
     */
    @:native("btdrvAcquireAudioOutStateChangedEvent")
    extern public static function btdrvAcquireAudioOutStateChangedEvent(audio_handle:UInt32, out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * @param filter
     *
     * @return ResultType
     */
    @:native("btdrvAddBleScanFilterCondition")
    extern public static function btdrvAddBleScanFilterCondition(filter:ConstPointer<BtdrvBleAdvertiseFilter>):ResultType;

    /**
     * @param server_if
     * @param serv_uuid
     * @param char_uuid
     * @param permissions
     * @param property
     *
     * @return ResultType
     */
    @:native("btdrvAddGattCharacteristic")
    extern public static function btdrvAddGattCharacteristic(server_if:UInt8, serv_uuid:ConstPointer<BtdrvGattAttributeUuid>, char_uuid:ConstPointer<BtdrvGattAttributeUuid>, permissions:UInt16, property:UInt8):ResultType;

    /**
     * @param server_if
     * @param serv_uuid
     * @param desc_uuid
     * @param permissions
     *
     * @return ResultType
     */
    @:native("btdrvAddGattDescriptor")
    extern public static function btdrvAddGattDescriptor(server_if:UInt8, serv_uuid:ConstPointer<BtdrvGattAttributeUuid>, desc_uuid:ConstPointer<BtdrvGattAttributeUuid>, permissions:UInt16):ResultType;

    /**
     * @param server_if
     * @param uuid
     * @param num_handle
     * @param is_primary
     *
     * @return ResultType
     */
    @:native("btdrvAddGattService")
    extern public static function btdrvAddGattService(server_if:UInt8, uuid:ConstPointer<BtdrvGattAttributeUuid>, num_handle:UInt8, is_primary:Bool):ResultType;

    /**
     * @param settings
     *
     * @return ResultType
     */
    @:native("btdrvAddPairedDeviceInfo")
    extern public static function btdrvAddPairedDeviceInfo(settings:ConstPointer<SetSysBluetoothDevicesSettings>):ResultType;

    /**
     * @param addr
     *
     * @return ResultType
     */
    @:native("btdrvCancelBond")
    extern public static function btdrvCancelBond(addr:BtdrvAddress):ResultType;

    /**
     * @param client_if
     * @param addr
     * @param is_direct
     *
     * @return ResultType
     */
    @:native("btdrvCancelConnectGattServer")
    extern public static function btdrvCancelConnectGattServer(client_if:UInt8, addr:BtdrvAddress, is_direct:Bool):ResultType;

    /**
     * @param c
     *
     * @return Bool
     */
    @:native("btdrvCircularBufferFree")
    extern public static function btdrvCircularBufferFree(c:Pointer<BtdrvCircularBuffer>):Bool;

    /**
     * @param c
     *
     * @return Pointer<Void>
     */
    @:native("btdrvCircularBufferRead")
    extern public static function btdrvCircularBufferRead(c:Pointer<BtdrvCircularBuffer>):Pointer<Void>;

    /**
     * @return ResultType
     */
    @:native("btdrvClearBleScanFilters")
    extern public static function btdrvClearBleScanFilters():ResultType;

    /**
     * @param addr
     *
     * @return ResultType
     */
    @:native("btdrvCloseAudioConnection")
    extern public static function btdrvCloseAudioConnection(addr:BtdrvAddress):ResultType;

    /**
     * @param addr
     *
     * @return ResultType
     */
    @:native("btdrvCloseAudioControlInput")
    extern public static function btdrvCloseAudioControlInput(addr:BtdrvAddress):ResultType;

    /**
     * @param audio_handle
     *
     * @return ResultType
     */
    @:native("btdrvCloseAudioOut")
    extern public static function btdrvCloseAudioOut(audio_handle:UInt32):ResultType;

    /**
     * @param addr
     *
     * @return ResultType
     */
    @:native("btdrvCloseHidConnection")
    extern public static function btdrvCloseHidConnection(addr:BtdrvAddress):ResultType;

    /**
     * @param conn_id
     * @param mtu
     *
     * @return ResultType
     */
    @:native("btdrvConfigureAttMtu")
    extern public static function btdrvConfigureAttMtu(conn_id:UInt32, mtu:UInt16):ResultType;

    /**
     * @param server_if
     * @param addr
     * @param is_direct
     *
     * @return ResultType
     */
    @:native("btdrvConnectGattClient")
    extern public static function btdrvConnectGattClient(server_if:UInt8, addr:BtdrvAddress, is_direct:Bool):ResultType;

    /**
     * @param client_if
     * @param addr
     * @param is_direct
     * @param AppletResourceUserId
     *
     * @return ResultType
     */
    @:native("btdrvConnectGattServer")
    extern public static function btdrvConnectGattServer(client_if:UInt8, addr:BtdrvAddress, is_direct:Bool, AppletResourceUserId:UInt64):ResultType;

    /**
     * @param addr
     * @param type
     *
     * @return ResultType
     */
    @:native("btdrvCreateBond")
    extern public static function btdrvCreateBond(addr:BtdrvAddress, type:UInt32):ResultType;

    /**
     * @param index
     *
     * @return ResultType
     */
    @:native("btdrvDeleteBleScanFilter")
    extern public static function btdrvDeleteBleScanFilter(index:UInt8):ResultType;

    /**
     * @param filter
     *
     * @return ResultType
     */
    @:native("btdrvDeleteBleScanFilterCondition")
    extern public static function btdrvDeleteBleScanFilterCondition(filter:ConstPointer<BtdrvBleAdvertiseFilter>):ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvDisableBle")
    extern public static function btdrvDisableBle():ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvDisableBluetooth")
    extern public static function btdrvDisableBluetooth():ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvDisableLlrScan")
    extern public static function btdrvDisableLlrScan():ResultType;

    /**
     * @param conn_id
     * @param addr
     *
     * @return ResultType
     */
    @:native("btdrvDisconnectGattClient")
    extern public static function btdrvDisconnectGattClient(conn_id:UInt8, addr:BtdrvAddress):ResultType;

    /**
     * @param conn_id
     *
     * @return ResultType
     */
    @:native("btdrvDisconnectGattServer")
    extern public static function btdrvDisconnectGattServer(conn_id:UInt32):ResultType;

    /**
     * @param reason
     *
     * @return ResultType
     */
    @:native("btdrvEmulateBluetoothCrash")
    extern public static function btdrvEmulateBluetoothCrash(reason:Int):ResultType;

    /**
     * @param flag
     *
     * @return ResultType
     */
    @:native("btdrvEnableAfhSetting")
    extern public static function btdrvEnableAfhSetting(flag:Bool):ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvEnableBle")
    extern public static function btdrvEnableBle():ResultType;

    /**
     * @param flag
     *
     * @return ResultType
     */
    @:native("btdrvEnableBleScanFilter")
    extern public static function btdrvEnableBleScanFilter(flag:Bool):ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvEnableBluetooth")
    extern public static function btdrvEnableBluetooth():ResultType;

    /**
     * @param addr
     * @param flag
     *
     * @return ResultType
     */
    @:native("btdrvEnableBurstMode")
    extern public static function btdrvEnableBurstMode(addr:BtdrvAddress, flag:Bool):ResultType;

    /**
     * @param server_if
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvEnableGattService")
    extern public static function btdrvEnableGattService(server_if:UInt8, uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvEnableLlrScan")
    extern public static function btdrvEnableLlrScan():ResultType;

    /**
     * @param flag
     *
     * @return ResultType
     */
    @:native("btdrvEnableMcMode")
    extern public static function btdrvEnableMcMode(flag:Bool):ResultType;

    /**
     * @param flag
     *
     * @return ResultType
     */
    @:native("btdrvEnableRadio")
    extern public static function btdrvEnableRadio(flag:Bool):ResultType;

    /**
     * @param flag
     *
     * @return ResultType
     */
    @:native("btdrvEnableTbfcScan")
    extern public static function btdrvEnableTbfcScan(flag:Bool):ResultType;

    /**
     * @param flag
     *
     * @return ResultType
     */
    @:native("btdrvEnableTxPowerBoostSetting")
    extern public static function btdrvEnableTxPowerBoostSetting(flag:Bool):ResultType;
    @:native("btdrvExit")
    extern public static function btdrvExit():Void;

    /**
     * @return ResultType
     */
    @:native("btdrvFinalizeBle")
    extern public static function btdrvFinalizeBle():ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvFinalizeBluetooth")
    extern public static function btdrvFinalizeBluetooth():ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvFinalizeHid")
    extern public static function btdrvFinalizeHid():ResultType;

    /**
     * @param properties
     *
     * @return ResultType
     */
    @:native("btdrvGetAdapterProperties")
    extern public static function btdrvGetAdapterProperties(properties:Pointer<BtdrvAdapterPropertySet>):ResultType;

    /**
     * @param type
     * @param property
     *
     * @return ResultType
     */
    @:native("btdrvGetAdapterProperty")
    extern public static function btdrvGetAdapterProperty(type:Int, property:Pointer<BtdrvAdapterProperty>):ResultType;

    /**
     * @param states
     * @param count
     * @param total_out
     *
     * @return ResultType
     */
    @:native("btdrvGetAudioControlInputState")
    extern public static function btdrvGetAudioControlInputState(states:Pointer<BtdrvAudioControlButtonState>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * @param buffer
     * @param size
     * @param type
     *
     * @return ResultType
     */
    @:native("btdrvGetAudioEventInfo")
    extern public static function btdrvGetAudioEventInfo(buffer:CppVoid, size:SizeT, type:Pointer<BtdrvAudioEventType>):ResultType;

    /**
     * @param audio_handle
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvGetAudioOutFeedingCodec")
    extern public static function btdrvGetAudioOutFeedingCodec(audio_handle:UInt32, out:Pointer<BtdrvAudioCodec>):ResultType;

    /**
     * @param audio_handle
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvGetAudioOutFeedingParameter")
    extern public static function btdrvGetAudioOutFeedingParameter(audio_handle:UInt32, out:Pointer<BtdrvPcmParameter>):ResultType;

    /**
     * @param audio_handle
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvGetAudioOutState")
    extern public static function btdrvGetAudioOutState(audio_handle:UInt32, out:Pointer<BtdrvAudioOutState>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvGetBleChannelMap")
    extern public static function btdrvGetBleChannelMap(out:Pointer<BtdrvChannelMapList>):ResultType;

    /**
     * @param buffer
     * @param size
     * @param type
     *
     * @return ResultType
     */
    @:native("btdrvGetBleManagedEventInfo")
    extern public static function btdrvGetBleManagedEventInfo(buffer:CppVoid, size:SizeT, type:Pointer<BtdrvBleEventType>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvGetChannelMap")
    extern public static function btdrvGetChannelMap(out:Pointer<BtdrvChannelMapList>):ResultType;

    /**
     * @param addrs
     * @param count
     * @param total_out
     *
     * @return ResultType
     */
    @:native("btdrvGetConnectedAudioDevice")
    extern public static function btdrvGetConnectedAudioDevice(addrs:Pointer<BtdrvAddress>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * @param buffer
     * @param size
     * @param type
     *
     * @return ResultType
     */
    @:native("btdrvGetEventInfo")
    extern public static function btdrvGetEventInfo(buffer:CppVoid, size:SizeT, type:Pointer<BtdrvEventType>):ResultType;

    /**
     * @param addr
     * @param conn_id
     *
     * @return ResultType
     */
    @:native("btdrvGetGattAttribute")
    extern public static function btdrvGetGattAttribute(addr:BtdrvAddress, conn_id:UInt32):ResultType;

    /**
     * @param conn_id
     * @param serv_id
     * @param is_primary
     * @param filter_uuid
     * @param out_property
     * @param out_char_id
     *
     * @return ResultType
     */
    @:native("btdrvGetGattFirstCharacteristic")
    extern public static function btdrvGetGattFirstCharacteristic(conn_id:UInt32, serv_id:ConstPointer<BtdrvGattId>, is_primary:Bool, filter_uuid:ConstPointer<BtdrvGattAttributeUuid>, out_property:Pointer<UInt8>, out_char_id:Pointer<BtdrvGattId>):ResultType;

    /**
     * @param conn_id
     * @param serv_id
     * @param is_primary
     * @param char_id
     * @param filter_uuid
     * @param out_desc_id
     *
     * @return ResultType
     */
    @:native("btdrvGetGattFirstDescriptor")
    extern public static function btdrvGetGattFirstDescriptor(conn_id:UInt32, serv_id:ConstPointer<BtdrvGattId>, is_primary:Bool, char_id:ConstPointer<BtdrvGattId>, filter_uuid:ConstPointer<BtdrvGattAttributeUuid>, out_desc_id:Pointer<BtdrvGattId>):ResultType;

    /**
     * @param conn_id
     * @param serv_id
     * @param is_primary
     * @param char_id
     * @param filter_uuid
     * @param out_property
     * @param out_char_id
     *
     * @return ResultType
     */
    @:native("btdrvGetGattNextCharacteristic")
    extern public static function btdrvGetGattNextCharacteristic(conn_id:UInt32, serv_id:ConstPointer<BtdrvGattId>, is_primary:Bool, char_id:ConstPointer<BtdrvGattId>, filter_uuid:ConstPointer<BtdrvGattAttributeUuid>, out_property:Pointer<UInt8>, out_char_id:Pointer<BtdrvGattId>):ResultType;

    /**
     * @param conn_id
     * @param serv_id
     * @param is_primary
     * @param char_id
     * @param desc_id
     * @param filter_uuid
     * @param out_desc_id
     *
     * @return ResultType
     */
    @:native("btdrvGetGattNextDescriptor")
    extern public static function btdrvGetGattNextDescriptor(conn_id:UInt32, serv_id:ConstPointer<BtdrvGattId>, is_primary:Bool, char_id:ConstPointer<BtdrvGattId>, desc_id:ConstPointer<BtdrvGattId>, filter_uuid:ConstPointer<BtdrvGattAttributeUuid>, out_desc_id:Pointer<BtdrvGattId>):ResultType;

    /**
     * @param conn_id
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvGetGattService")
    extern public static function btdrvGetGattService(conn_id:UInt32, uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @param buffer
     * @param size
     * @param type
     *
     * @return ResultType
     */
    @:native("btdrvGetHidEventInfo")
    extern public static function btdrvGetHidEventInfo(buffer:CppVoid, size:SizeT, type:Pointer<BtdrvHidEventType>):ResultType;

    /**
     * @param addr
     * @param report_id
     * @param type
     *
     * @return ResultType
     */
    @:native("btdrvGetHidReport")
    extern public static function btdrvGetHidReport(addr:BtdrvAddress, report_id:UInt8, type:Int):ResultType;

    /**
     * @param buffer
     * @param size
     * @param type
     *
     * @return ResultType
     */
    @:native("btdrvGetHidReportEventInfo")
    extern public static function btdrvGetHidReportEventInfo(buffer:CppVoid, size:SizeT, type:Pointer<BtdrvHidEventType>):ResultType;

    /**
     * @return Pointer<Void>
     */
    @:native("btdrvGetHidReportEventInfoSharedmemAddr")
    extern public static function btdrvGetHidReportEventInfoSharedmemAddr():Pointer<Void>;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvGetLatestPlr")
    extern public static function btdrvGetLatestPlr(out:Pointer<BtdrvPlrList>):ResultType;

    /**
     * @param buffer
     * @param size
     * @param type
     *
     * @return ResultType
     */
    @:native("btdrvGetLeHidEventInfo")
    extern public static function btdrvGetLeHidEventInfo(buffer:CppVoid, size:SizeT, type:Pointer<BtdrvBleEventType>):ResultType;

    /**
     * @param addr
     * @param settings
     *
     * @return ResultType
     */
    @:native("btdrvGetPairedDeviceInfo")
    extern public static function btdrvGetPairedDeviceInfo(addr:BtdrvAddress, settings:Pointer<SetSysBluetoothDevicesSettings>):ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvGetPendingConnections")
    extern public static function btdrvGetPendingConnections():ResultType;

    /**
     * @return Pointer<Service>
     */
    @:native("btdrvGetServiceSession")
    extern public static function btdrvGetServiceSession():Pointer<Service>;

    /**
     * @return ResultType
     */
    @:native("btdrvInitialize")
    extern public static function btdrvInitialize():ResultType;

    /**
     * @param out_event
     *
     * @return ResultType
     */
    @:native("btdrvInitializeBle")
    extern public static function btdrvInitializeBle(out_event:Pointer<Event>):ResultType;

    /**
     * @param out_event
     *
     * @return ResultType
     */
    @:native("btdrvInitializeBluetooth")
    extern public static function btdrvInitializeBluetooth(out_event:Pointer<Event>):ResultType;

    /**
     * @param out_event
     *
     * @return ResultType
     */
    @:native("btdrvInitializeHid")
    extern public static function btdrvInitializeHid(out_event:Pointer<Event>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvIsAfhSettingEnabled")
    extern public static function btdrvIsAfhSettingEnabled(out:Pointer<Bool>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvIsBluetoothEnabled")
    extern public static function btdrvIsBluetoothEnabled(out:Pointer<Bool>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvIsManufacturingMode")
    extern public static function btdrvIsManufacturingMode(out:Pointer<Bool>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("btdrvIsTxPowerBoostSettingEnabled")
    extern public static function btdrvIsTxPowerBoostSettingEnabled(out:Pointer<Bool>):ResultType;

    /**
     * @param properties
     *
     * @return ResultType
     */
    @:native("btdrvLegacyGetAdapterProperties")
    extern public static function btdrvLegacyGetAdapterProperties(properties:Pointer<BtdrvAdapterPropertyOld>):ResultType;

    /**
     * @param type
     * @param buffer
     * @param size
     *
     * @return ResultType
     */
    @:native("btdrvLegacyGetAdapterProperty")
    extern public static function btdrvLegacyGetAdapterProperty(type:Int, buffer:CppVoid, size:SizeT):ResultType;

    /**
     * @param addr
     * @param flag
     * @param pin_code
     * @param length
     *
     * @return ResultType
     */
    @:native("btdrvLegacyRespondToPinRequest")
    extern public static function btdrvLegacyRespondToPinRequest(addr:BtdrvAddress, flag:Bool, pin_code:ConstPointer<BtdrvBluetoothPinCode>, length:UInt8):ResultType;

    /**
     * @param type
     * @param buffer
     * @param size
     *
     * @return ResultType
     */
    @:native("btdrvLegacySetAdapterProperty")
    extern public static function btdrvLegacySetAdapterProperty(type:Int, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvLegacyStartInquiry")
    extern public static function btdrvLegacyStartInquiry():ResultType;

    /**
     * @param addr
     *
     * @return ResultType
     */
    @:native("btdrvMoveToSecondaryPiconet")
    extern public static function btdrvMoveToSecondaryPiconet(addr:BtdrvAddress):ResultType;

    /**
     * @param addr
     *
     * @return ResultType
     */
    @:native("btdrvOpenAudioConnection")
    extern public static function btdrvOpenAudioConnection(addr:BtdrvAddress):ResultType;

    /**
     * @param addr
     * @param audio_handle
     *
     * @return ResultType
     */
    @:native("btdrvOpenAudioOut")
    extern public static function btdrvOpenAudioOut(addr:BtdrvAddress, audio_handle:Pointer<UInt32>):ResultType;

    /**
     * @param addr
     *
     * @return ResultType
     */
    @:native("btdrvOpenHidConnection")
    extern public static function btdrvOpenHidConnection(addr:BtdrvAddress):ResultType;

    /**
     * @param connection_handle
     * @param is_primary
     * @param serv_id
     * @param char_id
     * @param auth_req
     *
     * @return ResultType
     */
    @:native("btdrvReadGattCharacteristic")
    extern public static function btdrvReadGattCharacteristic(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>, auth_req:UInt8):ResultType;

    /**
     * @param connection_handle
     * @param is_primary
     * @param serv_id
     * @param char_id
     * @param desc_id
     * @param auth_req
     *
     * @return ResultType
     */
    @:native("btdrvReadGattDescriptor")
    extern public static function btdrvReadGattDescriptor(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>, desc_id:ConstPointer<BtdrvGattId>, auth_req:UInt8):ResultType;

    /**
     * @param addr
     * @param event_type
     *
     * @return ResultType
     */
    @:native("btdrvRegisterAudioControlNotification")
    extern public static function btdrvRegisterAudioControlNotification(addr:BtdrvAddress, event_type:UInt32):ResultType;

    /**
     * @param out_event
     *
     * @return ResultType
     */
    @:native("btdrvRegisterBleHidEvent")
    extern public static function btdrvRegisterBleHidEvent(out_event:Pointer<Event>):ResultType;

    /**
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvRegisterGattClient")
    extern public static function btdrvRegisterGattClient(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvRegisterGattDataPath")
    extern public static function btdrvRegisterGattDataPath(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvRegisterGattHidDataPath")
    extern public static function btdrvRegisterGattHidDataPath(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvRegisterGattManagedDataPath")
    extern public static function btdrvRegisterGattManagedDataPath(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @param connection_handle
     * @param is_primary
     * @param serv_id
     * @param char_id
     *
     * @return ResultType
     */
    @:native("btdrvRegisterGattNotification")
    extern public static function btdrvRegisterGattNotification(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>):ResultType;

    /**
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvRegisterGattServer")
    extern public static function btdrvRegisterGattServer(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @param out_event
     *
     * @return ResultType
     */
    @:native("btdrvRegisterHidReportEvent")
    extern public static function btdrvRegisterHidReportEvent(out_event:Pointer<Event>):ResultType;

    /**
     * @param addr
     *
     * @return ResultType
     */
    @:native("btdrvRemoveBond")
    extern public static function btdrvRemoveBond(addr:BtdrvAddress):ResultType;

    /**
     * @param addr
     * @param pin_code
     *
     * @return ResultType
     */
    @:native("btdrvRespondToPinRequest")
    extern public static function btdrvRespondToPinRequest(addr:BtdrvAddress, pin_code:ConstPointer<BtdrvPinCode>):ResultType;

    /**
     * @param addr
     * @param variant
     * @param accept
     * @param passkey
     *
     * @return ResultType
     */
    @:native("btdrvRespondToSspRequest")
    extern public static function btdrvRespondToSspRequest(addr:BtdrvAddress, variant:UInt32, accept:Bool, passkey:UInt32):ResultType;

    /**
     * @param addr
     * @param op_id
     * @param state_type
     *
     * @return ResultType
     */
    @:native("btdrvSendAudioControlPassthroughCommand")
    extern public static function btdrvSendAudioControlPassthroughCommand(addr:BtdrvAddress, op_id:UInt32, state_type:UInt32):ResultType;

    /**
     * @param addr
     * @param val
     *
     * @return ResultType
     */
    @:native("btdrvSendAudioControlSetAbsoluteVolumeCommand")
    extern public static function btdrvSendAudioControlSetAbsoluteVolumeCommand(addr:BtdrvAddress, val:Int32):ResultType;

    /**
     * @param audio_handle
     * @param buffer
     * @param size
     * @param transferred_size
     *
     * @return ResultType
     */
    @:native("btdrvSendAudioData")
    extern public static function btdrvSendAudioData(audio_handle:UInt32, buffer:ConstPointer<CppVoid>, size:SizeT, transferred_size:Pointer<UInt64>):ResultType;

    /**
     * @param type
     * @param property
     *
     * @return ResultType
     */
    @:native("btdrvSetAdapterProperty")
    extern public static function btdrvSetAdapterProperty(type:Int, property:ConstPointer<BtdrvAdapterProperty>):ResultType;

    /**
     * @param data
     *
     * @return ResultType
     */
    @:native("btdrvSetBleAdvertiseData")
    extern public static function btdrvSetBleAdvertiseData(data:ConstPointer<BtdrvBleAdvertisePacketData>):ResultType;

    /**
     * @param addr
     * @param min_interval
     * @param max_interval
     *
     * @return ResultType
     */
    @:native("btdrvSetBleAdvertiseParameter")
    extern public static function btdrvSetBleAdvertiseParameter(addr:BtdrvAddress, min_interval:UInt16, max_interval:UInt16):ResultType;

    /**
     * @param addr
     * @param param
     * @param preference
     *
     * @return ResultType
     */
    @:native("btdrvSetBleConnectionParameter")
    extern public static function btdrvSetBleConnectionParameter(addr:BtdrvAddress, param:ConstPointer<BtdrvBleConnectionParameter>, preference:Bool):ResultType;

    /**
     * @param param
     *
     * @return ResultType
     */
    @:native("btdrvSetBleDefaultConnectionParameter")
    extern public static function btdrvSetBleDefaultConnectionParameter(param:ConstPointer<BtdrvBleConnectionParameter>):ResultType;

    /**
     * @param scan_interval
     * @param scan_window
     *
     * @return ResultType
     */
    @:native("btdrvSetBleScanParameter")
    extern public static function btdrvSetBleScanParameter(scan_interval:UInt16, scan_window:UInt16):ResultType;

    /**
     * @param discoverable
     * @param connectable
     *
     * @return ResultType
     */
    @:native("btdrvSetBleVisibility")
    extern public static function btdrvSetBleVisibility(discoverable:Bool, connectable:Bool):ResultType;

    /**
     * @param addr
     * @param type
     * @param buffer
     *
     * @return ResultType
     */
    @:native("btdrvSetHidReport")
    extern public static function btdrvSetHidReport(addr:BtdrvAddress, type:Int, buffer:ConstPointer<BtdrvHidReport>):ResultType;

    /**
     * @param param
     *
     * @return ResultType
     */
    @:native("btdrvSetLeConnectionParameter")
    extern public static function btdrvSetLeConnectionParameter(param:ConstPointer<BtdrvLeConnectionParams>):ResultType;

    /**
     * @param param
     *
     * @return ResultType
     */
    @:native("btdrvSetLeDefaultConnectionParameter")
    extern public static function btdrvSetLeDefaultConnectionParameter(param:ConstPointer<BtdrvLeConnectionParams>):ResultType;

    /**
     * @param addr
     * @param tsi
     *
     * @return ResultType
     */
    @:native("btdrvSetTsi")
    extern public static function btdrvSetTsi(addr:BtdrvAddress, tsi:UInt8):ResultType;

    /**
     * @param inquiry_scan
     * @param page_scan
     *
     * @return ResultType
     */
    @:native("btdrvSetVisibility")
    extern public static function btdrvSetVisibility(inquiry_scan:Bool, page_scan:Bool):ResultType;

    /**
     * @param addr
     * @param report_ids
     * @param count
     *
     * @return ResultType
     */
    @:native("btdrvSetZeroRetransmission")
    extern public static function btdrvSetZeroRetransmission(addr:BtdrvAddress, report_ids:Pointer<UInt8>, count:UInt8):ResultType;

    /**
     * @param audio_handle
     * @param pcm_param
     * @param in_latency
     * @param out_latency
     * @param out1
     *
     * @return ResultType
     */
    @:native("btdrvStartAudioOut")
    extern public static function btdrvStartAudioOut(audio_handle:UInt32, pcm_param:ConstPointer<BtdrvPcmParameter>, in_latency:Int64, out_latency:Pointer<Int64>, out1:Pointer<UInt64>):ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvStartBleScan")
    extern public static function btdrvStartBleScan():ResultType;

    /**
     * @param services
     * @param duration
     *
     * @return ResultType
     */
    @:native("btdrvStartInquiry")
    extern public static function btdrvStartInquiry(services:UInt32, duration:Int64):ResultType;

    /**
     * @param audio_handle
     *
     * @return ResultType
     */
    @:native("btdrvStopAudioOut")
    extern public static function btdrvStopAudioOut(audio_handle:UInt32):ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvStopBleScan")
    extern public static function btdrvStopBleScan():ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvStopInquiry")
    extern public static function btdrvStopInquiry():ResultType;

    /**
     * @param addr
     * @param timeout
     *
     * @return ResultType
     */
    @:native("btdrvTriggerConnection")
    extern public static function btdrvTriggerConnection(addr:BtdrvAddress, timeout:UInt16):ResultType;

    /**
     * @return ResultType
     */
    @:native("btdrvUnregisterAllGattClients")
    extern public static function btdrvUnregisterAllGattClients():ResultType;

    /**
     * @param client_if
     *
     * @return ResultType
     */
    @:native("btdrvUnregisterGattClient")
    extern public static function btdrvUnregisterGattClient(client_if:UInt8):ResultType;

    /**
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvUnregisterGattDataPath")
    extern public static function btdrvUnregisterGattDataPath(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvUnregisterGattHidDataPath")
    extern public static function btdrvUnregisterGattHidDataPath(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @param uuid
     *
     * @return ResultType
     */
    @:native("btdrvUnregisterGattManagedDataPath")
    extern public static function btdrvUnregisterGattManagedDataPath(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * @param connection_handle
     * @param is_primary
     * @param serv_id
     * @param char_id
     *
     * @return ResultType
     */
    @:native("btdrvUnregisterGattNotification")
    extern public static function btdrvUnregisterGattNotification(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>):ResultType;

    /**
     * @param server_if
     *
     * @return ResultType
     */
    @:native("btdrvUnregisterGattServer")
    extern public static function btdrvUnregisterGattServer(server_if:UInt8):ResultType;

    /**
     * @param connection_handle
     * @param is_primary
     * @param serv_id
     * @param char_id
     * @param buffer
     * @param size
     * @param auth_req
     * @param with_response
     *
     * @return ResultType
     */
    @:native("btdrvWriteGattCharacteristic")
    extern public static function btdrvWriteGattCharacteristic(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>, buffer:ConstPointer<CppVoid>, size:SizeT, auth_req:UInt8, with_response:Bool):ResultType;

    /**
     * @param connection_handle
     * @param is_primary
     * @param serv_id
     * @param char_id
     * @param desc_id
     * @param buffer
     * @param size
     * @param auth_req
     *
     * @return ResultType
     */
    @:native("btdrvWriteGattDescriptor")
    extern public static function btdrvWriteGattDescriptor(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>, desc_id:ConstPointer<BtdrvGattId>, buffer:ConstPointer<CppVoid>, size:SizeT, auth_req:UInt8):ResultType;

    /**
     * @param addr
     * @param buffer
     *
     * @return ResultType
     */
    @:native("btdrvWriteHidData")
    extern public static function btdrvWriteHidData(addr:BtdrvAddress, buffer:ConstPointer<BtdrvHidReport>):ResultType;

    /**
     * @param addr
     * @param buffer
     * @param size
     *
     * @return ResultType
     */
    @:native("btdrvWriteHidData2")
    extern public static function btdrvWriteHidData2(addr:BtdrvAddress, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;
}
