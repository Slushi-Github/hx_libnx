// btm_types.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.BtDrv;

/**
 * BtmState
 */

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmState")
extern class BtmState {
    /**
     * NotInitialized
     */
    @:native("BtmState_NotInitialized")
    extern public static var BtmState_NotInitialized(default, never):Int;

    /**
     * RadioOff
     */
    @:native("BtmState_RadioOff")
    extern public static var BtmState_RadioOff(default, never):Int;

    /**
     * MinorSlept
     */
    @:native("BtmState_MinorSlept")
    extern public static var BtmState_MinorSlept(default, never):Int;

    /**
     * RadioOffMinorSlept
     */
    @:native("BtmState_RadioOffMinorSlept")
    extern public static var BtmState_RadioOffMinorSlept(default, never):Int;

    /**
     * Slept
     */
    @:native("BtmState_Slept")
    extern public static var BtmState_Slept(default, never):Int;

    /**
     * RadioOffSlept
     */
    @:native("BtmState_RadioOffSlept")
    extern public static var BtmState_RadioOffSlept(default, never):Int;

    /**
     * Initialized
     */
    @:native("BtmState_Initialized")
    extern public static var BtmState_Initialized(default, never):Int;

    /**
     * Working
     */
    @:native("BtmState_Working")
    extern public static var BtmState_Working(default, never):Int;
}

/**
 * BluetoothMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmBluetoothMode")
extern class BtmBluetoothMode {
    /**
     * Dynamic2Slot
     */
    @:native("BtmBluetoothMode_Dynamic2Slot")
    extern public static var BtmBluetoothMode_Dynamic2Slot(default, never):Int;

    /**
     * StaticJoy
     */
    @:native("BtmBluetoothMode_StaticJoy")
    extern public static var BtmBluetoothMode_StaticJoy(default, never):Int;
}

/**
 * WlanMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmWlanMode")
extern class BtmWlanMode {
    /**
     * Local4
     */
    @:native("BtmWlanMode_Local4")
    extern public static var BtmWlanMode_Local4(default, never):Int;

    /**
     * Local8
     */
    @:native("BtmWlanMode_Local8")
    extern public static var BtmWlanMode_Local8(default, never):Int;

    /**
     * None
     */
    @:native("BtmWlanMode_None")
    extern public static var BtmWlanMode_None(default, never):Int;
}

/**
 * TsiMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmTsiMode")
extern class BtmTsiMode {
    /**
     * 0Fd3Td3Si10
     */
    @:native("BtmTsiMode_0Fd3Td3Si10")
    extern public static var BtmTsiMode_0Fd3Td3Si10(default, never):Int;

    /**
     * 1Fd1Td1Si5
     */
    @:native("BtmTsiMode_1Fd1Td1Si5")
    extern public static var BtmTsiMode_1Fd1Td1Si5(default, never):Int;

    /**
     * 2Fd1Td3Si10
     */
    @:native("BtmTsiMode_2Fd1Td3Si10")
    extern public static var BtmTsiMode_2Fd1Td3Si10(default, never):Int;

    /**
     * 3Fd1Td5Si15
     */
    @:native("BtmTsiMode_3Fd1Td5Si15")
    extern public static var BtmTsiMode_3Fd1Td5Si15(default, never):Int;

    /**
     * 4Fd3Td1Si10
     */
    @:native("BtmTsiMode_4Fd3Td1Si10")
    extern public static var BtmTsiMode_4Fd3Td1Si10(default, never):Int;

    /**
     * 5Fd3Td3Si15
     */
    @:native("BtmTsiMode_5Fd3Td3Si15")
    extern public static var BtmTsiMode_5Fd3Td3Si15(default, never):Int;

    /**
     * 6Fd5Td1Si15
     */
    @:native("BtmTsiMode_6Fd5Td1Si15")
    extern public static var BtmTsiMode_6Fd5Td1Si15(default, never):Int;

    /**
     * 7Fd1Td3Si15
     */
    @:native("BtmTsiMode_7Fd1Td3Si15")
    extern public static var BtmTsiMode_7Fd1Td3Si15(default, never):Int;

    /**
     * 8Fd3Td1Si15
     */
    @:native("BtmTsiMode_8Fd3Td1Si15")
    extern public static var BtmTsiMode_8Fd3Td1Si15(default, never):Int;

    /**
     * 9Fd1Td1Si10
     */
    @:native("BtmTsiMode_9Fd1Td1Si10")
    extern public static var BtmTsiMode_9Fd1Td1Si10(default, never):Int;

    /**
     * 10Fd1Td1Si15
     */
    @:native("BtmTsiMode_10Fd1Td1Si15")
    extern public static var BtmTsiMode_10Fd1Td1Si15(default, never):Int;

    /**
     * Active
     */
    @:native("BtmTsiMode_Active")
    extern public static var BtmTsiMode_Active(default, never):Int;
}

/**
 * SlotMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmSlotMode")
extern class BtmSlotMode {
    /**
     * 2
     */
    @:native("BtmSlotMode_2")
    extern public static var BtmSlotMode_2(default, never):Int;

    /**
     * 4
     */
    @:native("BtmSlotMode_4")
    extern public static var BtmSlotMode_4(default, never):Int;

    /**
     * 6
     */
    @:native("BtmSlotMode_6")
    extern public static var BtmSlotMode_6(default, never):Int;

    /**
     * Active
     */
    @:native("BtmSlotMode_Active")
    extern public static var BtmSlotMode_Active(default, never):Int;
}

/**
 * Profile
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmProfile")
extern class BtmProfile {
    /**
     * None
     */
    @:native("BtmProfile_None")
    extern public static var BtmProfile_None(default, never):Int;

    /**
     * Hid
     */
    @:native("BtmProfile_Hid")
    extern public static var BtmProfile_Hid(default, never):Int;

    /**
     * [13.0.0+] Audio
     */
    @:native("BtmProfile_Audio")
    extern public static var BtmProfile_Audio(default, never):Int;
}

/**
 * BdName
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmBdName")
@:structAccess
extern class BtmBdName {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ClassOfDevice
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmClassOfDevice")
@:structAccess
extern class BtmClassOfDevice {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LinkKey
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmLinkKey")
@:structAccess
extern class BtmLinkKey {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDeviceInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmHidDeviceInfo")
@:structAccess
extern class BtmHidDeviceInfo {
    /**
     * Vid
     */
    @:native("vid")
    extern public var vid:UInt16;

    /**
     * Pid
     */
    @:native("pid")
    extern public var pid:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtmHostDevicePropertyV1 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("decltype(((BtmHostDeviceProperty*)0)->v1)")
@:structAccess
extern class BtmHostDevicePropertyV1 {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * class_of_device
     */
    @:native("class_of_device")
    extern public var class_of_device:BtmClassOfDevice;

    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:BtmBdName;

    /**
     * feature_set
     */
    @:native("feature_set")
    extern public var feature_set:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtmHostDevicePropertyV13 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("decltype(((BtmHostDeviceProperty*)0)->v13)")
@:structAccess
extern class BtmHostDevicePropertyV13 {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * class_of_device
     */
    @:native("class_of_device")
    extern public var class_of_device:BtmClassOfDevice;

    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;

    /**
     * feature_set
     */
    @:native("feature_set")
    extern public var feature_set:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HostDeviceProperty
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmHostDeviceProperty")
@:structAccess
extern class BtmHostDeviceProperty {
    /**
     * v1
     */
    @:native("v1")
    extern public var v1:BtmHostDevicePropertyV1;

    /**
     * v13
     */
    @:native("v13")
    extern public var v13:BtmHostDevicePropertyV13;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtmConnectedDevice [1.0.0-12.1.0]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmConnectedDeviceV1")
@:structAccess
extern class BtmConnectedDeviceV1 {
    /**
     * address
     */
    @:native("address")
    extern public var address:BtdrvAddress;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt32;

    /**
     * vid
     */
    @:native("vid")
    extern public var vid:UInt16;

    /**
     * pid
     */
    @:native("pid")
    extern public var pid:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtmConnectedDevice [13.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmConnectedDeviceV13")
@:structAccess
extern class BtmConnectedDeviceV13 {
    /**
     * address
     */
    @:native("address")
    extern public var address:BtdrvAddress;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * BtmProfile
     *
     * @see switchLib.services.BtmProfile
     */
    @:native("profile")
    extern public var profile:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("pad2")
    extern public var pad2:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceCondition [1.0.0-5.0.2]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceConditionV100")
@:structAccess
extern class BtmDeviceConditionV100 {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x9")
    extern public var unk_x9:UInt8;

    /**
     * max_count
     */
    @:native("max_count")
    extern public var max_count:UInt8;

    /**
     * connected_count
     */
    @:native("connected_count")
    extern public var connected_count:UInt8;

    /**
     * devices
     */
    @:native("devices")
    extern public var devices:BtmConnectedDeviceV1;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceCondition [5.1.0-7.0.1]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceConditionV510")
@:structAccess
extern class BtmDeviceConditionV510 {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x9")
    extern public var unk_x9:UInt8;

    /**
     * max_count
     */
    @:native("max_count")
    extern public var max_count:UInt8;

    /**
     * connected_count
     */
    @:native("connected_count")
    extern public var connected_count:UInt8;
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * devices
     */
    @:native("devices")
    extern public var devices:BtmConnectedDeviceV1;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceCondition [8.0.0-8.1.1]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceConditionV800")
@:structAccess
extern class BtmDeviceConditionV800 {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x9")
    extern public var unk_x9:UInt8;
    @:native("max_count")
    extern public var max_count:UInt8;

    /**
     * connected_count
     */
    @:native("connected_count")
    extern public var connected_count:UInt8;

    /**
     * devices
     */
    @:native("devices")
    extern public var devices:BtmConnectedDeviceV1;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceCondition [9.0.0-12.1.0]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceConditionV900")
@:structAccess
extern class BtmDeviceConditionV900 {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x5")
    extern public var unk_x5:UInt8;
    @:native("max_count")
    extern public var max_count:UInt8;

    /**
     * connected_count
     */
    @:native("connected_count")
    extern public var connected_count:UInt8;

    /**
     * devices
     */
    @:native("devices")
    extern public var devices:BtmConnectedDeviceV1;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceCondition [1.0.0-12.1.0]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceCondition")
@:structAccess
extern class BtmDeviceCondition {
    /**
     * v100
     */
    @:native("v100")
    extern public var v100:BtmDeviceConditionV100;

    /**
     * v510
     */
    @:native("v510")
    extern public var v510:BtmDeviceConditionV510;

    /**
     * v800
     */
    @:native("v800")
    extern public var v800:BtmDeviceConditionV800;

    /**
     * v900
     */
    @:native("v900")
    extern public var v900:BtmDeviceConditionV900;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceSlotMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceSlotMode")
@:structAccess
extern class BtmDeviceSlotMode {
    /**
     * BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:UInt8;

    /**
     * BtmSlotMode
     *
     * @see switchLib.services.BtmSlotMode
     */
    @:native("slot_mode")
    extern public var slot_mode:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceSlotModeList
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceSlotModeList")
@:structAccess
extern class BtmDeviceSlotModeList {
    /**
     * DeviceCount
     */
    @:native("device_count")
    extern public var device_count:UInt8;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:UInt8;

    /**
     * Array of BtmDeviceSlotMode with the above count.
     *
     * @see switchLib.services.BtmDeviceSlotMode
     */
    @:native("devices")
    extern public var devices:BtmDeviceSlotMode;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtmProfileInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("decltype(((BtmDeviceInfoV1*)0)->profile_info)")
@:structAccess
extern class BtmProfileInfo {
    /**
     * data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;

    /**
     * hid_device_info
     */
    @:native("hid_device_info")
    extern public var hid_device_info:BtmHidDeviceInfo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceInfo [1.0.0-12.1.0]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceInfoV1")
@:structAccess
extern class BtmDeviceInfoV1 {
    /**
     * BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * ClassOfDevice
     */
    @:native("class_of_device")
    extern public var class_of_device:BtmClassOfDevice;

    /**
     * BdName
     */
    @:native("name")
    extern public var name:BtmBdName;

    /**
     * LinkKey
     */
    @:native("link_key")
    extern public var link_key:BtmLinkKey;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * BtmProfile
     *
     * @see switchLib.services.BtmProfile
     */
    @:native("profile")
    extern public var profile:UInt32;

    /**
     * profile_info
     */
    @:native("profile_info")
    extern public var profile_info:BtmProfileInfo;

    /**
     * Reserved
     */
    @:native("reserved2")
    extern public var reserved2:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceInfo [13.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceInfoV13")
@:structAccess
extern class BtmDeviceInfoV13 {
    /**
     * BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * ClassOfDevice
     */
    @:native("class_of_device")
    extern public var class_of_device:BtmClassOfDevice;

    /**
     * LinkKey
     */
    @:native("link_key")
    extern public var link_key:BtmLinkKey;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * BtmProfile
     *
     * @see switchLib.services.BtmProfile
     */
    @:native("profile")
    extern public var profile:UInt32;

    /**
     * profile_info
     */
    @:native("profile_info")
    extern public var profile_info:BtmProfileInfo;

    /**
     * Reserved
     */
    @:native("reserved2")
    extern public var reserved2:RawPointer<UInt8>;

    /**
     * Name
     */
    @:native("name")
    extern public var name:RawPointer<UInt8>;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceInfo [1.0.0-13.0.0]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceInfo")
@:structAccess
extern class BtmDeviceInfo {
    /**
     * v1
     */
    @:native("v1")
    extern public var v1:BtmDeviceInfoV1;

    /**
     * v13
     */
    @:native("v13")
    extern public var v13:BtmDeviceInfoV13;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceInfoList
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceInfoList")
@:structAccess
extern class BtmDeviceInfoList {
    /**
     * DeviceCount
     */
    @:native("device_count")
    extern public var device_count:UInt8;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:UInt8;

    /**
     * Array of BtmDeviceInfoV1 with the above count.
     *
     * @see switchLib.services.BtmDeviceInfoV1
     */
    @:native("devices")
    extern public var devices:BtmDeviceInfoV1;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceProperty
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDeviceProperty")
@:structAccess
extern class BtmDeviceProperty {
    /**
     * BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * ClassOfDevice
     */
    @:native("class_of_device")
    extern public var class_of_device:BtmClassOfDevice;

    /**
     * BdName
     */
    @:native("name")
    extern public var name:BtmBdName;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DevicePropertyList
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmDevicePropertyList")
@:structAccess
extern class BtmDevicePropertyList {
    /**
     * DeviceCount
     */
    @:native("device_count")
    extern public var device_count:UInt8;

    /**
     * Array of BtmDeviceProperty.
     *
     * @see switchLib.services.BtmDeviceProperty
     */
    @:native("devices")
    extern public var devices:BtmDeviceProperty;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ZeroRetransmissionList
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmZeroRetransmissionList")
@:structAccess
extern class BtmZeroRetransmissionList {
    /**
     * EnabledReportIdCount
     */
    @:native("enabled_report_id_count")
    extern public var enabled_report_id_count:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * GattClientConditionList
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtmGattClientConditionList")
@:structAccess
extern class BtmGattClientConditionList {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
