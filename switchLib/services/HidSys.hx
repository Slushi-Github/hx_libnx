// hidsys.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.runtime.*;
import switchLib.kernel.*;
import switchLib.services.Hid;
import switchLib.services.BtDrv;

/**
 * Mini Cycle struct for HidsysNotificationLedPattern.
 *
 * @see switchLib.services.HidsysNotificationLedPattern
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidsysNotificationLedPatternCycle")
@:structAccess
extern class HidsysNotificationLedPatternCycle {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Selects what button to map to.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidcfgDigitalButtonAssignment")
extern class HidcfgDigitalButtonAssignment {
    /**
     * A
     */
    @:native("HidcfgDigitalButtonAssignment_A")
    extern public static var HidcfgDigitalButtonAssignment_A(default, never):Int;

    /**
     * B
     */
    @:native("HidcfgDigitalButtonAssignment_B")
    extern public static var HidcfgDigitalButtonAssignment_B(default, never):Int;

    /**
     * X
     */
    @:native("HidcfgDigitalButtonAssignment_X")
    extern public static var HidcfgDigitalButtonAssignment_X(default, never):Int;

    /**
     * Y
     */
    @:native("HidcfgDigitalButtonAssignment_Y")
    extern public static var HidcfgDigitalButtonAssignment_Y(default, never):Int;

    /**
     * Left Stick Button
     */
    @:native("HidcfgDigitalButtonAssignment_StickL")
    extern public static var HidcfgDigitalButtonAssignment_StickL(default, never):Int;

    /**
     * Right Stick Button
     */
    @:native("HidcfgDigitalButtonAssignment_StickR")
    extern public static var HidcfgDigitalButtonAssignment_StickR(default, never):Int;

    /**
     * L
     */
    @:native("HidcfgDigitalButtonAssignment_L")
    extern public static var HidcfgDigitalButtonAssignment_L(default, never):Int;

    /**
     * R
     */
    @:native("HidcfgDigitalButtonAssignment_R")
    extern public static var HidcfgDigitalButtonAssignment_R(default, never):Int;

    /**
     * ZL
     */
    @:native("HidcfgDigitalButtonAssignment_ZL")
    extern public static var HidcfgDigitalButtonAssignment_ZL(default, never):Int;

    /**
     * ZR
     */
    @:native("HidcfgDigitalButtonAssignment_ZR")
    extern public static var HidcfgDigitalButtonAssignment_ZR(default, never):Int;

    /**
     * Select / Minus
     */
    @:native("HidcfgDigitalButtonAssignment_Select")
    extern public static var HidcfgDigitalButtonAssignment_Select(default, never):Int;

    /**
     * Start / Plus
     */
    @:native("HidcfgDigitalButtonAssignment_Start")
    extern public static var HidcfgDigitalButtonAssignment_Start(default, never):Int;

    /**
     * Left
     */
    @:native("HidcfgDigitalButtonAssignment_Left")
    extern public static var HidcfgDigitalButtonAssignment_Left(default, never):Int;

    /**
     * Up
     */
    @:native("HidcfgDigitalButtonAssignment_Up")
    extern public static var HidcfgDigitalButtonAssignment_Up(default, never):Int;

    /**
     * Right
     */
    @:native("HidcfgDigitalButtonAssignment_Right")
    extern public static var HidcfgDigitalButtonAssignment_Right(default, never):Int;

    /**
     * Down
     */
    @:native("HidcfgDigitalButtonAssignment_Down")
    extern public static var HidcfgDigitalButtonAssignment_Down(default, never):Int;

    /**
     * SL on Left controller.
     */
    @:native("HidcfgDigitalButtonAssignment_LeftSL")
    extern public static var HidcfgDigitalButtonAssignment_LeftSL(default, never):Int;

    /**
     * SR on Left controller.
     */
    @:native("HidcfgDigitalButtonAssignment_LeftSR")
    extern public static var HidcfgDigitalButtonAssignment_LeftSR(default, never):Int;

    /**
     * SL on Right controller.
     */
    @:native("HidcfgDigitalButtonAssignment_RightSL")
    extern public static var HidcfgDigitalButtonAssignment_RightSL(default, never):Int;

    /**
     * SR on Right controller.
     */
    @:native("HidcfgDigitalButtonAssignment_RightSR")
    extern public static var HidcfgDigitalButtonAssignment_RightSR(default, never):Int;

    /**
     * HomeButton
     */
    @:native("HidcfgDigitalButtonAssignment_HomeButton")
    extern public static var HidcfgDigitalButtonAssignment_HomeButton(default, never):Int;

    /**
     * CaptureButton
     */
    @:native("HidcfgDigitalButtonAssignment_CaptureButton")
    extern public static var HidcfgDigitalButtonAssignment_CaptureButton(default, never):Int;

    /**
     * Invalid / Disabled
     */
    @:native("HidcfgDigitalButtonAssignment_Invalid")
    extern public static var HidcfgDigitalButtonAssignment_Invalid(default, never):Int;
}

/**
 * AnalogStickRotation
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidcfgAnalogStickRotation")
extern class HidcfgAnalogStickRotation {
    /**
     * None
     */
    @:native("HidcfgAnalogStickRotation_None")
    extern public static var HidcfgAnalogStickRotation_None(default, never):Int;

    /**
     * Clockwise90
     */
    @:native("HidcfgAnalogStickRotation_Clockwise90")
    extern public static var HidcfgAnalogStickRotation_Clockwise90(default, never):Int;

    /**
     * Anticlockwise90
     */
    @:native("HidcfgAnalogStickRotation_Anticlockwise90")
    extern public static var HidcfgAnalogStickRotation_Anticlockwise90(default, never):Int;
}

/**
 * UniquePadType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidsysUniquePadType")
extern class HidsysUniquePadType {
    /**
     * Embedded
     */
    @:native("HidsysUniquePadType_Embedded")
    extern public static var HidsysUniquePadType_Embedded(default, never):Int;

    /**
     * FullKeyController
     */
    @:native("HidsysUniquePadType_FullKeyController")
    extern public static var HidsysUniquePadType_FullKeyController(default, never):Int;

    /**
     * RightController
     */
    @:native("HidsysUniquePadType_RightController")
    extern public static var HidsysUniquePadType_RightController(default, never):Int;

    /**
     * LeftController
     */
    @:native("HidsysUniquePadType_LeftController")
    extern public static var HidsysUniquePadType_LeftController(default, never):Int;

    /**
     * DebugPadController
     */
    @:native("HidsysUniquePadType_DebugPadController")
    extern public static var HidsysUniquePadType_DebugPadController(default, never):Int;
}

/**
 * AnalogStickAssignment
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidcfgAnalogStickAssignment")
@:structAccess
extern class HidcfgAnalogStickAssignment {
    /**
     * HidcfgAnalogStickRotation
     *
     * @see switchLib.services.HidcfgAnalogStickRotation
     */
    @:native("rotation")
    extern public var rotation:UInt32;

    /**
     * IsPairedStickAssigned
     */
    @:native("is_paired_stick_assigned")
    extern public var is_paired_stick_assigned:UInt8;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author exelix, yellows8, ndeadly
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class HidSys {
    /**
     * Initialize hidsys.
     *
     * @return ResultType
     */
    @:native("hidsysInitialize")
    extern public static function hidsysInitialize():ResultType;

    /**
     * Exit hidsys.
     */
    @:native("hidsysExit")
    extern public static function hidsysExit():Void;

    /**
     * Gets the Service object for the actual hidsys service session.
     *
     * @return Pointer<Service>
     */
    @:native("hidsysGetServiceSession")
    extern public static function hidsysGetServiceSession():Pointer<Service>;

    /**
     * SendKeyboardLockKeyEvent
     *
     * @param events Bitfield of HidKeyboardLockKeyEvent.
     *
     * @see switchLib.services.HidKeyboardLockKeyEvent
     *
     * @return ResultType
     */
    @:native("hidsysSendKeyboardLockKeyEvent")
    extern public static function hidsysSendKeyboardLockKeyEvent(events:UInt32):ResultType;

    /**
     * Gets an Event which is signaled when HidHomeButtonState is updated.
     *
     * The Event must be closed by the user once finished with it.
     *
     * This generally shouldn't be used, since AM-sysmodule uses it internally.
     *
     * @param out_event Output Event.
     * @param autoclear autoclear.
     *
     * @return ResultType
     */
    @:native("hidsysAcquireHomeButtonEventHandle")
    extern public static function hidsysAcquireHomeButtonEventHandle(out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * Activates the HomeButton sharedmem.
     *
     * This generally shouldn't be used, since AM-sysmodule uses it internally.
     *
     * @return ResultType
     */
    @:native("hidsysActivateHomeButton")
    extern public static function hidsysActivateHomeButton():ResultType;

    /**
     * Gets an Event which is signaled when HidSleepButtonState is updated.
     *
     * The Event must be closed by the user once finished with it.
     *
     * This generally shouldn't be used, since AM-sysmodule uses it internally.
     *
     * @param out_event Output Event.
     * @param autoclear autoclear.
     *
     * @return ResultType
     */
    @:native("hidsysAcquireSleepButtonEventHandle")
    extern public static function hidsysAcquireSleepButtonEventHandle(out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * Activates the SleepButton sharedmem.
     *
     * This generally shouldn't be used, since AM-sysmodule uses it internally.
     *
     * @return ResultType
     */
    @:native("hidsysActivateSleepButton")
    extern public static function hidsysActivateSleepButton():ResultType;

    /**
     * Gets an Event which is signaled when HidCaptureButtonState is updated.
     *
     * The Event must be closed by the user once finished with it.
     *
     * This generally shouldn't be used, since AM-sysmodule uses it internally.
     *
     * @param out_event Output Event.
     * @param autoclear autoclear.
     *
     * @return ResultType
     */
    @:native("hidsysAcquireCaptureButtonEventHandle")
    extern public static function hidsysAcquireCaptureButtonEventHandle(out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * Activates the CaptureButton sharedmem.
     *
     * This generally shouldn't be used, since AM-sysmodule uses it internally.
     *
     * @return ResultType
     */
    @:native("hidsysActivateCaptureButton")
    extern public static function hidsysActivateCaptureButton():ResultType;

    /**
     * Applies npad system common policy.
     *
     * @return ResultType
     */
    @:native("hidsysApplyNpadSystemCommonPolicy")
    extern public static function hidsysApplyNpadSystemCommonPolicy():ResultType;

    /**
     * Gets the npad id type of the last controller that was active.
     *
     * @param out of HidNpadIdType.
     *
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidsysGetLastActiveNpad")
    extern public static function hidsysGetLastActiveNpad(out:Pointer<UInt32>):ResultType;

    /**
     * Gets the SupportedNpadStyleSet for the CallerApplet. applet must be initialized in order to
     * use this (uses appletGetAppletResourceUserIdOfCallerApplet).
     *
     * Only available on [6.0.0+].
     *
     * @param out Bitmask of HidNpadStyleTag.
     *
     * @see switchLib.services.Applet.appletGetAppletResourceUserIdOfCallerApplet
     * @see switchLib.services.HidNpadStyleTag
     *
     * @return ResultType
     */
    @:native("hidsysGetSupportedNpadStyleSetOfCallerApplet")
    extern public static function hidsysGetSupportedNpadStyleSetOfCallerApplet(out:Pointer<UInt32>):ResultType;

    /**
     * Gets the HidNpadInterfaceType for the specified controller.
     *
     * Only available on [10.0.0+].
     *
     * @param id HidNpadIdType
     * @param out HidNpadInterfaceType
     *
     * @see switchLib.services.HidNpadInterfaceType
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidsysGetNpadInterfaceType")
    extern public static function hidsysGetNpadInterfaceType(id:Int, out:Pointer<UInt8>):ResultType;

    /**
     * GetNpadLeftRightInterfaceType
     *
     * Only available on [10.0.0+].
     *
     * @param id HidNpadIdType
     * @param out0 HidNpadInterfaceType
     * @param out1 HidNpadInterfaceType
     *
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidNpadInterfaceType
     *
     * @return ResultType
     */
    @:native("hidsysGetNpadLeftRightInterfaceType")
    extern public static function hidsysGetNpadLeftRightInterfaceType(id:Int, out0:Pointer<UInt8>, out1:Pointer<UInt8>):ResultType;

    /**
     * HasBattery
     *
     * Only available on [10.0.0+].
     *
     * @param id HidNpadIdType
     * @param out Output flag.
     *
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidsysHasBattery")
    extern public static function hidsysHasBattery(id:Int, out:Pointer<Bool>):ResultType;

    /**
     * HasLeftRightBattery
     *
     * Only available on [10.0.0+].
     *
     * @param id HidNpadIdType
     * @param out0 Output flag.
     * @param out1 Output flag.
     *
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidsysHasLeftRightBattery")
    extern public static function hidsysHasLeftRightBattery(id:Int, out0:Pointer<Bool>, out1:Pointer<Bool>):ResultType;

    /**
     * Gets the UniquePadIds for the specified controller.
     *
     * Only available on [3.0.0+].
     *
     * @param id HidNpadIdType
     * @param unique_pad_ids Output array of HidsysUniquePadId.
     * @param count Max number of entries for the unique_pad_ids array.
     * @param total_out Total output array entries. Optional, can be NULL.
     *
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysGetUniquePadsFromNpad")
    extern public static function hidsysGetUniquePadsFromNpad(id:Int, unique_pad_ids:Pointer<HidsysUniquePadId>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * EnableAppletToGetInput
     *
     * @param enable Input flag.
     *
     * @return ResultType
     */
    @:native("hidsysEnableAppletToGetInput")
    extern public static function hidsysEnableAppletToGetInput(enable:Bool):ResultType;

    /**
     * EnableHandheldHids
     *
     * @return ResultType
     */
    @:native("hidsysEnableHandheldHids")
    extern public static function hidsysEnableHandheldHids():ResultType;

    /**
     * DisableHandheldHids
     *
     * @return ResultType
     */
    @:native("hidsysDisableHandheldHids")
    extern public static function hidsysDisableHandheldHids():ResultType;

    /**
     * SetJoyConRailEnabled
     *
     * Only available on [9.0.0+].
     *
     * @param enable Input flag.
     *
     * @return ResultType
     */
    @:native("hidsysSetJoyConRailEnabled")
    extern public static function hidsysSetJoyConRailEnabled(enable:Bool):ResultType;

    /**
     * IsJoyConRailEnabled
     *
     * Only available on [9.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsJoyConRailEnabled")
    extern public static function hidsysIsJoyConRailEnabled(out:Pointer<Bool>):ResultType;

    /**
     * IsHandheldHidsEnabled
     *
     * Only available on [10.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsHandheldHidsEnabled")
    extern public static function hidsysIsHandheldHidsEnabled(out:Pointer<Bool>):ResultType;

    /**
     * IsJoyConAttachedOnAllRail
     *
     * Only available on [11.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsJoyConAttachedOnAllRail")
    extern public static function hidsysIsJoyConAttachedOnAllRail(out:Pointer<Bool>):ResultType;

    /**
     * IsInvertedControllerConnectedOnRail
     *
     * Only available on [19.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsInvertedControllerConnectedOnRail")
    extern public static function hidsysIsInvertedControllerConnectedOnRail(out:Pointer<Bool>):ResultType;

    /**
     * AcquireUniquePadConnectionEventHandle
     *
     * @param out_event Output Event.
     *
     * @return ResultType
     */
    @:native("hidsysAcquireUniquePadConnectionEventHandle")
    extern public static function hidsysAcquireUniquePadConnectionEventHandle(out_event:Pointer<Event>):ResultType;

    /**
     * Gets a list of all UniquePadIds.
     *
     * @param unique_pad_ids Output array of HidsysUniquePadId.
     * @param count Max number of entries for the unique_pad_ids array.
     * @param total_out Total output array entries. Optional, can be NULL.
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysGetUniquePadIds")
    extern public static function hidsysGetUniquePadIds(unique_pad_ids:Pointer<HidsysUniquePadId>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * AcquireJoyDetachOnBluetoothOffEventHandle
     *
     * @param out_event Output Event.
     * @param autoclear autoclear.
     *
     * @return ResultType
     */
    @:native("hidsysAcquireJoyDetachOnBluetoothOffEventHandle")
    extern public static function hidsysAcquireJoyDetachOnBluetoothOffEventHandle(out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * GetUniquePadBluetoothAddress
     *
     * Only available on [3.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param address BtdrvAddress
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("hidsysGetUniquePadBluetoothAddress")
    extern public static function hidsysGetUniquePadBluetoothAddress(unique_pad_id:HidsysUniquePadId, address:Pointer<BtdrvAddress>):ResultType;

    /**
     * DisconnectUniquePad
     *
     * Only available on [3.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysDisconnectUniquePad")
    extern public static function hidsysDisconnectUniquePad(unique_pad_id:HidsysUniquePadId):ResultType;

    /**
     * GetUniquePadType
     *
     * Only available on [5.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param pad_type HidsysUniquePadType
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidsysUniquePadType
     *
     * @return ResultType
     */
    @:native("hidsysGetUniquePadType")
    extern public static function hidsysGetUniquePadType(unique_pad_id:HidsysUniquePadId, pad_type:Pointer<HidsysUniquePadType>):ResultType;

    /**
     * GetUniquePadInterface
     *
     * Only available on [5.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param interface_ HidNpadInterfaceType
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidNpadInterfaceType
     *
     * @return ResultType
     */
    @:native("hidsysGetUniquePadInterface")
    extern public static function hidsysGetUniquePadInterface(unique_pad_id:HidsysUniquePadId, interface_:Pointer<HidNpadInterfaceType>):ResultType;

    /**
     * Gets the HidsysUniquePadSerialNumber.
     *
     * Only available on [5.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param serial HidsysUniquePadSerialNumber
     *
     * @see switchLib.services.HidsysUniquePadSerialNumber
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysGetUniquePadSerialNumber")
    extern public static function hidsysGetUniquePadSerialNumber(unique_pad_id:HidsysUniquePadId, serial:Pointer<HidsysUniquePadSerialNumber>):ResultType;

    /**
     * GetUniquePadControllerNumber
     *
     * Only available on [5.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param number Controller number.
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysGetUniquePadControllerNumber")
    extern public static function hidsysGetUniquePadControllerNumber(unique_pad_id:HidsysUniquePadId, number:Pointer<UInt64>):ResultType;

    /**
     * Sets the HOME-button notification LED pattern, for the specified controller.
     *
     * Generally this should only be used if hidsysSetNotificationLedPatternWithTimeout is not
     * usable.
     *
     * Only available on [7.0.0+].
     *
     * @param pattern HidsysNotificationLedPattern
     * @param unique_pad_id HidsysUniquePadId
     *
     * @see switchLib.services.HidSys.hidsysSetNotificationLedPatternWithTimeout
     * @see switchLib.services.HidsysNotificationLedPattern
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysSetNotificationLedPattern")
    extern public static function hidsysSetNotificationLedPattern(pattern:ConstPointer<HidsysNotificationLedPattern>, unique_pad_id:HidsysUniquePadId):ResultType;

    /**
     * Sets the HOME-button notification LED pattern, for the specified controller. The LED will
     * automatically be disabled once the specified timeout occurs.
     *
     * Only available on [9.0.0+], and with controllers which have the [9.0.0+] firmware installed.
     *
     * @param pattern HidsysNotificationLedPattern
     * @param unique_pad_id HidsysUniquePadId
     * @param timeout Timeout in nanoseconds.
     *
     * @see switchLib.services.HidsysNotificationLedPattern
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysSetNotificationLedPatternWithTimeout")
    extern public static function hidsysSetNotificationLedPatternWithTimeout(pattern:ConstPointer<HidsysNotificationLedPattern>, unique_pad_id:HidsysUniquePadId, timeout:UInt64):ResultType;

    /**
     * IsUsbFullKeyControllerEnabled
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsUsbFullKeyControllerEnabled")
    extern public static function hidsysIsUsbFullKeyControllerEnabled(out:Pointer<Bool>):ResultType;

    /**
     * EnableUsbFullKeyController
     *
     * Only available on [3.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("hidsysEnableUsbFullKeyController")
    extern public static function hidsysEnableUsbFullKeyController(flag:Bool):ResultType;

    /**
     * IsUsbConnected
     *
     * Only available on [3.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param out Output flag.
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysIsUsbConnected")
    extern public static function hidsysIsUsbConnected(unique_pad_id:HidsysUniquePadId, out:Pointer<Bool>):ResultType;

    /**
     * GetTouchScreenDefaultConfiguration
     *
     * Only available on [9.0.0+].
     *
     * @param touch_screen_configuration HidTouchScreenConfigurationForNx.
     *
     * @see switchLib.services.HidTouchScreenConfigurationForNx
     *
     * @return ResultType
     */
    @:native("hidsysGetTouchScreenDefaultConfiguration")
    extern public static function hidsysGetTouchScreenDefaultConfiguration(touch_screen_configuration:Pointer<HidTouchScreenConfigurationForNx>):ResultType;

    /**
     * IsFirmwareUpdateNeededForNotification
     *
     * Only available on [9.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param out Output flag.
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysIsFirmwareUpdateNeededForNotification")
    extern public static function hidsysIsFirmwareUpdateNeededForNotification(unique_pad_id:HidsysUniquePadId, out:Pointer<Bool>):ResultType;

    /**
     * Legacy IsButtonConfigSupported.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysIsButtonConfigSupported
     * instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidSys.hidsysIsButtonConfigSupported
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysLegacyIsButtonConfigSupported")
    extern public static function hidsysLegacyIsButtonConfigSupported(unique_pad_id:HidsysUniquePadId, out:Pointer<Bool>):ResultType;

    /**
     * IsButtonConfigSupported
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use
     * hidsysLegacyIsButtonConfigSupported instead.
     *
     * @param addr BtdrvAddress
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidSys.hidsysLegacyIsButtonConfigSupported
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("hidsysIsButtonConfigSupported")
    extern public static function hidsysIsButtonConfigSupported(addr:BtdrvAddress, out:Pointer<Bool>):ResultType;

    /**
     * IsButtonConfigEmbeddedSupported
     *
     * Only available on [11.0.0-17.0.1].
     *
     * @param out Output bool flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsButtonConfigEmbeddedSupported")
    extern public static function hidsysIsButtonConfigEmbeddedSupported(out:Pointer<Bool>):ResultType;

    /**
     * Legacy DeleteButtonConfig.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysDeleteButtonConfig instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     *
     * @see switchLib.services.HidSys.hidsysDeleteButtonConfig
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysLegacyDeleteButtonConfig")
    extern public static function hidsysLegacyDeleteButtonConfig(unique_pad_id:HidsysUniquePadId):ResultType;

    /**
     * DeleteButtonConfig
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use hidsysLegacyDeleteButtonConfig
     * instead.
     *
     * @param addr BtdrvAddress
     *
     * @see switchLib.services.HidSys.hidsysLegacyDeleteButtonConfig
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("hidsysDeleteButtonConfig")
    extern public static function hidsysDeleteButtonConfig(addr:BtdrvAddress):ResultType;

    /**
     * DeleteButtonConfigEmbedded
     *
     * Only available on [11.0.0-17.0.1].
     *
     * @return ResultType
     */
    @:native("hidsysDeleteButtonConfigEmbedded")
    extern public static function hidsysDeleteButtonConfigEmbedded():ResultType;

    /**
     * Legacy SetButtonConfigEnabled.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysSetButtonConfigEnabled
     * instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param flag Input flag.
     *
     * @see switchLib.services.HidSys.hidsysSetButtonConfigEnabled
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysLegacySetButtonConfigEnabled")
    extern public static function hidsysLegacySetButtonConfigEnabled(unique_pad_id:HidsysUniquePadId, flag:Bool):ResultType;

    /**
     * SetButtonConfigEnabled
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use hidsysLegacySetButtonConfigEnabled
     * instead.
     *
     * @param addr BtdrvAddress
     * @param flag Input flag.
     *
     * @see switchLib.services.HidSys.hidsysLegacySetButtonConfigEnabled
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigEnabled")
    extern public static function hidsysSetButtonConfigEnabled(addr:BtdrvAddress, flag:Bool):ResultType;

    /**
     * SetButtonConfigEmbeddedEnabled
     *
     * Only available on [11.0.0-17.0.1].
     *
     * @param flag Input flag.
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigEmbeddedEnabled")
    extern public static function hidsysSetButtonConfigEmbeddedEnabled(flag:Bool):ResultType;

    /**
     * Legacy IsButtonConfigEnabled.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysIsButtonConfigEnabled
     * instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidSys.hidsysIsButtonConfigEnabled
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysLegacyIsButtonConfigEnabled")
    extern public static function hidsysLegacyIsButtonConfigEnabled(unique_pad_id:HidsysUniquePadId, out:Pointer<Bool>):ResultType;

    /**
     * IsButtonConfigEnabled
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use hidsysLegacyIsButtonConfigEnabled
     * instead.
     *
     * @param addr BtdrvAddress
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidSys.hidsysLegacyIsButtonConfigEnabled
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("hidsysIsButtonConfigEnabled")
    extern public static function hidsysIsButtonConfigEnabled(addr:BtdrvAddress, out:Pointer<Bool>):ResultType;

    /**
     * IsButtonConfigEmbeddedEnabled
     *
     * Only available on [11.0.0-17.0.1].
     *
     * @param out Output bool flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsButtonConfigEmbeddedEnabled")
    extern public static function hidsysIsButtonConfigEmbeddedEnabled(out:Pointer<Bool>):ResultType;

    /**
     * Legacy SetButtonConfigEmbedded.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysSetButtonConfigEmbedded
     * instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidsysButtonConfigEmbedded
     *
     * @see switchLib.services.HidSys.hidsysSetButtonConfigEmbedded
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidsysButtonConfigEmbedded
     *
     * @return ResultType
     */
    @:native("hidsysLegacySetButtonConfigEmbedded")
    extern public static function hidsysLegacySetButtonConfigEmbedded(unique_pad_id:HidsysUniquePadId, config:ConstPointer<HidsysButtonConfigEmbedded>):ResultType;

    /**
     * SetButtonConfigEmbedded
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use
     * hidsysLegacySetButtonConfigEmbedded instead.
     *
     * @param config HidsysButtonConfigEmbedded
     *
     * @see switchLib.services.HidSys.hidsysLegacySetButtonConfigEmbedded
     * @see switchLib.services.HidsysButtonConfigEmbedded
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigEmbedded")
    extern public static function hidsysSetButtonConfigEmbedded(config:ConstPointer<HidsysButtonConfigEmbedded>):ResultType;

    /**
     * Legacy SetButtonConfigFull.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysSetButtonConfigFull instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidsysButtonConfigFull
     *
     * @see switchLib.services.HidSys.hidsysSetButtonConfigFull
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidsysButtonConfigFull
     *
     * @return ResultType
     */
    @:native("hidsysLegacySetButtonConfigFull")
    extern public static function hidsysLegacySetButtonConfigFull(unique_pad_id:HidsysUniquePadId, config:ConstPointer<HidsysButtonConfigFull>):ResultType;

    /**
     * SetButtonConfigFull
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use hidsysLegacySetButtonConfigFull
     * instead.
     *
     * @param addr BtdrvAddress
     * @param config HidsysButtonConfigFull
     *
     * @see switchLib.services.HidSys.hidsysLegacySetButtonConfigFull
     * @see switchLib.services.BtdrvAddress
     * @see switchLib.services.HidsysButtonConfigFull
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigFull")
    extern public static function hidsysSetButtonConfigFull(addr:BtdrvAddress, config:ConstPointer<HidsysButtonConfigFull>):ResultType;

    /**
     * Legacy SetButtonConfigLeft.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysSetButtonConfigLeft instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidsysButtonConfigLeft
     *
     * @see switchLib.services.HidSys.hidsysSetButtonConfigLeft
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidsysButtonConfigLeft
     *
     * @return ResultType
     */
    @:native("hidsysLegacySetButtonConfigLeft")
    extern public static function hidsysLegacySetButtonConfigLeft(unique_pad_id:HidsysUniquePadId, config:ConstPointer<HidsysButtonConfigLeft>):ResultType;

    /**
     * SetButtonConfigLeft
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use hidsysLegacySetButtonConfigLeft
     * instead.
     *
     * @param addr BtdrvAddress
     * @param config HidsysButtonConfigLeft
     *
     * @see switchLib.services.HidSys.hidsysLegacySetButtonConfigLeft
     * @see switchLib.services.BtdrvAddress
     * @see switchLib.services.HidsysButtonConfigLeft
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigLeft")
    extern public static function hidsysSetButtonConfigLeft(addr:BtdrvAddress, config:ConstPointer<HidsysButtonConfigLeft>):ResultType;

    /**
     * Legacy SetButtonConfigRight.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysSetButtonConfigRight
     * instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidsysButtonConfigRight
     *
     * @see switchLib.services.HidSys.hidsysSetButtonConfigRight
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidsysButtonConfigRight
     *
     * @return ResultType
     */
    @:native("hidsysLegacySetButtonConfigRight")
    extern public static function hidsysLegacySetButtonConfigRight(unique_pad_id:HidsysUniquePadId, config:ConstPointer<HidsysButtonConfigRight>):ResultType;

    /**
     * SetButtonConfigRight
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use hidsysLegacySetButtonConfigRight
     * instead.
     *
     * @param addr BtdrvAddress
     * @param config HidsysButtonConfigRight
     *
     * @see switchLib.services.HidSys.hidsysLegacySetButtonConfigRight
     * @see switchLib.services.BtdrvAddress
     * @see switchLib.services.HidsysButtonConfigRight
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigRight")
    extern public static function hidsysSetButtonConfigRight(addr:BtdrvAddress, config:ConstPointer<HidsysButtonConfigRight>):ResultType;

    /**
     * Legacy GetButtonConfigEmbedded.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysGetButtonConfigEmbedded
     * instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidsysButtonConfigEmbedded
     *
     * @see switchLib.services.HidSys.hidsysGetButtonConfigEmbedded
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidsysButtonConfigEmbedded
     *
     * @return ResultType
     */
    @:native("hidsysLegacyGetButtonConfigEmbedded")
    extern public static function hidsysLegacyGetButtonConfigEmbedded(unique_pad_id:HidsysUniquePadId, config:Pointer<HidsysButtonConfigEmbedded>):ResultType;

    /**
     * GetButtonConfigEmbedded
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use
     * hidsysLegacyGetButtonConfigEmbedded instead.
     *
     * @param config HidsysButtonConfigEmbedded
     *
     * @see switchLib.services.HidSys.hidsysLegacyGetButtonConfigEmbedded
     * @see switchLib.services.HidsysButtonConfigEmbedded
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigEmbedded")
    extern public static function hidsysGetButtonConfigEmbedded(config:Pointer<HidsysButtonConfigEmbedded>):ResultType;

    /**
     * Legacy GetButtonConfigFull.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysGetButtonConfigFull instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidsysButtonConfigFull
     *
     * @see switchLib.services.HidSys.hidsysGetButtonConfigFull
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidsysButtonConfigFull
     *
     * @return ResultType
     */
    @:native("hidsysLegacyGetButtonConfigFull")
    extern public static function hidsysLegacyGetButtonConfigFull(unique_pad_id:HidsysUniquePadId, config:Pointer<HidsysButtonConfigFull>):ResultType;

    /**
     * GetButtonConfigFull
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use hidsysLegacyGetButtonConfigFull
     * instead.
     *
     * @param addr BtdrvAddress
     * @param config HidsysButtonConfigFull
     *
     * @see switchLib.services.HidSys.hidsysLegacyGetButtonConfigFull
     * @see switchLib.services.BtdrvAddress
     * @see switchLib.services.HidsysButtonConfigFull
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigFull")
    extern public static function hidsysGetButtonConfigFull(addr:BtdrvAddress, config:Pointer<HidsysButtonConfigFull>):ResultType;

    /**
     * Legacy GetButtonConfigLeft.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysGetButtonConfigLeft instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidsysButtonConfigLeft
     *
     * @see switchLib.services.HidSys.hidsysGetButtonConfigLeft
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidsysButtonConfigLeft
     *
     * @return ResultType
     */
    @:native("hidsysLegacyGetButtonConfigLeft")
    extern public static function hidsysLegacyGetButtonConfigLeft(unique_pad_id:HidsysUniquePadId, config:Pointer<HidsysButtonConfigLeft>):ResultType;

    /**
     * GetButtonConfigLeft
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use hidsysLegacyGetButtonConfigLeft
     * instead.
     *
     * @param addr BtdrvAddress
     * @param config HidsysButtonConfigLeft
     *
     * @see switchLib.services.HidSys.hidsysLegacyGetButtonConfigLeft
     * @see switchLib.services.BtdrvAddress
     * @see switchLib.services.HidsysButtonConfigLeft
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigLeft")
    extern public static function hidsysGetButtonConfigLeft(addr:BtdrvAddress, config:Pointer<HidsysButtonConfigLeft>):ResultType;

    /**
     * Legacy GetButtonConfigRight.
     *
     * Only available on [10.0.0-10.2.0]. On [11.0.0-17.0.1], use hidsysGetButtonConfigRight
     * instead.
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidsysButtonConfigRight
     *
     * @see switchLib.services.HidSys.hidsysGetButtonConfigRight
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidsysButtonConfigRight
     *
     * @return ResultType
     */
    @:native("hidsysLegacyGetButtonConfigRight")
    extern public static function hidsysLegacyGetButtonConfigRight(unique_pad_id:HidsysUniquePadId, config:Pointer<HidsysButtonConfigRight>):ResultType;

    /**
     * GetButtonConfigRight
     *
     * Only available on [11.0.0-17.0.1]. On [10.0.0-10.2.0], use hidsysLegacyGetButtonConfigRight
     * instead.
     *
     * @param addr BtdrvAddress
     * @param config HidsysButtonConfigRight
     *
     * @see switchLib.services.HidSys.hidsysLegacyGetButtonConfigRight
     * @see switchLib.services.BtdrvAddress
     * @see switchLib.services.HidsysButtonConfigRight
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigRight")
    extern public static function hidsysGetButtonConfigRight(addr:BtdrvAddress, config:Pointer<HidsysButtonConfigRight>):ResultType;

    /**
     * IsCustomButtonConfigSupported
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysIsCustomButtonConfigSupported")
    extern public static function hidsysIsCustomButtonConfigSupported(unique_pad_id:HidsysUniquePadId, out:Pointer<Bool>):ResultType;

    /**
     * IsDefaultButtonConfigEmbedded
     *
     * Only available on [10.0.0+].
     *
     * @param config HidcfgButtonConfigEmbedded
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidcfgButtonConfigEmbedded
     *
     * @return ResultType
     */
    @:native("hidsysIsDefaultButtonConfigEmbedded")
    extern public static function hidsysIsDefaultButtonConfigEmbedded(config:ConstPointer<HidcfgButtonConfigEmbedded>, out:Pointer<Bool>):ResultType;

    /**
     * IsDefaultButtonConfigFull
     *
     * Only available on [10.0.0+].
     *
     * @param config HidcfgButtonConfigFull
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidcfgButtonConfigFull
     *
     * @return ResultType
     */
    @:native("hidsysIsDefaultButtonConfigFull")
    extern public static function hidsysIsDefaultButtonConfigFull(config:ConstPointer<HidcfgButtonConfigFull>, out:Pointer<Bool>):ResultType;

    /**
     * IsDefaultButtonConfigLeft
     *
     * Only available on [10.0.0+].
     *
     * @param config HidcfgButtonConfigLeft
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidcfgButtonConfigLeft
     *
     * @return ResultType
     */
    @:native("hidsysIsDefaultButtonConfigLeft")
    extern public static function hidsysIsDefaultButtonConfigLeft(config:ConstPointer<HidcfgButtonConfigLeft>, out:Pointer<Bool>):ResultType;

    /**
     * IsDefaultButtonConfigRight
     *
     * Only available on [10.0.0+].
     *
     * @param config HidcfgButtonConfigRight
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidcfgButtonConfigRight
     *
     * @return ResultType
     */
    @:native("hidsysIsDefaultButtonConfigRight")
    extern public static function hidsysIsDefaultButtonConfigRight(config:ConstPointer<HidcfgButtonConfigRight>, out:Pointer<Bool>):ResultType;

    /**
     * IsButtonConfigStorageEmbeddedEmpty
     *
     * Only available on [10.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param out Output bool flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsButtonConfigStorageEmbeddedEmpty")
    extern public static function hidsysIsButtonConfigStorageEmbeddedEmpty(index:Int32, out:Pointer<Bool>):ResultType;

    /**
     * IsButtonConfigStorageFullEmpty
     *
     * Only available on [10.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param out Output bool flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsButtonConfigStorageFullEmpty")
    extern public static function hidsysIsButtonConfigStorageFullEmpty(index:Int32, out:Pointer<Bool>):ResultType;

    /**
     * IsButtonConfigStorageLeftEmpty
     *
     * Only available on [10.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param out Output bool flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsButtonConfigStorageLeftEmpty")
    extern public static function hidsysIsButtonConfigStorageLeftEmpty(index:Int32, out:Pointer<Bool>):ResultType;

    /**
     * IsButtonConfigStorageRightEmpty
     *
     * Only available on [10.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param out Output bool flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsButtonConfigStorageRightEmpty")
    extern public static function hidsysIsButtonConfigStorageRightEmpty(index:Int32, out:Pointer<Bool>):ResultType;

    /**
     * GetButtonConfigStorageEmbeddedDeprecated
     *
     * Only available on [10.0.0-12.1.0].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigEmbedded
     *
     * @see switchLib.services.HidcfgButtonConfigEmbedded
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigStorageEmbeddedDeprecated")
    extern public static function hidsysGetButtonConfigStorageEmbeddedDeprecated(index:Int32, config:Pointer<HidcfgButtonConfigEmbedded>):ResultType;

    /**
     * GetButtonConfigStorageFullDeprecated
     *
     * Only available on [10.0.0-12.1.0].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigFull
     *
     * @see switchLib.services.HidcfgButtonConfigFull
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigStorageFullDeprecated")
    extern public static function hidsysGetButtonConfigStorageFullDeprecated(index:Int32, config:Pointer<HidcfgButtonConfigFull>):ResultType;

    /**
     * GetButtonConfigStorageLeftDeprecated
     *
     * Only available on [10.0.0-12.1.0].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigLeft
     *
     * @see switchLib.services.HidcfgButtonConfigLeft
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigStorageLeftDeprecated")
    extern public static function hidsysGetButtonConfigStorageLeftDeprecated(index:Int32, config:Pointer<HidcfgButtonConfigLeft>):ResultType;

    /**
     * GetButtonConfigStorageRightDeprecated
     *
     * Only available on [10.0.0-12.1.0].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigRight
     *
     * @see switchLib.services.HidcfgButtonConfigRight
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigStorageRightDeprecated")
    extern public static function hidsysGetButtonConfigStorageRightDeprecated(index:Int32, config:Pointer<HidcfgButtonConfigRight>):ResultType;

    /**
     * SetButtonConfigStorageEmbeddedDeprecated
     *
     * Only available on [10.0.0-12.1.0].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigEmbedded
     *
     * @see switchLib.services.HidcfgButtonConfigEmbedded
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigStorageEmbeddedDeprecated")
    extern public static function hidsysSetButtonConfigStorageEmbeddedDeprecated(index:Int32, config:ConstPointer<HidcfgButtonConfigEmbedded>):ResultType;

    /**
     * SetButtonConfigStorageFullDeprecated
     *
     * Only available on [10.0.0-12.1.0].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigFull
     *
     * @see switchLib.services.HidcfgButtonConfigFull
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigStorageFullDeprecated")
    extern public static function hidsysSetButtonConfigStorageFullDeprecated(index:Int32, config:ConstPointer<HidcfgButtonConfigFull>):ResultType;

    /**
     * SetButtonConfigStorageLeftDeprecated
     *
     * Only available on [10.0.0-12.1.0].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigLeft
     *
     * @see switchLib.services.HidcfgButtonConfigLeft
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigStorageLeftDeprecated")
    extern public static function hidsysSetButtonConfigStorageLeftDeprecated(index:Int32, config:ConstPointer<HidcfgButtonConfigLeft>):ResultType;

    /**
     * SetButtonConfigStorageRightDeprecated
     *
     * Only available on [10.0.0-12.1.0].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigRight
     *
     * @see switchLib.services.HidcfgButtonConfigRight
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigStorageRightDeprecated")
    extern public static function hidsysSetButtonConfigStorageRightDeprecated(index:Int32, config:ConstPointer<HidcfgButtonConfigRight>):ResultType;

    /**
     * DeleteButtonConfigStorageEmbedded
     *
     * Only available on [10.0.0+].
     *
     * @param index Array index, should be 0-4.
     *
     * @return ResultType
     */
    @:native("hidsysDeleteButtonConfigStorageEmbedded")
    extern public static function hidsysDeleteButtonConfigStorageEmbedded(index:Int32):ResultType;

    /**
     * DeleteButtonConfigStorageFull
     *
     * Only available on [10.0.0+].
     *
     * @param index Array index, should be 0-4.
     *
     * @return ResultType
     */
    @:native("hidsysDeleteButtonConfigStorageFull")
    extern public static function hidsysDeleteButtonConfigStorageFull(index:Int32):ResultType;

    /**
     * DeleteButtonConfigStorageLeft
     *
     * Only available on [10.0.0+].
     *
     * @param index Array index, should be 0-4.
     *
     * @return ResultType
     */
    @:native("hidsysDeleteButtonConfigStorageLeft")
    extern public static function hidsysDeleteButtonConfigStorageLeft(index:Int32):ResultType;

    /**
     * DeleteButtonConfigStorageRight
     *
     * Only available on [10.0.0+].
     *
     * @param index Array index, should be 0-4.
     *
     * @return ResultType
     */
    @:native("hidsysDeleteButtonConfigStorageRight")
    extern public static function hidsysDeleteButtonConfigStorageRight(index:Int32):ResultType;

    /**
     * IsUsingCustomButtonConfig
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param out Output bool flag.
     *
     * @see switchLib.services.HidsysUniquePadId
     *
     * @return ResultType
     */
    @:native("hidsysIsUsingCustomButtonConfig")
    extern public static function hidsysIsUsingCustomButtonConfig(unique_pad_id:HidsysUniquePadId, out:Pointer<Bool>):ResultType;

    /**
     * IsAnyCustomButtonConfigEnabled
     *
     * Only available on [10.0.0+].
     *
     * @param out Output bool flag.
     *
     * @return ResultType
     */
    @:native("hidsysIsAnyCustomButtonConfigEnabled")
    extern public static function hidsysIsAnyCustomButtonConfigEnabled(out:Pointer<Bool>):ResultType;

    /**
     * SetAllCustomButtonConfigEnabled
     *
     * Only available on [10.0.0+].
     *
     * @param AppletResourceUserId AppletResourceUserId
     * @param flag Input bool flag.
     *
     * @return ResultType
     */
    @:native("hidsysSetAllCustomButtonConfigEnabled")
    extern public static function hidsysSetAllCustomButtonConfigEnabled(AppletResourceUserId:UInt64, flag:Bool):ResultType;

    /**
     * SetAllDefaultButtonConfig
     *
     * Only available on [10.0.0+].
     *
     * @return ResultType
     */
    @:native("hidsysSetAllDefaultButtonConfig")
    extern public static function hidsysSetAllDefaultButtonConfig():ResultType;

    /**
     * SetHidButtonConfigEmbedded
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidcfgButtonConfigEmbedded
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidcfgButtonConfigEmbedded
     *
     * @return ResultType
     */
    @:native("hidsysSetHidButtonConfigEmbedded")
    extern public static function hidsysSetHidButtonConfigEmbedded(unique_pad_id:HidsysUniquePadId, config:ConstPointer<HidcfgButtonConfigEmbedded>):ResultType;

    /**
     * SetHidButtonConfigFull
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidcfgButtonConfigFull
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidcfgButtonConfigFull
     *
     * @return ResultType
     */
    @:native("hidsysSetHidButtonConfigFull")
    extern public static function hidsysSetHidButtonConfigFull(unique_pad_id:HidsysUniquePadId, config:ConstPointer<HidcfgButtonConfigFull>):ResultType;

    /**
     * SetHidButtonConfigLeft
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidcfgButtonConfigLeft
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidcfgButtonConfigLeft
     *
     * @return ResultType
     */
    @:native("hidsysSetHidButtonConfigLeft")
    extern public static function hidsysSetHidButtonConfigLeft(unique_pad_id:HidsysUniquePadId, config:ConstPointer<HidcfgButtonConfigLeft>):ResultType;

    /**
     * SetHidButtonConfigRight
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidcfgButtonConfigRight
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidcfgButtonConfigRight
     *
     * @return ResultType
     */
    @:native("hidsysSetHidButtonConfigRight")
    extern public static function hidsysSetHidButtonConfigRight(unique_pad_id:HidsysUniquePadId, config:ConstPointer<HidcfgButtonConfigRight>):ResultType;

    /**
     * GetHidButtonConfigEmbedded
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidcfgButtonConfigEmbedded
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidcfgButtonConfigEmbedded
     *
     * @return ResultType
     */
    @:native("hidsysGetHidButtonConfigEmbedded")
    extern public static function hidsysGetHidButtonConfigEmbedded(unique_pad_id:HidsysUniquePadId, config:Pointer<HidcfgButtonConfigEmbedded>):ResultType;

    /**
     * GetHidButtonConfigFull
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidcfgButtonConfigFull
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidcfgButtonConfigFull
     *
     * @return ResultType
     */
    @:native("hidsysGetHidButtonConfigFull")
    extern public static function hidsysGetHidButtonConfigFull(unique_pad_id:HidsysUniquePadId, config:Pointer<HidcfgButtonConfigFull>):ResultType;

    /**
     * GetHidButtonConfigLeft
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidcfgButtonConfigLeft
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidcfgButtonConfigLeft
     *
     * @return ResultType
     */
    @:native("hidsysGetHidButtonConfigLeft")
    extern public static function hidsysGetHidButtonConfigLeft(unique_pad_id:HidsysUniquePadId, config:Pointer<HidcfgButtonConfigLeft>):ResultType;

    /**
     * GetHidButtonConfigRight
     *
     * Only available on [10.0.0+].
     *
     * @param unique_pad_id HidsysUniquePadId
     * @param config HidcfgButtonConfigRight
     *
     * @see switchLib.services.HidsysUniquePadId
     * @see switchLib.services.HidcfgButtonConfigRight
     *
     * @return ResultType
     */
    @:native("hidsysGetHidButtonConfigRight")
    extern public static function hidsysGetHidButtonConfigRight(unique_pad_id:HidsysUniquePadId, config:Pointer<HidcfgButtonConfigRight>):ResultType;

    /**
     * GetButtonConfigStorageEmbedded
     *
     * Only available on [11.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigEmbedded
     * @param name HidcfgStorageName
     *
     * @see switchLib.services.HidcfgButtonConfigEmbedded
     * @see switchLib.services.HidcfgStorageName
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigStorageEmbedded")
    extern public static function hidsysGetButtonConfigStorageEmbedded(index:Int32, config:Pointer<HidcfgButtonConfigEmbedded>, name:Pointer<HidcfgStorageName>):ResultType;

    /**
     * GetButtonConfigStorageFull
     *
     * Only available on [11.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigFull
     * @param name HidcfgStorageName
     *
     * @see switchLib.services.HidcfgButtonConfigFull
     * @see switchLib.services.HidcfgStorageName
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigStorageFull")
    extern public static function hidsysGetButtonConfigStorageFull(index:Int32, config:Pointer<HidcfgButtonConfigFull>, name:Pointer<HidcfgStorageName>):ResultType;

    /**
     * GetButtonConfigStorageLeft
     *
     * Only available on [11.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigLeft
     * @param name HidcfgStorageName
     *
     * @see switchLib.services.HidcfgButtonConfigLeft
     * @see switchLib.services.HidcfgStorageName
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigStorageLeft")
    extern public static function hidsysGetButtonConfigStorageLeft(index:Int32, config:Pointer<HidcfgButtonConfigLeft>, name:Pointer<HidcfgStorageName>):ResultType;

    /**
     * GetButtonConfigStorageRight
     *
     * Only available on [11.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigRight
     * @param name HidcfgStorageName
     *
     * @see switchLib.services.HidcfgButtonConfigRight
     * @see switchLib.services.HidcfgStorageName
     *
     * @return ResultType
     */
    @:native("hidsysGetButtonConfigStorageRight")
    extern public static function hidsysGetButtonConfigStorageRight(index:Int32, config:Pointer<HidcfgButtonConfigRight>, name:Pointer<HidcfgStorageName>):ResultType;

    /**
     * SetButtonConfigStorageEmbedded
     *
     * Only available on [11.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigEmbedded
     * @param name HidcfgStorageName
     *
     * @see switchLib.services.HidcfgButtonConfigEmbedded
     * @see switchLib.services.HidcfgStorageName
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigStorageEmbedded")
    extern public static function hidsysSetButtonConfigStorageEmbedded(index:Int32, config:ConstPointer<HidcfgButtonConfigEmbedded>, name:ConstPointer<HidcfgStorageName>):ResultType;

    /**
     * SetButtonConfigStorageFull
     *
     * Only available on [11.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigFull
     * @param name HidcfgStorageName
     *
     * @see switchLib.services.HidcfgButtonConfigFull
     * @see switchLib.services.HidcfgStorageName
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigStorageFull")
    extern public static function hidsysSetButtonConfigStorageFull(index:Int32, config:ConstPointer<HidcfgButtonConfigFull>, name:ConstPointer<HidcfgStorageName>):ResultType;

    /**
     * SetButtonConfigStorageLeft
     *
     * Only available on [11.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigLeft
     * @param name HidcfgStorageName
     *
     * @see switchLib.services.HidcfgButtonConfigLeft
     * @see switchLib.services.HidcfgStorageName
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigStorageLeft")
    extern public static function hidsysSetButtonConfigStorageLeft(index:Int32, config:ConstPointer<HidcfgButtonConfigLeft>, name:ConstPointer<HidcfgStorageName>):ResultType;

    /**
     * SetButtonConfigStorageRight
     *
     * Only available on [11.0.0+].
     *
     * @param index Array index, should be 0-4.
     * @param config HidcfgButtonConfigRight
     * @param name HidcfgStorageName
     *
     * @see switchLib.services.HidcfgButtonConfigRight
     * @see switchLib.services.HidcfgStorageName
     *
     * @return ResultType
     */
    @:native("hidsysSetButtonConfigStorageRight")
    extern public static function hidsysSetButtonConfigStorageRight(index:Int32, config:ConstPointer<HidcfgButtonConfigRight>, name:ConstPointer<HidcfgStorageName>):ResultType;
}

/**
 * ButtonConfigEmbedded
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidsysButtonConfigEmbedded")
@:structAccess
extern class HidsysButtonConfigEmbedded {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ButtonConfigFull
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidsysButtonConfigFull")
@:structAccess
extern class HidsysButtonConfigFull {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ButtonConfigLeft
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidsysButtonConfigLeft")
@:structAccess
extern class HidsysButtonConfigLeft {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ButtonConfigRight
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidsysButtonConfigRight")
@:structAccess
extern class HidsysButtonConfigRight {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Structure for hidsysSetNotificationLedPattern.
 * See also: https://switchbrew.org/wiki/HID_services#NotificationLedPattern
 * Only the low 4bits of each used byte in this struct is used.
 *
 * @see switchLib.services.HidSys.hidsysSetNotificationLedPattern
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidsysNotificationLedPattern")
@:structAccess
extern class HidsysNotificationLedPattern {
    /**
     * Mini Cycle Base Duration. Value 0x1-0xF: 12.5ms - 187.5ms. Value 0x0 = 0ms/OFF.
     */
    @:native("baseMiniCycleDuration")
    extern public var baseMiniCycleDuration:UInt8;

    /**
     * Number of Mini Cycles + 1. Value 0x0-0xF: 1 - 16 mini cycles.
     */
    @:native("totalMiniCycles")
    extern public var totalMiniCycles:UInt8;

    /**
     * Number of Full Cycles. Value 0x1-0xF: 1 - 15 full cycles. Value 0x0 is repeat forever, but if
     * baseMiniCycleDuration is set to 0x0, it does the 1st Mini Cycle with a 12.5ms step duration
     * and then the LED stays on with startIntensity.
     */
    @:native("totalFullCycles")
    extern public var totalFullCycles:UInt8;

    /**
     * LED Start Intensity. Value 0x0=0% - 0xF=100%.
     */
    @:native("startIntensity")
    extern public var startIntensity:UInt8;

    /**
     * Mini Cycles
     */
    @:native("miniCycles")
    extern public var miniCycles:RawPointer<HidsysNotificationLedPatternCycle>;

    /**
     * Unknown
     */
    @:native("unk_x44")
    extern public var unk_x44:RawPointer<UInt8>;

    /**
     * Padding
     */
    @:native("pad_x46")
    extern public var pad_x46:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UniquePadId for a controller.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidsysUniquePadId")
@:structAccess
extern class HidsysUniquePadId {
    /**
     * UniquePadId
     */
    @:native("id")
    extern public var id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UniquePadSerialNumber
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidsysUniquePadSerialNumber")
@:structAccess
extern class HidsysUniquePadSerialNumber {
    /**
     * SerialNumber
     */
    @:native("serial_number")
    extern public var serial_number:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
