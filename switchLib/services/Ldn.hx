// ldn.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * Ssid
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnSsid")
@:structAccess
extern class LdnSsid {
    /**
     * Length excluding NUL-terminator, must be 0x1-0x20.
     */
    @:native("len")
    extern public var len:UInt8;

    /**
     * SSID string including NUL-terminator, str[len_field] must be 0. The chars in this string must
     * be be in the range of 0x20-0x7F, for when the Ssid is converted to a string (otherwise the
     * byte written to the string will be 0).
     */
    @:native("str")
    extern public var str:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IntentId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnIntentId")
@:structAccess
extern class LdnIntentId {
    /**
     * LocalCommunicationId. ldnCreateNetwork, ldnCreateNetworkPrivate, ldnConnect,
     * ldnConnectPrivate (also LdnScanFilter when enabled): When -1, this is overwritten with the
     * first LocalCommunicationId from the user-process NACP, if loading fails value 0 is written
     * instead. Otherwise when not -1, if NACP loading is successful, this field must match one of
     * the LocalCommunicationIds from there.
     *
     * @see switchLib.services.Ldn.ldnCreateNetwork
     * @see switchLib.services.Ldn.ldnCreateNetworkPrivate
     * @see switchLib.services.Ldn.ldnConnect
     * @see switchLib.services.Ldn.ldnConnectPrivate
     * @see switchLib.services.LdnScanFilter
     */
    @:native("local_communication_id")
    extern public var local_communication_id:Int64;

    /**
     * Reserved
     */
    @:native("reserved_x8")
    extern public var reserved_x8:RawPointer<UInt8>;

    /**
     * SceneId. Arbitrary user data, this can be used for filtering with LdnScanFilter
     * (::LdnScanFilterFlag_SceneId) for example.
     *
     * @see switchLib.services.LdnScanFilter
     */
    @:native("scene_id")
    extern public var scene_id:UInt16;

    /**
     * Reserved
     */
    @:native("reserved_xC")
    extern public var reserved_xC:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SessionId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnSessionId")
@:structAccess
extern class LdnSessionId {
    /**
     * Random. Used to generate/overwrite the ssid when needed.
     */
    @:native("random")
    extern public var random:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NetworkId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnNetworkId")
@:structAccess
extern class LdnNetworkId {
    /**
     * IntentId
     */
    @:native("intent_id")
    extern public var intent_id:LdnIntentId;

    /**
     * SessionId
     */
    @:native("session_id")
    extern public var session_id:LdnSessionId;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * CommonNetworkInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnCommonNetworkInfo")
@:structAccess
extern class LdnCommonNetworkInfo {
    /**
     * LdnMacAddress
     *
     * @see switchLib.services.LdnMacAddress
     */
    @:native("bssid")
    extern public var bssid:LdnMacAddress;

    /**
     * LdnSsid
     *
     * @see switchLib.services.LdnSsid
     */
    @:native("ssid")
    extern public var ssid:LdnSsid;

    /**
     * Channel
     */
    @:native("channel")
    extern public var channel:Int16;

    /**
     * LinkLevel
     */
    @:native("link_level")
    extern public var link_level:Int8;

    /**
     * NetworkType
     */
    @:native("network_type")
    extern public var network_type:UInt8;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NodeInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnNodeInfo")
@:structAccess
extern class LdnNodeInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LdnServiceType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnServiceType")
extern class LdnServiceType {
    /**
     * Initializes ldn:u.
     */
    @:native("LdnServiceType_User")
    extern public static var LdnServiceType_User(default, never):Int;

    /**
     * Initializes ldn:s.
     */
    @:native("LdnServiceType_System")
    extern public static var LdnServiceType_System(default, never):Int;
}

/**
 * State loaded by ldnmGetStateForMonitor / ldnGetState.
 *
 * @see ldnmGetStateForMonitor (switch/services/ldn.h)
 * @see switchLib.services.Ldn.ldnGetState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnState")
extern class LdnState {
    /**
     * None
     */
    @:native("LdnState_None")
    extern public static var LdnState_None(default, never):Int;

    /**
     * Initialized
     */
    @:native("LdnState_Initialized")
    extern public static var LdnState_Initialized(default, never):Int;

    /**
     * AccessPoint (ldnOpenAccessPoint)
     *
     * @see switchLib.services.Ldn.ldnOpenAccessPoint
     */
    @:native("LdnState_AccessPoint")
    extern public static var LdnState_AccessPoint(default, never):Int;

    /**
     * AccessPointCreated (ldnCreateNetwork / ldnCreateNetworkPrivate)
     *
     * @see switchLib.services.Ldn.ldnCreateNetwork
     * @see switchLib.services.Ldn.ldnCreateNetworkPrivate
     */
    @:native("LdnState_AccessPointCreated")
    extern public static var LdnState_AccessPointCreated(default, never):Int;

    /**
     * Station (ldnOpenStation)
     *
     * @see switchLib.services.Ldn.ldnOpenStation
     */
    @:native("LdnState_Station")
    extern public static var LdnState_Station(default, never):Int;

    /**
     * StationConnected (ldnConnect / ldnConnectPrivate)
     *
     * @see switchLib.services.Ldn.ldnConnect
     * @see switchLib.services.Ldn.ldnConnectPrivate
     */
    @:native("LdnState_StationConnected")
    extern public static var LdnState_StationConnected(default, never):Int;

    /**
     * Error
     */
    @:native("LdnState_Error")
    extern public static var LdnState_Error(default, never):Int;
}

/**
 * DisconnectReason loaded by ldnGetDisconnectReason.
 *
 * @see switchLib.services.Ldn.ldnGetDisconnectReason
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnDisconnectReason")
extern class LdnDisconnectReason {
    /**
     * None
     */
    @:native("LdnDisconnectReason_None")
    extern public static var LdnDisconnectReason_None(default, never):Int;

    /**
     * DisconnectedByUser
     */
    @:native("LdnDisconnectReason_DisconnectedByUser")
    extern public static var LdnDisconnectReason_DisconnectedByUser(default, never):Int;

    /**
     * DisconnectedBySystem
     */
    @:native("LdnDisconnectReason_DisconnectedBySystem")
    extern public static var LdnDisconnectReason_DisconnectedBySystem(default, never):Int;

    /**
     * DestroyedByUser
     */
    @:native("LdnDisconnectReason_DestroyedByUser")
    extern public static var LdnDisconnectReason_DestroyedByUser(default, never):Int;

    /**
     * DestroyedBySystem
     */
    @:native("LdnDisconnectReason_DestroyedBySystem")
    extern public static var LdnDisconnectReason_DestroyedBySystem(default, never):Int;

    /**
     * Rejected
     */
    @:native("LdnDisconnectReason_Rejected")
    extern public static var LdnDisconnectReason_Rejected(default, never):Int;

    /**
     * SignalLost
     */
    @:native("LdnDisconnectReason_SignalLost")
    extern public static var LdnDisconnectReason_SignalLost(default, never):Int;
}

/**
 * ScanFilterFlag
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnScanFilterFlag")
extern class LdnScanFilterFlag {
    /**
     * Enables using LdnScanFilter::network_id LdnIntentId::local_communication_id.
     */
    @:native("LdnScanFilterFlag_LocalCommunicationId")
    extern public static var LdnScanFilterFlag_LocalCommunicationId(default, never):Int;

    /**
     * Enables using LdnScanFilter::network_id session_id.
     */
    @:native("LdnScanFilterFlag_SessionId")
    extern public static var LdnScanFilterFlag_SessionId(default, never):Int;

    /**
     * Enables using LdnScanFilter::network_type.
     */
    @:native("LdnScanFilterFlag_NetworkType")
    extern public static var LdnScanFilterFlag_NetworkType(default, never):Int;

    /**
     * Enables using LdnScanFilter::bssid. Only available with ldnScanPrivate.
     *
     * @see switchLib.services.Ldn.ldnScanPrivate
     */
    @:native("LdnScanFilterFlag_Bssid")
    extern public static var LdnScanFilterFlag_Bssid(default, never):Int;

    /**
     * Enables using LdnScanFilter::ssid.
     */
    @:native("LdnScanFilterFlag_Ssid")
    extern public static var LdnScanFilterFlag_Ssid(default, never):Int;

    /**
     * Enables using LdnScanFilter::network_id LdnIntentId::scene_id.
     */
    @:native("LdnScanFilterFlag_SceneId")
    extern public static var LdnScanFilterFlag_SceneId(default, never):Int;

    /**
     * Enables using LdnScanFilter::network_id intent_id.
     */
    @:native("LdnScanFilterFlag_IntentId")
    extern public static var LdnScanFilterFlag_IntentId(default, never):Int;

    /**
     * Enables using LdnScanFilter::network_id.
     */
    @:native("LdnScanFilterFlag_NetworkId")
    extern public static var LdnScanFilterFlag_NetworkId(default, never):Int;
}

/**
 * AcceptPolicy
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnAcceptPolicy")
extern class LdnAcceptPolicy {
    /**
     * AlwaysAccept
     */
    @:native("LdnAcceptPolicy_AlwaysAccept")
    extern public static var LdnAcceptPolicy_AlwaysAccept(default, never):Int;

    /**
     * AlwaysReject
     */
    @:native("LdnAcceptPolicy_AlwaysReject")
    extern public static var LdnAcceptPolicy_AlwaysReject(default, never):Int;

    /**
     * BlackList, addresses in the list (ldnAddAcceptFilterEntry) are not allowed.
     *
     * @see switchLib.services.Ldn.ldnAddAcceptFilterEntry
     */
    @:native("LdnAcceptPolicy_BlackList")
    extern public static var LdnAcceptPolicy_BlackList(default, never):Int;

    /**
     * WhiteList, only addresses in the list (ldnAddAcceptFilterEntry) are allowed.
     *
     * @see switchLib.services.Ldn.ldnAddAcceptFilterEntry
     */
    @:native("LdnAcceptPolicy_WhiteList")
    extern public static var LdnAcceptPolicy_WhiteList(default, never):Int;
}

/**
 * SecurityMode. LdnSecurityMode_Product can be used as the default value. The ldn cmds which use an
 * input SecurityMode normally overwrite the SecurityMode.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnSecurityMode")
extern class LdnSecurityMode {
    /**
     * Any
     */
    @:native("LdnSecurityMode_Any")
    extern public static var LdnSecurityMode_Any(default, never):Int;

    /**
     * Product
     */
    @:native("LdnSecurityMode_Product")
    extern public static var LdnSecurityMode_Product(default, never):Int;

    /**
     * Debug
     */
    @:native("LdnSecurityMode_Debug")
    extern public static var LdnSecurityMode_Debug(default, never):Int;

    /**
     * SystemDebug
     */
    @:native("LdnSecurityMode_SystemDebug")
    extern public static var LdnSecurityMode_SystemDebug(default, never):Int;
}

/**
 * OperationMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnOperationMode")
extern class LdnOperationMode {
    /**
     * Stable
     */
    @:native("LdnOperationMode_Stable")
    extern public static var LdnOperationMode_Stable(default, never):Int;

    /**
     * HighSpeed
     */
    @:native("LdnOperationMode_HighSpeed")
    extern public static var LdnOperationMode_HighSpeed(default, never):Int;
}

/**
 * WirelessControllerRestriction
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnWirelessControllerRestriction")
extern class LdnWirelessControllerRestriction {
    /**
     * Disabled
     */
    @:native("LdnWirelessControllerRestriction_Disabled")
    extern public static var LdnWirelessControllerRestriction_Disabled(default, never):Int;

    /**
     * Enabled
     */
    @:native("LdnWirelessControllerRestriction_Enabled")
    extern public static var LdnWirelessControllerRestriction_Enabled(default, never):Int;
}

/**
 * Protocol
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnProtocol")
extern class LdnProtocol {
    /**
     * NX (default)
     */
    @:native("LdnProtocol_NX")
    extern public static var LdnProtocol_NX(default, never):Int;

    /**
     * (NXAndOunce?)
     */
    @:native("LdnProtocol_Unknown3")
    extern public static var LdnProtocol_Unknown3(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Ldn {
    /**
     * Initialize ldn:m.
     *
     * @return ResultType
     */
    @:native("ldnmInitialize")
    extern public static function ldnmInitialize():ResultType;

    /**
     * Exit ldn:m.
     */
    @:native("ldnmExit")
    extern public static function ldnmExit():Void;

    /**
     * Gets the Service object for IMonitorService.
     *
     * @return Pointer<Service>
     */
    @:native("ldnmGetServiceSession_MonitorService")
    extern public static function ldnmGetServiceSession_MonitorService():Pointer<Service>;

    /**
     * GetState
     *
     * @param out LdnState
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnmGetState")
    extern public static function ldnmGetState(out:Pointer<LdnState>):ResultType;

    /**
     * GetNetworkInfo
     *
     * @param out LdnNetworkInfo
     *
     * @see switchLib.services.LdnNetworkInfo
     *
     * @return ResultType
     */
    @:native("ldnmGetNetworkInfo")
    extern public static function ldnmGetNetworkInfo(out:Pointer<LdnNetworkInfo>):ResultType;

    /**
     * GetIpv4Address
     *
     * @param addr LdnIpv4Address
     * @param mask LdnSubnetMask
     *
     * @see switchLib.services.LdnIpv4Address
     * @see switchLib.services.LdnSubnetMask
     *
     * @return ResultType
     */
    @:native("ldnmGetIpv4Address")
    extern public static function ldnmGetIpv4Address(addr:Pointer<LdnIpv4Address>, mask:Pointer<LdnSubnetMask>):ResultType;

    /**
     * GetSecurityParameter
     *
     * Not exposed by official sw.
     *
     * @param out LdnSecurityParameter
     *
     * @see switchLib.services.LdnSecurityParameter
     *
     * @return ResultType
     */
    @:native("ldnmGetSecurityParameter")
    extern public static function ldnmGetSecurityParameter(out:Pointer<LdnSecurityParameter>):ResultType;

    /**
     * GetNetworkConfig
     *
     * Not exposed by official sw.
     *
     * @param out LdnNetworkConfig
     *
     * @see switchLib.services.LdnNetworkConfig
     *
     * @return ResultType
     */
    @:native("ldnmGetNetworkConfig")
    extern public static function ldnmGetNetworkConfig(out:Pointer<LdnNetworkConfig>):ResultType;

    /**
     * Initialize ldn.
     * The priority is only used with ::LdnServiceType_System on [19.0.0+]. To optionally set this,
     * define "s32 __nx_ldn_priority". The priority must be LDN_PRIORITY_SYSTEM (default) or
     * LDN_PRIORITY_USER.
     *
     * @param service_type
     *
     * @see LDN_PRIORITY_SYSTEM (switch/services/ldn.h)
     * @see LDN_PRIORITY_USER (switch/services/ldn.h)
     *
     * @return ResultType
     */
    @:native("ldnInitialize")
    extern public static function ldnInitialize(service_type:Int):ResultType;

    /**
     * Exit ldn.
     */
    @:native("ldnExit")
    extern public static function ldnExit():Void;

    /**
     * Gets the Service object for IUserLocalCommunicationService/ISystemLocalCommunicationService.
     *
     * @return Pointer<Service>
     */
    @:native("ldnGetServiceSession_LocalCommunicationService")
    extern public static function ldnGetServiceSession_LocalCommunicationService():Pointer<Service>;

    /**
     * Gets the Service object for IClientProcessMonitor, only valid with [18.0.0+].
     *
     * @return Pointer<Service>
     */
    @:native("ldnGetServiceSession_IClientProcessMonitor")
    extern public static function ldnGetServiceSession_IClientProcessMonitor():Pointer<Service>;

    /**
     * GetState
     *
     * @param out LdnState
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnGetState")
    extern public static function ldnGetState(out:Pointer<LdnState>):ResultType;

    /**
     * GetNetworkInfo
     *
     * @param out LdnNetworkInfo
     *
     * @see switchLib.services.LdnNetworkInfo
     *
     * @return ResultType
     */
    @:native("ldnGetNetworkInfo")
    extern public static function ldnGetNetworkInfo(out:Pointer<LdnNetworkInfo>):ResultType;

    /**
     * GetIpv4Address
     *
     * @param addr LdnIpv4Address
     * @param mask LdnSubnetMask
     *
     * @see switchLib.services.LdnIpv4Address
     * @see switchLib.services.LdnSubnetMask
     *
     * @return ResultType
     */
    @:native("ldnGetIpv4Address")
    extern public static function ldnGetIpv4Address(addr:Pointer<LdnIpv4Address>, mask:Pointer<LdnSubnetMask>):ResultType;

    /**
     * GetDisconnectReason
     *
     * @param out LdnDisconnectReason
     *
     * @see switchLib.services.LdnDisconnectReason
     *
     * @return ResultType
     */
    @:native("ldnGetDisconnectReason")
    extern public static function ldnGetDisconnectReason(out:Pointer<LdnDisconnectReason>):ResultType;

    /**
     * GetSecurityParameter
     *
     * @param out LdnSecurityParameter
     *
     * @see switchLib.services.LdnSecurityParameter
     *
     * @return ResultType
     */
    @:native("ldnGetSecurityParameter")
    extern public static function ldnGetSecurityParameter(out:Pointer<LdnSecurityParameter>):ResultType;

    /**
     * GetNetworkConfig
     *
     * @param out LdnNetworkConfig
     *
     * @see switchLib.services.LdnNetworkConfig
     *
     * @return ResultType
     */
    @:native("ldnGetNetworkConfig")
    extern public static function ldnGetNetworkConfig(out:Pointer<LdnNetworkConfig>):ResultType;

    /**
     * GetStateChangeEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * This is signaled when the data returned by ldnGetNetworkInfo / ldnGetNetworkInfoLatestUpdate
     * is updated.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @see switchLib.services.Ldn.ldnGetNetworkInfo
     * @see ldnGetNetworkInfoLatestUpdate (switch/services/ldn.h)
     *
     * @return ResultType
     */
    @:native("ldnGetStateChangeEvent")
    extern public static function ldnGetStateChangeEvent(out_event:Pointer<Event>):ResultType;

    /**
     * GetNetworkInfoAndHistory
     *
     * @param network_info LdnNetworkInfo
     * @param nodes Output array of LdnNodeLatestUpdate.
     * @param count Size of the nodes array in entries, must be 8.
     *
     * @see switchLib.services.LdnNetworkInfo
     * @see switchLib.services.LdnNodeLatestUpdate
     *
     * @return ResultType
     */
    @:native("ldnGetNetworkInfoAndHistory")
    extern public static function ldnGetNetworkInfoAndHistory(network_info:Pointer<LdnNetworkInfo>, nodes:Pointer<LdnNodeLatestUpdate>, count:Int32):ResultType;

    /**
     * Scan
     *
     * LdnState must be ::LdnState_AccessPointCreated, ::LdnState_Station, or
     * ::LdnState_StationConnected.
     *
     * This is the same as ldnScanPrivate (minus the masking for LdnScanFilter::flags), except this
     * has the same channel-override functionality as ldnCreateNetwork.
     *
     * @param channel Channel, value 0 can be used for this.
     * @param filter LdnScanFilter
     * @param network_info Output array of LdnNetworkInfo.
     * @param count Size of the network_info array in entries. Must be at least 1, this is clamped
     * to a maximum of 0x18 internally.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.Ldn.ldnScanPrivate
     * @see switchLib.services.Ldn.ldnCreateNetwork
     * @see switchLib.services.LdnScanFilter
     * @see switchLib.services.LdnNetworkInfo
     *
     * @return ResultType
     */
    @:native("ldnScan")
    extern public static function ldnScan(channel:Int32, filter:ConstPointer<LdnScanFilter>, network_info:Pointer<LdnNetworkInfo>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * ScanPrivate
     *
     * LdnState must be ::LdnState_AccessPointCreated, ::LdnState_Station, or
     * ::LdnState_StationConnected.
     *
     * See ldnScan.
     *
     * @param channel Channel, value 0 can be used for this.
     * @param filter LdnScanFilter
     * @param network_info Output array of LdnNetworkInfo.
     * @param count Size of the network_info array in entries. Must be at least 1, this is clamped
     * to a maximum of 0x18 internally.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.Ldn.ldnScan
     * @see switchLib.services.LdnScanFilter
     * @see switchLib.services.LdnNetworkInfo
     *
     * @return ResultType
     */
    @:native("ldnScanPrivate")
    extern public static function ldnScanPrivate(channel:Int32, filter:ConstPointer<LdnScanFilter>, network_info:Pointer<LdnNetworkInfo>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * SetWirelessControllerRestriction
     *
     * Only available on [5.0.0+].
     *
     * LdnState must be ::LdnState_Initialized.
     *
     * @param restriction LdnWirelessControllerRestriction
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.LdnWirelessControllerRestriction
     *
     * @return ResultType
     */
    @:native("ldnSetWirelessControllerRestriction")
    extern public static function ldnSetWirelessControllerRestriction(restriction:Int):ResultType;

    /**
     * SetProtocol
     *
     * This is only usable with [20.0.0+] (with [18.0.0-19-0.1] this is available but not usable).
     *
     * LdnState must be ::LdnState_Initialized. If a non-default Protocol is wanted, use this after
     * ldnInitialize.
     *
     * This is used by ldnInitialize with LdnProtocol_NX on [20.0.0+].
     *
     * @param protocol LdnProtocol
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.Ldn.ldnInitialize
     * @see switchLib.services.LdnProtocol
     *
     * @return ResultType
     */
    @:native("ldnSetProtocol")
    extern public static function ldnSetProtocol(protocol:Int):ResultType;

    /**
     * OpenAccessPoint
     *
     * LdnState must be ::LdnState_Initialized, this eventually sets the State to
     * ::LdnState_AccessPoint.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnOpenAccessPoint")
    extern public static function ldnOpenAccessPoint():ResultType;

    /**
     * CloseAccessPoint
     *
     * LdnState must be ::LdnState_AccessPoint or ::LdnState_AccessPointCreated, this eventually
     * sets the State to ::LdnState_Initialized.
     *
     * Used automatically internally by ldnExit if needed.
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.Ldn.ldnExit
     *
     * @return ResultType
     */
    @:native("ldnCloseAccessPoint")
    extern public static function ldnCloseAccessPoint():ResultType;

    /**
     * CreateNetwork
     *
     * LdnState must be ::LdnState_AccessPoint, this eventually sets the State to
     * ::LdnState_AccessPointCreated.
     *
     * @param sec_config LdnSecurityConfig
     * @param user_config LdnUserConfig
     * @param network_config LdnNetworkConfig
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.LdnSecurityConfig
     * @see switchLib.services.LdnUserConfig
     * @see switchLib.services.LdnNetworkConfig
     *
     * @return ResultType
     */
    @:native("ldnCreateNetwork")
    extern public static function ldnCreateNetwork(sec_config:ConstPointer<LdnSecurityConfig>, user_config:ConstPointer<LdnUserConfig>, network_config:ConstPointer<LdnNetworkConfig>):ResultType;

    /**
     * CreateNetworkPrivate
     *
     * LdnState must be ::LdnState_AccessPoint, this eventually sets the State to
     * ::LdnState_AccessPointCreated.
     *
     * This is the same as ldnCreateNetwork besides the additional user-specified params, and with
     * this cmd LdnNetworkConfig::channel is not overwritten (unlike ldnCreateNetwork).
     *
     * @param sec_config LdnSecurityConfig
     * @param sec_param LdnSecurityParameter
     * @param user_config LdnUserConfig
     * @param network_config LdnNetworkConfig
     * @param addrs Input array of LdnAddressEntry. This can be NULL.
     * @param count Size of the addrs array in entries. This must be <=8. This can be 0, in which
     * case the network will be non-Private like ldnCreateNetwork.
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.Ldn.ldnCreateNetwork
     * @see switchLib.services.LdnSecurityConfig
     * @see switchLib.services.LdnSecurityParameter
     * @see switchLib.services.LdnUserConfig
     * @see switchLib.services.LdnNetworkConfig
     * @see switchLib.services.LdnAddressEntry
     *
     * @return ResultType
     */
    @:native("ldnCreateNetworkPrivate")
    extern public static function ldnCreateNetworkPrivate(sec_config:ConstPointer<LdnSecurityConfig>, sec_param:ConstPointer<LdnSecurityParameter>, user_config:ConstPointer<LdnUserConfig>, network_config:ConstPointer<LdnNetworkConfig>, addrs:ConstPointer<LdnAddressEntry>, count:Int32):ResultType;

    /**
     * DestroyNetwork
     *
     * LdnState must be ::LdnState_AccessPointCreated, this eventually sets the State to
     * ::LdnState_AccessPoint.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnDestroyNetwork")
    extern public static function ldnDestroyNetwork():ResultType;

    /**
     * Reject
     *
     * LdnState must be ::LdnState_AccessPointCreated.
     *
     * @param addr LdnIpv4Address
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.LdnIpv4Address
     *
     * @return ResultType
     */
    @:native("ldnReject")
    extern public static function ldnReject(addr:LdnIpv4Address):ResultType;

    /**
     * SetAdvertiseData
     *
     * An empty buffer (buffer=NULL/size=0) can be used to reset the AdvertiseData size in state to
     * zero.
     *
     * LdnState must be ::LdnState_AccessPoint or ::LdnState_AccessPointCreated.
     *
     * @param buffer Input buffer containing arbitrary user data.
     * @param size Input buffer size, must be <=0x180.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnSetAdvertiseData")
    extern public static function ldnSetAdvertiseData(buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * SetStationAcceptPolicy
     *
     * LdnState must be ::LdnState_AccessPoint or ::LdnState_AccessPointCreated.
     *
     * @param policy LdnAcceptPolicy
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.LdnAcceptPolicy
     *
     * @return ResultType
     */
    @:native("ldnSetStationAcceptPolicy")
    extern public static function ldnSetStationAcceptPolicy(policy:Int):ResultType;

    /**
     * AddAcceptFilterEntry
     *
     * LdnState must be ::LdnState_AccessPoint or ::LdnState_AccessPointCreated.
     *
     * See LdnAcceptPolicy.
     *
     * @param addr LdnMacAddress. If you want, you can also pass LdnNodeInfo::mac_addr for this.
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.LdnAcceptPolicy
     * @see switchLib.services.LdnMacAddress
     *
     * @return ResultType
     */
    @:native("ldnAddAcceptFilterEntry")
    extern public static function ldnAddAcceptFilterEntry(addr:LdnMacAddress):ResultType;

    /**
     * ClearAcceptFilter
     *
     * LdnState must be ::LdnState_AccessPoint or ::LdnState_AccessPointCreated.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnClearAcceptFilter")
    extern public static function ldnClearAcceptFilter():ResultType;

    /**
     * OpenStation
     *
     * LdnState must be ::LdnState_Initialized, this eventually sets the State to
     * ::LdnState_Station.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnOpenStation")
    extern public static function ldnOpenStation():ResultType;

    /**
     * CloseStation
     *
     * LdnState must be ::LdnState_Station or ::LdnState_StationConnected, this eventually sets the
     * State to ::LdnState_Initialized.
     *
     * Used automatically internally by ldnExit if needed.
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.Ldn.ldnExit
     *
     * @return ResultType
     */
    @:native("ldnCloseStation")
    extern public static function ldnCloseStation():ResultType;

    /**
     * Connect
     *
     * LdnState must be ::LdnState_Station, this eventually sets the State to
     * ::LdnState_StationConnected.
     *
     * This is identical to ldnConnectPrivate besides the used params, the code overwriting
     * LdnSecurityConfig::type also differs.
     *
     * @param sec_config LdnSecurityConfig
     * @param user_config LdnUserConfig
     * @param version LocalCommunicationVersion, this must be 0x0-0x7FFF.
     * @param option ConnectOption bitmask, must be <=0x1. You can use value 0 for example here.
     * @param network_info LdnNetworkInfo
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.Ldn.ldnConnectPrivate
     * @see switchLib.services.LdnSecurityConfig
     * @see switchLib.services.LdnUserConfig
     * @see switchLib.services.LdnNetworkInfo
     *
     * @return ResultType
     */
    @:native("ldnConnect")
    extern public static function ldnConnect(sec_config:ConstPointer<LdnSecurityConfig>, user_config:ConstPointer<LdnUserConfig>, version:Int32, option:UInt32, network_info:ConstPointer<LdnNetworkInfo>):ResultType;

    /**
     * ConnectPrivate
     *
     * LdnState must be ::LdnState_Station, this eventually sets the State to
     * ::LdnState_StationConnected.
     *
     * See ldnConnect.
     *
     * @param sec_config LdnSecurityConfig
     * @param sec_param LdnSecurityParameter
     * @param user_config LdnUserConfig
     * @param version LocalCommunicationVersion, this must be 0x0-0x7FFF.
     * @param option ConnectOption bitmask, must be <=0x1. You can use value 0 for example here.
     * @param network_config LdnNetworkConfig
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.Ldn.ldnConnect
     * @see switchLib.services.LdnSecurityConfig
     * @see switchLib.services.LdnSecurityParameter
     * @see switchLib.services.LdnUserConfig
     * @see switchLib.services.LdnNetworkConfig
     *
     * @return ResultType
     */
    @:native("ldnConnectPrivate")
    extern public static function ldnConnectPrivate(sec_config:ConstPointer<LdnSecurityConfig>, sec_param:ConstPointer<LdnSecurityParameter>, user_config:ConstPointer<LdnUserConfig>, version:Int32, option:UInt32, network_config:ConstPointer<LdnNetworkConfig>):ResultType;

    /**
     * Disconnect
     *
     * LdnState must be ::LdnState_StationConnected, this eventually sets the State to
     * ::LdnState_Station.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnDisconnect")
    extern public static function ldnDisconnect():ResultType;

    /**
     * SetOperationMode
     *
     * With ::LdnServiceType_System this is only available on [4.0.0+].
     *
     * With ::LdnServiceType_User this is only available on [19.0.0+].
     *
     * LdnState must be ::LdnState_Initialized.
     *
     * @param mode LdnOperationMode
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.LdnOperationMode
     *
     * @return ResultType
     */
    @:native("ldnSetOperationMode")
    extern public static function ldnSetOperationMode(mode:Int):ResultType;

    /**
     * EnableActionFrame
     *
     * Only available on [18.0.0+].
     *
     * LdnState must be ::LdnState_Initialized.
     *
     * @param settings LdnActionFrameSettings
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.LdnActionFrameSettings
     *
     * @return ResultType
     */
    @:native("ldnEnableActionFrame")
    extern public static function ldnEnableActionFrame(settings:ConstPointer<LdnActionFrameSettings>):ResultType;

    /**
     * DisableActionFrame
     *
     * Only available on [18.0.0+].
     *
     * LdnState must be ::LdnState_Initialized.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnDisableActionFrame")
    extern public static function ldnDisableActionFrame():ResultType;

    /**
     * SendActionFrame
     *
     * Only available on [18.0.0+].
     *
     * LdnState must be ::LdnState_AccessPointCreated / ::LdnState_Station.
     *
     * @param data Data buffer.
     * @param size Data buffer size.
     * @param destination Destination LdnMacAddress.
     * @param bssid Bssid LdnMacAddress.
     * @param channel Channel, must be non-zero.
     * @param flags MessageFlag bit0 clear = block until the data can be sent, set = return error
     * when the data can't be sent.
     *
     * @see switchLib.services.LdnState
     * @see switchLib.services.LdnMacAddress
     *
     * @return ResultType
     */
    @:native("ldnSendActionFrame")
    extern public static function ldnSendActionFrame(data:ConstPointer<CppVoid>, size:SizeT, destination:LdnMacAddress, bssid:LdnMacAddress, channel:Int16, flags:UInt32):ResultType;

    /**
     * RecvActionFrame
     *
     * Only available on [18.0.0+].
     *
     * ldnEnableActionFrame must be used prior to this.
     *
     * @param data Output data buffer.
     * @param size Max size of the data buffer.
     * @param addr0 First LdnMacAddress.
     * @param addr1 Second LdnMacAddress.
     * @param channel Channel
     * @param out_size Output size.
     * @param link_level LinkLevel
     * @param flags MessageFlag bit0 clear = block until data is available, set = return error when
     * data is not available.
     *
     * @see switchLib.services.Ldn.ldnEnableActionFrame
     * @see switchLib.services.LdnMacAddress
     *
     * @return ResultType
     */
    @:native("ldnRecvActionFrame")
    extern public static function ldnRecvActionFrame(data:CppVoid, size:SizeT, addr0:Pointer<LdnMacAddress>, addr1:Pointer<LdnMacAddress>, channel:Pointer<Int16>, out_size:Pointer<UInt32>, link_level:Pointer<Int32>, flags:UInt32):ResultType;

    /**
     * SetHomeChannel
     *
     * Only available on [18.0.0+].
     *
     * LdnState must be ::LdnState_Station.
     *
     * @param channel Channel, must be non-zero.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnSetHomeChannel")
    extern public static function ldnSetHomeChannel(channel:Int16):ResultType;

    /**
     * SetTxPower
     *
     * Only available on [18.0.0+].
     *
     * LdnState must be ::LdnState_AccessPoint* / ::LdnState_Station*.
     *
     * @param power Power, must be 0x0..0xFF.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnSetTxPower")
    extern public static function ldnSetTxPower(power:Int16):ResultType;

    /**
     * ResetTxPower
     *
     * Only available on [18.0.0+].
     *
     * LdnState must be ::LdnState_AccessPoint* / ::LdnState_Station*.
     *
     * @see switchLib.services.LdnState
     *
     * @return ResultType
     */
    @:native("ldnResetTxPower")
    extern public static function ldnResetTxPower():ResultType;
}

/**
 * ActionFrameSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnActionFrameSettings")
@:structAccess
extern class LdnActionFrameSettings {
    /**
     * LocalCommunicationId (Same handling as LdnIntentId::local_communication_id)
     */
    @:native("local_communication_id")
    extern public var local_communication_id:Int64;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * LdnSecurityMode (Must be ::LdnSecurityMode_Product or ::LdnSecurityMode_Debug, internally
     * this is overriden)
     *
     * @see switchLib.services.LdnSecurityMode
     */
    @:native("security_mode")
    extern public var security_mode:UInt16;

    /**
     * PassphraseSize (Must be 0x10-0x40)
     */
    @:native("passphrase_size")
    extern public var passphrase_size:UInt16;

    /**
     * Passphrase
     */
    @:native("passphrase")
    extern public var passphrase:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AddressEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnAddressEntry")
@:structAccess
extern class LdnAddressEntry {
    /**
     * LdnIpv4Address
     *
     * @see switchLib.services.LdnIpv4Address
     */
    @:native("ip_addr")
    extern public var ip_addr:LdnIpv4Address;

    /**
     * LdnMacAddress
     *
     * @see switchLib.services.LdnMacAddress
     */
    @:native("mac_addr")
    extern public var mac_addr:LdnMacAddress;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Ipv4Address. This is essentially the same as struct in_addr - hence this can be used with
 * standard sockets (byteswap required).
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnIpv4Address")
@:structAccess
extern class LdnIpv4Address {
    /**
     * Address
     */
    @:native("addr")
    extern public var addr:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MacAddress
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnMacAddress")
@:structAccess
extern class LdnMacAddress {
    /**
     * Address
     */
    @:native("addr")
    extern public var addr:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NetworkConfig. The input struct is copied to a tmp struct, which is then used with the cmd
 * (ldnCreateNetwork, ldnCreateNetworkPrivate, ldnConnectPrivate).
 *
 * @see switchLib.services.Ldn.ldnCreateNetwork
 * @see switchLib.services.Ldn.ldnCreateNetworkPrivate
 * @see switchLib.services.Ldn.ldnConnectPrivate
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnNetworkConfig")
@:structAccess
extern class LdnNetworkConfig {
    /**
     * IntentId
     */
    @:native("intent_id")
    extern public var intent_id:LdnIntentId;

    /**
     * LdnCommonNetworkInfo::channel. Channel, can be zero. Overwritten internally by
     * ldnCreateNetwork.
     *
     * @see switchLib.services.Ldn.ldnCreateNetwork
     */
    @:native("channel")
    extern public var channel:Int16;

    /**
     * LdnNetworkInfo::node_count_max. ldnCreateNetwork / ldnCreateNetworkPrivate: Must be 0x1-0x8.
     *
     * @see switchLib.services.Ldn.ldnCreateNetwork
     * @see switchLib.services.Ldn.ldnCreateNetworkPrivate
     */
    @:native("node_count_max")
    extern public var node_count_max:Int8;

    /**
     * Cleared to zero for the tmp struct.
     */
    @:native("reserved_x13")
    extern public var reserved_x13:UInt8;

    /**
     * LdnNodeInfo::local_communication_version, for the first entry in LdnNetworkInfo::nodes. Must
     * not be negative.
     */
    @:native("local_communication_version")
    extern public var local_communication_version:Int16;

    /**
     * Cleared to zero for the tmp struct.
     */
    @:native("reserved_x16")
    extern public var reserved_x16:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NetworkInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnNetworkInfo")
@:structAccess
extern class LdnNetworkInfo {
    /**
     * NetworkId
     */
    @:native("network_id")
    extern public var network_id:LdnNetworkId;

    /**
     * CommonNetworkInfo
     */
    @:native("common")
    extern public var common:LdnCommonNetworkInfo;

    /**
     * LdnSecurityParameter::server_random
     */
    @:native("server_random")
    extern public var server_random:RawPointer<UInt8>;

    /**
     * LdnSecurityConfig::security_mode
     */
    @:native("security_mode")
    extern public var security_mode:UInt16;

    /**
     * LdnAcceptPolicy
     *
     * @see switchLib.services.LdnAcceptPolicy
     */
    @:native("station_accept_policy")
    extern public var station_accept_policy:UInt8;

    /**
     * Version
     */
    @:native("version")
    extern public var version:UInt8;

    /**
     * Reserved
     */
    @:native("reserved_x14")
    extern public var reserved_x14:RawPointer<UInt8>;

    /**
     * NodeCountMax
     */
    @:native("node_count_max")
    extern public var node_count_max:Int8;

    /**
     * NodeCount, number of set entries in nodes.
     */
    @:native("node_count")
    extern public var node_count:UInt8;

    /**
     * Array of LdnNodeInfo, starting with the AccessPoint node.
     *
     * @see switchLib.services.LdnNodeInfo
     */
    @:native("nodes")
    extern public var nodes:RawPointer<LdnNodeInfo>;

    /**
     * Reserved
     */
    @:native("reserved_x218")
    extern public var reserved_x218:RawPointer<UInt8>;

    /**
     * AdvertiseDataSize (ldnSetAdvertiseData)
     *
     * @see switchLib.services.Ldn.ldnSetAdvertiseData
     */
    @:native("advertise_data_size")
    extern public var advertise_data_size:UInt16;

    /**
     * AdvertiseData (ldnSetAdvertiseData)
     *
     * @see switchLib.services.Ldn.ldnSetAdvertiseData
     */
    @:native("advertise_data")
    extern public var advertise_data:RawPointer<UInt8>;

    /**
     * Reserved
     */
    @:native("reserved_x39C")
    extern public var reserved_x39C:RawPointer<UInt8>;

    /**
     * Reserved
     */
    @:native("reserved_x428")
    extern public var reserved_x428:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NodeLatestUpdate
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnNodeLatestUpdate")
@:structAccess
extern class LdnNodeLatestUpdate {
    /**
     * StateChange. The field in state is reset to zero by ldnGetNetworkInfoLatestUpdate after
     * loading it.
     *
     * @see ldnGetNetworkInfoLatestUpdate (switch/services/ldn.h)
     */
    @:native("state_change")
    extern public var state_change:UInt8;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ScanFilter. ldnScan / ldnScanPrivate will only return the LdnNetworkInfo when validating the
 * LdnNetworkInfo with LdnScanFilter was sucessful, with the fields enabled by LdnScanFilterFlag.
 *
 * @see switchLib.services.Ldn.ldnScan
 * @see switchLib.services.Ldn.ldnScanPrivate
 * @see switchLib.services.LdnNetworkInfo
 * @see switchLib.services.LdnScanFilterFlag
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnScanFilter")
@:structAccess
extern class LdnScanFilter {
    /**
     * NetworkId
     */
    @:native("network_id")
    extern public var network_id:LdnNetworkId;

    /**
     * NetworkType (::LdnScanFilterFlag_NetworkType)
     */
    @:native("network_type")
    extern public var network_type:UInt32;

    /**
     * Bssid (::LdnScanFilterFlag_Bssid)
     */
    @:native("bssid")
    extern public var bssid:LdnMacAddress;

    /**
     * Ssid (::LdnScanFilterFlag_Ssid)
     */
    @:native("ssid")
    extern public var ssid:LdnSsid;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * Bitmask for LdnScanFilterFlag.
     *
     * @see switchLib.services.LdnScanFilterFlag
     */
    @:native("flags")
    extern public var flags:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SecurityConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnSecurityConfig")
@:structAccess
extern class LdnSecurityConfig {
    /**
     * LdnSecurityMode Overwritten by ldnCreateNetwork, ldnCreateNetworkPrivate, ldnConnect,
     * ldnConnectPrivate.
     *
     * @see switchLib.services.LdnSecurityMode
     * @see switchLib.services.Ldn.ldnCreateNetwork
     * @see switchLib.services.Ldn.ldnCreateNetworkPrivate
     * @see switchLib.services.Ldn.ldnConnect
     * @see switchLib.services.Ldn.ldnConnectPrivate
     */
    @:native("security_mode")
    extern public var security_mode:UInt16;

    /**
     * PassphraseSize. Must be 0x10-0x40.
     */
    @:native("passphrase_size")
    extern public var passphrase_size:UInt16;

    /**
     * Passphrase, used with key derivation.
     */
    @:native("passphrase")
    extern public var passphrase:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SecurityParameter. The struct used by ldnCreateNetwork internally is randomly-generated.
 *
 * @see switchLib.services.Ldn.ldnCreateNetwork
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnSecurityParameter")
@:structAccess
extern class LdnSecurityParameter {
    /**
     * ServerRandom, used with the same key derivation as LdnSecurityConfig.
     *
     * @see switchLib.services.LdnSecurityConfig
     */
    @:native("server_random")
    extern public var server_random:RawPointer<UInt8>;

    /**
     * SessionId
     */
    @:native("session_id")
    extern public var session_id:LdnSessionId;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SubnetMask. This is essentially the same as struct in_addr - hence this can be used with standard
 * sockets (byteswap required).
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnSubnetMask")
@:structAccess
extern class LdnSubnetMask {
    /**
     * Mask
     */
    @:native("mask")
    extern public var mask:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UserConfig. The input struct is copied to a tmp struct, which is then used with the cmd.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LdnUserConfig")
@:structAccess
extern class LdnUserConfig {
    /**
     * UserName (NUL-terminated string for the user name)
     */
    @:native("user_name")
    extern public var user_name:RawPointer<Char>;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
