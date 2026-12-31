// lp2p.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * Lp2pServiceType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Lp2pServiceType")
extern class Lp2pServiceType {
    /**
     * Initializes lp2p:app.
     */
    @:native("Lp2pServiceType_App")
    extern public static var Lp2pServiceType_App(default, never):Int;

    /**
     * Initializes lp2p:sys.
     */
    @:native("Lp2pServiceType_System")
    extern public static var Lp2pServiceType_System(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Lp2P {
    /**
     * Initialize lp2p.
     *
     * @param service_type
     *
     * @return ResultType
     */
    @:native("lp2pInitialize")
    extern public static function lp2pInitialize(service_type:Int):ResultType;

    /**
     * Exit lp2p.
     */
    @:native("lp2pExit")
    extern public static function lp2pExit():Void;

    /**
     * Gets the Service object for INetworkService.
     *
     * @return Pointer<Service>
     */
    @:native("lp2pGetServiceSession_INetworkService")
    extern public static function lp2pGetServiceSession_INetworkService():Pointer<Service>;

    /**
     * Gets the Service object for INetworkServiceMonitor.
     *
     * @return Pointer<Service>
     */
    @:native("lp2pGetServiceSession_INetworkServiceMonitor")
    extern public static function lp2pGetServiceSession_INetworkServiceMonitor():Pointer<Service>;

    /**
     * Creates a default Lp2pGroupInfo for use with lp2pCreateGroup / lp2pJoin.
     *
     * @param info Lp2pGroupInfo
     *
     * @see switchLib.services.Lp2pGroupInfo
     * @see switchLib.services.Lp2P.lp2pCreateGroup
     * @see switchLib.services.Lp2P.lp2pJoin
     */
    @:native("lp2pCreateGroupInfo")
    extern public static function lp2pCreateGroupInfo(info:Pointer<Lp2pGroupInfo>):Void;

    /**
     * Creates a default Lp2pGroupInfo for use with lp2pScan.
     *
     * @param info Lp2pGroupInfo
     *
     * @see switchLib.services.Lp2pGroupInfo
     * @see switchLib.services.Lp2P.lp2pScan
     */
    @:native("lp2pCreateGroupInfoScan")
    extern public static function lp2pCreateGroupInfoScan(info:Pointer<Lp2pGroupInfo>):Void;

    /**
     * Sets Lp2pGroupInfo::service_name.
     *
     * @param info Lp2pGroupInfo
     * @param name ServiceName / SSID.
     *
     * @see switchLib.services.Lp2pGroupInfo
     */
    @:native("lp2pGroupInfoSetServiceName")
    extern public static function lp2pGroupInfoSetServiceName(info:Pointer<Lp2pGroupInfo>, name:ConstCharStar):Void;

    /**
     * Sets Lp2pGroupInfo::flags_count and Lp2pGroupInfo::flags.
     *
     * The default is count=1 flags[0]=1, which is used by lp2pCreateGroupInfo. [11.0.0+] To use
     * standard WPA2-PSK, you can use flags[0]=0.
     *
     * @param info Lp2pGroupInfo
     * @param flags Lp2pGroupInfo::flags
     * @param count Lp2pGroupInfo::flags_count
     *
     * @see switchLib.services.Lp2P.lp2pCreateGroupInfo
     * @see switchLib.services.Lp2pGroupInfo
     */
    @:native("lp2pGroupInfoSetFlags")
    extern public static function lp2pGroupInfoSetFlags(info:Pointer<Lp2pGroupInfo>, flags:Pointer<Int8>, count:SizeT):Void;

    /**
     * Sets the PresharedKey for the specified Lp2pGroupInfo.
     *
     * Using this is required before using the Lp2pGroupInfo as input for any cmds, so that
     * Lp2pGroupInfo::preshared_key_binary_size gets initialized.
     *
     * If standard WPA2-PSK is being used, use lp2pGroupInfoSetPassphrase instead.
     *
     * @param info Lp2pGroupInfo
     * @param key Data for the PresharedKey.
     * @param size Size to copy into the PresharedKey, max is 0x20.
     *
     * @see switchLib.services.Lp2pGroupInfo
     * @see switchLib.services.Lp2P.lp2pGroupInfoSetPassphrase
     */
    @:native("lp2pGroupInfoSetPresharedKey")
    extern public static function lp2pGroupInfoSetPresharedKey(info:Pointer<Lp2pGroupInfo>, key:ConstPointer<CppVoid>, size:SizeT):Void;

    /**
     * Sets the passphrase, for when standard WPA2-PSK is being used.
     *
     * Configure standard WPA2-PSK usage via lp2pGroupInfoSetFlags / Lp2pGroupInfo::security_type.
     *
     * Only available on [11.0.0+].
     *
     * @param info Lp2pGroupInfo
     * @param passphrase Passphrase string, the required length is 0x8-0x3F.
     *
     * @see switchLib.services.Lp2P.lp2pGroupInfoSetFlags
     * @see switchLib.services.Lp2pGroupInfo
     *
     * @return ResultType
     */
    @:native("lp2pGroupInfoSetPassphrase")
    extern public static function lp2pGroupInfoSetPassphrase(info:Pointer<Lp2pGroupInfo>, passphrase:ConstCharStar):ResultType;

    /**
     * Scan
     *
     * @param info Lp2pGroupInfo
     * @param results Output array of Lp2pScanResult.
     * @param count Size of the results array in entries.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Lp2pGroupInfo
     * @see switchLib.services.Lp2pScanResult
     *
     * @return ResultType
     */
    @:native("lp2pScan")
    extern public static function lp2pScan(info:ConstPointer<Lp2pGroupInfo>, results:Pointer<Lp2pScanResult>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * CreateGroup
     *
     * The role (lp2pGetRole) must be 0. This eventually sets the role to value 1.
     *
     * @param info Lp2pGroupInfo
     *
     * @see switchLib.services.Lp2P.lp2pGetRole
     * @see switchLib.services.Lp2pGroupInfo
     *
     * @return ResultType
     */
    @:native("lp2pCreateGroup")
    extern public static function lp2pCreateGroup(info:ConstPointer<Lp2pGroupInfo>):ResultType;

    /**
     * This destroys the previously created group from lp2pCreateGroup.
     *
     * If no group was previously created (role from lp2pGetRole is not 1), this just returns 0.
     *
     * @see switchLib.services.Lp2P.lp2pCreateGroup
     * @see switchLib.services.Lp2P.lp2pGetRole
     *
     * @return ResultType
     */
    @:native("lp2pDestroyGroup")
    extern public static function lp2pDestroyGroup():ResultType;

    /**
     * SetAdvertiseData
     *
     * The role (lp2pGetRole) must be <=1.
     *
     * An empty buffer (buffer=NULL/size=0) can be used to reset the AdvertiseData size in state to
     * zero.
     *
     * @param buffer Input buffer containing arbitrary user data.
     * @param size Input buffer size, must be <=0x80.
     *
     * @see switchLib.services.Lp2P.lp2pGetRole
     *
     * @return ResultType
     */
    @:native("lp2pSetAdvertiseData")
    extern public static function lp2pSetAdvertiseData(buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * This sends an Action frame to the specified Lp2pGroupId, with the specified destination
     * Lp2pMacAddress.
     *
     * The role (lp2pGetRole) must be non-zero.
     *
     * The error from lp2pGetNetworkInterfaceLastError will be returned if it's set.
     *
     * [11.0.0+] Lp2pGroupInfo::security_type must be value 2 (default encryption), otherwise an
     * error is returned.
     *
     * @param buffer Input buffer containing arbitrary user data.
     * @param size Input buffer size, must be <=0x400.
     * @param addr Lp2pMacAddress, this can be a broadcast address. This must be non-zero.
     * @param group_id Lp2pGroupId
     * @param frequency Must be >=1. See Lp2pGroupInfo::frequency.
     * @param channel Must be >=1. See Lp2pGroupInfo::channel.
     * @param flags Only bit0 is used: clear = block until the data can be sent, set = return error
     * when the data can't be sent.
     *
     * @see switchLib.services.Lp2pGroupId
     * @see switchLib.services.Lp2pMacAddress
     * @see switchLib.services.Lp2P.lp2pGetRole
     * @see switchLib.services.Lp2P.lp2pGetNetworkInterfaceLastError
     *
     * @return ResultType
     */
    @:native("lp2pSendToOtherGroup")
    extern public static function lp2pSendToOtherGroup(buffer:ConstPointer<CppVoid>, size:SizeT, addr:Lp2pMacAddress, group_id:Lp2pGroupId, frequency:Int16, channel:Int16, flags:UInt32):ResultType;

    /**
     * This receives an Action frame.
     *
     * The role (lp2pGetRole) must be non-zero.
     *
     * When data is not available, the error from lp2pGetNetworkInterfaceLastError will be returned
     * if it's set.
     *
     * @param buffer Output buffer containing arbitrary user data.
     * @param size Output buffer size.
     * @param flags Only bit0 is used: clear = block until data is available, set = return error
     * when data is not available.
     * @param addr Lp2pMacAddress
     * @param unk0 Unknown
     * @param unk1 Unknown
     * @param out_size This is the original size used for copying to the output buffer, before it's
     * clamped to the output-buffer size.
     * @param unk2 Unknown
     *
     * @see switchLib.services.Lp2P.lp2pGetRole
     * @see switchLib.services.Lp2P.lp2pGetNetworkInterfaceLastError
     * @see switchLib.services.Lp2pMacAddress
     *
     * @return ResultType
     */
    @:native("lp2pRecvFromOtherGroup")
    extern public static function lp2pRecvFromOtherGroup(buffer:CppVoid, size:SizeT, flags:UInt32, addr:Pointer<Lp2pMacAddress>, unk0:Pointer<UInt16>, unk1:Pointer<Int32>, out_size:Pointer<UInt64>, unk2:Pointer<Int32>):ResultType;

    /**
     * AddAcceptableGroupId
     *
     * @param group_id Lp2pGroupId
     *
     * @see switchLib.services.Lp2pGroupId
     *
     * @return ResultType
     */
    @:native("lp2pAddAcceptableGroupId")
    extern public static function lp2pAddAcceptableGroupId(group_id:Lp2pGroupId):ResultType;

    /**
     * RemoveAcceptableGroupId
     *
     * @return ResultType
     */
    @:native("lp2pRemoveAcceptableGroupId")
    extern public static function lp2pRemoveAcceptableGroupId():ResultType;

    /**
     * AttachNetworkInterfaceStateChangeEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @return ResultType
     */
    @:native("lp2pAttachNetworkInterfaceStateChangeEvent")
    extern public static function lp2pAttachNetworkInterfaceStateChangeEvent(out_event:Pointer<Event>):ResultType;

    /**
     * GetNetworkInterfaceLastError
     *
     * @return ResultType
     */
    @:native("lp2pGetNetworkInterfaceLastError")
    extern public static function lp2pGetNetworkInterfaceLastError():ResultType;

    /**
     * GetRole
     *
     * @param out Output Role.
     *
     * @return ResultType
     */
    @:native("lp2pGetRole")
    extern public static function lp2pGetRole(out:Pointer<UInt8>):ResultType;

    /**
     * GetAdvertiseData
     *
     * The role from lp2pGetRole must be value 2.
     *
     * @param buffer Output buffer data.
     * @param size Output buffer size.
     * @param transfer_size Size of the data copied into the buffer.
     * @param original_size Original size from state.
     *
     * @see switchLib.services.Lp2P.lp2pGetRole
     *
     * @return ResultType
     */
    @:native("lp2pGetAdvertiseData")
    extern public static function lp2pGetAdvertiseData(buffer:CppVoid, size:SizeT, transfer_size:Pointer<UInt16>, original_size:Pointer<UInt16>):ResultType;

    /**
     * GetAdvertiseData2
     *
     * This is identical to lp2pGetAdvertiseData except this doesn't run the role validation.
     *
     * @param buffer Output buffer data.
     * @param size Output buffer size.
     * @param transfer_size Size of the data copied into the buffer.
     * @param original_size Original size from state.
     *
     * @see switchLib.services.Lp2P.lp2pGetAdvertiseData
     *
     * @return ResultType
     */
    @:native("lp2pGetAdvertiseData2")
    extern public static function lp2pGetAdvertiseData2(buffer:CppVoid, size:SizeT, transfer_size:Pointer<UInt16>, original_size:Pointer<UInt16>):ResultType;

    /**
     * GetGroupInfo
     *
     * The role from lp2pGetRole must be non-zero.
     *
     * @param out Lp2pGroupInfo
     *
     * @see switchLib.services.Lp2P.lp2pGetRole
     * @see switchLib.services.Lp2pGroupInfo
     *
     * @return ResultType
     */
    @:native("lp2pGetGroupInfo")
    extern public static function lp2pGetGroupInfo(out:Pointer<Lp2pGroupInfo>):ResultType;

    /**
     * This runs the same code as lp2pCreateGroup to generate the Lp2pGroupInfo for the input
     * struct.
     *
     * @param out Lp2pGroupInfo
     * @param info Lp2pGroupInfo
     *
     * @see switchLib.services.Lp2P.lp2pCreateGroup
     * @see switchLib.services.Lp2pGroupInfo
     *
     * @return ResultType
     */
    @:native("lp2pJoin")
    extern public static function lp2pJoin(out:Pointer<Lp2pGroupInfo>, info:ConstPointer<Lp2pGroupInfo>):ResultType;

    /**
     * GetGroupOwner
     *
     * The role from lp2pGetRole must be non-zero.
     *
     * @param out Lp2pNodeInfo
     *
     * @see switchLib.services.Lp2P.lp2pGetRole
     * @see switchLib.services.Lp2pNodeInfo
     *
     * @return ResultType
     */
    @:native("lp2pGetGroupOwner")
    extern public static function lp2pGetGroupOwner(out:Pointer<Lp2pNodeInfo>):ResultType;

    /**
     * GetIpConfig
     *
     * The role from lp2pGetRole must be non-zero.
     *
     * @param out Lp2pIpConfig
     *
     * @see switchLib.services.Lp2P.lp2pGetRole
     * @see switchLib.services.Lp2pIpConfig
     *
     * @return ResultType
     */
    @:native("lp2pGetIpConfig")
    extern public static function lp2pGetIpConfig(out:Pointer<Lp2pIpConfig>):ResultType;

    /**
     * Leave
     *
     * @param out Output value.
     *
     * @return ResultType
     */
    @:native("lp2pLeave")
    extern public static function lp2pLeave(out:Pointer<UInt32>):ResultType;

    /**
     * AttachJoinEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @return ResultType
     */
    @:native("lp2pAttachJoinEvent")
    extern public static function lp2pAttachJoinEvent(out_event:Pointer<Event>):ResultType;

    /**
     * GetMembers
     *
     * The role from lp2pGetRole must be value 1.
     *
     * @param members Output array of Lp2pNodeInfo.
     * @param count Size of the members array in entries. A maximum of 8 entries can be returned.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Lp2P.lp2pGetRole
     * @see switchLib.services.Lp2pNodeInfo
     *
     * @return ResultType
     */
    @:native("lp2pGetMembers")
    extern public static function lp2pGetMembers(members:Pointer<Lp2pNodeInfo>, count:Int32, total_out:Pointer<Int32>):ResultType;
}

/**
 * GroupId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Lp2pGroupId")
@:structAccess
extern class Lp2pGroupId {
    /**
     * BSSID
     */
    @:native("id")
    extern public var id:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * GroupInfo
 * lp2pScan only uses the following fields for the cmd input struct: supported_platform/priority,
 * frequency/channel, and preshared_key_binary_size/preshared_key.
 *
 * @see switchLib.services.Lp2P.lp2pScan
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Lp2pGroupInfo")
@:structAccess
extern class Lp2pGroupInfo {
    /**
     * When zero, this is set to randomly-generated data. Used during key derivation.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;

    /**
     * LocalCommunicationId. When zero, the value from the user-process control.nacp is loaded. This
     * is later validated by lp2pJoin / lp2pCreateGroup the same way as
     * LdnNetworkConfig::local_communication_id. Used during key derivation.
     *
     * @see switchLib.services.Lp2P.lp2pJoin
     * @see switchLib.services.Lp2P.lp2pCreateGroup
     */
    @:native("local_communication_id")
    extern public var local_communication_id:UInt64;

    /**
     * Should be all-zero for the input struct so that the default is used.
     */
    @:native("group_id")
    extern public var group_id:Lp2pGroupId;

    /**
     * ServiceName. NUL-terminated string for the SSID. These characters must be '-' or alphanumeric
     * (lowercase/uppercase). '_' must not be used, unless you generate valid data for that. The
     * data for '_' will be automatically generated if it's not present.
     */
    @:native("service_name")
    extern public var service_name:RawPointer<Char>;

    /**
     * Must be <=0x3F.
     */
    @:native("flags_count")
    extern public var flags_count:Int8;

    /**
     * Array of s8 with the above count. Each entry value must be <=0x3F. Each entry is an array
     * index used to load a set of flags from a global array with the specified index.
     */
    @:native("flags")
    extern public var flags:RawPointer<Int8>;

    /**
     * SupportedPlatform. Must match value 1. 0 is PlatformIdNX, 1 is PlatformIdFuji.
     */
    @:native("supported_platform")
    extern public var supported_platform:UInt8;

    /**
     * MemberCountMax. Must be <=0x8. If zero during group-creation, a default of value 1 is used
     * for the value passed to a service-cmd.
     */
    @:native("member_count_max")
    extern public var member_count_max:Int8;

    /**
     * Unknown
     */
    @:native("unk_x82")
    extern public var unk_x82:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x83")
    extern public var unk_x83:UInt8;

    /**
     * Wifi frequency: 24 = 2.4GHz, 50 = 5GHz.
     */
    @:native("frequency")
    extern public var frequency:UInt16;

    /**
     * Wifi channel number. 0 = use default, otherwise this must be one of the following depending
     * on the frequency field. 24: 1, 6, 11. 50: 36, 40, 44, 48.
     */
    @:native("channel")
    extern public var channel:Int16;

    /**
     * NetworkMode
     */
    @:native("network_mode")
    extern public var network_mode:UInt8;

    /**
     * PerformanceRequirement
     */
    @:native("performance_requirement")
    extern public var performance_requirement:UInt8;

    /**
     * Security type, used during key derivation. 0 = use defaults, 1 = plaintext, 2 = encrypted.
     * [11.0.0+] 3: Standard WPA2-PSK.
     */
    @:native("security_type")
    extern public var security_type:UInt8;

    /**
     * StaticAesKeyIndex. Used as the array-index for selecting the KeySource used with
     * GenerateAesKek during key derivation. Should be 1-2, otherwise GenerateAesKek is skipped and
     * zeros are used for the AccessKey instead.
     */
    @:native("static_aes_key_index")
    extern public var static_aes_key_index:Int8;

    /**
     * Unknown
     */
    @:native("unk_x8C")
    extern public var unk_x8C:UInt8;

    /**
     * Priority. Must match one of the following, depending on the used service (doesn't apply to
     * lp2pJoin): 55 = SystemPriority (lp2p:sys), 90 = ApplicationPriority (lp2p:app and lp2p:sys).
     *
     * @see switchLib.services.Lp2P.lp2pJoin
     */
    @:native("priority")
    extern public var priority:UInt8;

    /**
     * StealthEnabled. Bool flag, controls whether the SSID is hidden.
     */
    @:native("stealth_enabled")
    extern public var stealth_enabled:UInt8;

    /**
     * If zero, a default value of 0x20 is used.
     */
    @:native("unk_x8F")
    extern public var unk_x8F:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x90")
    extern public var unk_x90:RawPointer<UInt8>;

    /**
     * PresharedKeyBinarySize
     */
    @:native("preshared_key_binary_size")
    extern public var preshared_key_binary_size:UInt8;

    /**
     * PresharedKey. Used during key derivation.
     */
    @:native("preshared_key")
    extern public var preshared_key:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IpConfig. Only contains IPv4 addresses.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Lp2pIpConfig")
@:structAccess
extern class Lp2pIpConfig {
    /**
     * Always zeros.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;

    /**
     * struct sockaddr for the IP address.
     */
    @:native("ip_addr")
    extern public var ip_addr:RawPointer<UInt8>;

    /**
     * struct sockaddr for the subnet-mask.
     */
    @:native("subnet_mask")
    extern public var subnet_mask:RawPointer<UInt8>;

    /**
     * struct sockaddr for the gateway(?).
     */
    @:native("gateway")
    extern public var gateway:RawPointer<UInt8>;

    /**
     * Always zeros.
     */
    @:native("unk_x80")
    extern public var unk_x80:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MacAddress
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Lp2pMacAddress")
@:structAccess
extern class Lp2pMacAddress {
    /**
     * Address
     */
    @:native("addr")
    extern public var addr:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NodeInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Lp2pNodeInfo")
@:structAccess
extern class Lp2pNodeInfo {
    /**
     * struct sockaddr for the IP address.
     */
    @:native("ip_addr")
    extern public var ip_addr:RawPointer<UInt8>;

    /**
     * Unknown
     */
    @:native("unk_x20")
    extern public var unk_x20:RawPointer<UInt8>;

    /**
     * Lp2pMacAddress
     *
     * @see switchLib.services.Lp2pMacAddress
     */
    @:native("mac_addr")
    extern public var mac_addr:Lp2pMacAddress;

    /**
     * Unknown
     */
    @:native("unk_x2A")
    extern public var unk_x2A:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ScanResult
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Lp2pScanResult")
@:structAccess
extern class Lp2pScanResult {
    /**
     * Lp2pGroupInfo
     *
     * @see switchLib.services.Lp2pGroupInfo
     */
    @:native("group_info")
    extern public var group_info:Lp2pGroupInfo;

    /**
     * Unknown
     */
    @:native("unk_x200")
    extern public var unk_x200:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x201")
    extern public var unk_x201:RawPointer<UInt8>;

    /**
     * Size of the following AdvertiseData.
     */
    @:native("advertise_data_size")
    extern public var advertise_data_size:UInt16;

    /**
     * AdvertiseData, with the above size. This originates from lp2pSetAdvertiseData.
     *
     * @see switchLib.services.Lp2P.lp2pSetAdvertiseData
     */
    @:native("advertise_data")
    extern public var advertise_data:RawPointer<UInt8>;

    /**
     * Unknown
     */
    @:native("unk_x288")
    extern public var unk_x288:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
