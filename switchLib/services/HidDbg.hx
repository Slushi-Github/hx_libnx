// hiddbg.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;
import switchLib.services.Hid;
import switchLib.services.HidSys;

/**
 * HdlsState, for [9.0.0-11.0.1].
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsStateV9")
@:structAccess
extern class HiddbgHdlsStateV9 {
    /**
     * BatteryLevel for the main PowerInfo, see HidPowerInfo.
     *
     * @see switchLib.services.HidPowerInfo
     */
    @:native("battery_level")
    extern public var battery_level:UInt32;

    /**
     * Used to set the main PowerInfo for HidNpadSystemProperties. BIT(0) -> IsPowered, BIT(1) ->
     * IsCharging.
     *
     * @see switchLib.services.HidNpadSystemProperties
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * See HiddbgNpadButton. [9.0.0+] Masked with 0xfffffffff00fffff.
     *
     * @see switchLib.services.HiddbgNpadButton
     */
    @:native("buttons")
    extern public var buttons:UInt64;

    /**
     * AnalogStickL
     */
    @:native("analog_stick_l")
    extern public var analog_stick_l:HidAnalogStickState;

    /**
     * AnalogStickR
     */
    @:native("analog_stick_r")
    extern public var analog_stick_r:HidAnalogStickState;

    /**
     * Indicator. Unused for input. Set with output from hiddbgDumpHdlsStates.
     *
     * @see switchLib.services.HidDbg.hiddbgDumpHdlsStates
     */
    @:native("indicator")
    extern public var indicator:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsStateListEntryV7, for [7.0.0-8.1.0].
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsStateListEntryV7")
@:structAccess
extern class HiddbgHdlsStateListEntryV7 {
    /**
     * HiddbgHdlsHandle
     *
     * @see switchLib.services.HiddbgHdlsHandle
     */
    @:native("handle")
    extern public var handle:HiddbgHdlsHandle;

    /**
     * HiddbgHdlsDeviceInfoV7. With hiddbgApplyHdlsStateList this is only used when creating new
     * devices.
     *
     * @see switchLib.services.HiddbgHdlsDeviceInfoV7
     * @see switchLib.services.HidDbg.hiddbgApplyHdlsStateList
     */
    @:native("device")
    extern public var device:HiddbgHdlsDeviceInfoV7;

    /**
     * HiddbgHdlsStateV7
     *
     * @see switchLib.services.HiddbgHdlsStateV7
     */
    @:native("state")
    extern public var state:HiddbgHdlsStateV7;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsStateListV7, for [7.0.0-8.1.0]. This contains a list of all controllers, including
 * non-virtual controllers.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsStateListV7")
@:structAccess
extern class HiddbgHdlsStateListV7 {
    /**
     * Total entries for the below entries.
     */
    @:native("total_entries")
    extern public var total_entries:Int32;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsStateListEntry, for [9.0.0-11.0.1].
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsStateListEntryV9")
@:structAccess
extern class HiddbgHdlsStateListEntryV9 {
    /**
     * HiddbgHdlsHandle
     *
     * @see switchLib.services.HiddbgHdlsHandle
     */
    @:native("handle")
    extern public var handle:HiddbgHdlsHandle;

    /**
     * HiddbgHdlsDeviceInfo. With hiddbgApplyHdlsStateList this is only used when creating new
     * devices.
     *
     * @see switchLib.services.HiddbgHdlsDeviceInfo
     * @see switchLib.services.HidDbg.hiddbgApplyHdlsStateList
     */
    @:native("device")
    extern public var device:HiddbgHdlsDeviceInfo;

    /**
     * HiddbgHdlsStateV9
     *
     * @see switchLib.services.HiddbgHdlsStateV9
     */
    @:native("state")
    extern public var state:HiddbgHdlsStateV9;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsStateList, for [9.0.0-11.0.1].
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsStateListV9")
@:structAccess
extern class HiddbgHdlsStateListV9 {
    /**
     * Total entries for the below entries.
     */
    @:native("total_entries")
    extern public var total_entries:Int32;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsDeviceInfo, for [7.0.0-8.1.0].
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsDeviceInfoV7")
@:structAccess
extern class HiddbgHdlsDeviceInfoV7 {
    /**
     * type
     */
    @:native("type")
    extern public var type:UInt32;

    /**
     * HidNpadInterfaceType. Additional type field used with the above type field (only applies to
     * type bit0-bit2 and bit21), if the value doesn't match one of the following a default is used.
     * Type Pro-Controller: value 0x3 indicates that the controller is connected via USB. Type
     * BIT(21): value 0x3 = unknown. When value is 0x2, state is merged with an existing controller
     * (when the type value is compatible with this). Otherwise, it's a dedicated controller.
     *
     * @see switchLib.services.HidNpadInterfaceType
     */
    @:native("npadInterfaceType")
    extern public var npadInterfaceType:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsState, for [7.0.0-8.1.0].
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsStateV7")
@:structAccess
extern class HiddbgHdlsStateV7 {
    /**
     * IsPowered for the main PowerInfo, see HidNpadSystemProperties.
     *
     * @see switchLib.services.HidNpadSystemProperties
     */
    @:native("is_powered")
    extern public var is_powered:UInt8;

    /**
     * ORRed with IsPowered to set the value of the first byte for HidNpadSystemProperties. For
     * example, value 1 here will set IsCharging for the main PowerInfo.
     *
     * @see switchLib.services.HidNpadSystemProperties
     */
    @:native("flags")
    extern public var flags:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x2")
    extern public var unk_x2:RawPointer<UInt8>;

    /**
     * BatteryLevel for the main PowerInfo, see HidPowerInfo.
     *
     * @see switchLib.services.HidPowerInfo
     */
    @:native("battery_level")
    extern public var battery_level:UInt32;

    /**
     * See HiddbgNpadButton.
     *
     * @see switchLib.services.HiddbgNpadButton
     */
    @:native("buttons")
    extern public var buttons:UInt32;

    /**
     * AnalogStickL
     */
    @:native("analog_stick_l")
    extern public var analog_stick_l:HidAnalogStickState;

    /**
     * AnalogStickR
     */
    @:native("analog_stick_r")
    extern public var analog_stick_r:HidAnalogStickState;

    /**
     * Indicator. Unused for input. Set with output from hiddbgDumpHdlsStates. Not set by
     * hiddbgGetAbstractedPadsState.
     *
     * @see switchLib.services.HidDbg.hiddbgDumpHdlsStates
     * @see switchLib.services.HidDbg.hiddbgGetAbstractedPadsState
     */
    @:native("indicator")
    extern public var indicator:UInt8;

    /**
     * Padding
     */
    @:native("padding")
    extern public var padding:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsNpadAssignmentEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsNpadAssignmentEntry")
@:structAccess
extern class HiddbgHdlsNpadAssignmentEntry {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsStateListEntry, for [12.0.0+].
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsStateListEntry")
@:structAccess
extern class HiddbgHdlsStateListEntry {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HiddbgNpadButton. For the remaining buttons, see HidNpadButton.
 *
 * @see switchLib.services.HidNpadButton
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgNpadButton")
extern class HiddbgNpadButton {
    /**
     * HOME button
     */
    @:native("HiddbgNpadButton_Home")
    extern public static var HiddbgNpadButton_Home(default, never):Int;

    /**
     * Capture button
     */
    @:native("HiddbgNpadButton_Capture")
    extern public static var HiddbgNpadButton_Capture(default, never):Int;
}

/**
 * HdlsAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsAttribute")
extern class HiddbgHdlsAttribute {
    /**
     * HasVirtualSixAxisSensorAcceleration
     */
    @:native("HiddbgHdlsAttribute_HasVirtualSixAxisSensorAcceleration")
    extern public static var HiddbgHdlsAttribute_HasVirtualSixAxisSensorAcceleration(default, never):Int;

    /**
     * HasVirtualSixAxisSensorAngle
     */
    @:native("HiddbgHdlsAttribute_HasVirtualSixAxisSensorAngle")
    extern public static var HiddbgHdlsAttribute_HasVirtualSixAxisSensorAngle(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class HidDbg {
    /**
     * Initialize hiddbg.
     *
     * @return ResultType
     */
    @:native("hiddbgInitialize")
    extern public static function hiddbgInitialize():ResultType;

    /**
     * Exit hiddbg.
     */
    @:native("hiddbgExit")
    extern public static function hiddbgExit():Void;

    /**
     * Gets the Service object for the actual hiddbg service session.
     *
     * @return Pointer<Service>
     */
    @:native("hiddbgGetServiceSession")
    extern public static function hiddbgGetServiceSession():Pointer<Service>;

    /**
     * SetDebugPadAutoPilotState
     *
     * @param state HiddbgDebugPadAutoPilotState
     *
     * @see switchLib.services.HiddbgDebugPadAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgSetDebugPadAutoPilotState")
    extern public static function hiddbgSetDebugPadAutoPilotState(state:ConstPointer<HiddbgDebugPadAutoPilotState>):ResultType;

    /**
     * UnsetDebugPadAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgUnsetDebugPadAutoPilotState")
    extern public static function hiddbgUnsetDebugPadAutoPilotState():ResultType;

    /**
     * SetTouchScreenAutoPilotState
     *
     * @param states Input array of HiddbgMouseAutoPilotState.
     * @param count Total entries in the states array. Max is 16.
     *
     * @see switchLib.services.HiddbgMouseAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgSetTouchScreenAutoPilotState")
    extern public static function hiddbgSetTouchScreenAutoPilotState(states:ConstPointer<HidTouchState>, count:Int32):ResultType;

    /**
     * UnsetTouchScreenAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgUnsetTouchScreenAutoPilotState")
    extern public static function hiddbgUnsetTouchScreenAutoPilotState():ResultType;

    /**
     * SetMouseAutoPilotState
     *
     * @param state HiddbgMouseAutoPilotState
     *
     * @see switchLib.services.HiddbgMouseAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgSetMouseAutoPilotState")
    extern public static function hiddbgSetMouseAutoPilotState(state:ConstPointer<HiddbgMouseAutoPilotState>):ResultType;

    /**
     * UnsetMouseAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgUnsetMouseAutoPilotState")
    extern public static function hiddbgUnsetMouseAutoPilotState():ResultType;

    /**
     * SetKeyboardAutoPilotState
     *
     * @param state HiddbgKeyboardAutoPilotState
     *
     * @see switchLib.services.HiddbgKeyboardAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgSetKeyboardAutoPilotState")
    extern public static function hiddbgSetKeyboardAutoPilotState(state:ConstPointer<HiddbgKeyboardAutoPilotState>):ResultType;

    /**
     * UnsetKeyboardAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgUnsetKeyboardAutoPilotState")
    extern public static function hiddbgUnsetKeyboardAutoPilotState():ResultType;

    /**
     * Deactivates the HomeButton.
     *
     * @return ResultType
     */
    @:native("hiddbgDeactivateHomeButton")
    extern public static function hiddbgDeactivateHomeButton():ResultType;

    /**
     * SetSleepButtonAutoPilotState
     *
     * @param state HiddbgSleepButtonAutoPilotState
     *
     * @see switchLib.services.HiddbgSleepButtonAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgSetSleepButtonAutoPilotState")
    extern public static function hiddbgSetSleepButtonAutoPilotState(state:ConstPointer<HiddbgSleepButtonAutoPilotState>):ResultType;

    /**
     * UnsetSleepButtonAutoPilotState
     *
     * @return ResultType
     */
    @:native("hiddbgUnsetSleepButtonAutoPilotState")
    extern public static function hiddbgUnsetSleepButtonAutoPilotState():ResultType;

    /**
     * Writes the input RGB colors to the spi-flash for the specified UniquePad (offset 0x6050 size
     * 0x6).
     *
     * Only available with [3.0.0+].
     *
     * @param colorBody RGB body color.
     * @param colorButtons RGB buttons color.
     * @param unique_pad_id HidsysUniquePadId
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hiddbgUpdateControllerColor")
    extern public static function hiddbgUpdateControllerColor(colorBody:UInt32, colorButtons:UInt32, unique_pad_id:HidsysUniquePadId):ResultType;

    /**
     * Writes the input RGB colors followed by inval to the spi-flash for the specified UniquePad
     * (offset 0x6050 size 0xD).
     *
     * Only available with [5.0.0+].
     *
     * @param colorBody RGB body color.
     * @param colorButtons RGB buttons color.
     * @param colorLeftGrip RGB left grip color.
     * @param colorRightGrip RGB right grip color.
     * @param inval Input value.
     * @param unique_pad_id HidsysUniquePadId
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hiddbgUpdateDesignInfo")
    extern public static function hiddbgUpdateDesignInfo(colorBody:UInt32, colorButtons:UInt32, colorLeftGrip:UInt32, colorRightGrip:UInt32, inval:UInt8, unique_pad_id:HidsysUniquePadId):ResultType;

    /**
     * Get the OperationEvent for the specified UniquePad.
     *
     * The Event must be closed by the user once finished with it.
     *
     * Only available with [6.0.0+].
     *
     * @param out_event Output Event.
     * @param autoclear The autoclear for the Event.
     * @param unique_pad_id HidsysUniquePadId
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hiddbgAcquireOperationEventHandle")
    extern public static function hiddbgAcquireOperationEventHandle(out_event:Pointer<Event>, autoclear:Bool, unique_pad_id:HidsysUniquePadId):ResultType;

    /**
     * Reads spi-flash for the specified UniquePad.
     *
     * This also uses hiddbgAcquireOperationEventHandle to wait for the operation to finish, then
     * hiddbgGetOperationResult is used.
     *
     * Only available with [6.0.0+].
     *
     * @param offset Offset in spi-flash.
     * @param buffer Output buffer.
     * @param size Output buffer size.
     * @param unique_pad_id HidsysUniquePadId
     *
     * @see switchLib.services.HidDbg.hiddbgAcquireOperationEventHandle
     * @see switchLib.services.HidDbg.hiddbgGetOperationResult
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hiddbgReadSerialFlash")
    extern public static function hiddbgReadSerialFlash(offset:UInt32, buffer:CppVoid, size:SizeT, unique_pad_id:HidsysUniquePadId):ResultType;

    /**
     * Writes spi-flash for the specified UniquePad.
     *
     * This also uses hiddbgAcquireOperationEventHandle to wait for the operation to finish, then
     * hiddbgGetOperationResult is used.
     *
     * Only available with [6.0.0+].
     *
     * @param offset Offset in spi-flash.
     * @param buffer Input buffer, must be 0x1000-byte aligned.
     * @param tmem_size Size of the buffer, must be 0x1000-byte aligned.
     * @param size Actual transfer size.
     * @param unique_pad_id HidsysUniquePadId
     *
     * @see switchLib.services.HidDbg.hiddbgAcquireOperationEventHandle
     * @see switchLib.services.HidDbg.hiddbgGetOperationResult
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hiddbgWriteSerialFlash")
    extern public static function hiddbgWriteSerialFlash(offset:UInt32, buffer:CppVoid, tmem_size:SizeT, size:SizeT, unique_pad_id:HidsysUniquePadId):ResultType;

    /**
     * Get the Result for the Operation and handles cleanup, for the specified UniquePad.
     *
     * Only available with [6.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hiddbgGetOperationResult")
    extern public static function hiddbgGetOperationResult(unique_pad_id:HidsysUniquePadId):ResultType;

    /**
     * Gets the internal DeviceType for the specified controller.
     *
     * Only available with [6.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param out Pre-9.0.0 this is an u32, with [9.0.0+] it's an u8.
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hiddbgGetUniquePadDeviceTypeSetInternal")
    extern public static function hiddbgGetUniquePadDeviceTypeSetInternal(unique_pad_id:HidsysUniquePadId, out:Pointer<UInt32>):ResultType;

    /**
     * Gets a list of HiddbgAbstractedPadHandle.
     *
     * Only available with [5.0.0-8.1.0].
     *
     * @param handles Output array of HiddbgAbstractedPadHandle.
     * @param count Max number of entries for the handles array.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.HiddbgAbstractedPadHandle
     *
     * @return ResultType
     */
    @:native("hiddbgGetAbstractedPadHandles")
    extern public static function hiddbgGetAbstractedPadHandles(handles:Pointer<HiddbgAbstractedPadHandle>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Gets the state for the specified HiddbgAbstractedPadHandle.
     *
     * Only available with [5.0.0-8.1.0].
     *
     * @param handle HiddbgAbstractedPadHandle
     * @param state HiddbgAbstractedPadState
     *
     * @see switchLib.services.HiddbgAbstractedPadHandle
     * @see switchLib.services.HiddbgAbstractedPadState
     *
     * @return ResultType
     */
    @:native("hiddbgGetAbstractedPadState")
    extern public static function hiddbgGetAbstractedPadState(handle:HiddbgAbstractedPadHandle, state:Pointer<HiddbgAbstractedPadState>):ResultType;

    /**
     * Similar to hiddbgGetAbstractedPadHandles except this also returns the state for each pad in
     * output array states.
     *
     * Only available with [5.0.0-8.1.0].
     *
     * @param handles Output array of HiddbgAbstractedPadHandle.
     * @param states Output array of HiddbgAbstractedPadState.
     * @param count Max number of entries for the handles/states arrays.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.HidDbg.hiddbgGetAbstractedPadHandles
     * @see switchLib.services.HiddbgAbstractedPadHandle
     * @see switchLib.services.HiddbgAbstractedPadState
     *
     * @return ResultType
     */
    @:native("hiddbgGetAbstractedPadsState")
    extern public static function hiddbgGetAbstractedPadsState(handles:Pointer<HiddbgAbstractedPadHandle>, states:Pointer<HiddbgAbstractedPadState>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Sets AutoPilot state for the specified pad.
     *
     * Only available with [5.0.0-8.1.0].
     *
     * @param AbstractedVirtualPadId This can be any unique value as long as it's within bounds. For
     * example, 0-7 is usable.
     * @param state HiddbgAbstractedPadState
     *
     * @see switchLib.services.HiddbgAbstractedPadState
     *
     * @return ResultType
     */
    @:native("hiddbgSetAutoPilotVirtualPadState")
    extern public static function hiddbgSetAutoPilotVirtualPadState(AbstractedVirtualPadId:Int8, state:ConstPointer<HiddbgAbstractedPadState>):ResultType;

    /**
     * Clears AutoPilot state for the specified pad set by hiddbgSetAutoPilotVirtualPadState.
     *
     * Only available with [5.0.0-8.1.0].
     *
     * @param AbstractedVirtualPadId Id from hiddbgSetAutoPilotVirtualPadState.
     *
     * @see switchLib.services.HidDbg.hiddbgSetAutoPilotVirtualPadState
     *
     * @return ResultType
     */
    @:native("hiddbgUnsetAutoPilotVirtualPadState")
    extern public static function hiddbgUnsetAutoPilotVirtualPadState(AbstractedVirtualPadId:Int8):ResultType;

    /**
     * Clears AutoPilot state for all pads set by hiddbgSetAutoPilotVirtualPadState.
     *
     * @see switchLib.services.HidDbg.hiddbgSetAutoPilotVirtualPadState
     *
     * @return ResultType
     */
    @:native("hiddbgUnsetAllAutoPilotVirtualPadState")
    extern public static function hiddbgUnsetAllAutoPilotVirtualPadState():ResultType;

    /**
     * Initialize Hdls.
     *
     * Only available with [7.0.0+].
     *
     * @param session_id [13.0.0+] HiddbgHdlsSessionId
     * @param buffer An existing buffer to be used as transfer memory.
     * @param size Size of the supplied buffer.
     *
     * @see switchLib.services.HiddbgHdlsSessionId
     *
     * @return ResultType
     */
    @:native("hiddbgAttachHdlsWorkBuffer")
    extern public static function hiddbgAttachHdlsWorkBuffer(session_id:Pointer<HiddbgHdlsSessionId>, buffer:Pointer<Void>, size:SizeT):ResultType;

    /**
     * Exit Hdls, must be called at some point prior to hiddbgExit.
     *
     * Only available with [7.0.0+].
     *
     * @param session_id [13.0.0+] HiddbgHdlsSessionId
     *
     * @see switchLib.services.HidDbg.hiddbgExit
     * @see switchLib.services.HiddbgHdlsSessionId
     *
     * @return ResultType
     */
    @:native("hiddbgReleaseHdlsWorkBuffer")
    extern public static function hiddbgReleaseHdlsWorkBuffer(session_id:HiddbgHdlsSessionId):ResultType;

    /**
     * Checks if the given device is still attached.
     *
     * Only available with [7.0.0+].
     *
     * @param session_id [13.0.0+] HiddbgHdlsSessionId
     * @param handle HiddbgHdlsHandle
     * @param out Whether the device is attached.
     *
     * @see switchLib.services.HiddbgHdlsSessionId
     * @see switchLib.services.HiddbgHdlsHandle
     *
     * @return ResultType
     */
    @:native("hiddbgIsHdlsVirtualDeviceAttached")
    extern public static function hiddbgIsHdlsVirtualDeviceAttached(session_id:HiddbgHdlsSessionId, handle:HiddbgHdlsHandle, out:Pointer<Bool>):ResultType;

    /**
     * Gets state for HiddbgHdlsNpadAssignment.
     *
     * Only available with [7.0.0+].
     *
     * @param session_id [13.0.0+] HiddbgHdlsSessionId
     * @param state HiddbgHdlsNpadAssignment
     *
     * @see switchLib.services.HiddbgHdlsNpadAssignment
     * @see switchLib.services.HiddbgHdlsSessionId
     *
     * @return ResultType
     */
    @:native("hiddbgDumpHdlsNpadAssignmentState")
    extern public static function hiddbgDumpHdlsNpadAssignmentState(session_id:HiddbgHdlsSessionId, state:Pointer<HiddbgHdlsNpadAssignment>):ResultType;

    /**
     * Gets state for HiddbgHdlsStateList.
     *
     * Only available with [7.0.0+].
     *
     * @param session_id [13.0.0+] HiddbgHdlsSessionId
     * @param state HiddbgHdlsStateList
     *
     * @see switchLib.services.HiddbgHdlsStateList
     * @see switchLib.services.HiddbgHdlsSessionId
     *
     * @return ResultType
     */
    @:native("hiddbgDumpHdlsStates")
    extern public static function hiddbgDumpHdlsStates(session_id:HiddbgHdlsSessionId, state:Pointer<HiddbgHdlsStateList>):ResultType;

    /**
     * Sets state for HiddbgHdlsNpadAssignment.
     *
     * Only available with [7.0.0+].
     *
     * @param session_id [13.0.0+] HiddbgHdlsSessionId
     * @param state HiddbgHdlsNpadAssignment
     * @param flag Flag
     *
     * @see switchLib.services.HiddbgHdlsNpadAssignment
     * @see switchLib.services.HiddbgHdlsSessionId
     *
     * @return ResultType
     */
    @:native("hiddbgApplyHdlsNpadAssignmentState")
    extern public static function hiddbgApplyHdlsNpadAssignmentState(session_id:HiddbgHdlsSessionId, state:ConstPointer<HiddbgHdlsNpadAssignment>, flag:Bool):ResultType;

    /**
     * Sets state for HiddbgHdlsStateList.
     *
     * The HiddbgHdlsState will be applied for each HiddbgHdlsHandle. If a HiddbgHdlsHandle is not
     * found, code similar to hiddbgAttachHdlsVirtualDevice will run with the HiddbgHdlsDeviceInfo,
     * then it will continue with applying state with the new device.
     *
     * Only available with [7.0.0+].
     *
     * @param session_id [13.0.0+] HiddbgHdlsSessionId
     * @param state HiddbgHdlsStateList
     *
     * @see switchLib.services.HiddbgHdlsStateList
     * @see switchLib.services.HiddbgHdlsState
     * @see switchLib.services.HiddbgHdlsHandle
     * @see switchLib.services.HidDbg.hiddbgAttachHdlsVirtualDevice
     * @see switchLib.services.HiddbgHdlsDeviceInfo
     * @see switchLib.services.HiddbgHdlsSessionId
     *
     * @return ResultType
     */
    @:native("hiddbgApplyHdlsStateList")
    extern public static function hiddbgApplyHdlsStateList(session_id:HiddbgHdlsSessionId, state:ConstPointer<HiddbgHdlsStateList>):ResultType;

    /**
     * Attach a device with the input info.
     *
     * Only available with [7.0.0+].
     *
     * @param handle HiddbgHdlsHandle
     * @param info HiddbgHdlsDeviceInfo
     *
     * @see switchLib.services.HiddbgHdlsHandle
     * @see switchLib.services.HiddbgHdlsDeviceInfo
     *
     * @return ResultType
     */
    @:native("hiddbgAttachHdlsVirtualDevice")
    extern public static function hiddbgAttachHdlsVirtualDevice(handle:Pointer<HiddbgHdlsHandle>, info:ConstPointer<HiddbgHdlsDeviceInfo>):ResultType;

    /**
     * Detach the specified device.
     *
     * Only available with [7.0.0+].
     *
     * @param handle HiddbgHdlsHandle
     *
     * @see switchLib.services.HiddbgHdlsHandle
     *
     * @return ResultType
     */
    @:native("hiddbgDetachHdlsVirtualDevice")
    extern public static function hiddbgDetachHdlsVirtualDevice(handle:HiddbgHdlsHandle):ResultType;

    /**
     * Sets state for the specified device.
     *
     * Only available with [7.0.0+].
     *
     * @param handle HiddbgHdlsHandle
     * @param state HiddbgHdlsState
     *
     * @see switchLib.services.HiddbgHdlsHandle
     * @see switchLib.services.HiddbgHdlsState
     *
     * @return ResultType
     */
    @:native("hiddbgSetHdlsState")
    extern public static function hiddbgSetHdlsState(handle:HiddbgHdlsHandle, state:ConstPointer<HiddbgHdlsState>):ResultType;
}

/**
 * AbstractedPadHandle
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgAbstractedPadHandle")
@:structAccess
extern class HiddbgAbstractedPadHandle {
    /**
     * Handle
     */
    @:native("handle")
    extern public var handle:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AbstractedPadState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgAbstractedPadState")
@:structAccess
extern class HiddbgAbstractedPadState {
    /**
     * Type. Converted to HiddbgHdlsDeviceInfoV7::type internally by
     * hiddbgSetAutoPilotVirtualPadState. BIT(0) -> BIT(0), BIT(1) -> BIT(15), BIT(2-3) -> BIT(1-2),
     * BIT(4-5) -> BIT(1-2), BIT(6) -> BIT(3). BIT(7-11) -> BIT(11-15), BIT(12-14) -> BIT(12-14),
     * BIT(15) -> BIT(17), BIT(31) -> BIT(21).
     *
     * @see switchLib.services.HidDbg.hiddbgSetAutoPilotVirtualPadState
     */
    @:native("type")
    extern public var type:UInt32;

    /**
     * Flags. Only bit0 is used by hiddbgSetAutoPilotVirtualPadState, when clear it will skip using
     * the rest of the input and run hiddbgUnsetAutoPilotVirtualPadState internally.
     *
     * @see switchLib.services.HidDbg.hiddbgSetAutoPilotVirtualPadState
     * @see switchLib.services.HidDbg.hiddbgUnsetAutoPilotVirtualPadState
     */
    @:native("flags")
    extern public var flags:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * RGBA Single Body Color
     */
    @:native("singleColorBody")
    extern public var singleColorBody:UInt32;

    /**
     * RGBA Single Buttons Color
     */
    @:native("singleColorButtons")
    extern public var singleColorButtons:UInt32;

    /**
     * See HiddbgHdlsDeviceInfo::npadInterfaceType.
     */
    @:native("npadInterfaceType")
    extern public var npadInterfaceType:UInt8;

    /**
     * Padding
     */
    @:native("pad2")
    extern public var pad2:RawPointer<UInt8>;

    /**
     * State
     */
    @:native("state")
    extern public var state:HiddbgHdlsStateV7;

    /**
     * Unused with hiddbgSetAutoPilotVirtualPadState. Not set by hiddbgGetAbstractedPadsState.
     *
     * @see switchLib.services.HidDbg.hiddbgSetAutoPilotVirtualPadState
     * @see switchLib.services.HidDbg.hiddbgGetAbstractedPadsState
     */
    @:native("unused")
    extern public var unused:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * State for overriding HidDebugPadState.
 *
 * @see switchLib.services.HidDebugPadState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgDebugPadAutoPilotState")
@:structAccess
extern class HiddbgDebugPadAutoPilotState {
    /**
     * Bitfield of HidDebugPadAttribute.
     *
     * @see switchLib.services.HidDebugPadAttribute
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * Bitfield of HidDebugPadButton.
     *
     * @see switchLib.services.HidDebugPadButton
     */
    @:native("buttons")
    extern public var buttons:UInt32;

    /**
     * AnalogStickL
     */
    @:native("analog_stick_l")
    extern public var analog_stick_l:HidAnalogStickState;

    /**
     * AnalogStickR
     */
    @:native("analog_stick_r")
    extern public var analog_stick_r:HidAnalogStickState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsDeviceInfo, for [9.0.0+]. Converted to/from HiddbgHdlsDeviceInfoV7 on prior sysvers.
 *
 * @see switchLib.services.HiddbgHdlsDeviceInfoV7
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsDeviceInfo")
@:structAccess
extern class HiddbgHdlsDeviceInfo {
    /**
     * HidDeviceType
     *
     * @see switchLib.services.HidDeviceType
     */
    @:native("deviceType")
    extern public var deviceType:UInt8;

    /**
     * HidNpadInterfaceType. Additional type field used with the above type field (only applies to
     * ::HidDeviceType_JoyRight1, ::HidDeviceType_JoyLeft2, ::HidDeviceType_FullKey3, and
     * ::HidDeviceType_System19), if the value doesn't match one of the following a default is used.
     * ::HidDeviceType_FullKey3: ::HidNpadInterfaceType_USB indicates that the controller is
     * connected via USB. :::HidDeviceType_System19: ::HidNpadInterfaceType_USB = unknown. When
     * value is ::HidNpadInterfaceType_Rail, state is merged with an existing controller (with
     * ::HidDeviceType_JoyRight1 / ::HidDeviceType_JoyLeft2). Otherwise, it's a dedicated
     * controller.
     *
     * @see switchLib.services.HidNpadInterfaceType
     */
    @:native("npadInterfaceType")
    extern public var npadInterfaceType:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * RGBA Single Body Color.
     */
    @:native("singleColorBody")
    extern public var singleColorBody:UInt32;

    /**
     * RGBA Single Buttons Color.
     */
    @:native("singleColorButtons")
    extern public var singleColorButtons:UInt32;

    /**
     * [9.0.0+] RGBA Left Grip Color.
     */
    @:native("colorLeftGrip")
    extern public var colorLeftGrip:UInt32;

    /**
     * [9.0.0+] RGBA Right Grip Color.
     */
    @:native("colorRightGrip")
    extern public var colorRightGrip:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsHandle
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsHandle")
@:structAccess
extern class HiddbgHdlsHandle {
    /**
     * Handle
     */
    @:native("handle")
    extern public var handle:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsNpadAssignment. Same controllers as HiddbgHdlsStateList, with different entry data.
 *
 * @see switchLib.services.HiddbgHdlsStateList
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsNpadAssignment")
@:structAccess
extern class HiddbgHdlsNpadAssignment {
    /**
     * Total entries for the below entries.
     */
    @:native("total_entries")
    extern public var total_entries:Int32;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * HiddbgHdlsNpadAssignmentEntry
     *
     * @see switchLib.services.HiddbgHdlsNpadAssignmentEntry
     */
    @:native("entries")
    extern public var entries:RawPointer<HiddbgHdlsNpadAssignmentEntry>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsSessionId, returned by hiddbgAttachHdlsWorkBuffer.
 *
 * @see switchLib.services.HidDbg.hiddbgAttachHdlsWorkBuffer
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsSessionId")
@:structAccess
extern class HiddbgHdlsSessionId {
    /**
     * Id
     */
    @:native("id")
    extern public var id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsState, for [12.0.0+].
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsState")
@:structAccess
extern class HiddbgHdlsState {
    /**
     * BatteryLevel for the main PowerInfo, see HidPowerInfo.
     *
     * @see switchLib.services.HidPowerInfo
     */
    @:native("battery_level")
    extern public var battery_level:UInt32;

    /**
     * Used to set the main PowerInfo for HidNpadSystemProperties. BIT(0) -> IsPowered, BIT(1) ->
     * IsCharging.
     *
     * @see switchLib.services.HidNpadSystemProperties
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * See HiddbgNpadButton. [9.0.0+] Masked with 0xfffffffff00fffff.
     *
     * @see switchLib.services.HiddbgNpadButton
     */
    @:native("buttons")
    extern public var buttons:UInt64;

    /**
     * AnalogStickL
     */
    @:native("analog_stick_l")
    extern public var analog_stick_l:HidAnalogStickState;

    /**
     * AnalogStickR
     */
    @:native("analog_stick_r")
    extern public var analog_stick_r:HidAnalogStickState;

    /**
     * VirtualSixAxisSensorAcceleration
     */
    @:native("six_axis_sensor_acceleration")
    extern public var six_axis_sensor_acceleration:HidVector;

    /**
     * VirtualSixAxisSensorAngle
     */
    @:native("six_axis_sensor_angle")
    extern public var six_axis_sensor_angle:HidVector;

    /**
     * Bitfield of HiddbgHdlsAttribute.
     *
     * @see switchLib.services.HiddbgHdlsAttribute
     */
    @:native("attribute")
    extern public var attribute:UInt32;

    /**
     * Indicator. Unused for input.
     */
    @:native("indicator")
    extern public var indicator:UInt8;

    /**
     * Padding
     */
    @:native("padding")
    extern public var padding:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HdlsStateList, for [12.0.0+].
 * This contains a list of all controllers, including non-virtual controllers.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgHdlsStateList")
@:structAccess
extern class HiddbgHdlsStateList {
    /**
     * Total entries for the below entries.
     */
    @:native("total_entries")
    extern public var total_entries:Int32;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * HiddbgHdlsStateListEntry
     *
     * @see switchLib.services.HiddbgHdlsStateListEntry
     */
    @:native("entries")
    extern public var entries:RawPointer<HiddbgHdlsStateListEntry>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * State for overriding HidKeyboardState.
 *
 * @see switchLib.services.HidKeyboardState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgKeyboardAutoPilotState")
@:structAccess
extern class HiddbgKeyboardAutoPilotState {
    /**
     * Bitfield of HidKeyboardModifier.
     *
     * @see switchLib.services.HidKeyboardModifier
     */
    @:native("modifiers")
    extern public var modifiers:UInt64;

    /**
     * keys
     */
    @:native("keys")
    extern public var keys:RawPointer<UInt64>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * State for overriding HidMouseState.
 *
 * @see switchLib.services.HidMouseState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgMouseAutoPilotState")
@:structAccess
extern class HiddbgMouseAutoPilotState {
    /**
     * X
     */
    @:native("x")
    extern public var x:Int32;

    /**
     * Y
     */
    @:native("y")
    extern public var y:Int32;

    /**
     * DeltaX
     */
    @:native("delta_x")
    extern public var delta_x:Int32;

    /**
     * DeltaY
     */
    @:native("delta_y")
    extern public var delta_y:Int32;

    /**
     * WheelDelta
     */
    @:native("wheel_delta")
    extern public var wheel_delta:Int32;

    /**
     * Bitfield of HidMouseButton.
     *
     * @see switchLib.services.HidMouseButton
     */
    @:native("buttons")
    extern public var buttons:UInt32;

    /**
     * Bitfield of HidMouseAttribute.
     *
     * @see switchLib.services.HidMouseAttribute
     */
    @:native("attributes")
    extern public var attributes:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * State for overriding SleepButtonState.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HiddbgSleepButtonAutoPilotState")
@:structAccess
extern class HiddbgSleepButtonAutoPilotState {
    /**
     * Bitfield of buttons, only bit0 is used.
     */
    @:native("buttons")
    extern public var buttons:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
