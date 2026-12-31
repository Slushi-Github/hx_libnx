// btdrv_types.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.BtDrv;

/**
 * BluetoothPropertyType [1.0.0-11.0.1]
 */

/**
 * @author yellows8, ndeadly
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBluetoothPropertyType")
extern class BtdrvBluetoothPropertyType {
    /**
     * Name. String, max length 0xF8 excluding NUL-terminator.
     */
    @:native("BtdrvBluetoothPropertyType_Name")
    extern public static var BtdrvBluetoothPropertyType_Name(default, never):Int;

    /**
     * BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     */
    @:native("BtdrvBluetoothPropertyType_Address")
    extern public static var BtdrvBluetoothPropertyType_Address(default, never):Int;

    /**
     * Only available with btdrvSetAdapterProperty. Unknown, BtdrvAddress.
     *
     * @see switchLib.services.Btm.btdrvSetAdapterProperty
     * @see switchLib.services.BtdrvAddress
     */
    @:native("BtdrvBluetoothPropertyType_Unknown3")
    extern public static var BtdrvBluetoothPropertyType_Unknown3(default, never):Int;

    /**
     * 3-bytes, Class of Device.
     */
    @:native("BtdrvBluetoothPropertyType_ClassOfDevice")
    extern public static var BtdrvBluetoothPropertyType_ClassOfDevice(default, never):Int;

    /**
     * 1-byte, FeatureSet. The default is value 0x68.
     */
    @:native("BtdrvBluetoothPropertyType_FeatureSet")
    extern public static var BtdrvBluetoothPropertyType_FeatureSet(default, never):Int;
}

/**
 * AdapterPropertyType [12.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAdapterPropertyType")
extern class BtdrvAdapterPropertyType {
    /**
     * BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     */
    @:native("BtdrvAdapterPropertyType_Address")
    extern public static var BtdrvAdapterPropertyType_Address(default, never):Int;

    /**
     * Name. String, max length 0xF8 excluding NUL-terminator.
     */
    @:native("BtdrvAdapterPropertyType_Name")
    extern public static var BtdrvAdapterPropertyType_Name(default, never):Int;

    /**
     * 3-bytes, Class of Device.
     */
    @:native("BtdrvAdapterPropertyType_ClassOfDevice")
    extern public static var BtdrvAdapterPropertyType_ClassOfDevice(default, never):Int;

    /**
     * Only available with btdrvSetAdapterProperty. Unknown, BtdrvAddress.
     *
     * @see switchLib.services.Btm.btdrvSetAdapterProperty
     * @see switchLib.services.BtdrvAddress
     */
    @:native("BtdrvAdapterPropertyType_Unknown3")
    extern public static var BtdrvAdapterPropertyType_Unknown3(default, never):Int;
}

/**
 * EventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvEventType")
extern class BtdrvEventType {
    /**
     * Device found during Inquiry.
     */
    @:native("BtdrvEventType_InquiryDevice")
    extern public static var BtdrvEventType_InquiryDevice(default, never):Int;

    /**
     * Inquiry status changed.
     */
    @:native("BtdrvEventType_InquiryStatus")
    extern public static var BtdrvEventType_InquiryStatus(default, never):Int;

    /**
     * Pairing PIN code request.
     */
    @:native("BtdrvEventType_PairingPinCodeRequest")
    extern public static var BtdrvEventType_PairingPinCodeRequest(default, never):Int;

    /**
     * SSP confirm request / SSP passkey notification.
     */
    @:native("BtdrvEventType_SspRequest")
    extern public static var BtdrvEventType_SspRequest(default, never):Int;

    /**
     * Connection
     */
    @:native("BtdrvEventType_Connection")
    extern public static var BtdrvEventType_Connection(default, never):Int;

    /**
     * SetTsi (btdrvSetTsi)
     *
     * @see switchLib.services.Btm.btdrvSetTsi
     */
    @:native("BtdrvEventType_Tsi")
    extern public static var BtdrvEventType_Tsi(default, never):Int;

    /**
     * SetBurstMode (btdrvEnableBurstMode)
     *
     * @see switchLib.services.Btm.btdrvEnableBurstMode
     */
    @:native("BtdrvEventType_BurstMode")
    extern public static var BtdrvEventType_BurstMode(default, never):Int;

    /**
     * btdrvSetZeroRetransmission
     *
     * @see switchLib.services.Btm.btdrvSetZeroRetransmission
     */
    @:native("BtdrvEventType_SetZeroRetransmission")
    extern public static var BtdrvEventType_SetZeroRetransmission(default, never):Int;

    /**
     * btdrvGetPendingConnections
     *
     * @see switchLib.services.Btm.btdrvGetPendingConnections
     */
    @:native("BtdrvEventType_PendingConnections")
    extern public static var BtdrvEventType_PendingConnections(default, never):Int;

    /**
     * btdrvMoveToSecondaryPiconet
     *
     * @see switchLib.services.Btm.btdrvMoveToSecondaryPiconet
     */
    @:native("BtdrvEventType_MoveToSecondaryPiconet")
    extern public static var BtdrvEventType_MoveToSecondaryPiconet(default, never):Int;

    /**
     * BluetoothCrash
     */
    @:native("BtdrvEventType_BluetoothCrash")
    extern public static var BtdrvEventType_BluetoothCrash(default, never):Int;

    /**
     * Unused
     */
    @:native("BtdrvEventTypeOld_Unknown0")
    extern public static var BtdrvEventTypeOld_Unknown0(default, never):Int;

    /**
     * Device found during Inquiry.
     */
    @:native("BtdrvEventTypeOld_InquiryDevice")
    extern public static var BtdrvEventTypeOld_InquiryDevice(default, never):Int;

    /**
     * Inquiry status changed.
     */
    @:native("BtdrvEventTypeOld_InquiryStatus")
    extern public static var BtdrvEventTypeOld_InquiryStatus(default, never):Int;

    /**
     * Pairing PIN code request.
     */
    @:native("BtdrvEventTypeOld_PairingPinCodeRequest")
    extern public static var BtdrvEventTypeOld_PairingPinCodeRequest(default, never):Int;

    /**
     * SSP confirm request / SSP passkey notification.
     */
    @:native("BtdrvEventTypeOld_SspRequest")
    extern public static var BtdrvEventTypeOld_SspRequest(default, never):Int;

    /**
     * Connection
     */
    @:native("BtdrvEventTypeOld_Connection")
    extern public static var BtdrvEventTypeOld_Connection(default, never):Int;

    /**
     * BluetoothCrash
     */
    @:native("BtdrvEventTypeOld_BluetoothCrash")
    extern public static var BtdrvEventTypeOld_BluetoothCrash(default, never):Int;
}

/**
 * BtdrvInquiryStatus
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvInquiryStatus")
extern class BtdrvInquiryStatus {
    /**
     * Inquiry stopped.
     */
    @:native("BtdrvInquiryStatus_Stopped")
    extern public static var BtdrvInquiryStatus_Stopped(default, never):Int;

    /**
     * Inquiry started.
     */
    @:native("BtdrvInquiryStatus_Started")
    extern public static var BtdrvInquiryStatus_Started(default, never):Int;
}

/**
 * ConnectionEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvConnectionEventType")
extern class BtdrvConnectionEventType {
    /**
     * BtdrvEventInfo::connection::status
     */
    @:native("BtdrvConnectionEventType_Status")
    extern public static var BtdrvConnectionEventType_Status(default, never):Int;

    /**
     * SSP confirm request.
     */
    @:native("BtdrvConnectionEventType_SspConfirmRequest")
    extern public static var BtdrvConnectionEventType_SspConfirmRequest(default, never):Int;

    /**
     * ACL Link is now Suspended.
     */
    @:native("BtdrvConnectionEventType_Suspended")
    extern public static var BtdrvConnectionEventType_Suspended(default, never):Int;
}

/**
 * ExtEventType [1.0.0-11.0.1]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvExtEventType")
extern class BtdrvExtEventType {
    /**
     * SetTsi (btdrvSetTsi)
     *
     * @see switchLib.services.Btm.btdrvSetTsi
     */
    @:native("BtdrvExtEventType_SetTsi")
    extern public static var BtdrvExtEventType_SetTsi(default, never):Int;

    /**
     * ExitTsi (btdrvSetTsi)
     *
     * @see switchLib.services.Btm.btdrvSetTsi
     */
    @:native("BtdrvExtEventType_ExitTsi")
    extern public static var BtdrvExtEventType_ExitTsi(default, never):Int;

    /**
     * SetBurstMode (btdrvEnableBurstMode)
     *
     * @see switchLib.services.Btm.btdrvEnableBurstMode
     */
    @:native("BtdrvExtEventType_SetBurstMode")
    extern public static var BtdrvExtEventType_SetBurstMode(default, never):Int;

    /**
     * ExitBurstMode (btdrvEnableBurstMode)
     *
     * @see switchLib.services.Btm.btdrvEnableBurstMode
     */
    @:native("BtdrvExtEventType_ExitBurstMode")
    extern public static var BtdrvExtEventType_ExitBurstMode(default, never):Int;

    /**
     * btdrvSetZeroRetransmission
     *
     * @see switchLib.services.Btm.btdrvSetZeroRetransmission
     */
    @:native("BtdrvExtEventType_SetZeroRetransmission")
    extern public static var BtdrvExtEventType_SetZeroRetransmission(default, never):Int;

    /**
     * btdrvGetPendingConnections
     *
     * @see switchLib.services.Btm.btdrvGetPendingConnections
     */
    @:native("BtdrvExtEventType_PendingConnections")
    extern public static var BtdrvExtEventType_PendingConnections(default, never):Int;

    /**
     * btdrvMoveToSecondaryPiconet
     *
     * @see switchLib.services.Btm.btdrvMoveToSecondaryPiconet
     */
    @:native("BtdrvExtEventType_MoveToSecondaryPiconet")
    extern public static var BtdrvExtEventType_MoveToSecondaryPiconet(default, never):Int;
}

/**
 * BluetoothHhReportType
 * Bit0-1 directly control the HID bluetooth transaction report-type value.
 * Bit2-3: these directly control the Parameter Reserved field for SetReport, for GetReport these
 * control the Parameter Reserved and Size bits.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBluetoothHhReportType")
extern class BtdrvBluetoothHhReportType {
    /**
     * Other
     */
    @:native("BtdrvBluetoothHhReportType_Other")
    extern public static var BtdrvBluetoothHhReportType_Other(default, never):Int;

    /**
     * Input
     */
    @:native("BtdrvBluetoothHhReportType_Input")
    extern public static var BtdrvBluetoothHhReportType_Input(default, never):Int;

    /**
     * Output
     */
    @:native("BtdrvBluetoothHhReportType_Output")
    extern public static var BtdrvBluetoothHhReportType_Output(default, never):Int;

    /**
     * Feature
     */
    @:native("BtdrvBluetoothHhReportType_Feature")
    extern public static var BtdrvBluetoothHhReportType_Feature(default, never):Int;
}

/**
 * HidEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvHidEventType")
extern class BtdrvHidEventType {
    /**
     * Connection. Only used with btdrvGetHidEventInfo.
     *
     * @see switchLib.services.Btm.btdrvGetHidEventInfo
     */
    @:native("BtdrvHidEventType_Connection")
    extern public static var BtdrvHidEventType_Connection(default, never):Int;

    /**
     * DATA report on the Interrupt channel.
     */
    @:native("BtdrvHidEventType_Data")
    extern public static var BtdrvHidEventType_Data(default, never):Int;

    /**
     * Response to SET_REPORT.
     */
    @:native("BtdrvHidEventType_SetReport")
    extern public static var BtdrvHidEventType_SetReport(default, never):Int;

    /**
     * Response to GET_REPORT.
     */
    @:native("BtdrvHidEventType_GetReport")
    extern public static var BtdrvHidEventType_GetReport(default, never):Int;

    /**
     * Connection. Only used with btdrvGetHidEventInfo.
     *
     * @see switchLib.services.Btm.btdrvGetHidEventInfo
     */
    @:native("BtdrvHidEventTypeOld_Connection")
    extern public static var BtdrvHidEventTypeOld_Connection(default, never):Int;

    /**
     * DATA report on the Interrupt channel.
     */
    @:native("BtdrvHidEventTypeOld_Data")
    extern public static var BtdrvHidEventTypeOld_Data(default, never):Int;

    /**
     * Response for extensions. Only used with btdrvGetHidEventInfo.
     *
     * @see switchLib.services.Btm.btdrvGetHidEventInfo
     */
    @:native("BtdrvHidEventTypeOld_Ext")
    extern public static var BtdrvHidEventTypeOld_Ext(default, never):Int;

    /**
     * Response to SET_REPORT.
     */
    @:native("BtdrvHidEventTypeOld_SetReport")
    extern public static var BtdrvHidEventTypeOld_SetReport(default, never):Int;

    /**
     * Response to GET_REPORT.
     */
    @:native("BtdrvHidEventTypeOld_GetReport")
    extern public static var BtdrvHidEventTypeOld_GetReport(default, never):Int;
}

/**
 * HidConnectionStatus [12.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvHidConnectionStatus")
extern class BtdrvHidConnectionStatus {
    /**
     * BtdrvHidConnectionStatus Closed
     */
    @:native("BtdrvHidConnectionStatus_Closed")
    extern public static var BtdrvHidConnectionStatus_Closed(default, never):Int;

    /**
     * BtdrvHidConnectionStatus Opened
     */
    @:native("BtdrvHidConnectionStatus_Opened")
    extern public static var BtdrvHidConnectionStatus_Opened(default, never):Int;

    /**
     * BtdrvHidConnectionStatus Failed
     */
    @:native("BtdrvHidConnectionStatus_Failed")
    extern public static var BtdrvHidConnectionStatus_Failed(default, never):Int;

    /**
     * BtdrvHidConnectionStatusOld Opened
     */
    @:native("BtdrvHidConnectionStatusOld_Opened")
    extern public static var BtdrvHidConnectionStatusOld_Opened(default, never):Int;

    /**
     * BtdrvHidConnectionStatusOld Closed
     */
    @:native("BtdrvHidConnectionStatusOld_Closed")
    extern public static var BtdrvHidConnectionStatusOld_Closed(default, never):Int;

    /**
     * BtdrvHidConnectionStatusOld Failed
     */
    @:native("BtdrvHidConnectionStatusOld_Failed")
    extern public static var BtdrvHidConnectionStatusOld_Failed(default, never):Int;
}

/**
 * This determines the u16 data to write into a CircularBuffer.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvFatalReason")
extern class BtdrvFatalReason {
    /**
     * Only for BtdrvEventInfo: invalid.
     *
     * @see switchLib.services.BtdrvEventInfo
     */
    @:native("BtdrvFatalReason_Invalid")
    extern public static var BtdrvFatalReason_Invalid(default, never):Int;

    /**
     * Can only be triggered by btdrvEmulateBluetoothCrash, not triggered by the sysmodule
     * otherwise.
     *
     * @see switchLib.services.Btm.btdrvEmulateBluetoothCrash
     */
    @:native("BtdrvFatalReason_Unknown1")
    extern public static var BtdrvFatalReason_Unknown1(default, never):Int;

    /**
     * HCI command timeout.
     */
    @:native("BtdrvFatalReason_CommandTimeout")
    extern public static var BtdrvFatalReason_CommandTimeout(default, never):Int;

    /**
     * HCI event HCI_Hardware_Error occurred.
     */
    @:native("BtdrvFatalReason_HardwareError")
    extern public static var BtdrvFatalReason_HardwareError(default, never):Int;

    /**
     * Only for BtdrvEventInfo: triggered after enabling bluetooth, depending on the value of a
     * global state field.
     *
     * @see switchLib.services.BtdrvEventInfo
     */
    @:native("BtdrvFatalReason_Enable")
    extern public static var BtdrvFatalReason_Enable(default, never):Int;

    /**
     * [12.0.0+] Only for BtdrvEventInfo: triggered by Audio cmds in some cases.
     *
     * @see switchLib.services.BtdrvEventInfo
     */
    @:native("BtdrvFatalReason_Audio")
    extern public static var BtdrvFatalReason_Audio(default, never):Int;
}

/**
 * BleEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleEventType")
extern class BtdrvBleEventType {
    /**
     * GATT client registration.
     */
    @:native("BtdrvBleEventType_ClientRegistration")
    extern public static var BtdrvBleEventType_ClientRegistration(default, never):Int;

    /**
     * GATT server registration.
     */
    @:native("BtdrvBleEventType_ServerRegistration")
    extern public static var BtdrvBleEventType_ServerRegistration(default, never):Int;

    /**
     * Connection update.
     */
    @:native("BtdrvBleEventType_ConnectionUpdate")
    extern public static var BtdrvBleEventType_ConnectionUpdate(default, never):Int;

    /**
     * Preferred connection parameters.
     */
    @:native("BtdrvBleEventType_PreferredConnectionParameters")
    extern public static var BtdrvBleEventType_PreferredConnectionParameters(default, never):Int;

    /**
     * GATT client connection.
     */
    @:native("BtdrvBleEventType_ClientConnection")
    extern public static var BtdrvBleEventType_ClientConnection(default, never):Int;

    /**
     * GATT server connection.
     */
    @:native("BtdrvBleEventType_ServerConnection")
    extern public static var BtdrvBleEventType_ServerConnection(default, never):Int;

    /**
     * Scan result.
     */
    @:native("BtdrvBleEventType_ScanResult")
    extern public static var BtdrvBleEventType_ScanResult(default, never):Int;

    /**
     * Scan filter status.
     */
    @:native("BtdrvBleEventType_ScanFilter")
    extern public static var BtdrvBleEventType_ScanFilter(default, never):Int;

    /**
     * GATT client notify.
     */
    @:native("BtdrvBleEventType_ClientNotify")
    extern public static var BtdrvBleEventType_ClientNotify(default, never):Int;

    /**
     * GATT client cache save.
     */
    @:native("BtdrvBleEventType_ClientCacheSave")
    extern public static var BtdrvBleEventType_ClientCacheSave(default, never):Int;

    /**
     * GATT client cache load.
     */
    @:native("BtdrvBleEventType_ClientCacheLoad")
    extern public static var BtdrvBleEventType_ClientCacheLoad(default, never):Int;

    /**
     * GATT client configure MTU.
     */
    @:native("BtdrvBleEventType_ClientConfigureMtu")
    extern public static var BtdrvBleEventType_ClientConfigureMtu(default, never):Int;

    /**
     * GATT server add attribute.
     */
    @:native("BtdrvBleEventType_ServerAddAttribute")
    extern public static var BtdrvBleEventType_ServerAddAttribute(default, never):Int;

    /**
     * GATT server attribute operation.
     */
    @:native("BtdrvBleEventType_ServerAttributeOperation")
    extern public static var BtdrvBleEventType_ServerAttributeOperation(default, never):Int;
}

/**
 * GattAttributeType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattAttributeType")
extern class BtdrvGattAttributeType {
    /**
     * Included service
     */
    @:native("BtdrvGattAttributeType_IncludedService")
    extern public static var BtdrvGattAttributeType_IncludedService(default, never):Int;

    /**
     * Characteristic
     */
    @:native("BtdrvGattAttributeType_Characteristic")
    extern public static var BtdrvGattAttributeType_Characteristic(default, never):Int;

    /**
     * Descriptor
     */
    @:native("BtdrvGattAttributeType_Descriptor")
    extern public static var BtdrvGattAttributeType_Descriptor(default, never):Int;

    /**
     * Service
     */
    @:native("BtdrvGattAttributeType_Service")
    extern public static var BtdrvGattAttributeType_Service(default, never):Int;
}

/**
 * GattAttributePermission
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattAttributePermission")
extern class BtdrvGattAttributePermission {
    /**
     * BtdrvGattAttributePermission Read
     */
    @:native("BtdrvGattAttributePermission_Read")
    extern public static var BtdrvGattAttributePermission_Read(default, never):Int;

    /**
     * BtdrvGattAttributePermission ReadEncrypted
     */
    @:native("BtdrvGattAttributePermission_ReadEncrypted")
    extern public static var BtdrvGattAttributePermission_ReadEncrypted(default, never):Int;

    /**
     * BtdrvGattAttributePermission ReadEncryptedMitm
     */
    @:native("BtdrvGattAttributePermission_ReadEncryptedMitm")
    extern public static var BtdrvGattAttributePermission_ReadEncryptedMitm(default, never):Int;

    /**
     * BtdrvGattAttributePermission Write
     */
    @:native("BtdrvGattAttributePermission_Write")
    extern public static var BtdrvGattAttributePermission_Write(default, never):Int;

    /**
     * BtdrvGattAttributePermission WriteEncrypted
     */
    @:native("BtdrvGattAttributePermission_WriteEncrypted")
    extern public static var BtdrvGattAttributePermission_WriteEncrypted(default, never):Int;

    /**
     * BtdrvGattAttributePermission WriteEncryptedMitm
     */
    @:native("BtdrvGattAttributePermission_WriteEncryptedMitm")
    extern public static var BtdrvGattAttributePermission_WriteEncryptedMitm(default, never):Int;

    /**
     * BtdrvGattAttributePermission WriteSigned
     */
    @:native("BtdrvGattAttributePermission_WriteSigned")
    extern public static var BtdrvGattAttributePermission_WriteSigned(default, never):Int;

    /**
     * BtdrvGattAttributePermission WriteSignedMitm
     */
    @:native("BtdrvGattAttributePermission_WriteSignedMitm")
    extern public static var BtdrvGattAttributePermission_WriteSignedMitm(default, never):Int;

    /**
     * BtdrvGattAttributePermission ReadAllowed
     */
    @:native("BtdrvGattAttributePermission_ReadAllowed")
    extern public static var BtdrvGattAttributePermission_ReadAllowed(default, never):Int;

    /**
     * BtdrvGattAttributePermission ReadAuthRequired
     */
    @:native("BtdrvGattAttributePermission_ReadAuthRequired")
    extern public static var BtdrvGattAttributePermission_ReadAuthRequired(default, never):Int;

    /**
     * BtdrvGattAttributePermission ReadMitmRequired
     */
    @:native("BtdrvGattAttributePermission_ReadMitmRequired")
    extern public static var BtdrvGattAttributePermission_ReadMitmRequired(default, never):Int;

    /**
     * BtdrvGattAttributePermission ReadEncryptedRequired
     */
    @:native("BtdrvGattAttributePermission_ReadEncryptedRequired")
    extern public static var BtdrvGattAttributePermission_ReadEncryptedRequired(default, never):Int;

    /**
     * BtdrvGattAttributePermission WriteAllowed
     */
    @:native("BtdrvGattAttributePermission_WriteAllowed")
    extern public static var BtdrvGattAttributePermission_WriteAllowed(default, never):Int;
    @:native("BtdrvGattAttributePermission_WriteAuthRequired")
    extern public static var BtdrvGattAttributePermission_WriteAuthRequired(default, never):Int;

    /**
     * BtdrvGattAttributePermission WriteMitmRequired
     */
    @:native("BtdrvGattAttributePermission_WriteMitmRequired")
    extern public static var BtdrvGattAttributePermission_WriteMitmRequired(default, never):Int;

    /**
     * BtdrvGattAttributePermission WriteEncryptedRequired
     */
    @:native("BtdrvGattAttributePermission_WriteEncryptedRequired")
    extern public static var BtdrvGattAttributePermission_WriteEncryptedRequired(default, never):Int;

    /**
     * BtdrvGattAttributePermission WriteSignedRequired
     */
    @:native("BtdrvGattAttributePermission_WriteSignedRequired")
    extern public static var BtdrvGattAttributePermission_WriteSignedRequired(default, never):Int;
}

/**
 * GattCharacteristicProperty
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattCharacteristicProperty")
extern class BtdrvGattCharacteristicProperty {
    /**
     * BtdrvGattCharacteristicProperty Broadcast
     */
    @:native("BtdrvGattCharacteristicProperty_Broadcast")
    extern public static var BtdrvGattCharacteristicProperty_Broadcast(default, never):Int;

    /**
     * BtdrvGattCharacteristicProperty Read
     */
    @:native("BtdrvGattCharacteristicProperty_Read")
    extern public static var BtdrvGattCharacteristicProperty_Read(default, never):Int;

    /**
     * BtdrvGattCharacteristicProperty WriteNoResponse
     */
    @:native("BtdrvGattCharacteristicProperty_WriteNoResponse")
    extern public static var BtdrvGattCharacteristicProperty_WriteNoResponse(default, never):Int;

    /**
     * BtdrvGattCharacteristicProperty Write
     */
    @:native("BtdrvGattCharacteristicProperty_Write")
    extern public static var BtdrvGattCharacteristicProperty_Write(default, never):Int;

    /**
     * BtdrvGattCharacteristicProperty Notify
     */
    @:native("BtdrvGattCharacteristicProperty_Notify")
    extern public static var BtdrvGattCharacteristicProperty_Notify(default, never):Int;

    /**
     * BtdrvGattCharacteristicProperty Indicate
     */
    @:native("BtdrvGattCharacteristicProperty_Indicate")
    extern public static var BtdrvGattCharacteristicProperty_Indicate(default, never):Int;

    /**
     * BtdrvGattCharacteristicProperty Authentication
     */
    @:native("BtdrvGattCharacteristicProperty_Authentication")
    extern public static var BtdrvGattCharacteristicProperty_Authentication(default, never):Int;

    /**
     * BtdrvGattCharacteristicProperty ExtendedProperties
     */
    @:native("BtdrvGattCharacteristicProperty_ExtendedProperties")
    extern public static var BtdrvGattCharacteristicProperty_ExtendedProperties(default, never):Int;
}

/**
 * GattAuthReqType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattAuthReqType")
extern class BtdrvGattAuthReqType {
    /**
     * BtdrvGattAuthReqType None
     */
    @:native("BtdrvGattAuthReqType_None")
    extern public static var BtdrvGattAuthReqType_None(default, never):Int;

    /**
     * BtdrvGattAuthReqType NoMitm
     */
    @:native("BtdrvGattAuthReqType_NoMitm")
    extern public static var BtdrvGattAuthReqType_NoMitm(default, never):Int;

    /**
     * BtdrvGattAuthReqType Mitm
     */
    @:native("BtdrvGattAuthReqType_Mitm")
    extern public static var BtdrvGattAuthReqType_Mitm(default, never):Int;

    /**
     * BtdrvGattAuthReqType SignedNoMitm
     */
    @:native("BtdrvGattAuthReqType_SignedNoMitm")
    extern public static var BtdrvGattAuthReqType_SignedNoMitm(default, never):Int;

    /**
     * BtdrvGattAuthReqType SignedMitm
     */
    @:native("BtdrvGattAuthReqType_SignedMitm")
    extern public static var BtdrvGattAuthReqType_SignedMitm(default, never):Int;
}

/**
 * BtdrvBleAdBit
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleAdBit")
extern class BtdrvBleAdBit {
    /**
     * BtdrvBleAdBit DeviceName
     */
    @:native("BtdrvBleAdBit_DeviceName")
    extern public static var BtdrvBleAdBit_DeviceName(default, never):Int;

    /**
     * BtdrvBleAdBit Flags
     */
    @:native("BtdrvBleAdBit_Flags")
    extern public static var BtdrvBleAdBit_Flags(default, never):Int;

    /**
     * BtdrvBleAdBit Manufacturer
     */
    @:native("BtdrvBleAdBit_Manufacturer")
    extern public static var BtdrvBleAdBit_Manufacturer(default, never):Int;

    /**
     * BtdrvBleAdBit TxPower
     */
    @:native("BtdrvBleAdBit_TxPower")
    extern public static var BtdrvBleAdBit_TxPower(default, never):Int;

    /**
     * BtdrvBleAdBit Service32
     */
    @:native("BtdrvBleAdBit_Service32")
    extern public static var BtdrvBleAdBit_Service32(default, never):Int;

    /**
     * BtdrvBleAdBit IntRange
     */
    @:native("BtdrvBleAdBit_IntRange")
    extern public static var BtdrvBleAdBit_IntRange(default, never):Int;

    /**
     * BtdrvBleAdBit Service
     */
    @:native("BtdrvBleAdBit_Service")
    extern public static var BtdrvBleAdBit_Service(default, never):Int;
    @:native("BtdrvBleAdBit_ServiceSol")
    extern public static var BtdrvBleAdBit_ServiceSol(default, never):Int;

    /**
     * BtdrvBleAdBit ServiceData
     */
    @:native("BtdrvBleAdBit_ServiceData")
    extern public static var BtdrvBleAdBit_ServiceData(default, never):Int;

    /**
     * BtdrvBleAdBit SignData
     */
    @:native("BtdrvBleAdBit_SignData")
    extern public static var BtdrvBleAdBit_SignData(default, never):Int;

    /**
     * BtdrvBleAdBit Service128Sol
     */
    @:native("BtdrvBleAdBit_Service128Sol")
    extern public static var BtdrvBleAdBit_Service128Sol(default, never):Int;

    /**
     * BtdrvBleAdBit Appearance
     */
    @:native("BtdrvBleAdBit_Appearance")
    extern public static var BtdrvBleAdBit_Appearance(default, never):Int;

    /**
     * BtdrvBleAdBit PublicAddress
     */
    @:native("BtdrvBleAdBit_PublicAddress")
    extern public static var BtdrvBleAdBit_PublicAddress(default, never):Int;

    /**
     * BtdrvBleAdBit RandomAddress
     */
    @:native("BtdrvBleAdBit_RandomAddress")
    extern public static var BtdrvBleAdBit_RandomAddress(default, never):Int;
    @:native("BtdrvBleAdBit_Service32Sol")
    extern public static var BtdrvBleAdBit_Service32Sol(default, never):Int;

    /**
     * BtdrvBleAdBit Proprietary
     */
    @:native("BtdrvBleAdBit_Proprietary")
    extern public static var BtdrvBleAdBit_Proprietary(default, never):Int;

    /**
     * BtdrvBleAdBit Service128
     */
    @:native("BtdrvBleAdBit_Service128")
    extern public static var BtdrvBleAdBit_Service128(default, never):Int;
}

/**
 * BtdrvBleAdFlag
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleAdFlag")
extern class BtdrvBleAdFlag {
    /**
     * BtdrvBleAdFlag None
     */
    @:native("BtdrvBleAdFlag_None")
    extern public static var BtdrvBleAdFlag_None(default, never):Int;

    /**
     * BtdrvBleAdFlag LimitedDiscovery
     */
    @:native("BtdrvBleAdFlag_LimitedDiscovery")
    extern public static var BtdrvBleAdFlag_LimitedDiscovery(default, never):Int;

    /**
     * BtdrvBleAdFlag GeneralDiscovery
     */
    @:native("BtdrvBleAdFlag_GeneralDiscovery")
    extern public static var BtdrvBleAdFlag_GeneralDiscovery(default, never):Int;

    /**
     * BtdrvBleAdFlag BrEdrNotSupported
     */
    @:native("BtdrvBleAdFlag_BrEdrNotSupported")
    extern public static var BtdrvBleAdFlag_BrEdrNotSupported(default, never):Int;

    /**
     * BtdrvBleAdFlag DualModeControllerSupport
     */
    @:native("BtdrvBleAdFlag_DualModeControllerSupport")
    extern public static var BtdrvBleAdFlag_DualModeControllerSupport(default, never):Int;
    @:native("BtdrvBleAdFlag_DualModeHostSupport")
    extern public static var BtdrvBleAdFlag_DualModeHostSupport(default, never):Int;
}

/**
 * AudioEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAudioEventType")
extern class BtdrvAudioEventType {
    /**
     * None
     */
    @:native("BtdrvAudioEventType_None")
    extern public static var BtdrvAudioEventType_None(default, never):Int;

    /**
     * Connection
     */
    @:native("BtdrvAudioEventType_Connection")
    extern public static var BtdrvAudioEventType_Connection(default, never):Int;
}

/**
 * AudioOutState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAudioOutState")
extern class BtdrvAudioOutState {
    /**
     * Stopped
     */
    @:native("BtdrvAudioOutState_Stopped")
    extern public static var BtdrvAudioOutState_Stopped(default, never):Int;

    /**
     * Started
     */
    @:native("BtdrvAudioOutState_Started")
    extern public static var BtdrvAudioOutState_Started(default, never):Int;
}

/**
 * AudioCodec
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAudioCodec")
extern class BtdrvAudioCodec {
    /**
     * Raw PCM
     */
    @:native("BtdrvAudioCodec_Pcm")
    extern public static var BtdrvAudioCodec_Pcm(default, never):Int;
}

/**
 * ClassOfDevice
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvClassOfDevice")
@:structAccess
extern class BtdrvClassOfDevice {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AdapterProperty [1.0.0-11.0.1]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAdapterPropertyOld")
@:structAccess
extern class BtdrvAdapterPropertyOld {
    /**
     * Same as the data for ::BtdrvBluetoothPropertyType_Address.
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * Same as the data for ::BtdrvBluetoothPropertyType_ClassOfDevice.
     */
    @:native("class_of_device")
    extern public var class_of_device:BtdrvClassOfDevice;

    /**
     * Set to hard-coded value 0x68 (same as the data for ::BtdrvBluetoothPropertyType_FeatureSet).
     */
    @:native("feature_set")
    extern public var feature_set:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AdapterProperty [12.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAdapterProperty")
@:structAccess
extern class BtdrvAdapterProperty {
    /**
     * BtdrvAdapterPropertyType
     *
     * @see switchLib.services.BtdrvAdapterPropertyType
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * Data size.
     */
    @:native("size")
    extern public var size:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AdapterPropertySet [12.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAdapterPropertySet")
@:structAccess
extern class BtdrvAdapterPropertySet {
    /**
     * Same as the data for ::BtdrvBluetoothPropertyType_Address.
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * Same as the data for ::BtdrvBluetoothPropertyType_ClassOfDevice.
     */
    @:native("class_of_device")
    extern public var class_of_device:BtdrvClassOfDevice;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BluetoothPinCode [1.0.0-11.0.1]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBluetoothPinCode")
@:structAccess
extern class BtdrvBluetoothPinCode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtdrvPinCode [12.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvPinCode")
@:structAccess
extern class BtdrvPinCode {
    /**
     * Length
     */
    @:native("length")
    extern public var length:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidData [1.0.0-8.1.1]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvHidData")
@:structAccess
extern class BtdrvHidData {
    /**
     * Size of data.
     */
    @:native("size")
    extern public var size:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidReport [9.0.0+].
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvHidReport")
@:structAccess
extern class BtdrvHidReport {
    /**
     * Size of data.
     */
    @:native("size")
    extern public var size:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PlrStatistics
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvPlrStatistics")
@:structAccess
extern class BtdrvPlrStatistics {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PlrList
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvPlrList")
@:structAccess
extern class BtdrvPlrList {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ChannelMapList
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvChannelMapList")
@:structAccess
extern class BtdrvChannelMapList {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * GattId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattId")
@:structAccess
extern class BtdrvGattId {
    /**
     * InstanceId
     */
    @:native("instance_id")
    extern public var instance_id:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * BtdrvGattAttributeUuid
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     */
    @:native("uuid")
    extern public var uuid:BtdrvGattAttributeUuid;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * GattAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattAttribute")
@:structAccess
extern class BtdrvGattAttribute {
    /**
     * BtdrvGattId
     *
     * @see switchLib.services.BtdrvGattId
     */
    @:native("id")
    extern public var id:BtdrvGattId;

    /**
     * BtdrvGattAttributeType
     *
     * @see switchLib.services.BtdrvGattAttributeType
     */
    @:native("type")
    extern public var type:UInt16;

    /**
     * This might result in the kernel freeing the object.
     */
    @:native("handle")
    extern public var handle:UInt16;

    /**
     * group_end_handle
     */
    @:native("group_end_handle")
    extern public var group_end_handle:UInt16;

    /**
     * Only used when type is characteristic. BtdrvGattCharacteristicProperty
     *
     * @see switchLib.services.BtdrvGattCharacteristicProperty
     */
    @:native("property")
    extern public var property:UInt8;

    /**
     * Only used when type is service
     */
    @:native("is_primary")
    extern public var is_primary:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LeConnectionParams [5.0.0-8.1.1]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvLeConnectionParams")
@:structAccess
extern class BtdrvLeConnectionParams {
    /**
     * BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * Minimum connection interval
     */
    @:native("min_conn_interval")
    extern public var min_conn_interval:UInt16;

    /**
     * Maximum connection interval
     */
    @:native("max_conn_interval")
    extern public var max_conn_interval:UInt16;

    /**
     * Minimum connection event length
     */
    @:native("min_ce_length")
    extern public var min_ce_length:UInt16;

    /**
     * Maximum connection event length
     */
    @:native("max_ce_length")
    extern public var max_ce_length:UInt16;

    /**
     * Slave latency
     */
    @:native("slave_latency")
    extern public var slave_latency:UInt16;

    /**
     * Connection supervision timeout multiplier
     */
    @:native("supervision_tout")
    extern public var supervision_tout:UInt16;

    /**
     * Unused
     */
    @:native("preference")
    extern public var preference:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BleConnectionParameter [9.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleConnectionParameter")
@:structAccess
extern class BtdrvBleConnectionParameter {
    /**
     * Minimum connection interval
     */
    @:native("min_conn_interval")
    extern public var min_conn_interval:UInt16;

    /**
     * Maximum connection interval
     */
    @:native("max_conn_interval")
    extern public var max_conn_interval:UInt16;

    /**
     * Minimum connection event length
     */
    @:native("min_ce_length")
    extern public var min_ce_length:UInt16;

    /**
     * Maximum connection event length
     */
    @:native("max_ce_length")
    extern public var max_ce_length:UInt16;

    /**
     * Slave latency
     */
    @:native("slave_latency")
    extern public var slave_latency:UInt16;

    /**
     * Connection supervision timeout multiplier
     */
    @:native("supervision_tout")
    extern public var supervision_tout:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtdrvBleAdvertisePacketData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleAdvertisePacketData")
@:structAccess
extern class BtdrvBleAdvertisePacketData {
    /**
     * Bitmask of following AD data to be included in advertising packets BtdrvBleAdBit
     *
     * @see switchLib.services.BtdrvBleAdBit
     */
    @:native("adv_data_mask")
    extern public var adv_data_mask:UInt32;

    /**
     * AD flag value to be advertised BtdrvBleAdFlag. Included with BtdrvBleAdBit_Flags
     *
     * @see switchLib.services.BtdrvBleAdFlag
     */
    @:native("flag")
    extern public var flag:UInt8;

    /**
     * Size of manu_data below
     */
    @:native("manu_data_len")
    extern public var manu_data_len:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * Device appearance data to be advertised BtdrvAppearanceType. Included with
     * BtdrvBleAdBit_Appearance
     *
     * @see switchLib.services.BtdrvAppearanceType
     */
    @:native("appearance_data")
    extern public var appearance_data:UInt16;

    /**
     * Number of services in uuid_val array below
     */
    @:native("num_service")
    extern public var num_service:UInt8;

    /**
     * Padding
     */
    @:native("pad2")
    extern public var pad2:UInt8;

    /**
     * Size of service_data below
     */
    @:native("service_data_len")
    extern public var service_data_len:UInt8;

    /**
     * Padding
     */
    @:native("pad3")
    extern public var pad3:UInt8;

    /**
     * 16-bit UUID of service_data below
     */
    @:native("service_data_uuid")
    extern public var service_data_uuid:UInt16;

    /**
     * Whether this is an inquiry scan response or advertising data
     */
    @:native("is_scan_rsp")
    extern public var is_scan_rsp:Bool;

    /**
     * Inquiry transmit power to be advertised. Included with BtdrvBleAdBit_TxPower
     */
    @:native("tx_power")
    extern public var tx_power:UInt8;

    /**
     * Padding
     */
    @:native("pad4")
    extern public var pad4:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BleAdvertisement
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleAdvertisement")
@:structAccess
extern class BtdrvBleAdvertisement {
    /**
     * Size of data below.
     */
    @:native("size")
    extern public var size:UInt8;

    /**
     * BtdrvAdType
     *
     * @see switchLib.services.BtdrvAdType
     */
    @:native("type")
    extern public var type:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BleAdvertiseFilter
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleAdvertiseFilter")
@:structAccess
extern class BtdrvBleAdvertiseFilter {
    /**
     * Filter index
     */
    @:native("index")
    extern public var index:UInt8;

    /**
     * BtdrvBleAdvertisement
     *
     * @see switchLib.services.BtdrvBleAdvertisement
     */
    @:native("adv")
    extern public var adv:BtdrvBleAdvertisement;

    /**
     * Size of mask above.
     */
    @:native("mask_size")
    extern public var mask_size:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LeEventInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvLeEventInfo")
@:structAccess
extern class BtdrvLeEventInfo {
    /**
     * Unknown
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Unknown
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt32;

    /**
     * Unknown
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * BtdrvGattAttributeUuid
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     */
    @:native("uuid0")
    extern public var uuid0:BtdrvGattAttributeUuid;

    /**
     * BtdrvGattAttributeUuid
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     */
    @:native("uuid1")
    extern public var uuid1:BtdrvGattAttributeUuid;

    /**
     * BtdrvGattAttributeUuid
     *
     * @see switchLib.services.BtdrvGattAttributeUuid
     */
    @:native("uuid2")
    extern public var uuid2:BtdrvGattAttributeUuid;

    /**
     * Size of the below data.
     */
    @:native("size")
    extern public var size:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PcmParameter
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvPcmParameter")
@:structAccess
extern class BtdrvPcmParameter {
    /**
     * Must be 0-3. Controls number of channels: 0 = mono, non-zero = stereo.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Sample rate. Must be one of the following: 16000, 32000, 44100, 48000.
     */
    @:native("sample_rate")
    extern public var sample_rate:Int32;

    /**
     * Bits per sample. Must be 8 or 16.
     */
    @:native("bits_per_sample")
    extern public var bits_per_sample:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioControlButtonState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAudioControlButtonState")
@:structAccess
extern class BtdrvAudioControlButtonState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
