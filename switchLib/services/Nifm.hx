// nifm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.applets.*;
import switchLib.Types;
import switchLib.runtime.devices.Socket;

/**
 * SfWirelessSettingData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmSfWirelessSettingData")
@:structAccess
extern class NifmSfWirelessSettingData {
    /**
     * SSID length.
     */
    @:native("ssid_len")
    extern public var ssid_len:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x21")
    extern public var unk_x21:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x22")
    extern public var unk_x22:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x23")
    extern public var unk_x23:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SfNetworkProfileData. Converted to/from NifmNetworkProfileData.
 *
 * @see switchLib.services.NifmNetworkProfileData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmSfNetworkProfileData")
@:structAccess
extern class NifmSfNetworkProfileData {
    /**
     * NifmIpSettingData
     *
     * @see switchLib.services.NifmIpSettingData
     */
    @:native("ip_setting_data")
    extern public var ip_setting_data:NifmIpSettingData;

    /**
     * Uuid
     */
    @:native("uuid")
    extern public var uuid:Uuid;

    /**
     * Unknown
     */
    @:native("unk_x112")
    extern public var unk_x112:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x113")
    extern public var unk_x113:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x114")
    extern public var unk_x114:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x115")
    extern public var unk_x115:UInt8;

    /**
     * NifmSfWirelessSettingData
     *
     * @see switchLib.services.NifmSfWirelessSettingData
     */
    @:native("wireless_setting_data")
    extern public var wireless_setting_data:NifmSfWirelessSettingData;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IpV4Address
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmIpV4Address")
@:structAccess
extern class NifmIpV4Address {
    /**
     * IPv4 address, aka struct in_addr.
     */
    @:native("addr")
    extern public var addr:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IpAddressSetting
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmIpAddressSetting")
@:structAccess
extern class NifmIpAddressSetting {
    /**
     * Whether this setting is automatic. Ignored by nifmGetCurrentIpConfigInfo.
     *
     * @see switchLib.services.Nifm.nifmGetCurrentIpConfigInfo
     */
    @:native("is_automatic")
    extern public var is_automatic:UInt8;

    /**
     * Current address.
     */
    @:native("current_addr")
    extern public var current_addr:NifmIpV4Address;

    /**
     * Subnet Mask.
     */
    @:native("subnet_mask")
    extern public var subnet_mask:NifmIpV4Address;

    /**
     * Gateway.
     */
    @:native("gateway")
    extern public var gateway:NifmIpV4Address;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DnsSetting
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmDnsSetting")
@:structAccess
extern class NifmDnsSetting {
    /**
     * Whether this setting is automatic. Ignored by nifmGetCurrentIpConfigInfo.
     *
     * @see switchLib.services.Nifm.nifmGetCurrentIpConfigInfo
     */
    @:native("is_automatic")
    extern public var is_automatic:UInt8;

    /**
     * Primary DNS server.
     */
    @:native("primary_dns_server")
    extern public var primary_dns_server:NifmIpV4Address;

    /**
     * Secondary DNS server.
     */
    @:native("secondary_dns_server")
    extern public var secondary_dns_server:NifmIpV4Address;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ProxySetting
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmProxySetting")
@:structAccess
extern class NifmProxySetting {
    /**
     * Enables using the proxy when set.
     */
    @:native("enabled")
    extern public var enabled:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * Port
     */
    @:native("port")
    extern public var port:UInt16;

    /**
     * Server string, NUL-terminated.
     */
    @:native("server")
    extern public var server:RawPointer<Char>;

    /**
     * Enables auto-authentication when set, which uses the following two strings.
     */
    @:native("auto_auth_enabled")
    extern public var auto_auth_enabled:UInt8;

    /**
     * User string, NUL-terminated.
     */
    @:native("user")
    extern public var user:RawPointer<Char>;

    /**
     * Password string, NUL-terminated.
     */
    @:native("password")
    extern public var password:RawPointer<Char>;

    /**
     * Padding
     */
    @:native("pad2")
    extern public var pad2:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IpSettingData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmIpSettingData")
@:structAccess
extern class NifmIpSettingData {
    /**
     * NifmIpAddressSetting
     *
     * @see switchLib.services.NifmIpAddressSetting
     */
    @:native("ip_address_setting")
    extern public var ip_address_setting:NifmIpAddressSetting;

    /**
     * NifmDnsSetting
     *
     * @see switchLib.services.NifmDnsSetting
     */
    @:native("dns_setting")
    extern public var dns_setting:NifmDnsSetting;

    /**
     * NifmProxySetting
     *
     * @see switchLib.services.NifmProxySetting
     */
    @:native("proxy_setting")
    extern public var proxy_setting:NifmProxySetting;

    /**
     * MTU
     */
    @:native("mtu")
    extern public var mtu:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NifmServiceType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmServiceType")
extern class NifmServiceType {
    /**
     * Initializes nifm:u.
     */
    @:native("NifmServiceType_User")
    extern public static var NifmServiceType_User(default, never):Int;

    /**
     * Initializes nifm:s.
     */
    @:native("NifmServiceType_System")
    extern public static var NifmServiceType_System(default, never):Int;

    /**
     * Initializes nifm:a.
     */
    @:native("NifmServiceType_Admin")
    extern public static var NifmServiceType_Admin(default, never):Int;
}

/**
 * NifmInternetConnectionType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmInternetConnectionType")
extern class NifmInternetConnectionType {
    /**
     * Wi-Fi connection is used.
     */
    @:native("NifmInternetConnectionType_WiFi")
    extern public static var NifmInternetConnectionType_WiFi(default, never):Int;

    /**
     * Ethernet connection is used.
     */
    @:native("NifmInternetConnectionType_Ethernet")
    extern public static var NifmInternetConnectionType_Ethernet(default, never):Int;
}

/**
 * NifmInternetConnectionStatus structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmInternetConnectionStatus")
extern class NifmInternetConnectionStatus {
    /**
     * Unknown internet connection status 1.
     */
    @:native("NifmInternetConnectionStatus_ConnectingUnknown1")
    extern public static var NifmInternetConnectionStatus_ConnectingUnknown1(default, never):Int;

    /**
     * Unknown internet connection status 2.
     */
    @:native("NifmInternetConnectionStatus_ConnectingUnknown2")
    extern public static var NifmInternetConnectionStatus_ConnectingUnknown2(default, never):Int;

    /**
     * Unknown internet connection status 3 (conntest?).
     */
    @:native("NifmInternetConnectionStatus_ConnectingUnknown3")
    extern public static var NifmInternetConnectionStatus_ConnectingUnknown3(default, never):Int;

    /**
     * Unknown internet connection status 4.
     */
    @:native("NifmInternetConnectionStatus_ConnectingUnknown4")
    extern public static var NifmInternetConnectionStatus_ConnectingUnknown4(default, never):Int;

    /**
     * Internet is connected.
     */
    @:native("NifmInternetConnectionStatus_Connected")
    extern public static var NifmInternetConnectionStatus_Connected(default, never):Int;
}

/**
 * NifmRequestState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmRequestState")
extern class NifmRequestState {
    /**
     * Error.
     */
    @:native("NifmRequestState_Invalid")
    extern public static var NifmRequestState_Invalid(default, never):Int;

    /**
     * Not yet submitted or error.
     */
    @:native("NifmRequestState_Unknown1")
    extern public static var NifmRequestState_Unknown1(default, never):Int;

    /**
     * OnHold
     */
    @:native("NifmRequestState_OnHold")
    extern public static var NifmRequestState_OnHold(default, never):Int;

    /**
     * Available
     */
    @:native("NifmRequestState_Available")
    extern public static var NifmRequestState_Available(default, never):Int;

    /**
     * Unknown
     */
    @:native("NifmRequestState_Unknown4")
    extern public static var NifmRequestState_Unknown4(default, never):Int;

    /**
     * Unknown
     */
    @:native("NifmRequestState_Unknown5")
    extern public static var NifmRequestState_Unknown5(default, never):Int;
}

/**
 * @author shadowninja108, shibboleet, exelix, yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Nifm {
    /**
     * Initialize nifm. This is used automatically by gethostid().
     *
     * @param service_type
     *
     * @return ResultType
     */
    @:native("nifmInitialize")
    extern public static function nifmInitialize(service_type:Int):ResultType;

    /**
     * Exit nifm. This is used automatically by gethostid().
     */
    @:native("nifmExit")
    extern public static function nifmExit():Void;

    /**
     * Gets the Service object for the actual nifm:* service session.
     *
     * @return Pointer<Service>
     */
    @:native("nifmGetServiceSession_StaticService")
    extern public static function nifmGetServiceSession_StaticService():Pointer<Service>;

    /**
     * Gets the Service object for IGeneralService.
     *
     * @return Pointer<Service>
     */
    @:native("nifmGetServiceSession_GeneralService")
    extern public static function nifmGetServiceSession_GeneralService():Pointer<Service>;

    /**
     * GetClientId
     *
     * @return NifmClientId
     */
    @:native("nifmGetClientId")
    extern public static function nifmGetClientId():NifmClientId;

    /**
     * CreateRequest
     *
     * @param r NifmRequest
     * @param autoclear Event autoclear to use for NifmRequest::event1, a default of true can be
     * used for this.
     *
     * @see switchLib.runtime.devices.NifmRequest
     *
     * @return ResultType
     */
    @:native("nifmCreateRequest")
    extern public static function nifmCreateRequest(r:Pointer<NifmRequest>, autoclear:Bool):ResultType;

    /**
     * GetCurrentNetworkProfile
     *
     * @param profile NifmNetworkProfileData
     *
     * @see switchLib.services.NifmNetworkProfileData
     *
     * @return ResultType
     */
    @:native("nifmGetCurrentNetworkProfile")
    extern public static function nifmGetCurrentNetworkProfile(profile:Pointer<NifmNetworkProfileData>):ResultType;

    /**
     * GetNetworkProfile
     *
     * @param uuid Uuid
     * @param profile NifmNetworkProfileData
     *
     * @see switchLib.services.NifmNetworkProfileData
     *
     * @return ResultType
     */
    @:native("nifmGetNetworkProfile")
    extern public static function nifmGetNetworkProfile(uuid:Uuid, profile:Pointer<NifmNetworkProfileData>):ResultType;

    /**
     * SetNetworkProfile
     *
     * Only available with ::NifmServiceType_Admin.
     *
     * @param profile NifmNetworkProfileData
     * @param uuid Uuid
     *
     * @see switchLib.services.NifmNetworkProfileData
     *
     * @return ResultType
     */
    @:native("nifmSetNetworkProfile")
    extern public static function nifmSetNetworkProfile(profile:ConstPointer<NifmNetworkProfileData>, uuid:Pointer<Uuid>):ResultType;

    /**
     * GetCurrentIpAddress
     *
     * @param out IPv4 address (struct in_addr).
     *
     * @return ResultType
     */
    @:native("nifmGetCurrentIpAddress")
    extern public static function nifmGetCurrentIpAddress(out:Pointer<UInt32>):ResultType;

    /**
     * GetCurrentIpConfigInfo
     *
     * @param current_addr Same as nifmGetCurrentIpAddress output.
     * @param subnet_mask Subnet Mask (struct in_addr).
     * @param gateway Gateway (struct in_addr).
     * @param primary_dns_server Primary DNS server IPv4 address (struct in_addr).
     * @param secondary_dns_server Secondary DNS server IPv4 address (struct in_addr).
     *
     * @see switchLib.services.Nifm.nifmGetCurrentIpAddress
     *
     * @return ResultType
     */
    @:native("nifmGetCurrentIpConfigInfo")
    extern public static function nifmGetCurrentIpConfigInfo(current_addr:Pointer<UInt32>, subnet_mask:Pointer<UInt32>, gateway:Pointer<UInt32>, primary_dns_server:Pointer<UInt32>, secondary_dns_server:Pointer<UInt32>):ResultType;

    /**
     * Works only if called from nifm:a or nifm:s.
     *
     * @param enable
     *
     * @return ResultType
     */
    @:native("nifmSetWirelessCommunicationEnabled")
    extern public static function nifmSetWirelessCommunicationEnabled(enable:Bool):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("nifmIsWirelessCommunicationEnabled")
    extern public static function nifmIsWirelessCommunicationEnabled(out:Pointer<Bool>):ResultType;

    /**
     * Will fail with 0xd46ed if Internet is neither connecting or connected (airplane mode or no
     * known network in reach).
     *
     * @param connectionType
     * @param wifiStrength Strength of the Wi-Fi signal in number of bars from 0 to 3.
     * @param connectionStatus
     *
     * @return ResultType
     */
    @:native("nifmGetInternetConnectionStatus")
    extern public static function nifmGetInternetConnectionStatus(connectionType:Pointer<NifmInternetConnectionType>, wifiStrength:Pointer<UInt32>, connectionStatus:Pointer<NifmInternetConnectionStatus>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("nifmIsEthernetCommunicationEnabled")
    extern public static function nifmIsEthernetCommunicationEnabled(out:Pointer<Bool>):ResultType;

    /**
     * IsAnyInternetRequestAccepted
     *
     * @param id NifmClientId
     *
     * @see switchLib.services.NifmClientId
     *
     * @return Bool
     */
    @:native("nifmIsAnyInternetRequestAccepted")
    extern public static function nifmIsAnyInternetRequestAccepted(id:NifmClientId):Bool;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("nifmIsAnyForegroundRequestAccepted")
    extern public static function nifmIsAnyForegroundRequestAccepted(out:Pointer<Bool>):ResultType;

    /**
     * @return ResultType
     */
    @:native("nifmPutToSleep")
    extern public static function nifmPutToSleep():ResultType;

    /**
     * @return ResultType
     */
    @:native("nifmWakeUp")
    extern public static function nifmWakeUp():ResultType;

    /**
     * SetWowlDelayedWakeTime
     *
     * Only available with ::NifmServiceType_System or ::NifmServiceType_Admin.
     *
     * Only available on [9.0.0+].
     *
     * @param val Input value.
     *
     * @return ResultType
     */
    @:native("nifmSetWowlDelayedWakeTime")
    extern public static function nifmSetWowlDelayedWakeTime(val:Int32):ResultType;

    /**
     * Close a NifmRequest.
     *
     * @param r NifmRequest
     *
     * @see switchLib.runtime.devices.NifmRequest
     */
    @:native("nifmRequestClose")
    extern public static function nifmRequestClose(r:Pointer<NifmRequest>):Void;

    /**
     * GetRequestState
     *
     * @param r NifmRequest
     * @param out NifmRequestState
     *
     * @see switchLib.runtime.devices.NifmRequest
     * @see switchLib.services.NifmRequestState
     *
     * @return ResultType
     */
    @:native("nifmGetRequestState")
    extern public static function nifmGetRequestState(r:Pointer<NifmRequest>, out:Pointer<NifmRequestState>):ResultType;

    /**
     * GetResult
     *
     * @param r NifmRequest
     *
     * @see switchLib.runtime.devices.NifmRequest
     *
     * @return ResultType
     */
    @:native("nifmGetResult")
    extern public static function nifmGetResult(r:Pointer<NifmRequest>):ResultType;

    /**
     * Cancel
     *
     * @param r NifmRequest
     *
     * @see switchLib.runtime.devices.NifmRequest
     *
     * @return ResultType
     */
    @:native("nifmRequestCancel")
    extern public static function nifmRequestCancel(r:Pointer<NifmRequest>):ResultType;

    /**
     * Submit
     *
     * @param r NifmRequest
     *
     * @see switchLib.runtime.devices.NifmRequest
     *
     * @return ResultType
     */
    @:native("nifmRequestSubmit")
    extern public static function nifmRequestSubmit(r:Pointer<NifmRequest>):ResultType;

    /**
     * SubmitAndWait
     *
     * @param r NifmRequest
     *
     * @see switchLib.runtime.devices.NifmRequest
     *
     * @return ResultType
     */
    @:native("nifmRequestSubmitAndWait")
    extern public static function nifmRequestSubmitAndWait(r:Pointer<NifmRequest>):ResultType;

    /**
     * GetAppletInfo
     *
     * This is used by nifmLaHandleNetworkRequestResult.
     *
     * @param r NifmRequest
     * @param theme_color ThemeColor
     * @param buffer Output buffer for storage data.
     * @param size Output buffer size.
     * @param applet_id AppletId
     * @param mode LibAppletMode
     * @param out_size Total data size written to the output buffer.
     *
     * @see nifmLaHandleNetworkRequestResult (switch/applets/nifm_la.h)
     * @see switchLib.runtime.devices.NifmRequest
     * @see switchLib.services.AppletId
     * @see switchLib.services.LibAppletMode
     *
     * @return ResultType
     */
    @:native("nifmRequestGetAppletInfo")
    extern public static function nifmRequestGetAppletInfo(r:Pointer<NifmRequest>, theme_color:UInt32, buffer:CppVoid, size:SizeT, applet_id:Pointer<UInt32>, mode:Pointer<UInt32>, out_size:Pointer<UInt32>):ResultType;

    /**
     * SetKeptInSleep
     *
     * Only available on [3.0.0+].
     *
     * ::NifmRequestState must be ::NifmRequestState_Unknown1.
     *
     * @param r NifmRequest
     * @param flag Flag
     *
     * @see switchLib.runtime.devices.NifmRequest
     *
     * @return ResultType
     */
    @:native("nifmRequestSetKeptInSleep")
    extern public static function nifmRequestSetKeptInSleep(r:Pointer<NifmRequest>, flag:Bool):ResultType;

    /**
     * RegisterSocketDescriptor. Only 1 socket can be registered at a time with a NifmRequest. Do
     * not use directly, use socketNifmRequestRegisterSocketDescriptor instead.
     *
     * Only available on [3.0.0+].
     *
     * ::NifmRequestState must be ::NifmRequestState_Available.
     *
     * @param r NifmRequest
     * @param sockfd Socket fd
     *
     * @see switchLib.runtime.devices.Socket.socketNifmRequestRegisterSocketDescriptor
     * @see switchLib.runtime.devices.NifmRequest
     *
     * @return ResultType
     */
    @:native("nifmRequestRegisterSocketDescriptor")
    extern public static function nifmRequestRegisterSocketDescriptor(r:Pointer<NifmRequest>, sockfd:Int):ResultType;

    /**
     * UnregisterSocketDescriptor. Do not use directly, use
     * socketNifmRequestUnregisterSocketDescriptor instead.
     *
     * Only available on [3.0.0+].
     *
     * ::NifmRequestState must be ::NifmRequestState_Available.
     *
     * @param r NifmRequest
     * @param sockfd Socket fd, must match the fd previously registered with
     * nifmRequestRegisterSocketDescriptor.
     *
     * @see switchLib.runtime.devices.Socket.socketNifmRequestUnregisterSocketDescriptor
     * @see switchLib.runtime.devices.NifmRequest
     * @see switchLib.services.Nifm.nifmRequestRegisterSocketDescriptor
     *
     * @return ResultType
     */
    @:native("nifmRequestUnregisterSocketDescriptor")
    extern public static function nifmRequestUnregisterSocketDescriptor(r:Pointer<NifmRequest>, sockfd:Int):ResultType;
}

/**
 * ClientId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmClientId")
@:structAccess
extern class NifmClientId {
    /**
     * ClientId
     */
    @:native("id")
    extern public var id:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NetworkProfileData. Converted from/to NifmSfNetworkProfileData.
 *
 * @see switchLib.services.NifmSfNetworkProfileData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmNetworkProfileData")
@:structAccess
extern class NifmNetworkProfileData {
    /**
     * NifmSfNetworkProfileData::uuid
     */
    @:native("uuid")
    extern public var uuid:Uuid;

    /**
     * NifmSfNetworkProfileData::network_name
     */
    @:native("network_name")
    extern public var network_name:RawPointer<Char>;

    /**
     * NifmSfNetworkProfileData::unk_x112
     */
    @:native("unk_x50")
    extern public var unk_x50:UInt32;

    /**
     * NifmSfNetworkProfileData::unk_x113
     */
    @:native("unk_x54")
    extern public var unk_x54:UInt32;

    /**
     * NifmSfNetworkProfileData::unk_x114
     */
    @:native("unk_x58")
    extern public var unk_x58:UInt8;

    /**
     * NifmSfNetworkProfileData::unk_x115
     */
    @:native("unk_x59")
    extern public var unk_x59:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * NifmWirelessSettingData
     *
     * @see switchLib.services.NifmWirelessSettingData
     */
    @:native("wireless_setting_data")
    extern public var wireless_setting_data:NifmWirelessSettingData;

    /**
     * NifmIpSettingData
     *
     * @see switchLib.services.NifmIpSettingData
     */
    @:native("ip_setting_data")
    extern public var ip_setting_data:NifmIpSettingData;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * WirelessSettingData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmWirelessSettingData")
@:structAccess
extern class NifmWirelessSettingData {
    /**
     * NifmSfWirelessSettingData::ssid_len
     */
    @:native("ssid_len")
    extern public var ssid_len:UInt8;

    /**
     * NifmSfWirelessSettingData::ssid
     */
    @:native("ssid")
    extern public var ssid:RawPointer<Char>;

    /**
     * NifmSfWirelessSettingData::unk_x21
     */
    @:native("unk_x22")
    extern public var unk_x22:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * NifmSfWirelessSettingData::unk_x22
     */
    @:native("unk_x24")
    extern public var unk_x24:UInt32;

    /**
     * NifmSfWirelessSettingData::unk_x23
     */
    @:native("unk_x28")
    extern public var unk_x28:UInt32;

    /**
     * NifmSfWirelessSettingData::passphrase
     */
    @:native("passphrase")
    extern public var passphrase:RawPointer<UInt8>;

    /**
     * Padding
     */
    @:native("pad2")
    extern public var pad2:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
