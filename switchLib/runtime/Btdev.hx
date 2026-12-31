// btdev.h

package switchLib.runtime;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.BtDrv;
import switchLib.kernel.*;

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Btdev {
    /**
     * Initialize bt/btmu.
     *
     * @return ResultType
     */
    @:native("btdevInitialize")
    extern public static function btdevInitialize():ResultType;

    /**
     * Exit bt/btmu.
     */
    @:native("btdevExit")
    extern public static function btdevExit():Void;

    /**
     * Compares two BtdrvGattAttributeUuid, returning whether these match.
     *
     * @param a
     * @param b
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     *
     * @return Bool
     */
    @:native("btdevGattAttributeUuidIsSame")
    extern public static function btdevGattAttributeUuidIsSame(a:ConstPointer<BtdrvGattAttributeUuid>, b:ConstPointer<BtdrvGattAttributeUuid>):Bool;

    /**
     * Wrapper for btmuAcquireBleScanEvent.
     *
     * @param out_event
     *
     * @see switchLib.services.Btmu.btmuAcquireBleScanEvent
     *
     * @return ResultType
     */
    @:native("btdevAcquireBleScanEvent")
    extern public static function btdevAcquireBleScanEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Wrapper for btmuGetBleScanFilterParameter.
     *
     * @param parameter_id
     * @param out
     *
     * @see switchLib.services.Btmu.btmuGetBleScanFilterParameter
     *
     * @return ResultType
     */
    @:native("btdevGetBleScanParameter")
    extern public static function btdevGetBleScanParameter(parameter_id:UInt16, out:Pointer<BtdrvBleAdvertisePacketParameter>):ResultType;

    /**
     * Wrapper for btmuGetBleScanFilterParameter2.
     *
     * @param parameter_id
     * @param out
     *
     * @see switchLib.services.Btmu.btmuGetBleScanFilterParameter2
     *
     * @return ResultType
     */
    @:native("btdevGetBleScanParameter2")
    extern public static function btdevGetBleScanParameter2(parameter_id:UInt16, out:Pointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * Wrapper for btdevStartBleScanGeneral.
     *
     * @param param
     *
     * @see switchLib.runtime.Btdev.btdevStartBleScanGeneral
     *
     * @return ResultType
     */
    @:native("btdevStartBleScanGeneral")
    extern public static function btdevStartBleScanGeneral(param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * Wrapper for btmuStopBleScanForGeneral.
     *
     * @see switchLib.services.Btmu.btmuStopBleScanForGeneral
     *
     * @return ResultType
     */
    @:native("btdevStopBleScanGeneral")
    extern public static function btdevStopBleScanGeneral():ResultType;

    /**
     * Wrapper for btmuGetBleScanResultsForGeneral and btmuGetBleScanResultsForSmartDevice.
     *
     * @param results Output array of BtdrvBleScanResult.
     * @param count Size of the results array in entries.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btmu.btmuGetBleScanResultsForGeneral
     * @see switchLib.services.Btmu.btmuGetBleScanResultsForSmartDevice
     * @see switchLib.services.BtdrvBleScanResult
     *
     * @return ResultType
     */
    @:native("btdevGetBleScanResult")
    extern public static function btdevGetBleScanResult(results:Pointer<BtdrvBleScanResult>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * Wrapper for btmuStartBleScanForPaired.
     *
     * @param param
     *
     * @see switchLib.services.Btmu.btmuStartBleScanForPaired
     *
     * @return ResultType
     */
    @:native("btdevEnableBleAutoConnection")
    extern public static function btdevEnableBleAutoConnection(param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * Wrapper for btmuStopBleScanForPaired.
     *
     * @see switchLib.services.Btmu.btmuStopBleScanForPaired
     *
     * @return ResultType
     */
    @:native("btdevDisableBleAutoConnection")
    extern public static function btdevDisableBleAutoConnection():ResultType;

    /**
     * Wrapper for btmuStartBleScanForSmartDevice.
     *
     * @param uuid
     *
     * @see switchLib.services.Btmu.btmuStartBleScanForSmartDevice
     *
     * @return ResultType
     */
    @:native("btdevStartBleScanSmartDevice")
    extern public static function btdevStartBleScanSmartDevice(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * Wrapper for btmuStopBleScanForSmartDevice.
     *
     * @see switchLib.services.Btmu.btmuStopBleScanForSmartDevice
     *
     * @return ResultType
     */
    @:native("btdevStopBleScanSmartDevice")
    extern public static function btdevStopBleScanSmartDevice():ResultType;

    /**
     * Wrapper for btmuAcquireBleConnectionEvent.
     *
     * @param out_event
     *
     * @see switchLib.services.Btmu.btmuAcquireBleConnectionEvent
     *
     * @return ResultType
     */
    @:native("btdevAcquireBleConnectionStateChangedEvent")
    extern public static function btdevAcquireBleConnectionStateChangedEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Wrapper for btmuBleConnect.
     *
     * @param addr
     *
     * @see switchLib.services.Btmu.btmuBleConnect
     *
     * @return ResultType
     */
    @:native("btdevConnectToGattServer")
    extern public static function btdevConnectToGattServer(addr:BtdrvAddress):ResultType;

    /**
     * Wrapper for btmuBleDisconnect.
     *
     * @param connection_handle
     *
     * @see switchLib.services.Btmu.btmuBleDisconnect
     *
     * @return ResultType
     */
    @:native("btdevDisconnectFromGattServer")
    extern public static function btdevDisconnectFromGattServer(connection_handle:UInt32):ResultType;

    /**
     * Wrapper for btmuBleGetConnectionState.
     *
     * @param info
     * @param count
     * @param total_out
     *
     * @see switchLib.services.Btmu.btmuBleGetConnectionState
     *
     * @return ResultType
     */
    @:native("btdevGetBleConnectionInfoList")
    extern public static function btdevGetBleConnectionInfoList(info:Pointer<BtdrvBleConnectionInfo>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * Wrapper for btmuAcquireBleServiceDiscoveryEvent.
     *
     * @param out_event
     *
     * @see switchLib.services.Btmu.btmuAcquireBleServiceDiscoveryEvent
     *
     * @return ResultType
     */
    @:native("btdevAcquireBleServiceDiscoveryEvent")
    extern public static function btdevAcquireBleServiceDiscoveryEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Wrapper for btmuGetGattServices.
     *
     * @param connection_handle ConnectionHandle
     * @param services Output array of BtdevGattService.
     * @param count Size of the services array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btmu.btmuGetGattServices
     * @see switchLib.runtime.BtdevGattService
     *
     * @return ResultType
     */
    @:native("btdevGetGattServices")
    extern public static function btdevGetGattServices(connection_handle:UInt32, services:Pointer<BtdevGattService>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * Wrapper for btmuGetGattService.
     *
     * @param connection_handle ConnectionHandle
     * @param uuid BtdrvGattAttributeUuid
     * @param service BtdevGattService
     * @param flag Whether a BtdevGattService was returned.
     *
     * @see switchLib.services.Btmu.btmuGetGattService
     * @see switchLib.services.BtdrvGattAttributeUuid
     * @see switchLib.runtime.BtdevGattService
     *
     * @return ResultType
     */
    @:native("btdevGetGattService")
    extern public static function btdevGetGattService(connection_handle:UInt32, uuid:ConstPointer<BtdrvGattAttributeUuid>, service:Pointer<BtdevGattService>, flag:Pointer<Bool>):ResultType;

    /**
     * Wrapper for btmuAcquireBlePairingEvent.
     *
     * @param out_event
     *
     * @see switchLib.services.Btmu.btmuAcquireBlePairingEvent
     *
     * @return ResultType
     */
    @:native("btdevAcquireBlePairingEvent")
    extern public static function btdevAcquireBlePairingEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Wrapper for btmuBlePairDevice.
     *
     * @param connection_handle
     * @param param
     *
     * @see switchLib.services.Btmu.btmuBlePairDevice
     *
     * @return ResultType
     */
    @:native("btdevPairGattServer")
    extern public static function btdevPairGattServer(connection_handle:UInt32, param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * Wrapper for btmuBleUnPairDevice.
     *
     * @param connection_handle
     * @param param
     *
     * @see switchLib.services.Btmu.btmuBleUnPairDevice
     *
     * @return ResultType
     */
    @:native("btdevUnpairGattServer")
    extern public static function btdevUnpairGattServer(connection_handle:UInt32, param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * Wrapper for btmuBleUnPairDevice2.
     *
     * @param addr
     * @param param
     *
     * @see switchLib.services.Btmu.btmuBleUnPairDevice2
     *
     * @return ResultType
     */
    @:native("btdevUnpairGattServer2")
    extern public static function btdevUnpairGattServer2(addr:BtdrvAddress, param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * Wrapper for btmuBleGetPairedDevices.
     *
     * @param param
     * @param addrs
     * @param count
     * @param total_out
     *
     * @see switchLib.services.Btmu.btmuBleGetPairedDevices
     *
     * @return ResultType
     */
    @:native("btdevGetPairedGattServerAddress")
    extern public static function btdevGetPairedGattServerAddress(param:BtdrvBleAdvertisePacketParameter, addrs:Pointer<BtdrvAddress>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * Wrapper for btmuAcquireBleMtuConfigEvent.
     *
     * @param out_event
     *
     * @see switchLib.services.Btmu.btmuAcquireBleMtuConfigEvent
     *
     * @return ResultType
     */
    @:native("btdevAcquireBleMtuConfigEvent")
    extern public static function btdevAcquireBleMtuConfigEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Wrapper for btmuConfigureBleMtu.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param mtu MTU, must be 0x18-0x200.
     *
     * @see switchLib.services.Btmu.btmuConfigureBleMtu
     * @see switchLib.services.Btmu.btmuBleDisconnect
     *
     * @return ResultType
     */
    @:native("btdevConfigureBleMtu")
    extern public static function btdevConfigureBleMtu(connection_handle:UInt32, mtu:UInt16):ResultType;

    /**
     * Wrapper for btmuGetBleMtu.
     *
     * @param connection_handle
     * @param out
     *
     * @see switchLib.services.Btmu.btmuGetBleMtu
     *
     * @return ResultType
     */
    @:native("btdevGetBleMtu")
    extern public static function btdevGetBleMtu(connection_handle:UInt32, out:Pointer<UInt16>):ResultType;

    /**
     * Wrapper for btRegisterBleEvent.
     *
     * @param out_event
     *
     * @see switchLib.services.Bt.btRegisterBleEvent
     *
     * @return ResultType
     */
    @:native("btdevAcquireBleGattOperationEvent")
    extern public static function btdevAcquireBleGattOperationEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Wrapper for btmuRegisterBleGattDataPath.
     *
     * @param uuid BtdrvGattAttributeUuid
     *
     * @see switchLib.services.Btmu.btmuRegisterBleGattDataPath
     * @see switchLib.services.BtdrvGattAttributeUuid
     *
     * @return ResultType
     */
    @:native("btdevRegisterGattOperationNotification")
    extern public static function btdevRegisterGattOperationNotification(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * Wrapper for btmuUnregisterBleGattDataPath.
     *
     * @param uuid BtdrvGattAttributeUuid
     *
     * @see switchLib.services.Btmu.btmuUnregisterBleGattDataPath
     * @see switchLib.services.BtdrvGattAttributeUuid
     *
     * @return ResultType
     */
    @:native("btdevUnregisterGattOperationNotification")
    extern public static function btdevUnregisterGattOperationNotification(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * Wrapper for btGetLeEventInfo.
     *
     * @param out BtdrvBleClientGattOperationInfo
     *
     * @see switchLib.services.Bt.btGetLeEventInfo
     * @see switchLib.services.BtdrvBleClientGattOperationInfo
     *
     * @return ResultType
     */
    @:native("btdevGetGattOperationResult")
    extern public static function btdevGetGattOperationResult(out:Pointer<BtdrvBleClientGattOperationInfo>):ResultType;

    /**
     * Wrapper for btLeClientReadCharacteristic.
     *
     * An error is thrown if the properties from btdevGattCharacteristicGetProperties don't allow
     * using this.
     *
     * @param c BtdevGattCharacteristic
     *
     * @see switchLib.services.Bt.btLeClientReadCharacteristic
     * @see btdevGattCharacteristicGetProperties (switch/runtime/btdev.h)
     * @see switchLib.runtime.BtdevGattCharacteristic
     *
     * @return ResultType
     */
    @:native("btdevReadGattCharacteristic")
    extern public static function btdevReadGattCharacteristic(c:Pointer<BtdevGattCharacteristic>):ResultType;

    /**
     * Wrapper for btLeClientWriteCharacteristic.
     *
     * An error is thrown if the properties from btdevGattCharacteristicGetProperties don't allow
     * using this.
     *
     * This uses the Value from btdevGattCharacteristicSetValue.
     *
     * @param c BtdevGattCharacteristic
     *
     * @see switchLib.services.Bt.btLeClientWriteCharacteristic
     * @see btdevGattCharacteristicGetProperties (switch/runtime/btdev.h)
     * @see switchLib.runtime.Btdev.btdevGattCharacteristicSetValue
     * @see switchLib.runtime.BtdevGattCharacteristic
     *
     * @return ResultType
     */
    @:native("btdevWriteGattCharacteristic")
    extern public static function btdevWriteGattCharacteristic(c:Pointer<BtdevGattCharacteristic>):ResultType;

    /**
     * Wrapper for btLeClientRegisterNotification / btLeClientDeregisterNotification.
     *
     * An error is thrown if the properties from btdevGattCharacteristicGetProperties don't allow
     * using this.
     *
     * @param c BtdevGattCharacteristic
     * @param flag Whether to enable/disable, controls which func to call.
     *
     * @see switchLib.services.Bt.btLeClientRegisterNotification
     * @see switchLib.services.Bt.btLeClientDeregisterNotification
     * @see btdevGattCharacteristicGetProperties (switch/runtime/btdev.h)
     * @see switchLib.runtime.BtdevGattCharacteristic
     *
     * @return ResultType
     */
    @:native("btdevEnableGattCharacteristicNotification")
    extern public static function btdevEnableGattCharacteristicNotification(c:Pointer<BtdevGattCharacteristic>, flag:Bool):ResultType;

    /**
     * Wrapper for btLeClientReadDescriptor.
     *
     * @param d BtdevGattDescriptor
     *
     * @see switchLib.services.Bt.btLeClientReadDescriptor
     * @see switchLib.runtime.BtdevGattDescriptor
     *
     * @return ResultType
     */
    @:native("btdevReadGattDescriptor")
    extern public static function btdevReadGattDescriptor(d:Pointer<BtdevGattDescriptor>):ResultType;

    /**
     * Wrapper for btLeClientWriteDescriptor.
     *
     * This uses the Value from btdevGattDescriptorSetValue.
     *
     * @param d BtdevGattDescriptor
     *
     * @see switchLib.services.Bt.btLeClientWriteDescriptor
     * @see switchLib.runtime.Btdev.btdevGattDescriptorSetValue
     * @see switchLib.runtime.BtdevGattDescriptor
     *
     * @return ResultType
     */
    @:native("btdevWriteGattDescriptor")
    extern public static function btdevWriteGattDescriptor(d:Pointer<BtdevGattDescriptor>):ResultType;

    /**
     * Creates a BtdevGattAttribute object. This is intended for internal use.
     *
     * @param a BtdevGattAttribute
     * @param uuid BtdrvGattAttributeUuid
     * @param handle Handle
     * @param connection_handle ConnectionHandle
     *
     * @see switchLib.runtime.BtdevGattAttribute
     * @see switchLib.services.BtdrvGattAttributeUuid
     */
    @:native("btdevGattAttributeCreate")
    extern public static function btdevGattAttributeCreate(a:Pointer<BtdevGattAttribute>, uuid:ConstPointer<BtdrvGattAttributeUuid>, handle:UInt16, connection_handle:UInt32):Void;

    /**
     * Creates a BtdevGattService object. This is intended for internal use.
     *
     * @param s BtdevGattService
     * @param uuid BtdrvGattAttributeUuid
     * @param handle Handle
     * @param connection_handle ConnectionHandle
     * @param instance_id InstanceId
     * @param end_group_handle EndGroupHandle
     * @param primary_service PrimaryService
     *
     * @see switchLib.runtime.BtdevGattService
     * @see switchLib.services.BtdrvGattAttributeUuid
     */
    @:native("btdevGattServiceCreate")
    extern public static function btdevGattServiceCreate(s:Pointer<BtdevGattService>, uuid:ConstPointer<BtdrvGattAttributeUuid>, handle:UInt16, connection_handle:UInt32, instance_id:UInt16, end_group_handle:UInt16, primary_service:Bool):Void;

    /**
     * Wrapper for btmuGetGattIncludedServices.
     *
     * @param s BtdevGattService
     * @param services Output array of BtdevGattService.
     * @param count Size of the services array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btmu.btmuGetGattIncludedServices
     * @see switchLib.runtime.BtdevGattService
     *
     * @return ResultType
     */
    @:native("btdevGattServiceGetIncludedServices")
    extern public static function btdevGattServiceGetIncludedServices(s:Pointer<BtdevGattService>, services:Pointer<BtdevGattService>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * Wrapper for btmuGetGattCharacteristics.
     *
     * @param s BtdevGattService
     * @param characteristics Output array of BtdevGattCharacteristic.
     * @param count Size of the characteristics array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btmu.btmuGetGattCharacteristics
     * @see switchLib.runtime.BtdevGattService
     * @see switchLib.runtime.BtdevGattCharacteristic
     *
     * @return ResultType
     */
    @:native("btdevGattServiceGetCharacteristics")
    extern public static function btdevGattServiceGetCharacteristics(s:Pointer<BtdevGattService>, characteristics:Pointer<BtdevGattCharacteristic>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * Same as btdevGattServiceGetCharacteristics except this only returns the
     * BtdevGattCharacteristic which contains a matching BtdrvGattAttributeUuid.
     *
     * @param s BtdevGattService
     * @param uuid BtdrvGattAttributeUuid
     * @param characteristic BtdevGattCharacteristic
     * @param flag Whether a BtdevGattService was returned.
     *
     * @see switchLib.runtime.Btdev.btdevGattServiceGetCharacteristics
     * @see switchLib.runtime.BtdevGattCharacteristic
     * @see switchLib.services.BtdrvGattAttributeUuid
     * @see switchLib.runtime.BtdevGattService
     *
     * @return ResultType
     */
    @:native("btdevGattServiceGetCharacteristic")
    extern public static function btdevGattServiceGetCharacteristic(s:Pointer<BtdevGattService>, uuid:ConstPointer<BtdrvGattAttributeUuid>, characteristic:Pointer<BtdevGattCharacteristic>, flag:Pointer<Bool>):ResultType;

    /**
     * Creates a BtdevGattCharacteristic object. This is intended for internal use.
     *
     * @param c BtdevGattCharacteristic
     * @param uuid BtdrvGattAttributeUuid
     * @param handle Handle
     * @param connection_handle ConnectionHandle
     * @param instance_id InstanceId
     * @param properties Properties
     *
     * @see switchLib.runtime.BtdevGattCharacteristic
     * @see switchLib.services.BtdrvGattAttributeUuid
     */
    @:native("btdevGattCharacteristicCreate")
    extern public static function btdevGattCharacteristicCreate(c:Pointer<BtdevGattCharacteristic>, uuid:ConstPointer<BtdrvGattAttributeUuid>, handle:UInt16, connection_handle:UInt32, instance_id:UInt16, properties:UInt8):Void;

    /**
     * Wrapper for btmuGetBelongingGattService.
     *
     * Gets the BtdevGattService which belongs to this object.
     *
     * @param c BtdevGattCharacteristic.
     * @param service BtdevGattService
     *
     * @see switchLib.services.Btmu.btmuGetBelongingGattService
     * @see switchLib.runtime.BtdevGattService
     * @see switchLib.runtime.BtdevGattCharacteristic
     *
     * @return ResultType
     */
    @:native("btdevGattCharacteristicGetService")
    extern public static function btdevGattCharacteristicGetService(c:Pointer<BtdevGattCharacteristic>, service:Pointer<BtdevGattService>):ResultType;

    /**
     * Wrapper for btmuGetGattDescriptors.
     *
     * Gets the descriptors which belongs to this object.
     *
     * @param c BtdevGattCharacteristic
     * @param descriptors Output array of BtdevGattDescriptor.
     * @param count Size of the descriptors array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btmu.btmuGetGattDescriptors
     * @see switchLib.runtime.BtdevGattCharacteristic
     * @see switchLib.runtime.BtdevGattDescriptor
     *
     * @return ResultType
     */
    @:native("btdevGattCharacteristicGetDescriptors")
    extern public static function btdevGattCharacteristicGetDescriptors(c:Pointer<BtdevGattCharacteristic>, descriptors:Pointer<BtdevGattDescriptor>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * Same as btdevGattCharacteristicGetDescriptors except this only returns a BtdevGattDescriptor
     * which contains a matching BtdrvGattAttributeUuid.
     *
     * @param c BtdevGattCharacteristic
     * @param uuid BtdrvGattAttributeUuid
     * @param descriptor BtdevGattDescriptor
     * @param flag Whether a BtdevGattDescriptor was returned.
     *
     * @see switchLib.runtime.Btdev.btdevGattCharacteristicGetDescriptors
     * @see switchLib.runtime.BtdevGattDescriptor
     * @see switchLib.services.BtdrvGattAttributeUuid
     * @see switchLib.runtime.BtdevGattCharacteristic
     *
     * @return ResultType
     */
    @:native("btdevGattCharacteristicGetDescriptor")
    extern public static function btdevGattCharacteristicGetDescriptor(c:Pointer<BtdevGattCharacteristic>, uuid:ConstPointer<BtdrvGattAttributeUuid>, descriptor:Pointer<BtdevGattDescriptor>, flag:Pointer<Bool>):ResultType;

    /**
     * Sets the Value in the object.
     *
     * See also btdevWriteGattCharacteristic.
     *
     * @param c BtdevGattCharacteristic
     * @param buffer Input buffer.
     * @param size Input buffer size, max is 0x200.
     *
     * @see switchLib.runtime.Btdev.btdevWriteGattCharacteristic
     * @see switchLib.runtime.BtdevGattCharacteristic
     */
    @:native("btdevGattCharacteristicSetValue")
    extern public static function btdevGattCharacteristicSetValue(c:Pointer<BtdevGattCharacteristic>, buffer:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Gets the Value in the object, returns the copied value size.
     *
     * @param c BtdevGattCharacteristic
     * @param buffer Output buffer.
     * @param size Output buffer size, max is 0x200.
     *
     * @see switchLib.runtime.BtdevGattCharacteristic
     *
     * @return UInt64
     */
    @:native("btdevGattCharacteristicGetValue")
    extern public static function btdevGattCharacteristicGetValue(c:Pointer<BtdevGattCharacteristic>, buffer:CppVoid, size:SizeT):UInt64;

    /**
     * Creates a BtdevGattDescriptor object. This is intended for internal use.
     *
     * @param d BtdevGattDescriptor
     * @param uuid BtdrvGattAttributeUuid
     * @param handle Handle
     * @param connection_handle ConnectionHandle
     *
     * @see switchLib.runtime.BtdevGattDescriptor
     * @see switchLib.services.BtdrvGattAttributeUuid
     */
    @:native("btdevGattDescriptorCreate")
    extern public static function btdevGattDescriptorCreate(d:Pointer<BtdevGattDescriptor>, uuid:ConstPointer<BtdrvGattAttributeUuid>, handle:UInt16, connection_handle:UInt32):Void;

    /**
     * Wrapper for btmuGetBelongingGattService.
     *
     * Gets the BtdevGattService which belongs to this object.
     *
     * @param d BtdevGattDescriptor
     * @param service BtdevGattService
     *
     * @see switchLib.services.Btmu.btmuGetBelongingGattService
     * @see switchLib.runtime.BtdevGattService
     * @see switchLib.runtime.BtdevGattDescriptor
     *
     * @return ResultType
     */
    @:native("btdevGattDescriptorGetService")
    extern public static function btdevGattDescriptorGetService(d:Pointer<BtdevGattDescriptor>, service:Pointer<BtdevGattService>):ResultType;

    /**
     * Wrapper for btmuGetGattCharacteristics.
     *
     * Gets the BtdevGattCharacteristic which belongs to this object.
     *
     * @param d BtdevGattDescriptor
     * @param characteristic BtdevGattCharacteristic
     *
     * @see switchLib.services.Btmu.btmuGetGattCharacteristics
     * @see switchLib.runtime.BtdevGattCharacteristic
     * @see switchLib.runtime.BtdevGattDescriptor
     *
     * @return ResultType
     */
    @:native("btdevGattDescriptorGetCharacteristic")
    extern public static function btdevGattDescriptorGetCharacteristic(d:Pointer<BtdevGattDescriptor>, characteristic:Pointer<BtdevGattCharacteristic>):ResultType;

    /**
     * Sets the Value in the object.
     *
     * See also btdevWriteGattDescriptor.
     *
     * @param d BtdevGattDescriptor
     * @param buffer Input buffer.
     * @param size Input buffer size, max is 0x200.
     *
     * @see switchLib.runtime.Btdev.btdevWriteGattDescriptor
     * @see switchLib.runtime.BtdevGattDescriptor
     */
    @:native("btdevGattDescriptorSetValue")
    extern public static function btdevGattDescriptorSetValue(d:Pointer<BtdevGattDescriptor>, buffer:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Gets the Value in the object, returns the copied value size.
     *
     * @param d BtdevGattDescriptor
     * @param buffer Output buffer.
     * @param size Output buffer size, max is 0x200.
     *
     * @see switchLib.runtime.BtdevGattDescriptor
     *
     * @return UInt64
     */
    @:native("btdevGattDescriptorGetValue")
    extern public static function btdevGattDescriptorGetValue(d:Pointer<BtdevGattDescriptor>, buffer:CppVoid, size:SizeT):UInt64;
}

/**
 * GattAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdevGattAttribute")
@:structAccess
extern class BtdevGattAttribute {
    /**
     * Type
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * BtdrvGattAttributeUuid
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     */
    @:native("uuid")
    extern public var uuid:BtdrvGattAttributeUuid;

    /**
     * Handle
     */
    @:native("handle")
    extern public var handle:UInt16;

    /**
     * ConnectionHandle
     */
    @:native("connection_handle")
    extern public var connection_handle:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * GattCharacteristic
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdevGattCharacteristic")
@:structAccess
extern class BtdevGattCharacteristic {
    /**
     * BtdevGattAttribute
     *
     * @see switchLib.runtime.BtdevGattAttribute
     */
    @:native("attr")
    extern public var attr:BtdevGattAttribute;

    /**
     * InstanceId
     */
    @:native("instance_id")
    extern public var instance_id:UInt16;

    /**
     * Properties
     */
    @:native("properties")
    extern public var properties:UInt8;

    /**
     * Size of value.
     */
    @:native("value_size")
    extern public var value_size:UInt64;

    /**
     * Value
     */
    @:native("value")
    extern public var value:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * GattDescriptor
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdevGattDescriptor")
@:structAccess
extern class BtdevGattDescriptor {
    /**
     * BtdevGattAttribute
     *
     * @see switchLib.runtime.BtdevGattAttribute
     */
    @:native("attr")
    extern public var attr:BtdevGattAttribute;

    /**
     * Size of value.
     */
    @:native("value_size")
    extern public var value_size:UInt64;

    /**
     * Value
     */
    @:native("value")
    extern public var value:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * GattService
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdevGattService")
@:structAccess
extern class BtdevGattService {
    /**
     * BtdevGattAttribute
     *
     * @see switchLib.runtime.BtdevGattAttribute
     */
    @:native("attr")
    extern public var attr:BtdevGattAttribute;

    /**
     * InstanceId
     */
    @:native("instance_id")
    extern public var instance_id:UInt16;

    /**
     * EndGroupHandle
     */
    @:native("end_group_handle")
    extern public var end_group_handle:UInt16;

    /**
     * PrimaryService
     */
    @:native("primary_service")
    extern public var primary_service:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
