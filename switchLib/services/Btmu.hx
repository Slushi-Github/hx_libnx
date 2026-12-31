// btmu.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.*;
import switchLib.runtime.*;
import switchLib.runtime.*;
import switchLib.runtime.*;
import switchLib.runtime.*;
import switchLib.sf.*;
import switchLib.runtime.*;
import switchLib.services.BtDrv;
import switchLib.services.Btm;

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Btmu {
    /**
     * Initialize btm:u.
     *
     * @return ResultType
     */
    @:native("btmuInitialize")
    extern public static function btmuInitialize():ResultType;

    /**
     * Exit btm:u.
     */
    @:native("btmuExit")
    extern public static function btmuExit():Void;

    /**
     * Gets the Service object for the actual btm:u service session. This object must be closed by
     * the user once finished using cmds with this.
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("btmuGetServiceSession")
    extern public static function btmuGetServiceSession(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IBtmUserCore.
     *
     * @return Pointer<Service>
     */
    @:native("btmuGetServiceSession_IBtmUserCore")
    extern public static function btmuGetServiceSession_IBtmUserCore():Pointer<Service>;

    /**
     * AcquireBleScanEvent
     *
     * This is similar to btmAcquireBleScanEvent.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @see switchLib.services.Btm.btmAcquireBleScanEvent
     *
     * @return ResultType
     */
    @:native("btmuAcquireBleScanEvent")
    extern public static function btmuAcquireBleScanEvent(out_event:Pointer<Event>):ResultType;

    /**
     * GetBleScanFilterParameter
     *
     * This is the same as btmGetBleScanParameterGeneral.
     *
     * @param parameter_id Must be value 0x1 or 0xFFFF.
     * @param out BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.Btm.btmGetBleScanParameterGeneral
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmuGetBleScanFilterParameter")
    extern public static function btmuGetBleScanFilterParameter(parameter_id:UInt16, out:Pointer<BtdrvBleAdvertisePacketParameter>):ResultType;

    /**
     * GetBleScanFilterParameter2
     *
     * This is the same as btmGetBleScanParameterSmartDevice.
     *
     * @param parameter_id Must be value 0x2.
     * @param out BtdrvGattAttributeUuid. The first 4-bytes is always 0.
     *
     * @see switchLib.services.Btm.btmGetBleScanParameterSmartDevice
     * @see switchLib.services.BtdrvGattAttributeUuid
     *
     * @return ResultType
     */
    @:native("btmuGetBleScanFilterParameter2")
    extern public static function btmuGetBleScanFilterParameter2(parameter_id:UInt16, out:Pointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * StartBleScanForGeneral
     *
     * This is similar to btmStartBleScanForGeneral.
     *
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.Btm.btmStartBleScanForGeneral
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmuStartBleScanForGeneral")
    extern public static function btmuStartBleScanForGeneral(param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * StopBleScanForGeneral
     *
     * This is similar to btmStopBleScanForGeneral.
     *
     * @see switchLib.services.Btm.btmStopBleScanForGeneral
     *
     * @return ResultType
     */
    @:native("btmuStopBleScanForGeneral")
    extern public static function btmuStopBleScanForGeneral():ResultType;

    /**
     * GetBleScanResultsForGeneral
     *
     * This is similar to btmGetBleScanResultsForGeneral.
     *
     * @param results Output array of BtdrvBleScanResult.
     * @param count Size of the results array in entries. The max is 10.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btm.btmGetBleScanResultsForGeneral
     * @see switchLib.services.BtdrvBleScanResult
     *
     * @return ResultType
     */
    @:native("btmuGetBleScanResultsForGeneral")
    extern public static function btmuGetBleScanResultsForGeneral(results:Pointer<BtdrvBleScanResult>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * StartBleScanForPaired
     *
     * This is similar to btmStartBleScanForPaired.
     *
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.Btm.btmStartBleScanForPaired
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmuStartBleScanForPaired")
    extern public static function btmuStartBleScanForPaired(param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * StopBleScanForPaired
     *
     * This is similar to btmStopBleScanForPaired.
     *
     * @see switchLib.services.Btm.btmStopBleScanForPaired
     *
     * @return ResultType
     */
    @:native("btmuStopBleScanForPaired")
    extern public static function btmuStopBleScanForPaired():ResultType;

    /**
     * StartBleScanForSmartDevice
     *
     * This is similar to btmStartBleScanForSmartDevice.
     *
     * @param uuid BtdrvGattAttributeUuid
     *
     * @see switchLib.services.Btm.btmStartBleScanForSmartDevice
     * @see switchLib.services.BtdrvGattAttributeUuid
     *
     * @return ResultType
     */
    @:native("btmuStartBleScanForSmartDevice")
    extern public static function btmuStartBleScanForSmartDevice(uuid:ConstPointer<BtdrvGattAttributeUuid>):ResultType;

    /**
     * StopBleScanForSmartDevice
     *
     * This is similar to btmStopBleScanForSmartDevice.
     *
     * @see switchLib.services.Btm.btmStopBleScanForSmartDevice
     *
     * @return ResultType
     */
    @:native("btmuStopBleScanForSmartDevice")
    extern public static function btmuStopBleScanForSmartDevice():ResultType;

    /**
     * GetBleScanResultsForSmartDevice
     *
     * This is similar to btmGetBleScanResultsForSmartDevice.
     *
     * @param results Output array of BtdrvBleScanResult.
     * @param count Size of the results array in entries. The max is 10.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btm.btmGetBleScanResultsForSmartDevice
     * @see switchLib.services.BtdrvBleScanResult
     *
     * @return ResultType
     */
    @:native("btmuGetBleScanResultsForSmartDevice")
    extern public static function btmuGetBleScanResultsForSmartDevice(results:Pointer<BtdrvBleScanResult>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * AcquireBleConnectionEvent
     *
     * This is similar to btmAcquireBleConnectionEvent.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @see switchLib.services.Btm.btmAcquireBleConnectionEvent
     *
     * @return ResultType
     */
    @:native("btmuAcquireBleConnectionEvent")
    extern public static function btmuAcquireBleConnectionEvent(out_event:Pointer<Event>):ResultType;

    /**
     * BleConnect
     *
     * This is similar to btmBleConnect.
     *
     * @param addr BtdrvAddress
     *
     * @see switchLib.services.Btm.btmBleConnect
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmuBleConnect")
    extern public static function btmuBleConnect(addr:BtdrvAddress):ResultType;

    /**
     * BleDisconnect
     *
     * This is similar to btmBleDisconnect.
     *
     * @param connection_handle This must match a BtdrvBleConnectionInfo::connection_handle from
     * btmuBleGetConnectionState. [5.1.0+] 0xFFFFFFFF is invalid.
     *
     * @see switchLib.services.Btm.btmBleDisconnect
     * @see switchLib.services.Btmu.btmuBleGetConnectionState
     *
     * @return ResultType
     */
    @:native("btmuBleDisconnect")
    extern public static function btmuBleDisconnect(connection_handle:UInt32):ResultType;

    /**
     * BleGetConnectionState
     *
     * This is similar to btmBleGetConnectionState.
     *
     * @param info Output array of BtdrvBleConnectionInfo.
     * @param count Size of the info array in entries. Other cmds which use this internally use
     * count=4.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btm.btmBleGetConnectionState
     * @see switchLib.services.BtdrvBleConnectionInfo
     *
     * @return ResultType
     */
    @:native("btmuBleGetConnectionState")
    extern public static function btmuBleGetConnectionState(info:Pointer<BtdrvBleConnectionInfo>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * AcquireBlePairingEvent
     *
     * This is similar to btmAcquireBlePairingEvent.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @see switchLib.services.Btm.btmAcquireBlePairingEvent
     *
     * @return ResultType
     */
    @:native("btmuAcquireBlePairingEvent")
    extern public static function btmuAcquireBlePairingEvent(out_event:Pointer<Event>):ResultType;

    /**
     * BlePairDevice
     *
     * This is similar to btmBlePairDevice.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.Btm.btmBlePairDevice
     * @see switchLib.services.Btmu.btmuBleDisconnect
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmuBlePairDevice")
    extern public static function btmuBlePairDevice(connection_handle:UInt32, param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * BleUnPairDevice
     *
     * This is similar to btmBleUnpairDeviceOnBoth.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.Btm.btmBleUnpairDeviceOnBoth
     * @see switchLib.services.Btmu.btmuBleDisconnect
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmuBleUnPairDevice")
    extern public static function btmuBleUnPairDevice(connection_handle:UInt32, param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * BleUnPairDevice2
     *
     * This is similar to btmBleUnPairDevice.
     *
     * @param addr BtdrvAddress
     * @param param BtdrvBleAdvertisePacketParameter
     *
     * @see switchLib.services.Btm.btmBleUnPairDevice
     * @see switchLib.services.BtdrvAddress
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     *
     * @return ResultType
     */
    @:native("btmuBleUnPairDevice2")
    extern public static function btmuBleUnPairDevice2(addr:BtdrvAddress, param:BtdrvBleAdvertisePacketParameter):ResultType;

    /**
     * BleGetPairedDevices
     *
     * This is similar to btmBleGetPairedAddresses.
     *
     * @param param BtdrvBleAdvertisePacketParameter
     * @param addrs Output array of BtdrvAddress.
     * @param count Size of the addrs array in entries.
     * @param total_out Total output entries. The max is 10.
     *
     * @see switchLib.services.Btm.btmBleGetPairedAddresses
     * @see switchLib.services.BtdrvBleAdvertisePacketParameter
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmuBleGetPairedDevices")
    extern public static function btmuBleGetPairedDevices(param:BtdrvBleAdvertisePacketParameter, addrs:Pointer<BtdrvAddress>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * AcquireBleServiceDiscoveryEvent
     *
     * This is similar to btmAcquireBleServiceDiscoveryEvent.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @see switchLib.services.Btm.btmAcquireBleServiceDiscoveryEvent
     *
     * @return ResultType
     */
    @:native("btmuAcquireBleServiceDiscoveryEvent")
    extern public static function btmuAcquireBleServiceDiscoveryEvent(out_event:Pointer<Event>):ResultType;

    /**
     * GetGattServices
     *
     * This is similar to btmGetGattServices.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param services Output array of BtmGattService.
     * @param count Size of the services array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btm.btmGetGattServices
     * @see switchLib.services.Btmu.btmuBleDisconnect
     * @see switchLib.services.BtmGattService
     *
     * @return ResultType
     */
    @:native("btmuGetGattServices")
    extern public static function btmuGetGattServices(connection_handle:UInt32, services:Pointer<BtmGattService>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * Same as btmuGetGattServices except this only returns the BtmGattService which matches the
     * input BtdrvGattAttributeUuid.
     *
     * This is similar to btmGetGattService.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param uuid BtdrvGattAttributeUuid
     * @param service BtmGattService
     * @param flag Whether a BtmGattService was returned.
     *
     * @see switchLib.services.Btmu.btmuGetGattServices
     * @see switchLib.services.BtmGattService
     * @see switchLib.services.BtdrvGattAttributeUuid
     * @see switchLib.services.Btm.btmGetGattService
     * @see switchLib.services.Btmu.btmuBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmuGetGattService")
    extern public static function btmuGetGattService(connection_handle:UInt32, uuid:ConstPointer<BtdrvGattAttributeUuid>, service:Pointer<BtmGattService>, flag:Pointer<Bool>):ResultType;

    /**
     * Same as btmuGetGattServices except this only returns BtmGattService entries where various
     * checks pass with u16 fields.
     *
     * This is similar to btmGetGattIncludedServices.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param service_handle ServiceHandle
     * @param services BtmGattService
     * @param count Size of the services array in entries. The max is 100.
     * @param out Output value.
     *
     * @see switchLib.services.Btmu.btmuGetGattServices
     * @see switchLib.services.BtmGattService
     * @see switchLib.services.Btm.btmGetGattIncludedServices
     * @see switchLib.services.Btmu.btmuBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmuGetGattIncludedServices")
    extern public static function btmuGetGattIncludedServices(connection_handle:UInt32, service_handle:UInt16, services:Pointer<BtmGattService>, count:UInt8, out:Pointer<UInt8>):ResultType;

    /**
     * This is similar to btmuGetGattIncludedServices except this only returns 1 BtmGattService.
     *
     * This is similar to btmGetBelongingService.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param attribute_handle AttributeHandle
     * @param service BtmGattService
     * @param flag Whether a BtmGattService was returned.
     *
     * @see switchLib.services.Btmu.btmuGetGattIncludedServices
     * @see switchLib.services.BtmGattService
     * @see switchLib.services.Btm.btmGetBelongingService
     * @see switchLib.services.Btmu.btmuBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmuGetBelongingGattService")
    extern public static function btmuGetBelongingGattService(connection_handle:UInt32, attribute_handle:UInt16, service:Pointer<BtmGattService>, flag:Pointer<Bool>):ResultType;

    /**
     * GetGattCharacteristics
     *
     * This is similar to btmGetGattCharacteristics.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param service_handle This controls which BtmGattCharacteristic entries to return.
     * @param characteristics BtmGattCharacteristic
     * @param count Size of the characteristics array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btm.btmGetGattCharacteristics
     * @see switchLib.services.Btmu.btmuBleDisconnect
     * @see switchLib.services.BtmGattCharacteristic
     *
     * @return ResultType
     */
    @:native("btmuGetGattCharacteristics")
    extern public static function btmuGetGattCharacteristics(connection_handle:UInt32, service_handle:UInt16, characteristics:Pointer<BtmGattCharacteristic>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * GetGattDescriptors
     *
     * This is similar to btmGetGattDescriptors.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param char_handle Characteristic handle. This controls which BtmGattDescriptor entries to
     * return.
     * @param descriptors BtmGattDescriptor
     * @param count Size of the descriptors array in entries. The max is 100.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Btm.btmGetGattDescriptors
     * @see switchLib.services.Btmu.btmuBleDisconnect
     * @see switchLib.services.BtmGattDescriptor
     *
     * @return ResultType
     */
    @:native("btmuGetGattDescriptors")
    extern public static function btmuGetGattDescriptors(connection_handle:UInt32, char_handle:UInt16, descriptors:Pointer<BtmGattDescriptor>, count:UInt8, total_out:Pointer<UInt8>):ResultType;

    /**
     * AcquireBleMtuConfigEvent
     *
     * This is similar to btmAcquireBleMtuConfigEvent.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @see switchLib.services.Btm.btmAcquireBleMtuConfigEvent
     *
     * @return ResultType
     */
    @:native("btmuAcquireBleMtuConfigEvent")
    extern public static function btmuAcquireBleMtuConfigEvent(out_event:Pointer<Event>):ResultType;

    /**
     * ConfigureBleMtu
     *
     * This is similar to btmConfigureBleMtu.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param mtu MTU
     *
     * @see switchLib.services.Btm.btmConfigureBleMtu
     * @see switchLib.services.Btmu.btmuBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmuConfigureBleMtu")
    extern public static function btmuConfigureBleMtu(connection_handle:UInt32, mtu:UInt16):ResultType;

    /**
     * GetBleMtu
     *
     * This is similar to btmGetBleMtu.
     *
     * @param connection_handle Same as btmuBleDisconnect.
     * @param out Output MTU.
     *
     * @see switchLib.services.Btm.btmGetBleMtu
     * @see switchLib.services.Btmu.btmuBleDisconnect
     *
     * @return ResultType
     */
    @:native("btmuGetBleMtu")
    extern public static function btmuGetBleMtu(connection_handle:UInt32, out:Pointer<UInt16>):ResultType;

    /**
     * RegisterBleGattDataPath
     *
     * This is similar to btmRegisterBleGattDataPath.
     *
     * @param path BtmBleDataPath
     *
     * @see switchLib.services.Btm.btmRegisterBleGattDataPath
     * @see switchLib.services.BtmBleDataPath
     *
     * @return ResultType
     */
    @:native("btmuRegisterBleGattDataPath")
    extern public static function btmuRegisterBleGattDataPath(path:ConstPointer<BtmBleDataPath>):ResultType;

    /**
     * UnregisterBleGattDataPath
     *
     * This is similar to btmUnregisterBleGattDataPath.
     *
     * @param path BtmBleDataPath
     *
     * @see switchLib.services.Btm.btmUnregisterBleGattDataPath
     * @see switchLib.services.BtmBleDataPath
     *
     * @return ResultType
     */
    @:native("btmuUnregisterBleGattDataPath")
    extern public static function btmuUnregisterBleGattDataPath(path:ConstPointer<BtmBleDataPath>):ResultType;
}
