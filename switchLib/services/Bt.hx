// bt.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.BtdrvTypes;
import switchLib.services.BtDrv;
import switchLib.sf.Service;
import switchLib.kernel.Event;

/**
 * @author yellows8, ndeadly
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Bt {
    /**
     * Initialize bt. Only available on [5.0.0+].
     *
     * @return ResultType
     */
    @:native("btInitialize")
    extern public static function btInitialize():ResultType;

    /**
     * Exit bt.
     */
    @:native("btExit")
    extern public static function btExit():Void;

    /**
     * Gets the Service object for the actual bt service session.
     *
     * @return Pointer<Service>
     */
    @:native("btGetServiceSession")
    extern public static function btGetServiceSession():Pointer<Service>;

    /**
     * LeClientReadCharacteristic
     *
     * This is essentially the same as btdrvReadGattCharacteristic.
     *
     * @param connection_handle ConnectionHandle
     * @param is_primary Is a primary service or not
     * @param serv_id Service GATT ID BtdrvGattId
     * @param char_id Characteristic GATT ID BtdrvGattId
     * @param auth_req BtdrvGattAuthReqType
     *
     * @see switchLib.services.Btm.btdrvReadGattCharacteristic
     * @see switchLib.services.BtdrvGattId
     * @see switchLib.services.BtdrvGattAuthReqType
     *
     * @return ResultType
     */
    @:native("btLeClientReadCharacteristic")
    extern public static function btLeClientReadCharacteristic(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>, auth_req:UInt8):ResultType;

    /**
     * LeClientReadDescriptor
     *
     * This is essentially the same as btdrvReadGattDescriptor.
     *
     * @param connection_handle ConnectionHandle
     * @param is_primary Is a primary service or not
     * @param serv_id Service GATT ID BtdrvGattId
     * @param char_id Characteristic GATT ID BtdrvGattId
     * @param desc_id Descriptor GATT ID BtdrvGattId
     * @param auth_req BtdrvGattAuthReqType
     *
     * @see switchLib.services.Btm.btdrvReadGattDescriptor
     * @see switchLib.services.BtdrvGattId
     * @see switchLib.services.BtdrvGattAuthReqType
     *
     * @return ResultType
     */
    @:native("btLeClientReadDescriptor")
    extern public static function btLeClientReadDescriptor(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>, desc_id:ConstPointer<BtdrvGattId>, auth_req:UInt8):ResultType;

    /**
     * LeClientWriteCharacteristic
     *
     * This is essentially the same as btdrvWriteGattCharacteristic.
     *
     * @param connection_handle ConnectionHandle
     * @param is_primary Is a primary service or not
     * @param serv_id Service GATT ID BtdrvGattId
     * @param char_id Characteristic GATT ID BtdrvGattId
     * @param buffer Input buffer.
     * @param size Input buffer size, must be <=0x258.
     * @param auth_req BtdrvGattAuthReqType
     * @param with_response Whether to use Write-With-Response write type or not
     *
     * @see switchLib.services.Btm.btdrvWriteGattCharacteristic
     * @see switchLib.services.BtdrvGattId
     * @see switchLib.services.BtdrvGattAuthReqType
     *
     * @return ResultType
     */
    @:native("btLeClientWriteCharacteristic")
    extern public static function btLeClientWriteCharacteristic(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>, buffer:ConstPointer<CppVoid>, size:SizeT, auth_req:UInt8, with_response:Bool):ResultType;

    /**
     * LeClientWriteDescriptor
     *
     * This is essentially the same as btdrvWriteGattDescriptor.
     *
     * @param connection_handle ConnectionHandle
     * @param is_primary Is a primary service or not
     * @param serv_id Service GATT ID BtdrvGattId
     * @param char_id Characteristic GATT ID BtdrvGattId
     * @param desc_id Descriptor GATT ID BtdrvGattId
     * @param buffer Input buffer.
     * @param size Input buffer size, must be <=0x258.
     * @param auth_req BtdrvGattAuthReqType
     *
     * @see switchLib.services.Btm.btdrvWriteGattDescriptor
     * @see switchLib.services.BtdrvGattId
     * @see switchLib.services.BtdrvGattAuthReqType
     *
     * @return ResultType
     */
    @:native("btLeClientWriteDescriptor")
    extern public static function btLeClientWriteDescriptor(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>, desc_id:ConstPointer<BtdrvGattId>, buffer:ConstPointer<CppVoid>, size:SizeT, auth_req:UInt8):ResultType;

    /**
     * LeClientRegisterNotification
     *
     * This is essentially the same as btdrvRegisterGattNotification.
     *
     * @param connection_handle ConnectionHandle
     * @param is_primary Is a primary service or not
     * @param serv_id Service GATT ID BtdrvGattId
     * @param char_id Characteristic GATT ID BtdrvGattId
     *
     * @see switchLib.services.Btm.btdrvRegisterGattNotification
     * @see switchLib.services.BtdrvGattId
     *
     * @return ResultType
     */
    @:native("btLeClientRegisterNotification")
    extern public static function btLeClientRegisterNotification(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>):ResultType;

    /**
     * LeClientDeregisterNotification
     *
     * This is essentially the same as btdrvUnregisterGattNotification.
     *
     * @param connection_handle ConnectionHandle
     * @param is_primary Is a primary service or not
     * @param serv_id Service GATT ID BtdrvGattId
     * @param char_id Characteristic GATT ID BtdrvGattId
     *
     * @see switchLib.services.Btm.btdrvUnregisterGattNotification
     * @see switchLib.services.BtdrvGattId
     *
     * @return ResultType
     */
    @:native("btLeClientDeregisterNotification")
    extern public static function btLeClientDeregisterNotification(connection_handle:UInt32, is_primary:Bool, serv_id:ConstPointer<BtdrvGattId>, char_id:ConstPointer<BtdrvGattId>):ResultType;

    /**
     * SetLeResponse
     *
     * @param server_if Server interface ID
     * @param serv_uuid Service UUID BtdrvGattAttributeUuid
     * @param char_uuid Characteristic UUID BtdrvGattAttributeUuid
     * @param buffer Input buffer.
     * @param size Input buffer size, must be <=0x258.
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     *
     * @return ResultType
     */
    @:native("btSetLeResponse")
    extern public static function btSetLeResponse(server_if:UInt8, serv_uuid:ConstPointer<BtdrvGattAttributeUuid>, char_uuid:ConstPointer<BtdrvGattAttributeUuid>, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * LeSendIndication
     *
     * @param server_if Server interface ID
     * @param serv_uuid Service UUID BtdrvGattAttributeUuid
     * @param char_uuid Characteristic UUID BtdrvGattAttributeUuid
     * @param buffer Input buffer.
     * @param size Input buffer size, clamped to max size 0x258.
     * @param noconfirm Whether no confirmation is required (notification) or not (indication)
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     *
     * @return ResultType
     */
    @:native("btLeSendIndication")
    extern public static function btLeSendIndication(server_if:UInt8, serv_uuid:ConstPointer<BtdrvGattAttributeUuid>, char_uuid:ConstPointer<BtdrvGattAttributeUuid>, buffer:ConstPointer<CppVoid>, size:SizeT, noconfirm:Bool):ResultType;

    /**
     * GetLeEventInfo
     *
     * This is identical to btdrvGetLeHidEventInfo except different state is used.
     *
     * The state used by this is reset after writing the data to output.
     *
     * @param buffer Output buffer. 0x400-bytes from state is written here. See BtdrvLeEventInfo.
     * @param size Output buffer size.
     * @param type Output BtdrvBleEventType.
     *
     * @see switchLib.services.Btm.btdrvGetLeHidEventInfo
     * @see switchLib.services.BtdrvLeEventInfo
     *
     * @return ResultType
     */
    @:native("btGetLeEventInfo")
    extern public static function btGetLeEventInfo(buffer:CppVoid, size:SizeT, type:Pointer<BtdrvBleEventType>):ResultType;

    /**
     * RegisterBleEvent
     *
     * This is identical to btdrvRegisterBleHidEvent except different state is used.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @see switchLib.services.Btm.btdrvRegisterBleHidEvent
     *
     * @return ResultType
     */
    @:native("btRegisterBleEvent")
    extern public static function btRegisterBleEvent(out_event:Pointer<Event>):ResultType;
}
