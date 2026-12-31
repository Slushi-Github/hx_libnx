// hid.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.runtime.*;
import switchLib.kernel.*;
import switchLib.services.HidSys;
import switchLib.services.BtDrv;

/**
 * HidDirectionState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDirectionState")
@:structAccess
extern class HidDirectionState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidCommonLifoHeader
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidCommonLifoHeader")
@:structAccess
extern class HidCommonLifoHeader {
    /**
     * Unused
     */
    @:native("unused")
    extern public var unused:UInt64;

    /**
     * BufferCount
     */
    @:native("buffer_count")
    extern public var buffer_count:UInt64;

    /**
     * Tail
     */
    @:native("tail")
    extern public var tail:UInt64;

    /**
     * Count
     */
    @:native("count")
    extern public var count:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDebugPadState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDebugPadState")
@:structAccess
extern class HidDebugPadState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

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
     * AnalogStickR
     */
    @:native("analog_stick_r")
    extern public var analog_stick_r:HidAnalogStickState;

    /**
     * AnalogStickL
     */
    @:native("analog_stick_l")
    extern public var analog_stick_l:HidAnalogStickState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDebugPadStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDebugPadStateAtomicStorage")
@:structAccess
extern class HidDebugPadStateAtomicStorage {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * HidDebugPadState
     *
     * @see switchLib.services.HidDebugPadState
     */
    @:native("state")
    extern public var state:HidDebugPadState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDebugPadLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDebugPadLifo")
@:structAccess
extern class HidDebugPadLifo {
    /**
     * HidCommonLifoHeader
     *
     * @see switchLib.services.HidCommonLifoHeader
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDebugPadSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDebugPadSharedMemoryFormat")
@:structAccess
extern class HidDebugPadSharedMemoryFormat {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidDebugPadLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidTouchScreenStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidTouchScreenStateAtomicStorage")
@:structAccess
extern class HidTouchScreenStateAtomicStorage {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * HidTouchScreenState
     *
     * @see switchLib.services.HidTouchScreenState
     */
    @:native("state")
    extern public var state:HidTouchScreenState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidTouchScreenLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidTouchScreenLifo")
@:structAccess
extern class HidTouchScreenLifo {
    /**
     * HidCommonLifoHeader
     *
     * @see switchLib.services.HidCommonLifoHeader
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidTouchScreenSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidTouchScreenSharedMemoryFormat")
@:structAccess
extern class HidTouchScreenSharedMemoryFormat {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidTouchScreenLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidMouseStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidMouseStateAtomicStorage")
@:structAccess
extern class HidMouseStateAtomicStorage {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidMouseState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidMouseLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidMouseLifo")
@:structAccess
extern class HidMouseLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidMouseSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidMouseSharedMemoryFormat")
@:structAccess
extern class HidMouseSharedMemoryFormat {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidMouseLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidKeyboardStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidKeyboardStateAtomicStorage")
@:structAccess
extern class HidKeyboardStateAtomicStorage {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidKeyboardState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidKeyboardLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidKeyboardLifo")
@:structAccess
extern class HidKeyboardLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidKeyboardSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidKeyboardSharedMemoryFormat")
@:structAccess
extern class HidKeyboardSharedMemoryFormat {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidKeyboardLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidBasicXpadState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidBasicXpadState")
@:structAccess
extern class HidBasicXpadState {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * attributes
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * buttons
     */
    @:native("buttons")
    extern public var buttons:UInt32;

    /**
     * analog_stick_left
     */
    @:native("analog_stick_left")
    extern public var analog_stick_left:UInt64;

    /**
     * analog_stick_right
     */
    @:native("analog_stick_right")
    extern public var analog_stick_right:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidBasicXpadStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidBasicXpadStateAtomicStorage")
@:structAccess
extern class HidBasicXpadStateAtomicStorage {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidBasicXpadState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidBasicXpadLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidBasicXpadLifo")
@:structAccess
extern class HidBasicXpadLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidBasicXpadSharedMemoryEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidBasicXpadSharedMemoryEntry")
@:structAccess
extern class HidBasicXpadSharedMemoryEntry {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidBasicXpadLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidBasicXpadSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidBasicXpadSharedMemoryFormat")
@:structAccess
extern class HidBasicXpadSharedMemoryFormat {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDigitizerState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDigitizerState")
@:structAccess
extern class HidDigitizerState {
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x8")
    extern public var unk_0x8:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0xC")
    extern public var unk_0xC:UInt32;

    /**
     * attributes
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * buttons
     */
    @:native("buttons")
    extern public var buttons:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x18")
    extern public var unk_0x18:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x1C")
    extern public var unk_0x1C:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x20")
    extern public var unk_0x20:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x24")
    extern public var unk_0x24:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x28")
    extern public var unk_0x28:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x2C")
    extern public var unk_0x2C:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x30")
    extern public var unk_0x30:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x34")
    extern public var unk_0x34:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x38")
    extern public var unk_0x38:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x3C")
    extern public var unk_0x3C:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x40")
    extern public var unk_0x40:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x44")
    extern public var unk_0x44:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x48")
    extern public var unk_0x48:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x4C")
    extern public var unk_0x4C:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x50")
    extern public var unk_0x50:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_0x54")
    extern public var unk_0x54:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDigitizerStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDigitizerStateAtomicStorage")
@:structAccess
extern class HidDigitizerStateAtomicStorage {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidDigitizerState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDigitizerLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDigitizerLifo")
@:structAccess
extern class HidDigitizerLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDigitizerSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDigitizerSharedMemoryFormat")
@:structAccess
extern class HidDigitizerSharedMemoryFormat {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidDigitizerLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidHomeButtonStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidHomeButtonStateAtomicStorage")
@:structAccess
extern class HidHomeButtonStateAtomicStorage {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidHomeButtonState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidHomeButtonLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidHomeButtonLifo")
@:structAccess
extern class HidHomeButtonLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidHomeButtonSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidHomeButtonSharedMemoryFormat")
@:structAccess
extern class HidHomeButtonSharedMemoryFormat {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidHomeButtonLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSleepButtonStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSleepButtonStateAtomicStorage")
@:structAccess
extern class HidSleepButtonStateAtomicStorage {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidSleepButtonState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSleepButtonLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSleepButtonLifo")
@:structAccess
extern class HidSleepButtonLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSleepButtonSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSleepButtonSharedMemoryFormat")
@:structAccess
extern class HidSleepButtonSharedMemoryFormat {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidSleepButtonLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidCaptureButtonStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidCaptureButtonStateAtomicStorage")
@:structAccess
extern class HidCaptureButtonStateAtomicStorage {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidCaptureButtonState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidCaptureButtonLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidCaptureButtonLifo")
@:structAccess
extern class HidCaptureButtonLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidCaptureButtonSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidCaptureButtonSharedMemoryFormat")
@:structAccess
extern class HidCaptureButtonSharedMemoryFormat {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidCaptureButtonLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidInputDetectorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidInputDetectorState")
@:structAccess
extern class HidInputDetectorState {
    /**
     * input_source_state
     */
    @:native("input_source_state")
    extern public var input_source_state:UInt64;

    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidInputDetectorStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidInputDetectorStateAtomicStorage")
@:structAccess
extern class HidInputDetectorStateAtomicStorage {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidInputDetectorState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidInputDetectorLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidInputDetectorLifo")
@:structAccess
extern class HidInputDetectorLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidInputDetectorSharedMemoryEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidInputDetectorSharedMemoryEntry")
@:structAccess
extern class HidInputDetectorSharedMemoryEntry {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidInputDetectorLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidInputDetectorSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidInputDetectorSharedMemoryFormat")
@:structAccess
extern class HidInputDetectorSharedMemoryFormat {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidUniquePadConfigMutex
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidUniquePadConfigMutex")
@:structAccess
extern class HidUniquePadConfigMutex {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSixAxisSensorUserCalibrationState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSixAxisSensorUserCalibrationState")
@:structAccess
extern class HidSixAxisSensorUserCalibrationState {
    /**
     * flags
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * stage
     */
    @:native("stage")
    extern public var stage:UInt64;

    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSixAxisSensorUserCalibrationStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSixAxisSensorUserCalibrationStateAtomicStorage")
@:structAccess
extern class HidSixAxisSensorUserCalibrationStateAtomicStorage {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * calib_state
     */
    @:native("calib_state")
    extern public var calib_state:HidSixAxisSensorUserCalibrationState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSixAxisSensorUserCalibrationStateLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSixAxisSensorUserCalibrationStateLifo")
@:structAccess
extern class HidSixAxisSensorUserCalibrationStateLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidAnalogStickCalibrationStateImpl
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidAnalogStickCalibrationStateImpl")
@:structAccess
extern class HidAnalogStickCalibrationStateImpl {
    /**
     * state
     */
    @:native("state")
    extern public var state:UInt64;

    /**
     * flags
     */
    @:native("flags")
    extern public var flags:UInt64;

    /**
     * stage
     */
    @:native("stage")
    extern public var stage:UInt64;

    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidAnalogStickCalibrationStateImplAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidAnalogStickCalibrationStateImplAtomicStorage")
@:structAccess
extern class HidAnalogStickCalibrationStateImplAtomicStorage {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * calib_state
     */
    @:native("calib_state")
    extern public var calib_state:HidAnalogStickCalibrationStateImpl;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidAnalogStickCalibrationStateImplLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidAnalogStickCalibrationStateImplLifo")
@:structAccess
extern class HidAnalogStickCalibrationStateImplLifo {
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidUniquePadConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidUniquePadConfig")
@:structAccess
extern class HidUniquePadConfig {
    /**
     * type
     */
    @:native("type")
    extern public var type:UInt32;

    /**
     * interface_
     */
    @:native("interface_")
    extern public var interface_:UInt32;

    /**
     * controller_number
     */
    @:native("controller_number")
    extern public var controller_number:UInt32;

    /**
     * is_active
     */
    @:native("is_active")
    extern public var is_active:Bool;

    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidUniquePadConfigAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidUniquePadConfigAtomicStorage")
@:structAccess
extern class HidUniquePadConfigAtomicStorage {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Gets the default configuration for MomentProcessor.
     */
    @:native("config")
    extern public var config:HidUniquePadConfig;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidUniquePadConfigLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidUniquePadConfigLifo")
@:structAccess
extern class HidUniquePadConfigLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidUniquePadLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidUniquePadLifo")
@:structAccess
extern class HidUniquePadLifo {
    /**
     * config_lifo
     */
    @:native("config_lifo")
    extern public var config_lifo:HidUniquePadConfigLifo;

    /**
     * sixaxis_calib_lifo
     */
    @:native("sixaxis_calib_lifo")
    extern public var sixaxis_calib_lifo:HidSixAxisSensorUserCalibrationStateLifo;

    /**
     * mutex
     */
    @:native("mutex")
    extern public var mutex:HidUniquePadConfigMutex;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidUniquePadSharedMemoryEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidUniquePadSharedMemoryEntry")
@:structAccess
extern class HidUniquePadSharedMemoryEntry {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidUniquePadLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidUniquePadSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidUniquePadSharedMemoryFormat")
@:structAccess
extern class HidUniquePadSharedMemoryFormat {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadFullKeyColorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadFullKeyColorState")
@:structAccess
extern class HidNpadFullKeyColorState {
    /**
     * HidColorAttribute
     *
     * @see switchLib.services.HidColorAttribute
     */
    @:native("attribute")
    extern public var attribute:UInt32;

    /**
     * HidNpadControllerColor FullKey
     *
     * @see switchLib.services.HidNpadControllerColor
     */
    @:native("full_key")
    extern public var full_key:HidNpadControllerColor;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadJoyColorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadJoyColorState")
@:structAccess
extern class HidNpadJoyColorState {
    /**
     * HidColorAttribute
     *
     * @see switchLib.services.HidColorAttribute
     */
    @:native("attribute")
    extern public var attribute:UInt32;

    /**
     * HidNpadControllerColor Left
     *
     * @see switchLib.services.HidNpadControllerColor
     */
    @:native("left")
    extern public var left:HidNpadControllerColor;

    /**
     * HidNpadControllerColor Right
     *
     * @see switchLib.services.HidNpadControllerColor
     */
    @:native("right")
    extern public var right:HidNpadControllerColor;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadCommonState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadCommonState")
@:structAccess
extern class HidNpadCommonState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Bitfield of HidNpadButton.
     *
     * @see switchLib.services.HidNpadButton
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
     * Bitfield of HidNpadAttribute.
     *
     * @see switchLib.services.HidNpadAttribute
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadCommonStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadCommonStateAtomicStorage")
@:structAccess
extern class HidNpadCommonStateAtomicStorage {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:native("state")
    extern public var state:HidNpadCommonState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadCommonLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadCommonLifo")
@:structAccess
extern class HidNpadCommonLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadGcTriggerState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadGcTriggerState")
@:structAccess
extern class HidNpadGcTriggerState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * trigger_l
     */
    @:native("trigger_l")
    extern public var trigger_l:UInt32;

    /**
     * trigger_r
     */
    @:native("trigger_r")
    extern public var trigger_r:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadGcTriggerStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadGcTriggerStateAtomicStorage")
@:structAccess
extern class HidNpadGcTriggerStateAtomicStorage {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidNpadGcTriggerState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadGcTriggerLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadGcTriggerLifo")
@:structAccess
extern class HidNpadGcTriggerLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSixAxisSensorStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSixAxisSensorStateAtomicStorage")
@:structAccess
extern class HidSixAxisSensorStateAtomicStorage {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidSixAxisSensorState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadSixAxisSensorLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadSixAxisSensorLifo")
@:structAccess
extern class HidNpadSixAxisSensorLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * XcdDeviceHandle
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("XcdDeviceHandle")
@:structAccess
extern class XcdDeviceHandle {
    /**
     * This might result in the kernel freeing the object.
     */
    @:native("handle")
    extern public var handle:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNfcXcdDeviceHandleStateImpl
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNfcXcdDeviceHandleStateImpl")
@:structAccess
extern class HidNfcXcdDeviceHandleStateImpl {
    /**
     * This might result in the kernel freeing the object.
     */
    @:native("handle")
    extern public var handle:XcdDeviceHandle;

    /**
     * is_available
     */
    @:native("is_available")
    extern public var is_available:UInt8;

    /**
     * is_activated
     */
    @:native("is_activated")
    extern public var is_activated:UInt8;

    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNfcXcdDeviceHandleStateImplAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNfcXcdDeviceHandleStateImplAtomicStorage")
@:structAccess
extern class HidNfcXcdDeviceHandleStateImplAtomicStorage {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * HidNfcXcdDeviceHandleStateImpl
     *
     * @see switchLib.services.HidNfcXcdDeviceHandleStateImpl
     */
    @:native("state")
    extern public var state:HidNfcXcdDeviceHandleStateImpl;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNfcXcdDeviceHandleState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNfcXcdDeviceHandleState")
@:structAccess
extern class HidNfcXcdDeviceHandleState {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadInternalState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadInternalState")
@:structAccess
extern class HidNpadInternalState {
    /**
     * Bitfield of HidNpadStyleTag.
     *
     * @see switchLib.services.HidNpadStyleTag
     */
    @:native("style_set")
    extern public var style_set:UInt32;

    /**
     * HidNpadJoyAssignmentMode
     *
     * @see switchLib.services.HidNpadJoyAssignmentMode
     */
    @:native("joy_assignment_mode")
    extern public var joy_assignment_mode:UInt32;

    /**
     * HidNpadFullKeyColorState
     *
     * @see switchLib.services.HidNpadFullKeyColorState
     */
    @:native("full_key_color")
    extern public var full_key_color:HidNpadFullKeyColorState;

    /**
     * HidNpadJoyColorState
     *
     * @see switchLib.services.HidNpadJoyColorState
     */
    @:native("joy_color")
    extern public var joy_color:HidNpadJoyColorState;

    /**
     * FullKeyLifo
     */
    @:native("full_key_lifo")
    extern public var full_key_lifo:HidNpadCommonLifo;

    /**
     * HandheldLifo
     */
    @:native("handheld_lifo")
    extern public var handheld_lifo:HidNpadCommonLifo;

    /**
     * JoyDualLifo
     */
    @:native("joy_dual_lifo")
    extern public var joy_dual_lifo:HidNpadCommonLifo;

    /**
     * JoyLeftLifo
     */
    @:native("joy_left_lifo")
    extern public var joy_left_lifo:HidNpadCommonLifo;

    /**
     * JoyRightLifo
     */
    @:native("joy_right_lifo")
    extern public var joy_right_lifo:HidNpadCommonLifo;

    /**
     * PalmaLifo
     */
    @:native("palma_lifo")
    extern public var palma_lifo:HidNpadCommonLifo;

    /**
     * SystemExtLifo
     */
    @:native("system_ext_lifo")
    extern public var system_ext_lifo:HidNpadCommonLifo;

    /**
     * FullKeySixAxisSensorLifo
     */
    @:native("full_key_six_axis_sensor_lifo")
    extern public var full_key_six_axis_sensor_lifo:HidNpadSixAxisSensorLifo;

    /**
     * HandheldSixAxisSensorLifo
     */
    @:native("handheld_six_axis_sensor_lifo")
    extern public var handheld_six_axis_sensor_lifo:HidNpadSixAxisSensorLifo;

    /**
     * JoyDualLeftSixAxisSensorLifo
     */
    @:native("joy_dual_left_six_axis_sensor_lifo")
    extern public var joy_dual_left_six_axis_sensor_lifo:HidNpadSixAxisSensorLifo;

    /**
     * JoyDualRightSixAxisSensorLifo
     */
    @:native("joy_dual_right_six_axis_sensor_lifo")
    extern public var joy_dual_right_six_axis_sensor_lifo:HidNpadSixAxisSensorLifo;

    /**
     * JoyLeftSixAxisSensorLifo
     */
    @:native("joy_left_six_axis_sensor_lifo")
    extern public var joy_left_six_axis_sensor_lifo:HidNpadSixAxisSensorLifo;

    /**
     * JoyRightSixAxisSensorLifo
     */
    @:native("joy_right_six_axis_sensor_lifo")
    extern public var joy_right_six_axis_sensor_lifo:HidNpadSixAxisSensorLifo;

    /**
     * Bitfield of HidDeviceTypeBits.
     *
     * @see switchLib.services.HidDeviceTypeBits
     */
    @:native("device_type")
    extern public var device_type:UInt32;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:UInt32;

    /**
     * system_properties
     */
    @:native("system_properties")
    extern public var system_properties:HidNpadSystemProperties;

    /**
     * system_button_properties
     */
    @:native("system_button_properties")
    extern public var system_button_properties:HidNpadSystemButtonProperties;

    /**
     * gc_trigger_lifo
     */
    @:native("gc_trigger_lifo")
    extern public var gc_trigger_lifo:HidNpadGcTriggerLifo;

    /**
     * HidNpadLarkType
     *
     * @see switchLib.services.HidNpadLarkType
     */
    @:native("lark_type_l_and_main")
    extern public var lark_type_l_and_main:UInt32;

    /**
     * HidNpadLarkType
     *
     * @see switchLib.services.HidNpadLarkType
     */
    @:native("lark_type_r")
    extern public var lark_type_r:UInt32;

    /**
     * HidNpadLuciaType
     *
     * @see switchLib.services.HidNpadLuciaType
     */
    @:native("lucia_type")
    extern public var lucia_type:UInt32;

    /**
     * HidNpadLagerType
     *
     * @see switchLib.services.HidNpadLagerType
     */
    @:native("lager_type")
    extern public var lager_type:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadSharedMemoryEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadSharedMemoryEntry")
@:structAccess
extern class HidNpadSharedMemoryEntry {
    /**
     * internal_state
     */
    @:native("internal_state")
    extern public var internal_state:HidNpadInternalState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadSharedMemoryFormat")
@:structAccess
extern class HidNpadSharedMemoryFormat {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidGestureDummyStateAtomicStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidGestureDummyStateAtomicStorage")
@:structAccess
extern class HidGestureDummyStateAtomicStorage {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidGestureState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidGestureLifo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidGestureLifo")
@:structAccess
extern class HidGestureLifo {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidGestureSharedMemoryFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidGestureSharedMemoryFormat")
@:structAccess
extern class HidGestureSharedMemoryFormat {
    /**
     * lifo
     */
    @:native("lifo")
    extern public var lifo:HidGestureLifo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidConsoleSixAxisSensor
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidConsoleSixAxisSensor")
@:structAccess
extern class HidConsoleSixAxisSensor {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * IsSevenSixAxisSensorAtRest
     */
    @:native("is_seven_six_axis_sensor_at_rest")
    extern public var is_seven_six_axis_sensor_at_rest:UInt8;

    /**
     * VerticalizationError
     */
    @:native("verticalization_error")
    extern public var verticalization_error:Float;

    /**
     * GyroBias
     */
    @:native("gyro_bias")
    extern public var gyro_bias:UtilFloat3;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSharedMemory
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSharedMemory")
@:structAccess
extern class HidSharedMemory {
    /**
     * debug_pad
     */
    @:native("debug_pad")
    extern public var debug_pad:HidDebugPadSharedMemoryFormat;

    /**
     * touchscreen
     */
    @:native("touchscreen")
    extern public var touchscreen:HidTouchScreenSharedMemoryFormat;

    /**
     * mouse
     */
    @:native("mouse")
    extern public var mouse:HidMouseSharedMemoryFormat;

    /**
     * keyboard
     */
    @:native("keyboard")
    extern public var keyboard:HidKeyboardSharedMemoryFormat;

    /**
     * home_button
     */
    @:native("home_button")
    extern public var home_button:HidHomeButtonSharedMemoryFormat;

    /**
     * sleep_button
     */
    @:native("sleep_button")
    extern public var sleep_button:HidSleepButtonSharedMemoryFormat;

    /**
     * capture_button
     */
    @:native("capture_button")
    extern public var capture_button:HidCaptureButtonSharedMemoryFormat;

    /**
     * input_detector
     */
    @:native("input_detector")
    extern public var input_detector:HidInputDetectorSharedMemoryFormat;

    /**
     * [1.0.0-4.1.0] UniquePad
     */
    @:native("unique_pad")
    extern public var unique_pad:HidUniquePadSharedMemoryFormat;

    /**
     * npad
     */
    @:native("npad")
    extern public var npad:HidNpadSharedMemoryFormat;

    /**
     * gesture
     */
    @:native("gesture")
    extern public var gesture:HidGestureSharedMemoryFormat;

    /**
     * [5.0.0+] ConsoleSixAxisSensor
     */
    @:native("console_six_axis_sensor")
    extern public var console_six_axis_sensor:HidConsoleSixAxisSensor;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSevenSixAxisSensorStateEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSevenSixAxisSensorStateEntry")
@:structAccess
extern class HidSevenSixAxisSensorStateEntry {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * unused
     */
    @:native("unused")
    extern public var unused:UInt64;

    /**
     * state
     */
    @:native("state")
    extern public var state:HidSevenSixAxisSensorState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSevenSixAxisSensorStates
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSevenSixAxisSensorStates")
@:structAccess
extern class HidSevenSixAxisSensorStates {
    /**
     * header
     */
    @:native("header")
    extern public var header:HidCommonLifoHeader;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UtilFloat3 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UtilFloat3")
@:structAccess
extern class UtilFloat3 {
    /**
     * value
     */
    @:native("value")
    extern public var value:RawPointer<Float>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidMouseButton
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidMouseButton")
extern class HidMouseButton {
    /**
     * HidMouseButton Left
     */
    @:native("HidMouseButton_Left")
    extern public static var HidMouseButton_Left(default, never):Int;
    @:native("HidMouseButton_Right")
    extern public static var HidMouseButton_Right(default, never):Int;

    /**
     * HidMouseButton Middle
     */
    @:native("HidMouseButton_Middle")
    extern public static var HidMouseButton_Middle(default, never):Int;

    /**
     * HidMouseButton Forward
     */
    @:native("HidMouseButton_Forward")
    extern public static var HidMouseButton_Forward(default, never):Int;
    @:native("HidMouseButton_Back")
    extern public static var HidMouseButton_Back(default, never):Int;
}

/**
 * HidKeyboardKey
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidKeyboardKey")
extern class HidKeyboardKey {
    /**
     * HidKeyboardKey A
     */
    @:native("HidKeyboardKey_A")
    extern public static var HidKeyboardKey_A(default, never):Int;

    /**
     * HidKeyboardKey B
     */
    @:native("HidKeyboardKey_B")
    extern public static var HidKeyboardKey_B(default, never):Int;

    /**
     * HidKeyboardKey C
     */
    @:native("HidKeyboardKey_C")
    extern public static var HidKeyboardKey_C(default, never):Int;

    /**
     * HidKeyboardKey D
     */
    @:native("HidKeyboardKey_D")
    extern public static var HidKeyboardKey_D(default, never):Int;

    /**
     * HidKeyboardKey E
     */
    @:native("HidKeyboardKey_E")
    extern public static var HidKeyboardKey_E(default, never):Int;

    /**
     * HidKeyboardKey F
     */
    @:native("HidKeyboardKey_F")
    extern public static var HidKeyboardKey_F(default, never):Int;

    /**
     * HidKeyboardKey G
     */
    @:native("HidKeyboardKey_G")
    extern public static var HidKeyboardKey_G(default, never):Int;

    /**
     * HidKeyboardKey H
     */
    @:native("HidKeyboardKey_H")
    extern public static var HidKeyboardKey_H(default, never):Int;

    /**
     * HidKeyboardKey I
     */
    @:native("HidKeyboardKey_I")
    extern public static var HidKeyboardKey_I(default, never):Int;

    /**
     * HidKeyboardKey J
     */
    @:native("HidKeyboardKey_J")
    extern public static var HidKeyboardKey_J(default, never):Int;

    /**
     * HidKeyboardKey K
     */
    @:native("HidKeyboardKey_K")
    extern public static var HidKeyboardKey_K(default, never):Int;

    /**
     * HidKeyboardKey L
     */
    @:native("HidKeyboardKey_L")
    extern public static var HidKeyboardKey_L(default, never):Int;

    /**
     * HidKeyboardKey M
     */
    @:native("HidKeyboardKey_M")
    extern public static var HidKeyboardKey_M(default, never):Int;
    @:native("HidKeyboardKey_N")
    extern public static var HidKeyboardKey_N(default, never):Int;

    /**
     * HidKeyboardKey O
     */
    @:native("HidKeyboardKey_O")
    extern public static var HidKeyboardKey_O(default, never):Int;

    /**
     * HidKeyboardKey P
     */
    @:native("HidKeyboardKey_P")
    extern public static var HidKeyboardKey_P(default, never):Int;

    /**
     * HidKeyboardKey Q
     */
    @:native("HidKeyboardKey_Q")
    extern public static var HidKeyboardKey_Q(default, never):Int;

    /**
     * HidKeyboardKey R
     */
    @:native("HidKeyboardKey_R")
    extern public static var HidKeyboardKey_R(default, never):Int;
    @:native("HidKeyboardKey_S")
    extern public static var HidKeyboardKey_S(default, never):Int;

    /**
     * HidKeyboardKey T
     */
    @:native("HidKeyboardKey_T")
    extern public static var HidKeyboardKey_T(default, never):Int;

    /**
     * HidKeyboardKey U
     */
    @:native("HidKeyboardKey_U")
    extern public static var HidKeyboardKey_U(default, never):Int;

    /**
     * HidKeyboardKey V
     */
    @:native("HidKeyboardKey_V")
    extern public static var HidKeyboardKey_V(default, never):Int;

    /**
     * HidKeyboardKey W
     */
    @:native("HidKeyboardKey_W")
    extern public static var HidKeyboardKey_W(default, never):Int;

    /**
     * HidKeyboardKey X
     */
    @:native("HidKeyboardKey_X")
    extern public static var HidKeyboardKey_X(default, never):Int;

    /**
     * HidKeyboardKey Y
     */
    @:native("HidKeyboardKey_Y")
    extern public static var HidKeyboardKey_Y(default, never):Int;

    /**
     * HidKeyboardKey Z
     */
    @:native("HidKeyboardKey_Z")
    extern public static var HidKeyboardKey_Z(default, never):Int;

    /**
     * HidKeyboardKey D1
     */
    @:native("HidKeyboardKey_D1")
    extern public static var HidKeyboardKey_D1(default, never):Int;

    /**
     * HidKeyboardKey D2
     */
    @:native("HidKeyboardKey_D2")
    extern public static var HidKeyboardKey_D2(default, never):Int;

    /**
     * HidKeyboardKey D3
     */
    @:native("HidKeyboardKey_D3")
    extern public static var HidKeyboardKey_D3(default, never):Int;

    /**
     * HidKeyboardKey D4
     */
    @:native("HidKeyboardKey_D4")
    extern public static var HidKeyboardKey_D4(default, never):Int;

    /**
     * HidKeyboardKey D5
     */
    @:native("HidKeyboardKey_D5")
    extern public static var HidKeyboardKey_D5(default, never):Int;

    /**
     * HidKeyboardKey D6
     */
    @:native("HidKeyboardKey_D6")
    extern public static var HidKeyboardKey_D6(default, never):Int;

    /**
     * HidKeyboardKey D7
     */
    @:native("HidKeyboardKey_D7")
    extern public static var HidKeyboardKey_D7(default, never):Int;

    /**
     * HidKeyboardKey D8
     */
    @:native("HidKeyboardKey_D8")
    extern public static var HidKeyboardKey_D8(default, never):Int;

    /**
     * HidKeyboardKey D9
     */
    @:native("HidKeyboardKey_D9")
    extern public static var HidKeyboardKey_D9(default, never):Int;

    /**
     * HidKeyboardKey D0
     */
    @:native("HidKeyboardKey_D0")
    extern public static var HidKeyboardKey_D0(default, never):Int;

    /**
     * HidKeyboardKey Return
     */
    @:native("HidKeyboardKey_Return")
    extern public static var HidKeyboardKey_Return(default, never):Int;

    /**
     * HidKeyboardKey Escape
     */
    @:native("HidKeyboardKey_Escape")
    extern public static var HidKeyboardKey_Escape(default, never):Int;

    /**
     * HidKeyboardKey Backspace
     */
    @:native("HidKeyboardKey_Backspace")
    extern public static var HidKeyboardKey_Backspace(default, never):Int;

    /**
     * HidKeyboardKey Tab
     */
    @:native("HidKeyboardKey_Tab")
    extern public static var HidKeyboardKey_Tab(default, never):Int;

    /**
     * HidKeyboardKey Space
     */
    @:native("HidKeyboardKey_Space")
    extern public static var HidKeyboardKey_Space(default, never):Int;

    /**
     * HidKeyboardKey Minus
     */
    @:native("HidKeyboardKey_Minus")
    extern public static var HidKeyboardKey_Minus(default, never):Int;

    /**
     * HidKeyboardKey Plus
     */
    @:native("HidKeyboardKey_Plus")
    extern public static var HidKeyboardKey_Plus(default, never):Int;

    /**
     * HidKeyboardKey OpenBracket
     */
    @:native("HidKeyboardKey_OpenBracket")
    extern public static var HidKeyboardKey_OpenBracket(default, never):Int;

    /**
     * HidKeyboardKey CloseBracket
     */
    @:native("HidKeyboardKey_CloseBracket")
    extern public static var HidKeyboardKey_CloseBracket(default, never):Int;

    /**
     * HidKeyboardKey Pipe
     */
    @:native("HidKeyboardKey_Pipe")
    extern public static var HidKeyboardKey_Pipe(default, never):Int;

    /**
     * HidKeyboardKey Tilde
     */
    @:native("HidKeyboardKey_Tilde")
    extern public static var HidKeyboardKey_Tilde(default, never):Int;

    /**
     * HidKeyboardKey Semicolon
     */
    @:native("HidKeyboardKey_Semicolon")
    extern public static var HidKeyboardKey_Semicolon(default, never):Int;

    /**
     * HidKeyboardKey Quote
     */
    @:native("HidKeyboardKey_Quote")
    extern public static var HidKeyboardKey_Quote(default, never):Int;

    /**
     * HidKeyboardKey Backquote
     */
    @:native("HidKeyboardKey_Backquote")
    extern public static var HidKeyboardKey_Backquote(default, never):Int;

    /**
     * HidKeyboardKey Comma
     */
    @:native("HidKeyboardKey_Comma")
    extern public static var HidKeyboardKey_Comma(default, never):Int;

    /**
     * HidKeyboardKey Period
     */
    @:native("HidKeyboardKey_Period")
    extern public static var HidKeyboardKey_Period(default, never):Int;

    /**
     * HidKeyboardKey Slash
     */
    @:native("HidKeyboardKey_Slash")
    extern public static var HidKeyboardKey_Slash(default, never):Int;

    /**
     * HidKeyboardKey CapsLock
     */
    @:native("HidKeyboardKey_CapsLock")
    extern public static var HidKeyboardKey_CapsLock(default, never):Int;

    /**
     * HidKeyboardKey F1
     */
    @:native("HidKeyboardKey_F1")
    extern public static var HidKeyboardKey_F1(default, never):Int;

    /**
     * HidKeyboardKey F2
     */
    @:native("HidKeyboardKey_F2")
    extern public static var HidKeyboardKey_F2(default, never):Int;

    /**
     * HidKeyboardKey F3
     */
    @:native("HidKeyboardKey_F3")
    extern public static var HidKeyboardKey_F3(default, never):Int;

    /**
     * HidKeyboardKey F4
     */
    @:native("HidKeyboardKey_F4")
    extern public static var HidKeyboardKey_F4(default, never):Int;

    /**
     * HidKeyboardKey F5
     */
    @:native("HidKeyboardKey_F5")
    extern public static var HidKeyboardKey_F5(default, never):Int;
    @:native("HidKeyboardKey_F6")
    extern public static var HidKeyboardKey_F6(default, never):Int;

    /**
     * HidKeyboardKey F7
     */
    @:native("HidKeyboardKey_F7")
    extern public static var HidKeyboardKey_F7(default, never):Int;

    /**
     * HidKeyboardKey F8
     */
    @:native("HidKeyboardKey_F8")
    extern public static var HidKeyboardKey_F8(default, never):Int;

    /**
     * HidKeyboardKey F9
     */
    @:native("HidKeyboardKey_F9")
    extern public static var HidKeyboardKey_F9(default, never):Int;

    /**
     * HidKeyboardKey F10
     */
    @:native("HidKeyboardKey_F10")
    extern public static var HidKeyboardKey_F10(default, never):Int;

    /**
     * HidKeyboardKey F11
     */
    @:native("HidKeyboardKey_F11")
    extern public static var HidKeyboardKey_F11(default, never):Int;

    /**
     * HidKeyboardKey F12
     */
    @:native("HidKeyboardKey_F12")
    extern public static var HidKeyboardKey_F12(default, never):Int;

    /**
     * HidKeyboardKey PrintScreen
     */
    @:native("HidKeyboardKey_PrintScreen")
    extern public static var HidKeyboardKey_PrintScreen(default, never):Int;

    /**
     * HidKeyboardKey ScrollLock
     */
    @:native("HidKeyboardKey_ScrollLock")
    extern public static var HidKeyboardKey_ScrollLock(default, never):Int;
    @:native("HidKeyboardKey_Pause")
    extern public static var HidKeyboardKey_Pause(default, never):Int;

    /**
     * HidKeyboardKey Insert
     */
    @:native("HidKeyboardKey_Insert")
    extern public static var HidKeyboardKey_Insert(default, never):Int;

    /**
     * HidKeyboardKey Home
     */
    @:native("HidKeyboardKey_Home")
    extern public static var HidKeyboardKey_Home(default, never):Int;

    /**
     * HidKeyboardKey PageUp
     */
    @:native("HidKeyboardKey_PageUp")
    extern public static var HidKeyboardKey_PageUp(default, never):Int;

    /**
     * HidKeyboardKey Delete
     */
    @:native("HidKeyboardKey_Delete")
    extern public static var HidKeyboardKey_Delete(default, never):Int;

    /**
     * HidKeyboardKey End
     */
    @:native("HidKeyboardKey_End")
    extern public static var HidKeyboardKey_End(default, never):Int;

    /**
     * HidKeyboardKey PageDown
     */
    @:native("HidKeyboardKey_PageDown")
    extern public static var HidKeyboardKey_PageDown(default, never):Int;

    /**
     * HidKeyboardKey RightArrow
     */
    @:native("HidKeyboardKey_RightArrow")
    extern public static var HidKeyboardKey_RightArrow(default, never):Int;

    /**
     * HidKeyboardKey LeftArrow
     */
    @:native("HidKeyboardKey_LeftArrow")
    extern public static var HidKeyboardKey_LeftArrow(default, never):Int;
    @:native("HidKeyboardKey_DownArrow")
    extern public static var HidKeyboardKey_DownArrow(default, never):Int;

    /**
     * HidKeyboardKey UpArrow
     */
    @:native("HidKeyboardKey_UpArrow")
    extern public static var HidKeyboardKey_UpArrow(default, never):Int;

    /**
     * HidKeyboardKey NumLock
     */
    @:native("HidKeyboardKey_NumLock")
    extern public static var HidKeyboardKey_NumLock(default, never):Int;

    /**
     * HidKeyboardKey NumPadDivide
     */
    @:native("HidKeyboardKey_NumPadDivide")
    extern public static var HidKeyboardKey_NumPadDivide(default, never):Int;

    /**
     * HidKeyboardKey NumPadMultiply
     */
    @:native("HidKeyboardKey_NumPadMultiply")
    extern public static var HidKeyboardKey_NumPadMultiply(default, never):Int;

    /**
     * HidKeyboardKey NumPadSubtract
     */
    @:native("HidKeyboardKey_NumPadSubtract")
    extern public static var HidKeyboardKey_NumPadSubtract(default, never):Int;

    /**
     * HidKeyboardKey NumPadAdd
     */
    @:native("HidKeyboardKey_NumPadAdd")
    extern public static var HidKeyboardKey_NumPadAdd(default, never):Int;

    /**
     * HidKeyboardKey NumPadEnter
     */
    @:native("HidKeyboardKey_NumPadEnter")
    extern public static var HidKeyboardKey_NumPadEnter(default, never):Int;

    /**
     * HidKeyboardKey NumPad1
     */
    @:native("HidKeyboardKey_NumPad1")
    extern public static var HidKeyboardKey_NumPad1(default, never):Int;
    @:native("HidKeyboardKey_NumPad2")
    extern public static var HidKeyboardKey_NumPad2(default, never):Int;

    /**
     * HidKeyboardKey NumPad3
     */
    @:native("HidKeyboardKey_NumPad3")
    extern public static var HidKeyboardKey_NumPad3(default, never):Int;

    /**
     * HidKeyboardKey NumPad4
     */
    @:native("HidKeyboardKey_NumPad4")
    extern public static var HidKeyboardKey_NumPad4(default, never):Int;

    /**
     * HidKeyboardKey NumPad5
     */
    @:native("HidKeyboardKey_NumPad5")
    extern public static var HidKeyboardKey_NumPad5(default, never):Int;

    /**
     * HidKeyboardKey NumPad6
     */
    @:native("HidKeyboardKey_NumPad6")
    extern public static var HidKeyboardKey_NumPad6(default, never):Int;

    /**
     * HidKeyboardKey NumPad7
     */
    @:native("HidKeyboardKey_NumPad7")
    extern public static var HidKeyboardKey_NumPad7(default, never):Int;

    /**
     * HidKeyboardKey NumPad8
     */
    @:native("HidKeyboardKey_NumPad8")
    extern public static var HidKeyboardKey_NumPad8(default, never):Int;

    /**
     * HidKeyboardKey NumPad9
     */
    @:native("HidKeyboardKey_NumPad9")
    extern public static var HidKeyboardKey_NumPad9(default, never):Int;

    /**
     * HidKeyboardKey NumPad0
     */
    @:native("HidKeyboardKey_NumPad0")
    extern public static var HidKeyboardKey_NumPad0(default, never):Int;
    @:native("HidKeyboardKey_NumPadDot")
    extern public static var HidKeyboardKey_NumPadDot(default, never):Int;

    /**
     * HidKeyboardKey Backslash
     */
    @:native("HidKeyboardKey_Backslash")
    extern public static var HidKeyboardKey_Backslash(default, never):Int;

    /**
     * HidKeyboardKey Application
     */
    @:native("HidKeyboardKey_Application")
    extern public static var HidKeyboardKey_Application(default, never):Int;

    /**
     * HidKeyboardKey Power
     */
    @:native("HidKeyboardKey_Power")
    extern public static var HidKeyboardKey_Power(default, never):Int;

    /**
     * HidKeyboardKey NumPadEquals
     */
    @:native("HidKeyboardKey_NumPadEquals")
    extern public static var HidKeyboardKey_NumPadEquals(default, never):Int;

    /**
     * HidKeyboardKey F13
     */
    @:native("HidKeyboardKey_F13")
    extern public static var HidKeyboardKey_F13(default, never):Int;

    /**
     * HidKeyboardKey F14
     */
    @:native("HidKeyboardKey_F14")
    extern public static var HidKeyboardKey_F14(default, never):Int;

    /**
     * HidKeyboardKey F15
     */
    @:native("HidKeyboardKey_F15")
    extern public static var HidKeyboardKey_F15(default, never):Int;

    /**
     * HidKeyboardKey F16
     */
    @:native("HidKeyboardKey_F16")
    extern public static var HidKeyboardKey_F16(default, never):Int;
    @:native("HidKeyboardKey_F17")
    extern public static var HidKeyboardKey_F17(default, never):Int;

    /**
     * HidKeyboardKey F18
     */
    @:native("HidKeyboardKey_F18")
    extern public static var HidKeyboardKey_F18(default, never):Int;

    /**
     * HidKeyboardKey F19
     */
    @:native("HidKeyboardKey_F19")
    extern public static var HidKeyboardKey_F19(default, never):Int;

    /**
     * HidKeyboardKey F20
     */
    @:native("HidKeyboardKey_F20")
    extern public static var HidKeyboardKey_F20(default, never):Int;

    /**
     * HidKeyboardKey F21
     */
    @:native("HidKeyboardKey_F21")
    extern public static var HidKeyboardKey_F21(default, never):Int;

    /**
     * HidKeyboardKey F22
     */
    @:native("HidKeyboardKey_F22")
    extern public static var HidKeyboardKey_F22(default, never):Int;

    /**
     * HidKeyboardKey F23
     */
    @:native("HidKeyboardKey_F23")
    extern public static var HidKeyboardKey_F23(default, never):Int;

    /**
     * HidKeyboardKey F24
     */
    @:native("HidKeyboardKey_F24")
    extern public static var HidKeyboardKey_F24(default, never):Int;

    /**
     * HidKeyboardKey NumPadComma
     */
    @:native("HidKeyboardKey_NumPadComma")
    extern public static var HidKeyboardKey_NumPadComma(default, never):Int;

    /**
     * HidKeyboardKey Ro
     */
    @:native("HidKeyboardKey_Ro")
    extern public static var HidKeyboardKey_Ro(default, never):Int;

    /**
     * HidKeyboardKey KatakanaHiragana
     */
    @:native("HidKeyboardKey_KatakanaHiragana")
    extern public static var HidKeyboardKey_KatakanaHiragana(default, never):Int;

    /**
     * HidKeyboardKey Yen
     */
    @:native("HidKeyboardKey_Yen")
    extern public static var HidKeyboardKey_Yen(default, never):Int;

    /**
     * HidKeyboardKey Henkan
     */
    @:native("HidKeyboardKey_Henkan")
    extern public static var HidKeyboardKey_Henkan(default, never):Int;

    /**
     * HidKeyboardKey Muhenkan
     */
    @:native("HidKeyboardKey_Muhenkan")
    extern public static var HidKeyboardKey_Muhenkan(default, never):Int;

    /**
     * HidKeyboardKey NumPadCommaPc98
     */
    @:native("HidKeyboardKey_NumPadCommaPc98")
    extern public static var HidKeyboardKey_NumPadCommaPc98(default, never):Int;

    /**
     * HidKeyboardKey HangulEnglish
     */
    @:native("HidKeyboardKey_HangulEnglish")
    extern public static var HidKeyboardKey_HangulEnglish(default, never):Int;

    /**
     * HidKeyboardKey Hanja
     */
    @:native("HidKeyboardKey_Hanja")
    extern public static var HidKeyboardKey_Hanja(default, never):Int;

    /**
     * HidKeyboardKey Katakana
     */
    @:native("HidKeyboardKey_Katakana")
    extern public static var HidKeyboardKey_Katakana(default, never):Int;

    /**
     * HidKeyboardKey Hiragana
     */
    @:native("HidKeyboardKey_Hiragana")
    extern public static var HidKeyboardKey_Hiragana(default, never):Int;

    /**
     * HidKeyboardKey ZenkakuHankaku
     */
    @:native("HidKeyboardKey_ZenkakuHankaku")
    extern public static var HidKeyboardKey_ZenkakuHankaku(default, never):Int;

    /**
     * HidKeyboardKey LeftControl
     */
    @:native("HidKeyboardKey_LeftControl")
    extern public static var HidKeyboardKey_LeftControl(default, never):Int;

    /**
     * HidKeyboardKey LeftShift
     */
    @:native("HidKeyboardKey_LeftShift")
    extern public static var HidKeyboardKey_LeftShift(default, never):Int;

    /**
     * HidKeyboardKey LeftAlt
     */
    @:native("HidKeyboardKey_LeftAlt")
    extern public static var HidKeyboardKey_LeftAlt(default, never):Int;

    /**
     * HidKeyboardKey LeftGui
     */
    @:native("HidKeyboardKey_LeftGui")
    extern public static var HidKeyboardKey_LeftGui(default, never):Int;

    /**
     * HidKeyboardKey RightControl
     */
    @:native("HidKeyboardKey_RightControl")
    extern public static var HidKeyboardKey_RightControl(default, never):Int;

    /**
     * HidKeyboardKey RightShift
     */
    @:native("HidKeyboardKey_RightShift")
    extern public static var HidKeyboardKey_RightShift(default, never):Int;

    /**
     * HidKeyboardKey RightAlt
     */
    @:native("HidKeyboardKey_RightAlt")
    extern public static var HidKeyboardKey_RightAlt(default, never):Int;

    /**
     * HidKeyboardKey RightGui
     */
    @:native("HidKeyboardKey_RightGui")
    extern public static var HidKeyboardKey_RightGui(default, never):Int;
}

/**
 * HidKeyboardModifier
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidKeyboardModifier")
extern class HidKeyboardModifier {
    /**
     * HidKeyboardModifier Control
     */
    @:native("HidKeyboardModifier_Control")
    extern public static var HidKeyboardModifier_Control(default, never):Int;

    /**
     * HidKeyboardModifier Shift
     */
    @:native("HidKeyboardModifier_Shift")
    extern public static var HidKeyboardModifier_Shift(default, never):Int;

    /**
     * HidKeyboardModifier LeftAlt
     */
    @:native("HidKeyboardModifier_LeftAlt")
    extern public static var HidKeyboardModifier_LeftAlt(default, never):Int;
    @:native("HidKeyboardModifier_RightAlt")
    extern public static var HidKeyboardModifier_RightAlt(default, never):Int;

    /**
     * HidKeyboardModifier Gui
     */
    @:native("HidKeyboardModifier_Gui")
    extern public static var HidKeyboardModifier_Gui(default, never):Int;

    /**
     * HidKeyboardModifier CapsLock
     */
    @:native("HidKeyboardModifier_CapsLock")
    extern public static var HidKeyboardModifier_CapsLock(default, never):Int;

    /**
     * HidKeyboardModifier ScrollLock
     */
    @:native("HidKeyboardModifier_ScrollLock")
    extern public static var HidKeyboardModifier_ScrollLock(default, never):Int;

    /**
     * HidKeyboardModifier NumLock
     */
    @:native("HidKeyboardModifier_NumLock")
    extern public static var HidKeyboardModifier_NumLock(default, never):Int;

    /**
     * HidKeyboardModifier Katakana
     */
    @:native("HidKeyboardModifier_Katakana")
    extern public static var HidKeyboardModifier_Katakana(default, never):Int;

    /**
     * HidKeyboardModifier Hiragana
     */
    @:native("HidKeyboardModifier_Hiragana")
    extern public static var HidKeyboardModifier_Hiragana(default, never):Int;
}

/**
 * XcdInterfaceType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("XcdInterfaceType")
extern class XcdInterfaceType {
    @:native("XcdInterfaceType_Bluetooth")
    extern public static var XcdInterfaceType_Bluetooth(default, never):Int;

    /**
     * XcdInterfaceType Uart
     */
    @:native("XcdInterfaceType_Uart")
    extern public static var XcdInterfaceType_Uart(default, never):Int;

    /**
     * XcdInterfaceType Usb
     */
    @:native("XcdInterfaceType_Usb")
    extern public static var XcdInterfaceType_Usb(default, never):Int;

    /**
     * XcdInterfaceType FieldSet
     */
    @:native("XcdInterfaceType_FieldSet")
    extern public static var XcdInterfaceType_FieldSet(default, never):Int;
}

/**
 * HidGesturePoint
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidGesturePoint")
@:structAccess
extern class HidGesturePoint {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NpadLuciaType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadLuciaType")
extern class HidNpadLuciaType {
    /**
     * Invalid
     */
    @:native("HidNpadLuciaType_Invalid")
    extern public static var HidNpadLuciaType_Invalid(default, never):Int;

    /**
     * J
     */
    @:native("HidNpadLuciaType_J")
    extern public static var HidNpadLuciaType_J(default, never):Int;

    /**
     * E
     */
    @:native("HidNpadLuciaType_E")
    extern public static var HidNpadLuciaType_E(default, never):Int;

    /**
     * U
     */
    @:native("HidNpadLuciaType_U")
    extern public static var HidNpadLuciaType_U(default, never):Int;
}

/**
 * @author shinyquagsire23
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Hid {
    /**
     * JOYSTICK MAX
     */
    @:native("JOYSTICK_MAX")
    extern public static var JOYSTICK_MAX:Int;

    /**
     * JOYSTICK MIN
     */
    @:native("JOYSTICK_MIN")
    extern public static var JOYSTICK_MIN:Int;

    /**
     * Initialize hid. Called automatically during app startup.
     *
     * @return ResultType
     */
    @:native("hidInitialize")
    extern public static function hidInitialize():ResultType;

    /**
     * Exit hid. Called automatically during app exit.
     */
    @:native("hidExit")
    extern public static function hidExit():Void;

    /**
     * Gets the Service object for the actual hid service session.
     *
     * @return Pointer<Service>
     */
    @:native("hidGetServiceSession")
    extern public static function hidGetServiceSession():Pointer<Service>;

    /**
     * Gets the address of the SharedMemory.
     *
     * @return Pointer<Void>
     */
    @:native("hidGetSharedmemAddr")
    extern public static function hidGetSharedmemAddr():Pointer<Void>;

    /**
     * Initialize TouchScreen. Must be called when TouchScreen is being used. Used automatically by
     * hidScanInput when required.
     *
     * @see hidScanInput (switch/services/hid.h)
     */
    @:native("hidInitializeTouchScreen")
    extern public static function hidInitializeTouchScreen():Void;

    /**
     * Gets HidTouchScreenState.
     *
     * @param states Output array of HidTouchScreenState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidTouchScreenState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetTouchScreenStates")
    extern public static function hidGetTouchScreenStates(states:Pointer<HidTouchScreenState>, count:SizeT):SizeT;

    /**
     * Initialize Mouse. Must be called when Mouse is being used. Used automatically by hidScanInput
     * when required.
     *
     * @see hidScanInput (switch/services/hid.h)
     */
    @:native("hidInitializeMouse")
    extern public static function hidInitializeMouse():Void;

    /**
     * Gets HidMouseState.
     *
     * @param states Output array of HidMouseState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidMouseState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetMouseStates")
    extern public static function hidGetMouseStates(states:Pointer<HidMouseState>, count:SizeT):SizeT;

    /**
     * Initialize Keyboard. Must be called when Keyboard is being used. Used automatically by
     * hidScanInput when required.
     *
     * @see hidScanInput (switch/services/hid.h)
     */
    @:native("hidInitializeKeyboard")
    extern public static function hidInitializeKeyboard():Void;

    /**
     * Gets HidKeyboardState.
     *
     * @param states Output array of HidKeyboardState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidKeyboardState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetKeyboardStates")
    extern public static function hidGetKeyboardStates(states:Pointer<HidKeyboardState>, count:SizeT):SizeT;

    /**
     * Gets HidHomeButtonState.
     *
     * Home button shmem must be activated with hidsysActivateHomeButton
     *
     * @param states Output array of HidHomeButtonState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidHomeButtonState
     * @see switchLib.services.HidSys.hidsysActivateHomeButton
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetHomeButtonStates")
    extern public static function hidGetHomeButtonStates(states:Pointer<HidHomeButtonState>, count:SizeT):SizeT;

    /**
     * Gets HidSleepButtonState.
     *
     * Sleep button shmem must be activated with hidsysActivateSleepButton
     *
     * @param states Output array of HidSleepButtonState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidSleepButtonState
     * @see switchLib.services.HidSys.hidsysActivateSleepButton
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetSleepButtonStates")
    extern public static function hidGetSleepButtonStates(states:Pointer<HidSleepButtonState>, count:SizeT):SizeT;

    /**
     * Gets HidCaptureButtonState.
     *
     * Capture button shmem must be activated with hidsysActivateCaptureButton
     *
     * @param states Output array of HidCaptureButtonState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidCaptureButtonState
     * @see switchLib.services.HidSys.hidsysActivateCaptureButton
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetCaptureButtonStates")
    extern public static function hidGetCaptureButtonStates(states:Pointer<HidCaptureButtonState>, count:SizeT):SizeT;

    /**
     * Initialize Npad. Must be called when Npad is being used. Used automatically by hidScanInput
     * when required.
     *
     * @see hidScanInput (switch/services/hid.h)
     */
    @:native("hidInitializeNpad")
    extern public static function hidInitializeNpad():Void;

    /**
     * Gets the StyleSet for the specified Npad.
     *
     * @param id HidNpadIdType
     *
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidNpadStyleTag
     *
     * @return UInt32 Bitfield of HidNpadStyleTag.
     */
    @:native("hidGetNpadStyleSet")
    extern public static function hidGetNpadStyleSet(id:Int):UInt32;

    /**
     * Gets the HidNpadJoyAssignmentMode for the specified Npad.
     *
     * @param id HidNpadIdType
     *
     * @see switchLib.services.HidNpadJoyAssignmentMode
     * @see switchLib.services.HidNpadIdType
     *
     * @return Int HidNpadJoyAssignmentMode
     */
    @:native("hidGetNpadJoyAssignment")
    extern public static function hidGetNpadJoyAssignment(id:Int):Int;

    /**
     * Gets the main HidNpadControllerColor for the specified Npad.
     *
     * @param id HidNpadIdType
     * @param color HidNpadControllerColor
     *
     * @see switchLib.services.HidNpadControllerColor
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidGetNpadControllerColorSingle")
    extern public static function hidGetNpadControllerColorSingle(id:Int, color:Pointer<HidNpadControllerColor>):ResultType;

    /**
     * Gets the left/right HidNpadControllerColor for the specified Npad (Joy-Con pair in dual
     * mode).
     *
     * @param id HidNpadIdType
     * @param color_left HidNpadControllerColor
     * @param color_right HidNpadControllerColor
     *
     * @see switchLib.services.HidNpadControllerColor
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidGetNpadControllerColorSplit")
    extern public static function hidGetNpadControllerColorSplit(id:Int, color_left:Pointer<HidNpadControllerColor>, color_right:Pointer<HidNpadControllerColor>):ResultType;

    /**
     * Gets the DeviceType for the specified Npad.
     *
     * @param id HidNpadIdType
     *
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidDeviceTypeBits
     *
     * @return UInt32 Bitfield of HidDeviceTypeBits.
     */
    @:native("hidGetNpadDeviceType")
    extern public static function hidGetNpadDeviceType(id:Int):UInt32;

    /**
     * Gets the HidNpadSystemProperties for the specified Npad.
     *
     * @param id HidNpadIdType
     * @param out HidNpadSystemProperties
     *
     * @see switchLib.services.HidNpadSystemProperties
     * @see switchLib.services.HidNpadIdType
     */
    @:native("hidGetNpadSystemProperties")
    extern public static function hidGetNpadSystemProperties(id:Int, out:Pointer<HidNpadSystemProperties>):Void;

    /**
     * Gets the HidNpadSystemButtonProperties for the specified Npad.
     *
     * @param id HidNpadIdType
     * @param out HidNpadSystemButtonProperties
     *
     * @see switchLib.services.HidNpadSystemButtonProperties
     * @see switchLib.services.HidNpadIdType
     */
    @:native("hidGetNpadSystemButtonProperties")
    extern public static function hidGetNpadSystemButtonProperties(id:Int, out:Pointer<HidNpadSystemButtonProperties>):Void;

    /**
     * Gets the main HidPowerInfo for the specified Npad.
     *
     * @param id HidNpadIdType
     * @param info HidPowerInfo
     *
     * @see switchLib.services.HidPowerInfo
     * @see switchLib.services.HidNpadIdType
     */
    @:native("hidGetNpadPowerInfoSingle")
    extern public static function hidGetNpadPowerInfoSingle(id:Int, info:Pointer<HidPowerInfo>):Void;

    /**
     * Gets the left/right HidPowerInfo for the specified Npad (Joy-Con pair in dual mode).
     *
     * @param id HidNpadIdType
     * @param info_left HidPowerInfo
     * @param info_right HidPowerInfo
     *
     * @see switchLib.services.HidPowerInfo
     * @see switchLib.services.HidNpadIdType
     */
    @:native("hidGetNpadPowerInfoSplit")
    extern public static function hidGetNpadPowerInfoSplit(id:Int, info_left:Pointer<HidPowerInfo>, info_right:Pointer<HidPowerInfo>):Void;

    /**
     * Gets the AppletFooterUiAttributesSet for the specified Npad.
     *
     * Only available on [9.0.0+].
     *
     * @param id HidNpadIdType
     *
     * @see switchLib.services.HidNpadIdType
     *
     * @return UInt32 Bitfield of AppletFooterUiAttribute (system).
     */
    @:native("hidGetAppletFooterUiAttributesSet")
    extern public static function hidGetAppletFooterUiAttributesSet(id:Int):UInt32;

    /**
     * Gets HidAppletFooterUiType for the specified Npad.
     *
     * Only available on [9.0.0+].
     *
     * @param id HidNpadIdType
     *
     * @see switchLib.services.HidAppletFooterUiType
     * @see switchLib.services.HidNpadIdType
     *
     * @return Int HidAppletFooterUiType
     */
    @:native("hidGetAppletFooterUiTypes")
    extern public static function hidGetAppletFooterUiTypes(id:Int):Int;

    /**
     * Gets HidNpadLagerType for the specified Npad.
     *
     * @param id HidNpadIdType
     *
     * @see switchLib.services.HidNpadLagerType
     * @see switchLib.services.HidNpadIdType
     *
     * @return Int HidNpadLagerType
     */
    @:native("hidGetNpadLagerType")
    extern public static function hidGetNpadLagerType(id:Int):Int;

    /**
     * Gets HidNpadFullKeyState.
     *
     * @param id
     * @param states Output array of HidNpadFullKeyState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadFullKeyState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesFullKey")
    extern public static function hidGetNpadStatesFullKey(id:Int, states:Pointer<HidNpadFullKeyState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadHandheldState.
     *
     * @param id
     * @param states Output array of HidNpadHandheldState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadHandheldState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesHandheld")
    extern public static function hidGetNpadStatesHandheld(id:Int, states:Pointer<HidNpadHandheldState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadJoyDualState.
     *
     * @param id
     * @param states Output array of HidNpadJoyDualState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadJoyDualState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesJoyDual")
    extern public static function hidGetNpadStatesJoyDual(id:Int, states:Pointer<HidNpadJoyDualState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadJoyLeftState.
     *
     * @param id
     * @param states Output array of HidNpadJoyLeftState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadJoyLeftState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesJoyLeft")
    extern public static function hidGetNpadStatesJoyLeft(id:Int, states:Pointer<HidNpadJoyLeftState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadJoyRightState.
     *
     * @param id
     * @param states Output array of HidNpadJoyRightState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadJoyRightState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesJoyRight")
    extern public static function hidGetNpadStatesJoyRight(id:Int, states:Pointer<HidNpadJoyRightState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadGcState.
     *
     * @param id
     * @param states Output array of HidNpadGcState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadGcState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesGc")
    extern public static function hidGetNpadStatesGc(id:Int, states:Pointer<HidNpadGcState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadPalmaState.
     *
     * @param id
     * @param states Output array of HidNpadPalmaState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadPalmaState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesPalma")
    extern public static function hidGetNpadStatesPalma(id:Int, states:Pointer<HidNpadPalmaState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadLarkState.
     *
     * @param id
     * @param states Output array of HidNpadLarkState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadLarkState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesLark")
    extern public static function hidGetNpadStatesLark(id:Int, states:Pointer<HidNpadLarkState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadHandheldLarkState.
     *
     * @param id
     * @param states Output array of HidNpadHandheldLarkState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadHandheldLarkState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesHandheldLark")
    extern public static function hidGetNpadStatesHandheldLark(id:Int, states:Pointer<HidNpadHandheldLarkState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadLuciaState.
     *
     * @param id
     * @param states Output array of HidNpadLuciaState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadLuciaState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesLucia")
    extern public static function hidGetNpadStatesLucia(id:Int, states:Pointer<HidNpadLuciaState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadLagerState.
     *
     * @param id
     * @param states Output array of HidNpadLagerState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadLagerState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesLager")
    extern public static function hidGetNpadStatesLager(id:Int, states:Pointer<HidNpadLagerState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadSystemExtState.
     *
     * @param id
     * @param states Output array of HidNpadSystemExtState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadSystemExtState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesSystemExt")
    extern public static function hidGetNpadStatesSystemExt(id:Int, states:Pointer<HidNpadSystemExtState>, count:SizeT):SizeT;

    /**
     * Gets HidNpadSystemState.
     *
     * @param id
     * @param states Output array of HidNpadSystemState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidNpadSystemState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetNpadStatesSystem")
    extern public static function hidGetNpadStatesSystem(id:Int, states:Pointer<HidNpadSystemState>, count:SizeT):SizeT;

    /**
     * Gets HidSixAxisSensorState for the specified handle.
     *
     * @param handle HidSixAxisSensorHandle
     * @param states Output array of HidSixAxisSensorState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidSixAxisSensorState
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetSixAxisSensorStates")
    extern public static function hidGetSixAxisSensorStates(handle:HidSixAxisSensorHandle, states:Pointer<HidSixAxisSensorState>, count:SizeT):SizeT;

    /**
     * Initialize Gesture. Must be called when Gesture is being used.
     */
    @:native("hidInitializeGesture")
    extern public static function hidInitializeGesture():Void;

    /**
     * Gets HidGestureState.
     *
     * @param states Output array of HidGestureState.
     * @param count Size of the states array in entries.
     *
     * @see switchLib.services.HidGestureState
     *
     * @return SizeT Total output entries.
     */
    @:native("hidGetGestureStates")
    extern public static function hidGetGestureStates(states:Pointer<HidGestureState>, count:SizeT):SizeT;

    /**
     * SendKeyboardLockKeyEvent
     *
     * Same as hidsysSendKeyboardLockKeyEvent.
     *
     * Only available on [6.0.0+].
     *
     * @param events Bitfield of HidKeyboardLockKeyEvent.
     *
     * @see switchLib.services.HidSys.hidsysSendKeyboardLockKeyEvent
     * @see switchLib.services.HidKeyboardLockKeyEvent
     *
     * @return ResultType
     */
    @:native("hidSendKeyboardLockKeyEvent")
    extern public static function hidSendKeyboardLockKeyEvent(events:UInt32):ResultType;

    /**
     * Gets SixAxisSensorHandles.
     *
     * Only ::HidNpadStyleTag_NpadJoyDual supports total_handles==2.
     *
     * @param handles Output array of HidSixAxisSensorHandle.
     * @param total_handles Total handles for the handles array. Must be 1 or 2, if 2 handles aren't
     * supported by the specified style an error is thrown.
     * @param id HidNpadIdType
     * @param style HidNpadStyleTag
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidNpadStyleTag
     *
     * @return ResultType
     */
    @:native("hidGetSixAxisSensorHandles")
    extern public static function hidGetSixAxisSensorHandles(handles:Pointer<HidSixAxisSensorHandle>, total_handles:Int32, id:Int, style:Int):ResultType;

    /**
     * Starts the SixAxisSensor for the specified handle.
     *
     * @param handle HidSixAxisSensorHandle
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidStartSixAxisSensor")
    extern public static function hidStartSixAxisSensor(handle:HidSixAxisSensorHandle):ResultType;

    /**
     * Stops the SixAxisSensor for the specified handle.
     *
     * @param handle HidSixAxisSensorHandle
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidStopSixAxisSensor")
    extern public static function hidStopSixAxisSensor(handle:HidSixAxisSensorHandle):ResultType;

    /**
     * IsSixAxisSensorFusionEnabled
     *
     * @param handle HidSixAxisSensorHandle
     * @param out Output flag.
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidIsSixAxisSensorFusionEnabled")
    extern public static function hidIsSixAxisSensorFusionEnabled(handle:HidSixAxisSensorHandle, out:Pointer<Bool>):ResultType;

    /**
     * EnableSixAxisSensorFusion
     *
     * @param handle HidSixAxisSensorHandle
     * @param flag Flag
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidEnableSixAxisSensorFusion")
    extern public static function hidEnableSixAxisSensorFusion(handle:HidSixAxisSensorHandle, flag:Bool):ResultType;

    /**
     * SetSixAxisSensorFusionParameters
     *
     * @param handle HidSixAxisSensorHandle
     * @param unk0 Must be 0.0f-1.0f.
     * @param unk1 Unknown
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidSetSixAxisSensorFusionParameters")
    extern public static function hidSetSixAxisSensorFusionParameters(handle:HidSixAxisSensorHandle, unk0:Float, unk1:Float):ResultType;

    /**
     * GetSixAxisSensorFusionParameters
     *
     * @param handle HidSixAxisSensorHandle
     * @param unk0 Unknown
     * @param unk1 Unknown
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidGetSixAxisSensorFusionParameters")
    extern public static function hidGetSixAxisSensorFusionParameters(handle:HidSixAxisSensorHandle, unk0:Pointer<Float>, unk1:Pointer<Float>):ResultType;

    /**
     * ResetSixAxisSensorFusionParameters
     *
     * @param handle HidSixAxisSensorHandle
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidResetSixAxisSensorFusionParameters")
    extern public static function hidResetSixAxisSensorFusionParameters(handle:HidSixAxisSensorHandle):ResultType;

    /**
     * Sets the ::HidGyroscopeZeroDriftMode for the specified SixAxisSensorHandle.
     *
     * @param handle HidSixAxisSensorHandle
     * @param mode HidGyroscopeZeroDriftMode
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     * @see switchLib.services.HidGyroscopeZeroDriftMode
     *
     * @return ResultType
     */
    @:native("hidSetGyroscopeZeroDriftMode")
    extern public static function hidSetGyroscopeZeroDriftMode(handle:HidSixAxisSensorHandle, mode:HidGyroscopeZeroDriftMode):ResultType;

    /**
     * Gets the ::HidGyroscopeZeroDriftMode for the specified SixAxisSensorHandle.
     *
     * @param handle HidSixAxisSensorHandle
     * @param mode HidGyroscopeZeroDriftMode
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     * @see switchLib.services.HidGyroscopeZeroDriftMode
     *
     * @return ResultType
     */
    @:native("hidGetGyroscopeZeroDriftMode")
    extern public static function hidGetGyroscopeZeroDriftMode(handle:HidSixAxisSensorHandle, mode:Pointer<HidGyroscopeZeroDriftMode>):ResultType;

    /**
     * Resets the ::HidGyroscopeZeroDriftMode for the specified SixAxisSensorHandle to
     * ::HidGyroscopeZeroDriftMode_Standard.
     *
     * @param handle HidSixAxisSensorHandle
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidResetGyroscopeZeroDriftMode")
    extern public static function hidResetGyroscopeZeroDriftMode(handle:HidSixAxisSensorHandle):ResultType;

    /**
     * IsSixAxisSensorAtRest
     *
     * @param handle HidSixAxisSensorHandle
     * @param out Output flag.
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidIsSixAxisSensorAtRest")
    extern public static function hidIsSixAxisSensorAtRest(handle:HidSixAxisSensorHandle, out:Pointer<Bool>):ResultType;

    /**
     * IsFirmwareUpdateAvailableForSixAxisSensor
     *
     * Only available on [6.0.0+].
     *
     * @param handle HidSixAxisSensorHandle
     * @param out Output flag.
     *
     * @see switchLib.services.HidSixAxisSensorHandle
     *
     * @return ResultType
     */
    @:native("hidIsFirmwareUpdateAvailableForSixAxisSensor")
    extern public static function hidIsFirmwareUpdateAvailableForSixAxisSensor(handle:HidSixAxisSensorHandle, out:Pointer<Bool>):ResultType;

    /**
     * Sets which controller styles are supported.
     *
     * This is automatically called with the needed styles in hidScanInput when required.
     *
     * @param style_set Bitfield of HidNpadStyleTag.
     *
     * @see hidScanInput (switch/services/hid.h)
     * @see switchLib.services.HidNpadStyleTag
     *
     * @return ResultType
     */
    @:native("hidSetSupportedNpadStyleSet")
    extern public static function hidSetSupportedNpadStyleSet(style_set:UInt32):ResultType;

    /**
     * Gets which controller styles are supported.
     *
     * @param style_set Bitfield of HidNpadStyleTag.
     *
     * @see switchLib.services.HidNpadStyleTag
     *
     * @return ResultType
     */
    @:native("hidGetSupportedNpadStyleSet")
    extern public static function hidGetSupportedNpadStyleSet(style_set:Pointer<UInt32>):ResultType;

    /**
     * Sets which HidNpadIdType are supported.
     *
     * This is automatically called with HidNpadIdType_No{1-8} and HidNpadIdType_Handheld when
     * required in hidScanInput.
     *
     * @param ids Input array of HidNpadIdType.
     * @param count Total entries in the ids array. Must be <=10.
     *
     * @see switchLib.services.HidNpadIdType
     * @see hidScanInput (switch/services/hid.h)
     *
     * @return ResultType
     */
    @:native("hidSetSupportedNpadIdType")
    extern public static function hidSetSupportedNpadIdType(ids:ConstPointer<HidNpadIdType>, count:SizeT):ResultType;

    /**
     * Gets an Event which is signaled when the hidGetNpadStyleSet output is updated for the
     * specified controller.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param id HidNpadIdType
     * @param out_event Output Event.
     * @param autoclear The autoclear for the Event.
     *
     * @see switchLib.services.Hid.hidGetNpadStyleSet
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidAcquireNpadStyleSetUpdateEventHandle")
    extern public static function hidAcquireNpadStyleSetUpdateEventHandle(id:Int, out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * DisconnectNpad
     *
     * @param id HidNpadIdType
     *
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidDisconnectNpad")
    extern public static function hidDisconnectNpad(id:Int):ResultType;

    /**
     * GetPlayerLedPattern
     *
     * @param id HidNpadIdType
     * @param out Output value.
     *
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidGetPlayerLedPattern")
    extern public static function hidGetPlayerLedPattern(id:Int, out:Pointer<UInt8>):ResultType;

    /**
     * Sets the HidNpadJoyHoldType.
     *
     * Used automatically by hidScanInput when required.
     *
     * @param type HidNpadJoyHoldType
     *
     * @see switchLib.services.HidNpadJoyHoldType
     * @see hidScanInput (switch/services/hid.h)
     *
     * @return ResultType
     */
    @:native("hidSetNpadJoyHoldType")
    extern public static function hidSetNpadJoyHoldType(type:HidNpadJoyHoldType):ResultType;

    /**
     * Gets the HidNpadJoyHoldType.
     *
     * @param type HidNpadJoyHoldType
     *
     * @see switchLib.services.HidNpadJoyHoldType
     *
     * @return ResultType
     */
    @:native("hidGetNpadJoyHoldType")
    extern public static function hidGetNpadJoyHoldType(type:Pointer<HidNpadJoyHoldType>):ResultType;

    /**
     * This is the same as hidSetNpadJoyAssignmentModeSingle, except ::HidNpadJoyDeviceType_Left is
     * used for the type.
     *
     * @param id HidNpadIdType, must be HidNpadIdType_No*.
     *
     * @see switchLib.services.Hid.hidSetNpadJoyAssignmentModeSingle
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidSetNpadJoyAssignmentModeSingleByDefault")
    extern public static function hidSetNpadJoyAssignmentModeSingleByDefault(id:Int):ResultType;

    /**
     * This is the same as hidSetNpadJoyAssignmentModeSingleWithDestination, except without the
     * output params.
     *
     * @param id HidNpadIdType, must be HidNpadIdType_No*.
     * @param type HidNpadJoyDeviceType
     *
     * @see switchLib.services.Hid.hidSetNpadJoyAssignmentModeSingleWithDestination
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidNpadJoyDeviceType
     *
     * @return ResultType
     */
    @:native("hidSetNpadJoyAssignmentModeSingle")
    extern public static function hidSetNpadJoyAssignmentModeSingle(id:Int, type:HidNpadJoyDeviceType):ResultType;

    /**
     * Use this if you want to use a pair of joy-cons as a single HidNpadIdType_No*. When used, both
     * joy-cons in a pair should be used with this (HidNpadIdType_No1 and HidNpadIdType_No2 for
     * example).
     *
     * Used automatically by hidScanInput when required.
     *
     * @param id HidNpadIdType, must be HidNpadIdType_No*.
     *
     * @see hidScanInput (switch/services/hid.h)
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidSetNpadJoyAssignmentModeDual")
    extern public static function hidSetNpadJoyAssignmentModeDual(id:Int):ResultType;

    /**
     * Merge two single joy-cons into a dual-mode controller. Use this after
     * hidSetNpadJoyAssignmentModeDual, when hidSetNpadJoyAssignmentModeSingleByDefault was
     * previously used (this includes using this manually at application exit).
     * To be successful, id0/id1 must correspond to controllers supporting styles
     * HidNpadStyleTag_NpadJoyLeft/Right, or HidNpadStyleTag_NpadJoyRight/Left.
     * If successful, the id of the resulting dual controller is set to id0.
     *
     * @param id0 HidNpadIdType
     * @param id1 HidNpadIdType
     *
     * @see switchLib.services.Hid.hidSetNpadJoyAssignmentModeDual
     * @see switchLib.services.Hid.hidSetNpadJoyAssignmentModeSingleByDefault
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidMergeSingleJoyAsDualJoy")
    extern public static function hidMergeSingleJoyAsDualJoy(id0:Int, id1:Int):ResultType;

    /**
     * StartLrAssignmentMode
     *
     * @return ResultType
     */
    @:native("hidStartLrAssignmentMode")
    extern public static function hidStartLrAssignmentMode():ResultType;

    /**
     * StopLrAssignmentMode
     *
     * @return ResultType
     */
    @:native("hidStopLrAssignmentMode")
    extern public static function hidStopLrAssignmentMode():ResultType;

    /**
     * Sets the HidNpadHandheldActivationMode.
     *
     * @param mode HidNpadHandheldActivationMode
     *
     * @see switchLib.services.HidNpadHandheldActivationMode
     *
     * @return ResultType
     */
    @:native("hidSetNpadHandheldActivationMode")
    extern public static function hidSetNpadHandheldActivationMode(mode:HidNpadHandheldActivationMode):ResultType;

    /**
     * Gets the HidNpadHandheldActivationMode.
     *
     * @param out HidNpadHandheldActivationMode
     *
     * @see switchLib.services.HidNpadHandheldActivationMode
     *
     * @return ResultType
     */
    @:native("hidGetNpadHandheldActivationMode")
    extern public static function hidGetNpadHandheldActivationMode(out:Pointer<HidNpadHandheldActivationMode>):ResultType;

    /**
     * SwapNpadAssignment
     *
     * @param id0 HidNpadIdType
     * @param id1 HidNpadIdType
     *
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidSwapNpadAssignment")
    extern public static function hidSwapNpadAssignment(id0:Int, id1:Int):ResultType;

    /**
     * EnableUnintendedHomeButtonInputProtection
     *
     * To get the state of this, use hidGetNpadSystemButtonProperties to access
     * HidNpadSystemButtonProperties::is_unintended_home_button_input_protection_enabled.
     *
     * @param id HidNpadIdType
     * @param flag Whether UnintendedHomeButtonInputProtection is enabled.
     *
     * @see switchLib.services.Hid.hidGetNpadSystemButtonProperties
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidEnableUnintendedHomeButtonInputProtection")
    extern public static function hidEnableUnintendedHomeButtonInputProtection(id:Int, flag:Bool):ResultType;

    /**
     * Use this if you want to use a single joy-con as a dedicated HidNpadIdType_No*. When used,
     * both joy-cons in a pair should be used with this (HidNpadIdType_No1 and HidNpadIdType_No2 for
     * example).
     *
     * Only available on [5.0.0+].
     *
     * @param id HidNpadIdType, must be HidNpadIdType_No*.
     * @param type HidNpadJoyDeviceType
     * @param flag Whether the dest output is set.
     * @param dest HidNpadIdType
     *
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidNpadJoyDeviceType
     *
     * @return ResultType
     */
    @:native("hidSetNpadJoyAssignmentModeSingleWithDestination")
    extern public static function hidSetNpadJoyAssignmentModeSingleWithDestination(id:Int, type:HidNpadJoyDeviceType, flag:Pointer<Bool>, dest:Pointer<HidNpadIdType>):ResultType;

    /**
     * SetNpadAnalogStickUseCenterClamp
     *
     * Only available on [6.1.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("hidSetNpadAnalogStickUseCenterClamp")
    extern public static function hidSetNpadAnalogStickUseCenterClamp(flag:Bool):ResultType;

    /**
     * Assigns the button(s) which trigger the CaptureButton.
     *
     * Only available on [8.0.0+].
     *
     * @param style HidNpadStyleTag, exactly 1 bit must be set.
     * @param buttons Bitfield of HidNpadButton, multiple bits can be set.
     *
     * @see switchLib.services.HidNpadStyleTag
     * @see switchLib.services.HidNpadButton
     *
     * @return ResultType
     */
    @:native("hidSetNpadCaptureButtonAssignment")
    extern public static function hidSetNpadCaptureButtonAssignment(style:Int, buttons:UInt64):ResultType;

    /**
     * ClearNpadCaptureButtonAssignment
     *
     * Only available on [8.0.0+].
     *
     * @return ResultType
     */
    @:native("hidClearNpadCaptureButtonAssignment")
    extern public static function hidClearNpadCaptureButtonAssignment():ResultType;

    /**
     * Gets and initializes vibration handles.
     *
     * Only the following styles support total_handles 2: ::HidNpadStyleTag_NpadFullKey,
     * ::HidNpadStyleTag_NpadHandheld, ::HidNpadStyleTag_NpadJoyDual,
     * ::HidNpadStyleTag_NpadHandheldLark, ::HidNpadStyleTag_NpadSystem,
     * ::HidNpadStyleTag_NpadSystemExt.
     *
     * @param handles Output array of HidVibrationDeviceHandle.
     * @param total_handles Total handles for the handles array. Must be 1 or 2, if 2 handles aren't
     * supported by the specified style an error is thrown.
     * @param id HidNpadIdType
     * @param style HidNpadStyleTag
     *
     * @see switchLib.services.HidVibrationDeviceHandle
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidNpadStyleTag
     *
     * @return ResultType
     */
    @:native("hidInitializeVibrationDevices")
    extern public static function hidInitializeVibrationDevices(handles:RawPointer<HidVibrationDeviceHandle>, total_handles:Int32, id:Int, style:Int):ResultType;

    /**
     * Gets HidVibrationDeviceInfo for the specified device.
     *
     * @param handle HidVibrationDeviceHandle
     * @param out HidVibrationDeviceInfo
     *
     * @see switchLib.services.HidVibrationDeviceInfo
     * @see switchLib.services.HidVibrationDeviceHandle
     *
     * @return ResultType
     */
    @:native("hidGetVibrationDeviceInfo")
    extern public static function hidGetVibrationDeviceInfo(handle:HidVibrationDeviceHandle, out:Pointer<HidVibrationDeviceInfo>):ResultType;

    /**
     * Sends the HidVibrationDeviceHandle to the specified device.
     *
     * With ::HidVibrationDeviceType_GcErm, use hidSendVibrationGcErmCommand instead.
     *
     * @param handle HidVibrationDeviceHandle
     * @param value HidVibrationValue
     *
     * @see switchLib.services.HidVibrationDeviceHandle
     * @see switchLib.services.Hid.hidSendVibrationGcErmCommand
     * @see switchLib.services.HidVibrationValue
     *
     * @return ResultType
     */
    @:native("hidSendVibrationValue")
    extern public static function hidSendVibrationValue(handle:HidVibrationDeviceHandle, value:ConstPointer<HidVibrationValue>):ResultType;

    /**
     * Gets the current HidVibrationValue for the specified device.
     *
     * With ::HidVibrationDeviceType_GcErm, use hidGetActualVibrationGcErmCommand instead.
     *
     * @param handle HidVibrationDeviceHandle
     * @param out HidVibrationValue
     *
     * @see switchLib.services.HidVibrationValue
     * @see switchLib.services.Hid.hidGetActualVibrationGcErmCommand
     * @see switchLib.services.HidVibrationDeviceHandle
     *
     * @return ResultType
     */
    @:native("hidGetActualVibrationValue")
    extern public static function hidGetActualVibrationValue(handle:HidVibrationDeviceHandle, out:Pointer<HidVibrationValue>):ResultType;

    /**
     * Sets whether vibration is allowed, this also affects the config displayed by System Settings.
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("hidPermitVibration")
    extern public static function hidPermitVibration(flag:Bool):ResultType;

    /**
     * Gets whether vibration is allowed.
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("hidIsVibrationPermitted")
    extern public static function hidIsVibrationPermitted(flag:Pointer<Bool>):ResultType;

    /**
     * Send vibration values[index] to handles[index].
     *
     * With ::HidVibrationDeviceType_GcErm, use hidSendVibrationGcErmCommand instead.
     *
     * @param handles Input array of HidVibrationDeviceHandle.
     * @param values Input array of HidVibrationValue.
     * @param count Total entries in the handles/values arrays.
     *
     * @see switchLib.services.Hid.hidSendVibrationGcErmCommand
     * @see switchLib.services.HidVibrationDeviceHandle
     * @see switchLib.services.HidVibrationValue
     *
     * @return ResultType
     */
    @:native("hidSendVibrationValues")
    extern public static function hidSendVibrationValues(handles:RawPointer<HidVibrationDeviceHandle>, values:ConstPointer<HidVibrationValue>, count:Int32):ResultType;

    /**
     * Send HidVibrationGcErmCommand to the specified device, for ::HidVibrationDeviceType_GcErm.
     *
     * Only available on [4.0.0+].
     *
     * @param handle HidVibrationDeviceHandle
     * @param cmd HidVibrationGcErmCommand
     *
     * @see switchLib.services.HidVibrationGcErmCommand
     * @see switchLib.services.HidVibrationDeviceHandle
     *
     * @return ResultType
     */
    @:native("hidSendVibrationGcErmCommand")
    extern public static function hidSendVibrationGcErmCommand(handle:HidVibrationDeviceHandle, cmd:HidVibrationGcErmCommand):ResultType;

    /**
     * Get HidVibrationGcErmCommand for the specified device, for ::HidVibrationDeviceType_GcErm.
     *
     * Only available on [4.0.0+].
     *
     * @param handle HidVibrationDeviceHandle
     * @param out HidVibrationGcErmCommand
     *
     * @see switchLib.services.HidVibrationGcErmCommand
     * @see switchLib.services.HidVibrationDeviceHandle
     *
     * @return ResultType
     */
    @:native("hidGetActualVibrationGcErmCommand")
    extern public static function hidGetActualVibrationGcErmCommand(handle:HidVibrationDeviceHandle, out:Pointer<HidVibrationGcErmCommand>):ResultType;

    /**
     * Begins a forced-permitted vibration session.
     *
     * Only available on [4.0.0+].
     *
     * @return ResultType
     */
    @:native("hidBeginPermitVibrationSession")
    extern public static function hidBeginPermitVibrationSession():ResultType;

    /**
     * Ends the session started by hidBeginPermitVibrationSession.
     *
     * Only available on [4.0.0+].
     *
     * @see switchLib.services.Hid.hidBeginPermitVibrationSession
     *
     * @return ResultType
     */
    @:native("hidEndPermitVibrationSession")
    extern public static function hidEndPermitVibrationSession():ResultType;

    /**
     * Gets whether vibration is available with the specified device.
     *
     * Only available on [7.0.0+].
     *
     * @param handle HidVibrationDeviceHandle
     * @param flag Flag
     *
     * @see switchLib.services.HidVibrationDeviceHandle
     *
     * @return ResultType
     */
    @:native("hidIsVibrationDeviceMounted")
    extern public static function hidIsVibrationDeviceMounted(handle:HidVibrationDeviceHandle, flag:Pointer<Bool>):ResultType;

    /**
     * Starts the SevenSixAxisSensor.
     *
     * Only available on [5.0.0+].
     *
     * @return ResultType
     */
    @:native("hidStartSevenSixAxisSensor")
    extern public static function hidStartSevenSixAxisSensor():ResultType;

    /**
     * Stops the SevenSixAxisSensor.
     *
     * Only available on [5.0.0+].
     *
     * @return ResultType
     */
    @:native("hidStopSevenSixAxisSensor")
    extern public static function hidStopSevenSixAxisSensor():ResultType;

    /**
     * Initializes the SevenSixAxisSensor.
     *
     * Only available on [5.0.0+].
     *
     * @return ResultType
     */
    @:native("hidInitializeSevenSixAxisSensor")
    extern public static function hidInitializeSevenSixAxisSensor():ResultType;

    /**
     * Finalizes the SevenSixAxisSensor.
     *
     * This must be called before hidExit.
     *
     * Only available on [5.0.0+].
     *
     * @see switchLib.services.Hid.hidExit
     *
     * @return ResultType
     */
    @:native("hidFinalizeSevenSixAxisSensor")
    extern public static function hidFinalizeSevenSixAxisSensor():ResultType;

    /**
     * Sets the SevenSixAxisSensor FusionStrength.
     *
     * Only available on [5.0.0+].
     *
     * @param strength Strength
     *
     * @return ResultType
     */
    @:native("hidSetSevenSixAxisSensorFusionStrength")
    extern public static function hidSetSevenSixAxisSensorFusionStrength(strength:Float):ResultType;

    /**
     * Gets the SevenSixAxisSensor FusionStrength.
     *
     * Only available on [5.0.0+].
     *
     * @param strength Strength
     *
     * @return ResultType
     */
    @:native("hidGetSevenSixAxisSensorFusionStrength")
    extern public static function hidGetSevenSixAxisSensorFusionStrength(strength:Pointer<Float>):ResultType;

    /**
     * Resets the timestamp for the SevenSixAxisSensor.
     *
     * Only available on [6.0.0+].
     *
     * @return ResultType
     */
    @:native("hidResetSevenSixAxisSensorTimestamp")
    extern public static function hidResetSevenSixAxisSensorTimestamp():ResultType;

    /**
     * GetSevenSixAxisSensorStates
     *
     * Only available when hidInitializeSevenSixAxisSensor was previously used.
     *
     * @param states Output array of HidSevenSixAxisSensorState.
     * @param count Size of the states array in entries.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Hid.hidInitializeSevenSixAxisSensor
     * @see switchLib.services.HidSevenSixAxisSensorState
     *
     * @return ResultType
     */
    @:native("hidGetSevenSixAxisSensorStates")
    extern public static function hidGetSevenSixAxisSensorStates(states:Pointer<HidSevenSixAxisSensorState>, count:SizeT, total_out:Pointer<SizeT>):ResultType;

    /**
     * IsSevenSixAxisSensorAtRest
     *
     * Only available when hidInitializeSevenSixAxisSensor was previously used.
     *
     * @param out Output flag.
     *
     * @see switchLib.services.Hid.hidInitializeSevenSixAxisSensor
     *
     * @return ResultType
     */
    @:native("hidIsSevenSixAxisSensorAtRest")
    extern public static function hidIsSevenSixAxisSensorAtRest(out:Pointer<Bool>):ResultType;

    /**
     * GetSensorFusionError
     *
     * Only available when hidInitializeSevenSixAxisSensor was previously used.
     *
     * @param out Output data.
     *
     * @see switchLib.services.Hid.hidInitializeSevenSixAxisSensor
     *
     * @return ResultType
     */
    @:native("hidGetSensorFusionError")
    extern public static function hidGetSensorFusionError(out:Pointer<Float>):ResultType;

    /**
     * GetGyroBias
     *
     * Only available when hidInitializeSevenSixAxisSensor was previously used.
     *
     * @param out UtilFloat3
     *
     * @see switchLib.services.Hid.hidInitializeSevenSixAxisSensor
     * @see switchLib.services.UtilFloat3
     *
     * @return ResultType
     */
    @:native("hidGetGyroBias")
    extern public static function hidGetGyroBias(out:Pointer<UtilFloat3>):ResultType;

    /**
     * IsUsbFullKeyControllerEnabled
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("hidIsUsbFullKeyControllerEnabled")
    extern public static function hidIsUsbFullKeyControllerEnabled(out:Pointer<Bool>):ResultType;

    /**
     * EnableUsbFullKeyController
     *
     * Only available on [3.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("hidEnableUsbFullKeyController")
    extern public static function hidEnableUsbFullKeyController(flag:Bool):ResultType;

    /**
     * IsUsbFullKeyControllerConnected
     *
     * Only available on [3.0.0+].
     *
     * @param id HidNpadIdType
     * @param out Output flag.
     *
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidIsUsbFullKeyControllerConnected")
    extern public static function hidIsUsbFullKeyControllerConnected(id:Int, out:Pointer<Bool>):ResultType;

    /**
     * Gets the HidNpadInterfaceType for the specified controller.
     *
     * When available, hidsysGetNpadInterfaceType should be used instead.
     *
     * Only available on [4.0.0+].
     *
     * @param id HidNpadIdType
     * @param out HidNpadInterfaceType
     *
     * @see switchLib.services.HidNpadInterfaceType
     * @see switchLib.services.HidSys.hidsysGetNpadInterfaceType
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidGetNpadInterfaceType")
    extern public static function hidGetNpadInterfaceType(id:Int, out:Pointer<UInt8>):ResultType;

    /**
     * GetNpadOfHighestBatteryLevel
     *
     * Only available on [10.0.0+].
     *
     * @param ids Input array of HidNpadIdType, ::HidNpadIdType_Handheld is ignored.
     * @param count Total entries in the ids array.
     * @param out HidNpadIdType
     *
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("hidGetNpadOfHighestBatteryLevel")
    extern public static function hidGetNpadOfHighestBatteryLevel(ids:ConstPointer<HidNpadIdType>, count:SizeT, out:Pointer<HidNpadIdType>):ResultType;

    /**
     * GetPalmaConnectionHandle
     *
     * Only available on [5.0.0+].
     *
     * @param id HidNpadIdType
     * @param out HidPalmaConnectionHandle
     *
     * @see switchLib.services.HidNpadIdType
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidGetPalmaConnectionHandle")
    extern public static function hidGetPalmaConnectionHandle(id:Int, out:Pointer<HidPalmaConnectionHandle>):ResultType;

    /**
     * InitializePalma
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     *
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidInitializePalma")
    extern public static function hidInitializePalma(handle:HidPalmaConnectionHandle):ResultType;

    /**
     * Gets an Event which is signaled when data is available with hidGetPalmaOperationInfo.
     *
     * The Event must be closed by the user once finished with it.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param out_event Output Event.
     * @param autoclear The autoclear for the Event.
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidAcquirePalmaOperationCompleteEvent")
    extern public static function hidAcquirePalmaOperationCompleteEvent(handle:HidPalmaConnectionHandle, out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * Gets HidPalmaOperationInfo for a completed operation.
     *
     * This must be used at some point following using any of the other Palma cmds which trigger an
     * Operation, once the Event from hidAcquirePalmaOperationCompleteEvent is signaled. Up to 4
     * Operations can be queued at once, the other cmds will throw an error once there's too many
     * operations.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param out HidPalmaOperationInfo
     *
     * @see switchLib.services.HidPalmaOperationInfo
     * @see switchLib.services.Hid.hidAcquirePalmaOperationCompleteEvent
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidGetPalmaOperationInfo")
    extern public static function hidGetPalmaOperationInfo(handle:HidPalmaConnectionHandle, out:Pointer<HidPalmaOperationInfo>):ResultType;

    /**
     * PlayPalmaActivity
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param val Input value.
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidPlayPalmaActivity")
    extern public static function hidPlayPalmaActivity(handle:HidPalmaConnectionHandle, val:UInt16):ResultType;

    /**
     * SetPalmaFrModeType
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param type HidPalmaFrModeType
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     * @see switchLib.services.HidPalmaFrModeType
     *
     * @return ResultType
     */
    @:native("hidSetPalmaFrModeType")
    extern public static function hidSetPalmaFrModeType(handle:HidPalmaConnectionHandle, type:HidPalmaFrModeType):ResultType;

    /**
     * ReadPalmaStep
     *
     * See hidGetPalmaOperationInfo.
     *
     * hidEnablePalmaStep should be used before this.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.Hid.hidEnablePalmaStep
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidReadPalmaStep")
    extern public static function hidReadPalmaStep(handle:HidPalmaConnectionHandle):ResultType;

    /**
     * EnablePalmaStep
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param flag Flag
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidEnablePalmaStep")
    extern public static function hidEnablePalmaStep(handle:HidPalmaConnectionHandle, flag:Bool):ResultType;

    /**
     * ResetPalmaStep
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidResetPalmaStep")
    extern public static function hidResetPalmaStep(handle:HidPalmaConnectionHandle):ResultType;

    /**
     * ReadPalmaApplicationSection
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param inval0 First input value.
     * @param size This must be within the size of HidPalmaApplicationSectionAccessBuffer.
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     * @see switchLib.services.HidPalmaApplicationSectionAccessBuffer
     *
     * @return ResultType
     */
    @:native("hidReadPalmaApplicationSection")
    extern public static function hidReadPalmaApplicationSection(handle:HidPalmaConnectionHandle, inval0:Int32, size:UInt64):ResultType;

    /**
     * WritePalmaApplicationSection
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param inval0 First input value.
     * @param size Size of the data in HidPalmaApplicationSectionAccessBuffer.
     * @param buf HidPalmaApplicationSectionAccessBuffer
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     * @see switchLib.services.HidPalmaApplicationSectionAccessBuffer
     *
     * @return ResultType
     */
    @:native("hidWritePalmaApplicationSection")
    extern public static function hidWritePalmaApplicationSection(handle:HidPalmaConnectionHandle, inval0:Int32, size:UInt64, buf:ConstPointer<HidPalmaApplicationSectionAccessBuffer>):ResultType;

    /**
     * ReadPalmaUniqueCode
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidReadPalmaUniqueCode")
    extern public static function hidReadPalmaUniqueCode(handle:HidPalmaConnectionHandle):ResultType;

    /**
     * SetPalmaUniqueCodeInvalid
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidSetPalmaUniqueCodeInvalid")
    extern public static function hidSetPalmaUniqueCodeInvalid(handle:HidPalmaConnectionHandle):ResultType;

    /**
     * WritePalmaActivityEntry
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param unk Unknown
     * @param entry HidPalmaActivityEntry
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     * @see switchLib.services.HidPalmaActivityEntry
     *
     * @return ResultType
     */
    @:native("hidWritePalmaActivityEntry")
    extern public static function hidWritePalmaActivityEntry(handle:HidPalmaConnectionHandle, unk:UInt16, entry:ConstPointer<HidPalmaActivityEntry>):ResultType;

    /**
     * WritePalmaRgbLedPatternEntry
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param unk Unknown
     * @param buffer Input buffer.
     * @param size Input buffer size.
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidWritePalmaRgbLedPatternEntry")
    extern public static function hidWritePalmaRgbLedPatternEntry(handle:HidPalmaConnectionHandle, unk:UInt16, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * WritePalmaWaveEntry
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param wave_set HidPalmaWaveSet
     * @param unk Unknown
     * @param buffer TransferMemory buffer, must be 0x1000-byte aligned.
     * @param tmem_size TransferMemory buffer size, must be 0x1000-byte aligned.
     * @param size Actual size of the data in the buffer.
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     * @see switchLib.services.HidPalmaWaveSet
     *
     * @return ResultType
     */
    @:native("hidWritePalmaWaveEntry")
    extern public static function hidWritePalmaWaveEntry(handle:HidPalmaConnectionHandle, wave_set:HidPalmaWaveSet, unk:UInt16, buffer:ConstPointer<CppVoid>, tmem_size:SizeT, size:SizeT):ResultType;

    /**
     * SetPalmaDataBaseIdentificationVersion
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param version Version
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidSetPalmaDataBaseIdentificationVersion")
    extern public static function hidSetPalmaDataBaseIdentificationVersion(handle:HidPalmaConnectionHandle, version:Int32):ResultType;

    /**
     * GetPalmaDataBaseIdentificationVersion
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidGetPalmaDataBaseIdentificationVersion")
    extern public static function hidGetPalmaDataBaseIdentificationVersion(handle:HidPalmaConnectionHandle):ResultType;

    /**
     * SuspendPalmaFeature
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param features Bitfield of HidPalmaFeature.
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     * @see switchLib.services.HidPalmaFeature
     *
     * @return ResultType
     */
    @:native("hidSuspendPalmaFeature")
    extern public static function hidSuspendPalmaFeature(handle:HidPalmaConnectionHandle, features:UInt32):ResultType;

    /**
     * ReadPalmaPlayLog
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.1.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param unk Unknown
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidReadPalmaPlayLog")
    extern public static function hidReadPalmaPlayLog(handle:HidPalmaConnectionHandle, unk:UInt16):ResultType;

    /**
     * ResetPalmaPlayLog
     *
     * See hidGetPalmaOperationInfo.
     *
     * Only available on [5.1.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param unk Unknown
     *
     * @see switchLib.services.Hid.hidGetPalmaOperationInfo
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidResetPalmaPlayLog")
    extern public static function hidResetPalmaPlayLog(handle:HidPalmaConnectionHandle, unk:UInt16):ResultType;

    /**
     * Sets whether any Palma can connect.
     *
     * Only available on [5.1.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("hidSetIsPalmaAllConnectable")
    extern public static function hidSetIsPalmaAllConnectable(flag:Bool):ResultType;

    /**
     * Sets whether paired Palma can connect.
     *
     * Only available on [5.1.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("hidSetIsPalmaPairedConnectable")
    extern public static function hidSetIsPalmaPairedConnectable(flag:Bool):ResultType;

    /**
     * PairPalma
     *
     * Only available on [5.1.0+].
     *
     * @param handle HidPalmaConnectionHandle
     *
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidPairPalma")
    extern public static function hidPairPalma(handle:HidPalmaConnectionHandle):ResultType;

    /**
     * CancelWritePalmaWaveEntry
     *
     * Only available on [7.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     *
     * @see switchLib.services.HidPalmaConnectionHandle
     *
     * @return ResultType
     */
    @:native("hidCancelWritePalmaWaveEntry")
    extern public static function hidCancelWritePalmaWaveEntry(handle:HidPalmaConnectionHandle):ResultType;

    /**
     * EnablePalmaBoostMode
     *
     * Only available on [5.1.0+]. Uses cmd EnablePalmaBoostMode on [8.0.0+], otherwise cmd
     * SetPalmaBoostMode is used.
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("hidEnablePalmaBoostMode")
    extern public static function hidEnablePalmaBoostMode(flag:Bool):ResultType;

    /**
     * GetPalmaBluetoothAddress
     *
     * Only available on [8.0.0+].
     *
     * @param handle HidPalmaConnectionHandle
     * @param out BtdrvAddress
     *
     * @see switchLib.services.HidPalmaConnectionHandle
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("hidGetPalmaBluetoothAddress")
    extern public static function hidGetPalmaBluetoothAddress(handle:HidPalmaConnectionHandle, out:Pointer<BtdrvAddress>):ResultType;

    /**
     * SetDisallowedPalmaConnection
     *
     * Only available on [8.0.0+].
     *
     * @param addrs Input array of BtdrvAddress.
     * @param count Total entries in the addrs array.
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("hidSetDisallowedPalmaConnection")
    extern public static function hidSetDisallowedPalmaConnection(addrs:ConstPointer<BtdrvAddress>, count:Int32):ResultType;

    /**
     * SetNpadCommunicationMode
     *
     * [2.0.0+] Stubbed, just returns 0.
     *
     * @param mode HidNpadCommunicationMode
     *
     * @see switchLib.services.HidNpadCommunicationMode
     *
     * @return ResultType
     */
    @:native("hidSetNpadCommunicationMode")
    extern public static function hidSetNpadCommunicationMode(mode:HidNpadCommunicationMode):ResultType;

    /**
     * GetNpadCommunicationMode
     *
     * [2.0.0+] Stubbed, always returns output mode ::HidNpadCommunicationMode_Default.
     *
     * @param out HidNpadCommunicationMode
     *
     * @see switchLib.services.HidNpadCommunicationMode
     *
     * @return ResultType
     */
    @:native("hidGetNpadCommunicationMode")
    extern public static function hidGetNpadCommunicationMode(out:Pointer<HidNpadCommunicationMode>):ResultType;

    /**
     * SetTouchScreenConfiguration
     *
     * Only available on [9.0.0+].
     *
     * @param config HidTouchScreenConfigurationForNx
     *
     * @see switchLib.services.HidTouchScreenConfigurationForNx
     *
     * @return ResultType
     */
    @:native("hidSetTouchScreenConfiguration")
    extern public static function hidSetTouchScreenConfiguration(config:ConstPointer<HidTouchScreenConfigurationForNx>):ResultType;

    /**
     * IsFirmwareUpdateNeededForNotification
     *
     * Only available on [9.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("hidIsFirmwareUpdateNeededForNotification")
    extern public static function hidIsFirmwareUpdateNeededForNotification(out:Pointer<Bool>):ResultType;
}

/**
 * Npad colors.
 * Color fields are zero when not set.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadControllerColor")
@:structAccess
extern class HidNpadControllerColor {
    public var main:UInt32;
    public var sub:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HID controller styles
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadStyleTag")
extern class HidNpadStyleTag {
    /**
     * Style set comprising all standard Npad styles {FullKey, Handheld, JoyDual, JoyLeft, JoyRight}
     */
    @:native("HidNpadStyleSet_NpadStandard")
    extern public static var HidNpadStyleSet_NpadStandard(default, never):Int;

    /**
     * Joy-Con controller in handheld mode
     */
    @:native("HidNpadStyleTag_NpadHandheld")
    extern public static var HidNpadStyleTag_NpadHandheld(default, never):Int;

    /**
     * Joy-Con controller in dual mode
     */
    @:native("HidNpadStyleTag_NpadJoyDual")
    extern public static var HidNpadStyleTag_NpadJoyDual(default, never):Int;

    /**
     * Pro Controller
     */
    @:native("HidNpadStyleTag_NpadFullKey")
    extern public static var HidNpadStyleTag_NpadFullKey(default, never):Int;
}

/**
 * HID controller IDs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadIdType")
extern class HidNpadIdType {
    /**
     * Player 1 controller
     */
    @:native("HidNpadIdType_No1")
    extern public static var HidNpadIdType_No1(default, never):Int32;

    /**
     * Handheld mode controls
     */
    @:native("HidNpadIdType_Handheld")
    extern public static var HidNpadIdType_Handheld(default, never):Int32;
}

/**
 * HidSixAxisSensorHandle
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSixAxisSensorHandle")
extern class HidSixAxisSensorHandle {
    /**
     * TypeValue
     */
    @:native("type_value")
    extern public var type_value:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSixAxisSensorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSixAxisSensorState")
extern class HidSixAxisSensorState {
    /**
     * DeltaTime
     */
    @:native("delta_time")
    extern public var delta_time:UInt64;

    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Acceleration
     */
    @:native("acceleration")
    extern public var acceleration:HidVector;

    /**
     * angular_velocity
     */
    @:native("angularVelocity")
    extern public var angular_velocity:HidVector;

    /**
     * Angle
     */
    @:native("angle")
    extern public var angle:HidVector;
    // @:native("position")
    // extern public var direction:HidDirectionState;

    /**
     * attributes
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidTouchState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidTouchState")
@:structAccess
extern class HidTouchState {
    /**
     * DeltaTime
     */
    @:native("delta_time")
    extern public var delta_time:UInt64;

    /**
     * Bitfield of HidTouchAttribute.
     *
     * @see switchLib.services.HidTouchAttribute
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * FingerId
     */
    @:native("finger_id")
    extern public var finger_id:UInt32;

    /**
     * X
     */
    @:native("x")
    extern public var x:UInt32;

    /**
     * Y
     */
    @:native("y")
    extern public var y:UInt32;

    /**
     * DiameterX
     */
    @:native("diameter_x")
    extern public var diameter_x:UInt32;

    /**
     * DiameterY
     */
    @:native("diameter_y")
    extern public var diameter_y:UInt32;

    /**
     * RotationAngle
     */
    @:native("rotation_angle")
    extern public var rotation_angle:UInt32;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidTouchScreenState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidTouchScreenState")
@:structAccess
extern class HidTouchScreenState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Number of entries in the touches array.
     */
    @:native("count")
    extern public var count:Int32;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:UInt32;

    /**
     * Array of HidTouchState, with the above count.
     *
     * @see switchLib.services.HidTouchState
     */
    @:native("touches")
    extern public var touches:RawPointer<HidTouchState>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidVector
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidVector")
extern class HidVector {
    /**
     * kilobits/sec.
     */
    @:native("x")
    extern public var x:Float;

    /**
     * y
     */
    @:native("y")
    extern public var y:Float;

    /**
     * z
     */
    @:native("z")
    extern public var z:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidAnalogStickState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidAnalogStickState")
@:structAccess
extern class HidAnalogStickState {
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
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidVibrationDeviceHandle
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidVibrationDeviceHandle")
@:unreflective
extern class HidVibrationDeviceHandle {
    /**
     * TypeValue
     */
    @:native("type_value")
    extern public var type_value:UInt32;
    
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidVibrationValue
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidVibrationValue")
@:structAccess
extern class HidVibrationValue {
    /**
     * Low Band amplitude. 1.0f: Max amplitude.
     */
    @:native("amp_low")
    extern public var amp_low:Float;

    /**
     * Low Band frequency in Hz.
     */
    @:native("freq_low")
    extern public var freq_low:Float;

    /**
     * High Band amplitude. 1.0f: Max amplitude.
     */
    @:native("amp_high")
    extern public var amp_high:Float;

    /**
     * High Band frequency in Hz.
     */
    @:native("freq_high")
    extern public var freq_high:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadButton
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadButton")
extern class HidNpadButton {
    /**
     * A button / Right face button
     */
    @:native("HidNpadButton_A")
    extern public static var HidNpadButton_A(default, never):Int;

    /**
     * B button / Down face button
     */
    @:native("HidNpadButton_B")
    extern public static var HidNpadButton_B(default, never):Int;

    /**
     * X button / Up face button
     */
    @:native("HidNpadButton_X")
    extern public static var HidNpadButton_X(default, never):Int;

    /**
     * Y button / Left face button
     */
    @:native("HidNpadButton_Y")
    extern public static var HidNpadButton_Y(default, never):Int;

    /**
     * Left Stick button
     */
    @:native("HidNpadButton_StickL")
    extern public static var HidNpadButton_StickL(default, never):Int;

    /**
     * Right Stick button
     */
    @:native("HidNpadButton_StickR")
    extern public static var HidNpadButton_StickR(default, never):Int;

    /**
     * L button
     */
    @:native("HidNpadButton_L")
    extern public static var HidNpadButton_L(default, never):Int;

    /**
     * R button
     */
    @:native("HidNpadButton_R")
    extern public static var HidNpadButton_R(default, never):Int;

    /**
     * ZL button
     */
    @:native("HidNpadButton_ZL")
    extern public static var HidNpadButton_ZL(default, never):Int;

    /**
     * ZR button
     */
    @:native("HidNpadButton_ZR")
    extern public static var HidNpadButton_ZR(default, never):Int;

    /**
     * Plus button
     */
    @:native("HidNpadButton_Plus")
    extern public static var HidNpadButton_Plus(default, never):Int;

    /**
     * Minus button
     */
    @:native("HidNpadButton_Minus")
    extern public static var HidNpadButton_Minus(default, never):Int;

    /**
     * D-Pad Left button
     */
    @:native("HidNpadButton_Left")
    extern public static var HidNpadButton_Left(default, never):Int;

    /**
     * D-Pad Up button
     */
    @:native("HidNpadButton_Up")
    extern public static var HidNpadButton_Up(default, never):Int;

    /**
     * D-Pad Right button
     */
    @:native("HidNpadButton_Right")
    extern public static var HidNpadButton_Right(default, never):Int;

    /**
     * D-Pad Down button
     */
    @:native("HidNpadButton_Down")
    extern public static var HidNpadButton_Down(default, never):Int;

    /**
     * Left Stick pseudo-button when moved Left
     */
    @:native("HidNpadButton_StickLLeft")
    extern public static var HidNpadButton_StickLLeft(default, never):Int;

    /**
     * Left Stick pseudo-button when moved Up
     */
    @:native("HidNpadButton_StickLUp")
    extern public static var HidNpadButton_StickLUp(default, never):Int;

    /**
     * Left Stick pseudo-button when moved Right
     */
    @:native("HidNpadButton_StickLRight")
    extern public static var HidNpadButton_StickLRight(default, never):Int;

    /**
     * Left Stick pseudo-button when moved Down
     */
    @:native("HidNpadButton_StickLDown")
    extern public static var HidNpadButton_StickLDown(default, never):Int;

    /**
     * Right Stick pseudo-button when moved Left
     */
    @:native("HidNpadButton_StickRLeft")
    extern public static var HidNpadButton_StickRLeft(default, never):Int;

    /**
     * Right Stick pseudo-button when moved Up
     */
    @:native("HidNpadButton_StickRUp")
    extern public static var HidNpadButton_StickRUp(default, never):Int;

    /**
     * Right Stick pseudo-button when moved Right
     */
    @:native("HidNpadButton_StickRRight")
    extern public static var HidNpadButton_StickRRight(default, never):Int;

    /**
     * Right Stick pseudo-button when moved Left
     */
    @:native("HidNpadButton_StickRDown")
    extern public static var HidNpadButton_StickRDown(default, never):Int;

    /**
     * SL button on Left Joy-Con
     */
    @:native("HidNpadButton_LeftSL")
    extern public static var HidNpadButton_LeftSL(default, never):Int;

    /**
     * SR button on Left Joy-Con
     */
    @:native("HidNpadButton_LeftSR")
    extern public static var HidNpadButton_LeftSR(default, never):Int;

    /**
     * SL button on Right Joy-Con
     */
    @:native("HidNpadButton_RightSL")
    extern public static var HidNpadButton_RightSL(default, never):Int;

    /**
     * SR button on Right Joy-Con
     */
    @:native("HidNpadButton_RightSR")
    extern public static var HidNpadButton_RightSR(default, never):Int;

    /**
     * Top button on Poké Ball Plus (Palma) controller
     */
    @:native("HidNpadButton_Palma")
    extern public static var HidNpadButton_Palma(default, never):Int;

    /**
     * Verification
     */
    @:native("HidNpadButton_Verification")
    extern public static var HidNpadButton_Verification(default, never):Int;

    /**
     * B button on Left NES/HVC controller in Handheld mode
     */
    @:native("HidNpadButton_HandheldLeftB")
    extern public static var HidNpadButton_HandheldLeftB(default, never):Int;

    /**
     * Left C button in N64 controller
     */
    @:native("HidNpadButton_LagonCLeft")
    extern public static var HidNpadButton_LagonCLeft(default, never):Int;

    /**
     * Up C button in N64 controller
     */
    @:native("HidNpadButton_LagonCUp")
    extern public static var HidNpadButton_LagonCUp(default, never):Int;

    /**
     * Right C button in N64 controller
     */
    @:native("HidNpadButton_LagonCRight")
    extern public static var HidNpadButton_LagonCRight(default, never):Int;

    /**
     * Down C button in N64 controller
     */
    @:native("HidNpadButton_LagonCDown")
    extern public static var HidNpadButton_LagonCDown(default, never):Int;

    /**
     * Bitmask containing all buttons that are considered Left (D-Pad, Sticks)
     */
    @:native("HidNpadButton_AnyLeft")
    extern public static var HidNpadButton_AnyLeft(default, never):Int;

    /**
     * Bitmask containing all buttons that are considered Up (D-Pad, Sticks)
     */
    @:native("HidNpadButton_AnyUp")
    extern public static var HidNpadButton_AnyUp(default, never):Int;

    /**
     * Bitmask containing all buttons that are considered Right (D-Pad, Sticks)
     */
    @:native("HidNpadButton_AnyRight")
    extern public static var HidNpadButton_AnyRight(default, never):Int;

    /**
     * Bitmask containing all buttons that are considered Down (D-Pad, Sticks)
     */
    @:native("HidNpadButton_AnyDown")
    extern public static var HidNpadButton_AnyDown(default, never):Int;

    /**
     * Bitmask containing SL buttons on both Joy-Cons (Left/Right)
     */
    @:native("HidNpadButton_AnySL")
    extern public static var HidNpadButton_AnySL(default, never):Int;

    /**
     * Bitmask containing SR buttons on both Joy-Cons (Left/Right)
     */
    @:native("HidNpadButton_AnySR")
    extern public static var HidNpadButton_AnySR(default, never):Int;
}

/**
 * HidCaptureButtonState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidCaptureButtonState")
@:structAccess
extern class HidCaptureButtonState {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * buttons
     */
    @:native("buttons")
    extern public var buttons:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidGestureState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidGestureState")
@:structAccess
extern class HidGestureState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * ContextNumber
     */
    @:native("context_number")
    extern public var context_number:UInt64;

    /**
     * HidGestureType
     *
     * @see switchLib.services.HidGestureType
     */
    @:native("type")
    extern public var type:UInt32;

    /**
     * HidGestureDirection
     *
     * @see switchLib.services.HidGestureDirection
     */
    @:native("direction")
    extern public var direction:UInt32;

    /**
     * X
     */
    @:native("x")
    extern public var x:UInt32;

    /**
     * Y
     */
    @:native("y")
    extern public var y:UInt32;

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
     * VelocityX
     */
    @:native("velocity_x")
    extern public var velocity_x:Float;

    /**
     * VelocityY
     */
    @:native("velocity_y")
    extern public var velocity_y:Float;

    /**
     * Bitfield of HidGestureAttribute.
     *
     * @see switchLib.services.HidGestureAttribute
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * Scale
     */
    @:native("scale")
    extern public var scale:Float;

    /**
     * RotationAngle
     */
    @:native("rotation_angle")
    extern public var rotation_angle:Float;

    /**
     * Number of entries in the points array.
     */
    @:native("point_count")
    extern public var point_count:Int32;

    /**
     * Array of HidGesturePoint with the above count.
     *
     * @see switchLib.services.HidGesturePoint
     */
    @:native("points")
    extern public var points:RawPointer<HidGesturePoint>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * GyroscopeZeroDriftMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidGyroscopeZeroDriftMode")
@:structAccess
extern class HidGyroscopeZeroDriftMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidHomeButtonState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidHomeButtonState")
@:structAccess
extern class HidHomeButtonState {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * buttons
     */
    @:native("buttons")
    extern public var buttons:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidKeyboardState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidKeyboardState")
@:structAccess
extern class HidKeyboardState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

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
 * HidMouseState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidMouseState")
@:structAccess
extern class HidMouseState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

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
     * WheelDeltaX
     */
    @:native("wheel_delta_x")
    extern public var wheel_delta_x:Int32;

    /**
     * WheelDeltaY
     */
    @:native("wheel_delta_y")
    extern public var wheel_delta_y:Int32;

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
 * NpadCommunicationMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadCommunicationMode")
@:structAccess
extern class HidNpadCommunicationMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadFullKeyState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadFullKeyState")
@:structAccess
extern class HidNpadFullKeyState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * State for ::HidNpadStyleTag_NpadGc. Loaded from the same lifo as HidNpadFullKeyState, with the
 * additional trigger_l/trigger_r loaded from elsewhere.
 *
 * @see switchLib.services.HidNpadFullKeyState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadGcState")
@:structAccess
extern class HidNpadGcState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Bitfield of HidNpadButton.
     *
     * @see switchLib.services.HidNpadButton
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
     * Bitfield of HidNpadAttribute.
     *
     * @see switchLib.services.HidNpadAttribute
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * L analog trigger. Valid range: 0x0-0x7FFF.
     */
    @:native("trigger_l")
    extern public var trigger_l:UInt32;

    /**
     * R analog trigger. Valid range: 0x0-0x7FFF.
     */
    @:native("trigger_r")
    extern public var trigger_r:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This controls how many Joy-Cons must be attached for handheld-mode to be activated.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadHandheldActivationMode")
@:structAccess
extern class HidNpadHandheldActivationMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * State for ::HidNpadStyleTag_NpadHandheldLark. The base state is loaded from the same lifo as
 * HidNpadHandheldState.
 *
 * @see switchLib.services.HidNpadHandheldState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadHandheldLarkState")
@:structAccess
extern class HidNpadHandheldLarkState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Bitfield of HidNpadButton.
     *
     * @see switchLib.services.HidNpadButton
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
     * Bitfield of HidNpadAttribute.
     *
     * @see switchLib.services.HidNpadAttribute
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * HidNpadLarkType LarkTypeLAndMain
     *
     * @see switchLib.services.HidNpadLarkType
     */
    @:native("lark_type_l_and_main")
    extern public var lark_type_l_and_main:Int;

    /**
     * HidNpadLarkType LarkTypeR
     *
     * @see switchLib.services.HidNpadLarkType
     */
    @:native("lark_type_r")
    extern public var lark_type_r:Int;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadHandheldState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadHandheldState")
@:structAccess
extern class HidNpadHandheldState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NpadInterfaceType (system)
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadInterfaceType")
@:structAccess
extern class HidNpadInterfaceType {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NpadJoyDeviceType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadJoyDeviceType")
@:structAccess
extern class HidNpadJoyDeviceType {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadJoyDualState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadJoyDualState")
@:structAccess
extern class HidNpadJoyDualState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NpadJoyHoldType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadJoyHoldType")
@:structAccess
extern class HidNpadJoyHoldType {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadJoyLeftState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadJoyLeftState")
@:structAccess
extern class HidNpadJoyLeftState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadJoyRightState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadJoyRightState")
@:structAccess
extern class HidNpadJoyRightState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadLagerState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadLagerState")
@:structAccess
extern class HidNpadLagerState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * State for ::HidNpadStyleTag_NpadLark. The base state is loaded from the same lifo as
 * HidNpadFullKeyState.
 *
 * @see switchLib.services.HidNpadFullKeyState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadLarkState")
@:structAccess
extern class HidNpadLarkState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Bitfield of HidNpadButton.
     *
     * @see switchLib.services.HidNpadButton
     */
    @:native("buttons")
    extern public var buttons:UInt64;

    /**
     * This is always zero.
     */
    @:native("analog_stick_l")
    extern public var analog_stick_l:HidAnalogStickState;

    /**
     * This is always zero.
     */
    @:native("analog_stick_r")
    extern public var analog_stick_r:HidAnalogStickState;

    /**
     * Bitfield of HidNpadAttribute.
     *
     * @see switchLib.services.HidNpadAttribute
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * HidNpadLarkType LarkTypeLAndMain
     *
     * @see switchLib.services.HidNpadLarkType
     */
    @:native("lark_type_l_and_main")
    extern public var lark_type_l_and_main:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * State for ::HidNpadStyleTag_NpadLucia. The base state is loaded from the same lifo as
 * HidNpadFullKeyState.
 *
 * @see switchLib.services.HidNpadFullKeyState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadLuciaState")
@:structAccess
extern class HidNpadLuciaState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Bitfield of HidNpadButton.
     *
     * @see switchLib.services.HidNpadButton
     */
    @:native("buttons")
    extern public var buttons:UInt64;

    /**
     * This is always zero.
     */
    @:native("analog_stick_l")
    extern public var analog_stick_l:HidAnalogStickState;

    /**
     * This is always zero.
     */
    @:native("analog_stick_r")
    extern public var analog_stick_r:HidAnalogStickState;

    /**
     * Bitfield of HidNpadAttribute.
     *
     * @see switchLib.services.HidNpadAttribute
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * HidNpadLuciaType
     *
     * @see switchLib.services.HidNpadLuciaType
     */
    @:native("lucia_type")
    extern public var lucia_type:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadPalmaState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadPalmaState")
@:structAccess
extern class HidNpadPalmaState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NpadSystemButtonProperties
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadSystemButtonProperties")
@:structAccess
extern class HidNpadSystemButtonProperties {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidNpadSystemExtState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadSystemExtState")
@:structAccess
extern class HidNpadSystemExtState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NpadSystemProperties
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadSystemProperties")
@:structAccess
extern class HidNpadSystemProperties {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadSystemState")
@:structAccess
extern class HidNpadSystemState {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PalmaActivityEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidPalmaActivityEntry")
@:structAccess
extern class HidPalmaActivityEntry {
    /**
     * RgbLedPatternIndex
     */
    @:native("rgb_led_pattern_index")
    extern public var rgb_led_pattern_index:UInt16;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt16;

    /**
     * HidPalmaWaveSet
     *
     * @see switchLib.services.HidPalmaWaveSet
     */
    @:native("wave_set")
    extern public var wave_set:UInt32;

    /**
     * WaveIndex
     */
    @:native("wave_index")
    extern public var wave_index:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PalmaApplicationSectionAccessBuffer
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidPalmaApplicationSectionAccessBuffer")
@:structAccess
extern class HidPalmaApplicationSectionAccessBuffer {
    /**
     * Application data.
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PalmaConnectionHandle
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidPalmaConnectionHandle")
@:structAccess
extern class HidPalmaConnectionHandle {
    /**
     * Handle
     */
    @:native("handle")
    extern public var handle:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PalmaFrModeType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidPalmaFrModeType")
@:structAccess
extern class HidPalmaFrModeType {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PalmaOperationInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidPalmaOperationInfo")
@:structAccess
extern class HidPalmaOperationInfo {
    /**
     * HidPalmaOperationType
     *
     * @see switchLib.services.HidPalmaOperationType
     */
    @:native("type")
    extern public var type:UInt32;

    /**
     * Result
     */
    @:native("res")
    extern public var res:Result;

    /**
     * Data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PalmaWaveSet
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidPalmaWaveSet")
@:structAccess
extern class HidPalmaWaveSet {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidPowerInfo (system)
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidPowerInfo")
@:structAccess
extern class HidPowerInfo {
    /**
     * IsPowered
     */
    @:native("is_powered")
    extern public var is_powered:Bool;

    /**
     * IsCharging
     */
    @:native("is_charging")
    extern public var is_charging:Bool;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * BatteryLevel, always 0-4.
     */
    @:native("battery_level")
    extern public var battery_level:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSevenSixAxisSensorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSevenSixAxisSensorState")
@:structAccess
extern class HidSevenSixAxisSensorState {
    /**
     * timestamp0
     */
    @:native("timestamp0")
    extern public var timestamp0:UInt64;

    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x10")
    extern public var unk_x10:UInt64;
    @:native("unk_x18")
    extern public var unk_x18:RawPointer<Float>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidSleepButtonState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSleepButtonState")
@:structAccess
extern class HidSleepButtonState {
    /**
     * sampling_number
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * buttons
     */
    @:native("buttons")
    extern public var buttons:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidTouchScreenConfigurationForNx
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidTouchScreenConfigurationForNx")
@:structAccess
extern class HidTouchScreenConfigurationForNx {
    /**
     * HidTouchScreenModeForNx
     *
     * @see switchLib.services.HidTouchScreenModeForNx
     */
    @:native("mode")
    extern public var mode:UInt8;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidVibrationDeviceInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidVibrationDeviceInfo")
@:structAccess
extern class HidVibrationDeviceInfo {
    /**
     * HidVibrationDeviceType
     *
     * @see switchLib.services.HidVibrationDeviceType
     */
    @:native("type")
    extern public var type:UInt32;

    /**
     * HidVibrationDevicePosition
     *
     * @see switchLib.services.HidVibrationDevicePosition
     */
    @:native("position")
    extern public var position:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * VibrationGcErmCommand
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidVibrationGcErmCommand")
@:structAccess
extern class HidVibrationGcErmCommand {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')

/**
 * HidcfgButtonConfigEmbedded structure.
 */
@:include("switch.h")
@:native("HidcfgButtonConfigEmbedded")
@:structAccess
extern class HidcfgButtonConfigEmbedded {
    /**
     * hardware_button_left
     */
    @:native("hardware_button_left")
    extern public var hardware_button_left:UInt32;

    /**
     * hardware_button_up
     */
    @:native("hardware_button_up")
    extern public var hardware_button_up:UInt32;

    /**
     * hardware_button_right
     */
    @:native("hardware_button_right")
    extern public var hardware_button_right:UInt32;

    /**
     * hardware_button_down
     */
    @:native("hardware_button_down")
    extern public var hardware_button_down:UInt32;

    /**
     * hardware_button_a
     */
    @:native("hardware_button_a")
    extern public var hardware_button_a:UInt32;

    /**
     * hardware_button_b
     */
    @:native("hardware_button_b")
    extern public var hardware_button_b:UInt32;

    /**
     * hardware_button_x
     */
    @:native("hardware_button_x")
    extern public var hardware_button_x:UInt32;

    /**
     * hardware_button_y
     */
    @:native("hardware_button_y")
    extern public var hardware_button_y:UInt32;

    /**
     * hardware_button_stick_l
     */
    @:native("hardware_button_stick_l")
    extern public var hardware_button_stick_l:UInt32;

    /**
     * hardware_button_stick_r
     */
    @:native("hardware_button_stick_r")
    extern public var hardware_button_stick_r:UInt32;

    /**
     * hardware_button_l
     */
    @:native("hardware_button_l")
    extern public var hardware_button_l:UInt32;

    /**
     * hardware_button_r
     */
    @:native("hardware_button_r")
    extern public var hardware_button_r:UInt32;

    /**
     * hardware_button_zl
     */
    @:native("hardware_button_zl")
    extern public var hardware_button_zl:UInt32;
    @:native("hardware_button_zr")
    extern public var hardware_button_zr:UInt32;

    /**
     * hardware_button_select
     */
    @:native("hardware_button_select")
    extern public var hardware_button_select:UInt32;

    /**
     * hardware_button_start
     */
    @:native("hardware_button_start")
    extern public var hardware_button_start:UInt32;
    @:native("hardware_button_capture")
    extern public var hardware_button_capture:UInt32;

    /**
     * hardware_stick_l
     */
    @:native("hardware_stick_l")
    extern public var hardware_stick_l:HidcfgAnalogStickAssignment;

    /**
     * hardware_stick_r
     */
    @:native("hardware_stick_r")
    extern public var hardware_stick_r:HidcfgAnalogStickAssignment;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidcfgButtonConfigFull structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidcfgButtonConfigFull")
@:structAccess
extern class HidcfgButtonConfigFull {
    /**
     * hardware_button_left
     */
    @:native("hardware_button_left")
    extern public var hardware_button_left:UInt32;
    @:native("hardware_button_up")
    extern public var hardware_button_up:UInt32;

    /**
     * hardware_button_right
     */
    @:native("hardware_button_right")
    extern public var hardware_button_right:UInt32;

    /**
     * hardware_button_down
     */
    @:native("hardware_button_down")
    extern public var hardware_button_down:UInt32;
    @:native("hardware_button_a")
    extern public var hardware_button_a:UInt32;

    /**
     * hardware_button_b
     */
    @:native("hardware_button_b")
    extern public var hardware_button_b:UInt32;

    /**
     * hardware_button_x
     */
    @:native("hardware_button_x")
    extern public var hardware_button_x:UInt32;
    @:native("hardware_button_y")
    extern public var hardware_button_y:UInt32;

    /**
     * hardware_button_stick_l
     */
    @:native("hardware_button_stick_l")
    extern public var hardware_button_stick_l:UInt32;

    /**
     * hardware_button_stick_r
     */
    @:native("hardware_button_stick_r")
    extern public var hardware_button_stick_r:UInt32;
    @:native("hardware_button_l")
    extern public var hardware_button_l:UInt32;

    /**
     * hardware_button_r
     */
    @:native("hardware_button_r")
    extern public var hardware_button_r:UInt32;

    /**
     * hardware_button_zl
     */
    @:native("hardware_button_zl")
    extern public var hardware_button_zl:UInt32;
    @:native("hardware_button_zr")
    extern public var hardware_button_zr:UInt32;

    /**
     * hardware_button_select
     */
    @:native("hardware_button_select")
    extern public var hardware_button_select:UInt32;

    /**
     * hardware_button_start
     */
    @:native("hardware_button_start")
    extern public var hardware_button_start:UInt32;
    @:native("hardware_button_capture")
    extern public var hardware_button_capture:UInt32;

    /**
     * hardware_stick_l
     */
    @:native("hardware_stick_l")
    extern public var hardware_stick_l:HidcfgAnalogStickAssignment;

    /**
     * hardware_stick_r
     */
    @:native("hardware_stick_r")
    extern public var hardware_stick_r:HidcfgAnalogStickAssignment;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidcfgButtonConfigLeft structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidcfgButtonConfigLeft")
@:structAccess
extern class HidcfgButtonConfigLeft {
    /**
     * hardware_button_left
     */
    @:native("hardware_button_left")
    extern public var hardware_button_left:UInt32;

    /**
     * hardware_button_up
     */
    @:native("hardware_button_up")
    extern public var hardware_button_up:UInt32;

    /**
     * hardware_button_right
     */
    @:native("hardware_button_right")
    extern public var hardware_button_right:UInt32;

    /**
     * hardware_button_down
     */
    @:native("hardware_button_down")
    extern public var hardware_button_down:UInt32;

    /**
     * hardware_button_stick_l
     */
    @:native("hardware_button_stick_l")
    extern public var hardware_button_stick_l:UInt32;
    @:native("hardware_button_l")
    extern public var hardware_button_l:UInt32;

    /**
     * hardware_button_zl
     */
    @:native("hardware_button_zl")
    extern public var hardware_button_zl:UInt32;
    @:native("hardware_button_select")
    extern public var hardware_button_select:UInt32;

    /**
     * hardware_button_left_sl
     */
    @:native("hardware_button_left_sl")
    extern public var hardware_button_left_sl:UInt32;
    @:native("hardware_button_left_sr")
    extern public var hardware_button_left_sr:UInt32;

    /**
     * hardware_button_capture
     */
    @:native("hardware_button_capture")
    extern public var hardware_button_capture:UInt32;

    /**
     * hardware_stick_l
     */
    @:native("hardware_stick_l")
    extern public var hardware_stick_l:HidcfgAnalogStickAssignment;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidcfgButtonConfigRight structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidcfgButtonConfigRight")
@:structAccess
extern class HidcfgButtonConfigRight {
    @:native("hardware_button_a")
    extern public var hardware_button_a:UInt32;

    /**
     * hardware_button_b
     */
    @:native("hardware_button_b")
    extern public var hardware_button_b:UInt32;
    @:native("hardware_button_x")
    extern public var hardware_button_x:UInt32;

    /**
     * hardware_button_y
     */
    @:native("hardware_button_y")
    extern public var hardware_button_y:UInt32;

    /**
     * hardware_button_stick_r
     */
    @:native("hardware_button_stick_r")
    extern public var hardware_button_stick_r:UInt32;
    @:native("hardware_button_r")
    extern public var hardware_button_r:UInt32;

    /**
     * hardware_button_zr
     */
    @:native("hardware_button_zr")
    extern public var hardware_button_zr:UInt32;
    @:native("hardware_button_start")
    extern public var hardware_button_start:UInt32;

    /**
     * hardware_button_right_sl
     */
    @:native("hardware_button_right_sl")
    extern public var hardware_button_right_sl:UInt32;
    @:native("hardware_button_right_sr")
    extern public var hardware_button_right_sr:UInt32;

    /**
     * hardware_stick_r
     */
    @:native("hardware_stick_r")
    extern public var hardware_stick_r:HidcfgAnalogStickAssignment;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidcfgStorageName structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidcfgStorageName")
@:structAccess
extern class HidcfgStorageName {
    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HidDebugPadButton
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDebugPadButton")
extern class HidDebugPadButton {
    /**
     * A button
     */
    @:native("HidDebugPadButton_A")
    extern public static var HidDebugPadButton_A(default, never):Int;

    /**
     * B button
     */
    @:native("HidDebugPadButton_B")
    extern public static var HidDebugPadButton_B(default, never):Int;

    /**
     * X button
     */
    @:native("HidDebugPadButton_X")
    extern public static var HidDebugPadButton_X(default, never):Int;

    /**
     * Y button
     */
    @:native("HidDebugPadButton_Y")
    extern public static var HidDebugPadButton_Y(default, never):Int;

    /**
     * L button
     */
    @:native("HidDebugPadButton_L")
    extern public static var HidDebugPadButton_L(default, never):Int;

    /**
     * R button
     */
    @:native("HidDebugPadButton_R")
    extern public static var HidDebugPadButton_R(default, never):Int;

    /**
     * ZL button
     */
    @:native("HidDebugPadButton_ZL")
    extern public static var HidDebugPadButton_ZL(default, never):Int;

    /**
     * ZR button
     */
    @:native("HidDebugPadButton_ZR")
    extern public static var HidDebugPadButton_ZR(default, never):Int;

    /**
     * Start button
     */
    @:native("HidDebugPadButton_Start")
    extern public static var HidDebugPadButton_Start(default, never):Int;

    /**
     * Select button
     */
    @:native("HidDebugPadButton_Select")
    extern public static var HidDebugPadButton_Select(default, never):Int;

    /**
     * D-Pad Left button
     */
    @:native("HidDebugPadButton_Left")
    extern public static var HidDebugPadButton_Left(default, never):Int;

    /**
     * D-Pad Up button
     */
    @:native("HidDebugPadButton_Up")
    extern public static var HidDebugPadButton_Up(default, never):Int;

    /**
     * D-Pad Right button
     */
    @:native("HidDebugPadButton_Right")
    extern public static var HidDebugPadButton_Right(default, never):Int;

    /**
     * D-Pad Down button
     */
    @:native("HidDebugPadButton_Down")
    extern public static var HidDebugPadButton_Down(default, never):Int;
}

/**
 * HidTouchScreenModeForNx
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidTouchScreenModeForNx")
extern class HidTouchScreenModeForNx {
    /**
     * UseSystemSetting
     */
    @:native("HidTouchScreenModeForNx_UseSystemSetting")
    extern public static var HidTouchScreenModeForNx_UseSystemSetting(default, never):Int;

    /**
     * Finger
     */
    @:native("HidTouchScreenModeForNx_Finger")
    extern public static var HidTouchScreenModeForNx_Finger(default, never):Int;

    /**
     * Heat2
     */
    @:native("HidTouchScreenModeForNx_Heat2")
    extern public static var HidTouchScreenModeForNx_Heat2(default, never):Int;
}

/**
 * KeyboardLockKeyEvent
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidKeyboardLockKeyEvent")
extern class HidKeyboardLockKeyEvent {
    /**
     * NumLockOn
     */
    @:native("HidKeyboardLockKeyEvent_NumLockOn")
    extern public static var HidKeyboardLockKeyEvent_NumLockOn(default, never):Int;

    /**
     * NumLockOff
     */
    @:native("HidKeyboardLockKeyEvent_NumLockOff")
    extern public static var HidKeyboardLockKeyEvent_NumLockOff(default, never):Int;

    /**
     * NumLockToggle
     */
    @:native("HidKeyboardLockKeyEvent_NumLockToggle")
    extern public static var HidKeyboardLockKeyEvent_NumLockToggle(default, never):Int;

    /**
     * CapsLockOn
     */
    @:native("HidKeyboardLockKeyEvent_CapsLockOn")
    extern public static var HidKeyboardLockKeyEvent_CapsLockOn(default, never):Int;

    /**
     * CapsLockOff
     */
    @:native("HidKeyboardLockKeyEvent_CapsLockOff")
    extern public static var HidKeyboardLockKeyEvent_CapsLockOff(default, never):Int;

    /**
     * CapsLockToggle
     */
    @:native("HidKeyboardLockKeyEvent_CapsLockToggle")
    extern public static var HidKeyboardLockKeyEvent_CapsLockToggle(default, never):Int;

    /**
     * ScrollLockOn
     */
    @:native("HidKeyboardLockKeyEvent_ScrollLockOn")
    extern public static var HidKeyboardLockKeyEvent_ScrollLockOn(default, never):Int;

    /**
     * ScrollLockOff
     */
    @:native("HidKeyboardLockKeyEvent_ScrollLockOff")
    extern public static var HidKeyboardLockKeyEvent_ScrollLockOff(default, never):Int;

    /**
     * ScrollLockToggle
     */
    @:native("HidKeyboardLockKeyEvent_ScrollLockToggle")
    extern public static var HidKeyboardLockKeyEvent_ScrollLockToggle(default, never):Int;
}

/**
 * HidColorAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidColorAttribute")
extern class HidColorAttribute {
    /**
     * Ok
     */
    @:native("HidColorAttribute_Ok")
    extern public static var HidColorAttribute_Ok(default, never):Int;

    /**
     * ReadError
     */
    @:native("HidColorAttribute_ReadError")
    extern public static var HidColorAttribute_ReadError(default, never):Int;

    /**
     * NoController
     */
    @:native("HidColorAttribute_NoController")
    extern public static var HidColorAttribute_NoController(default, never):Int;
}

/**
 * HidDebugPadAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDebugPadAttribute")
extern class HidDebugPadAttribute {
    /**
     * IsConnected
     */
    @:native("HidDebugPadAttribute_IsConnected")
    extern public static var HidDebugPadAttribute_IsConnected(default, never):Int;
}

/**
 * HidTouchAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidTouchAttribute")
extern class HidTouchAttribute {
    /**
     * Start
     */
    @:native("HidTouchAttribute_Start")
    extern public static var HidTouchAttribute_Start(default, never):Int;

    /**
     * End
     */
    @:native("HidTouchAttribute_End")
    extern public static var HidTouchAttribute_End(default, never):Int;
}

/**
 * HidMouseAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidMouseAttribute")
extern class HidMouseAttribute {
    /**
     * Transferable
     */
    @:native("HidMouseAttribute_Transferable")
    extern public static var HidMouseAttribute_Transferable(default, never):Int;

    /**
     * IsConnected
     */
    @:native("HidMouseAttribute_IsConnected")
    extern public static var HidMouseAttribute_IsConnected(default, never):Int;
}

/**
 * HidNpadAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadAttribute")
extern class HidNpadAttribute {
    /**
     * IsConnected
     */
    @:native("HidNpadAttribute_IsConnected")
    extern public static var HidNpadAttribute_IsConnected(default, never):Int;

    /**
     * IsWired
     */
    @:native("HidNpadAttribute_IsWired")
    extern public static var HidNpadAttribute_IsWired(default, never):Int;

    /**
     * IsLeftConnected
     */
    @:native("HidNpadAttribute_IsLeftConnected")
    extern public static var HidNpadAttribute_IsLeftConnected(default, never):Int;

    /**
     * IsLeftWired
     */
    @:native("HidNpadAttribute_IsLeftWired")
    extern public static var HidNpadAttribute_IsLeftWired(default, never):Int;

    /**
     * IsRightConnected
     */
    @:native("HidNpadAttribute_IsRightConnected")
    extern public static var HidNpadAttribute_IsRightConnected(default, never):Int;

    /**
     * IsRightWired
     */
    @:native("HidNpadAttribute_IsRightWired")
    extern public static var HidNpadAttribute_IsRightWired(default, never):Int;
}

/**
 * HidSixAxisSensorAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidSixAxisSensorAttribute")
extern class HidSixAxisSensorAttribute {
    /**
     * IsConnected
     */
    @:native("HidSixAxisSensorAttribute_IsConnected")
    extern public static var HidSixAxisSensorAttribute_IsConnected(default, never):Int;

    /**
     * IsInterpolated
     */
    @:native("HidSixAxisSensorAttribute_IsInterpolated")
    extern public static var HidSixAxisSensorAttribute_IsInterpolated(default, never):Int;
}

/**
 * HidGestureAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidGestureAttribute")
extern class HidGestureAttribute {
    /**
     * IsNewTouch
     */
    @:native("HidGestureAttribute_IsNewTouch")
    extern public static var HidGestureAttribute_IsNewTouch(default, never):Int;

    /**
     * IsDoubleTap
     */
    @:native("HidGestureAttribute_IsDoubleTap")
    extern public static var HidGestureAttribute_IsDoubleTap(default, never):Int;
}

/**
 * HidGestureDirection
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidGestureDirection")
extern class HidGestureDirection {
    /**
     * None
     */
    @:native("HidGestureDirection_None")
    extern public static var HidGestureDirection_None(default, never):Int;

    /**
     * Left
     */
    @:native("HidGestureDirection_Left")
    extern public static var HidGestureDirection_Left(default, never):Int;

    /**
     * Up
     */
    @:native("HidGestureDirection_Up")
    extern public static var HidGestureDirection_Up(default, never):Int;

    /**
     * Right
     */
    @:native("HidGestureDirection_Right")
    extern public static var HidGestureDirection_Right(default, never):Int;

    /**
     * Down
     */
    @:native("HidGestureDirection_Down")
    extern public static var HidGestureDirection_Down(default, never):Int;
}

/**
 * HidGestureType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidGestureType")
extern class HidGestureType {
    /**
     * Idle
     */
    @:native("HidGestureType_Idle")
    extern public static var HidGestureType_Idle(default, never):Int;

    /**
     * Complete
     */
    @:native("HidGestureType_Complete")
    extern public static var HidGestureType_Complete(default, never):Int;

    /**
     * Cancel
     */
    @:native("HidGestureType_Cancel")
    extern public static var HidGestureType_Cancel(default, never):Int;

    /**
     * Touch
     */
    @:native("HidGestureType_Touch")
    extern public static var HidGestureType_Touch(default, never):Int;

    /**
     * Press
     */
    @:native("HidGestureType_Press")
    extern public static var HidGestureType_Press(default, never):Int;

    /**
     * Tap
     */
    @:native("HidGestureType_Tap")
    extern public static var HidGestureType_Tap(default, never):Int;

    /**
     * Pan
     */
    @:native("HidGestureType_Pan")
    extern public static var HidGestureType_Pan(default, never):Int;

    /**
     * Swipe
     */
    @:native("HidGestureType_Swipe")
    extern public static var HidGestureType_Swipe(default, never):Int;

    /**
     * Pinch
     */
    @:native("HidGestureType_Pinch")
    extern public static var HidGestureType_Pinch(default, never):Int;

    /**
     * Rotate
     */
    @:native("HidGestureType_Rotate")
    extern public static var HidGestureType_Rotate(default, never):Int;
}

/**
 * NpadJoyAssignmentMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadJoyAssignmentMode")
extern class HidNpadJoyAssignmentMode {
    /**
     * Dual (Set by hidSetNpadJoyAssignmentModeDual)
     *
     * @see switchLib.services.Hid.hidSetNpadJoyAssignmentModeDual
     */
    @:native("HidNpadJoyAssignmentMode_Dual")
    extern public static var HidNpadJoyAssignmentMode_Dual(default, never):Int;

    /**
     * Single (Set by hidSetNpadJoyAssignmentModeSingle*())
     */
    @:native("HidNpadJoyAssignmentMode_Single")
    extern public static var HidNpadJoyAssignmentMode_Single(default, never):Int;
}

/**
 * DeviceType (system)
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDeviceTypeBits")
extern class HidDeviceTypeBits {
    /**
     * Pro Controller and Gc controller.
     */
    @:native("HidDeviceTypeBits_FullKey")
    extern public static var HidDeviceTypeBits_FullKey(default, never):Int;

    /**
     * DebugPad
     */
    @:native("HidDeviceTypeBits_DebugPad")
    extern public static var HidDeviceTypeBits_DebugPad(default, never):Int;

    /**
     * Joy-Con/Famicom/NES left controller in handheld mode.
     */
    @:native("HidDeviceTypeBits_HandheldLeft")
    extern public static var HidDeviceTypeBits_HandheldLeft(default, never):Int;

    /**
     * Joy-Con/Famicom/NES right controller in handheld mode.
     */
    @:native("HidDeviceTypeBits_HandheldRight")
    extern public static var HidDeviceTypeBits_HandheldRight(default, never):Int;

    /**
     * Joy-Con left controller.
     */
    @:native("HidDeviceTypeBits_JoyLeft")
    extern public static var HidDeviceTypeBits_JoyLeft(default, never):Int;

    /**
     * Joy-Con right controller.
     */
    @:native("HidDeviceTypeBits_JoyRight")
    extern public static var HidDeviceTypeBits_JoyRight(default, never):Int;

    /**
     * Poké Ball Plus controller.
     */
    @:native("HidDeviceTypeBits_Palma")
    extern public static var HidDeviceTypeBits_Palma(default, never):Int;

    /**
     * Famicom left controller.
     */
    @:native("HidDeviceTypeBits_LarkHvcLeft")
    extern public static var HidDeviceTypeBits_LarkHvcLeft(default, never):Int;

    /**
     * Famicom right controller (with microphone).
     */
    @:native("HidDeviceTypeBits_LarkHvcRight")
    extern public static var HidDeviceTypeBits_LarkHvcRight(default, never):Int;

    /**
     * NES left controller.
     */
    @:native("HidDeviceTypeBits_LarkNesLeft")
    extern public static var HidDeviceTypeBits_LarkNesLeft(default, never):Int;

    /**
     * NES right controller.
     */
    @:native("HidDeviceTypeBits_LarkNesRight")
    extern public static var HidDeviceTypeBits_LarkNesRight(default, never):Int;

    /**
     * Famicom left controller in handheld mode.
     */
    @:native("HidDeviceTypeBits_HandheldLarkHvcLeft")
    extern public static var HidDeviceTypeBits_HandheldLarkHvcLeft(default, never):Int;

    /**
     * Famicom right controller (with microphone) in handheld mode.
     */
    @:native("HidDeviceTypeBits_HandheldLarkHvcRight")
    extern public static var HidDeviceTypeBits_HandheldLarkHvcRight(default, never):Int;

    /**
     * NES left controller in handheld mode.
     */
    @:native("HidDeviceTypeBits_HandheldLarkNesLeft")
    extern public static var HidDeviceTypeBits_HandheldLarkNesLeft(default, never):Int;

    /**
     * NES right controller in handheld mode.
     */
    @:native("HidDeviceTypeBits_HandheldLarkNesRight")
    extern public static var HidDeviceTypeBits_HandheldLarkNesRight(default, never):Int;

    /**
     * SNES controller
     */
    @:native("HidDeviceTypeBits_Lucia")
    extern public static var HidDeviceTypeBits_Lucia(default, never):Int;

    /**
     * N64 controller
     */
    @:native("HidDeviceTypeBits_Lagon")
    extern public static var HidDeviceTypeBits_Lagon(default, never):Int;

    /**
     * Sega Genesis controller
     */
    @:native("HidDeviceTypeBits_Lager")
    extern public static var HidDeviceTypeBits_Lager(default, never):Int;

    /**
     * Generic controller.
     */
    @:native("HidDeviceTypeBits_System")
    extern public static var HidDeviceTypeBits_System(default, never):Int;
}

/**
 * Internal DeviceType for [9.0.0+]. Converted to/from the pre-9.0.0 version of this by the hiddbg
 * funcs.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidDeviceType")
extern class HidDeviceType {
    /**
     * ::HidDeviceTypeBits_JoyRight
     */
    @:native("HidDeviceType_JoyRight1")
    extern public static var HidDeviceType_JoyRight1(default, never):Int;

    /**
     * ::HidDeviceTypeBits_JoyLeft
     */
    @:native("HidDeviceType_JoyLeft2")
    extern public static var HidDeviceType_JoyLeft2(default, never):Int;

    /**
     * ::HidDeviceTypeBits_FullKey
     */
    @:native("HidDeviceType_FullKey3")
    extern public static var HidDeviceType_FullKey3(default, never):Int;

    /**
     * ::HidDeviceTypeBits_JoyLeft
     */
    @:native("HidDeviceType_JoyLeft4")
    extern public static var HidDeviceType_JoyLeft4(default, never):Int;

    /**
     * ::HidDeviceTypeBits_JoyRight
     */
    @:native("HidDeviceType_JoyRight5")
    extern public static var HidDeviceType_JoyRight5(default, never):Int;

    /**
     * ::HidDeviceTypeBits_FullKey
     */
    @:native("HidDeviceType_FullKey6")
    extern public static var HidDeviceType_FullKey6(default, never):Int;

    /**
     * ::HidDeviceTypeBits_LarkHvcLeft, ::HidDeviceTypeBits_HandheldLarkHvcLeft
     */
    @:native("HidDeviceType_LarkHvcLeft")
    extern public static var HidDeviceType_LarkHvcLeft(default, never):Int;

    /**
     * ::HidDeviceTypeBits_LarkHvcRight, ::HidDeviceTypeBits_HandheldLarkHvcRight
     */
    @:native("HidDeviceType_LarkHvcRight")
    extern public static var HidDeviceType_LarkHvcRight(default, never):Int;

    /**
     * ::HidDeviceTypeBits_LarkNesLeft, ::HidDeviceTypeBits_HandheldLarkNesLeft
     */
    @:native("HidDeviceType_LarkNesLeft")
    extern public static var HidDeviceType_LarkNesLeft(default, never):Int;

    /**
     * ::HidDeviceTypeBits_LarkNesRight, ::HidDeviceTypeBits_HandheldLarkNesRight
     */
    @:native("HidDeviceType_LarkNesRight")
    extern public static var HidDeviceType_LarkNesRight(default, never):Int;

    /**
     * ::HidDeviceTypeBits_Lucia
     */
    @:native("HidDeviceType_Lucia")
    extern public static var HidDeviceType_Lucia(default, never):Int;

    /**
     * [9.0.0+] ::HidDeviceTypeBits_Palma
     */
    @:native("HidDeviceType_Palma")
    extern public static var HidDeviceType_Palma(default, never):Int;

    /**
     * ::HidDeviceTypeBits_FullKey
     */
    @:native("HidDeviceType_FullKey13")
    extern public static var HidDeviceType_FullKey13(default, never):Int;

    /**
     * ::HidDeviceTypeBits_FullKey
     */
    @:native("HidDeviceType_FullKey15")
    extern public static var HidDeviceType_FullKey15(default, never):Int;

    /**
     * ::HidDeviceTypeBits_DebugPad
     */
    @:native("HidDeviceType_DebugPad")
    extern public static var HidDeviceType_DebugPad(default, never):Int;

    /**
     * ::HidDeviceTypeBits_System with HidNpadStyleTag |= ::HidNpadStyleTag_NpadFullKey.
     *
     * @see switchLib.services.HidNpadStyleTag
     */
    @:native("HidDeviceType_System19")
    extern public static var HidDeviceType_System19(default, never):Int;

    /**
     * ::HidDeviceTypeBits_System with HidNpadStyleTag |= ::HidNpadStyleTag_NpadJoyDual.
     *
     * @see switchLib.services.HidNpadStyleTag
     */
    @:native("HidDeviceType_System20")
    extern public static var HidDeviceType_System20(default, never):Int;

    /**
     * ::HidDeviceTypeBits_System with HidNpadStyleTag |= ::HidNpadStyleTag_NpadJoyDual.
     *
     * @see switchLib.services.HidNpadStyleTag
     */
    @:native("HidDeviceType_System21")
    extern public static var HidDeviceType_System21(default, never):Int;

    /**
     * ::HidDeviceTypeBits_Lagon
     */
    @:native("HidDeviceType_Lagon")
    extern public static var HidDeviceType_Lagon(default, never):Int;

    /**
     * ::HidDeviceTypeBits_Lager
     */
    @:native("HidDeviceType_Lager")
    extern public static var HidDeviceType_Lager(default, never):Int;
}

/**
 * AppletFooterUiType (system)
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidAppletFooterUiType")
extern class HidAppletFooterUiType {
    /**
     * None
     */
    @:native("HidAppletFooterUiType_None")
    extern public static var HidAppletFooterUiType_None(default, never):Int;

    /**
     * HandheldNone
     */
    @:native("HidAppletFooterUiType_HandheldNone")
    extern public static var HidAppletFooterUiType_HandheldNone(default, never):Int;

    /**
     * HandheldJoyConLeftOnly
     */
    @:native("HidAppletFooterUiType_HandheldJoyConLeftOnly")
    extern public static var HidAppletFooterUiType_HandheldJoyConLeftOnly(default, never):Int;

    /**
     * HandheldJoyConRightOnly
     */
    @:native("HidAppletFooterUiType_HandheldJoyConRightOnly")
    extern public static var HidAppletFooterUiType_HandheldJoyConRightOnly(default, never):Int;

    /**
     * HandheldJoyConLeftJoyConRight
     */
    @:native("HidAppletFooterUiType_HandheldJoyConLeftJoyConRight")
    extern public static var HidAppletFooterUiType_HandheldJoyConLeftJoyConRight(default, never):Int;

    /**
     * JoyDual
     */
    @:native("HidAppletFooterUiType_JoyDual")
    extern public static var HidAppletFooterUiType_JoyDual(default, never):Int;

    /**
     * JoyDualLeftOnly
     */
    @:native("HidAppletFooterUiType_JoyDualLeftOnly")
    extern public static var HidAppletFooterUiType_JoyDualLeftOnly(default, never):Int;

    /**
     * JoyDualRightOnly
     */
    @:native("HidAppletFooterUiType_JoyDualRightOnly")
    extern public static var HidAppletFooterUiType_JoyDualRightOnly(default, never):Int;

    /**
     * JoyLeftHorizontal
     */
    @:native("HidAppletFooterUiType_JoyLeftHorizontal")
    extern public static var HidAppletFooterUiType_JoyLeftHorizontal(default, never):Int;

    /**
     * JoyLeftVertical
     */
    @:native("HidAppletFooterUiType_JoyLeftVertical")
    extern public static var HidAppletFooterUiType_JoyLeftVertical(default, never):Int;

    /**
     * JoyRightHorizontal
     */
    @:native("HidAppletFooterUiType_JoyRightHorizontal")
    extern public static var HidAppletFooterUiType_JoyRightHorizontal(default, never):Int;

    /**
     * JoyRightVertical
     */
    @:native("HidAppletFooterUiType_JoyRightVertical")
    extern public static var HidAppletFooterUiType_JoyRightVertical(default, never):Int;

    /**
     * SwitchProController
     */
    @:native("HidAppletFooterUiType_SwitchProController")
    extern public static var HidAppletFooterUiType_SwitchProController(default, never):Int;

    /**
     * CompatibleProController
     */
    @:native("HidAppletFooterUiType_CompatibleProController")
    extern public static var HidAppletFooterUiType_CompatibleProController(default, never):Int;

    /**
     * CompatibleJoyCon
     */
    @:native("HidAppletFooterUiType_CompatibleJoyCon")
    extern public static var HidAppletFooterUiType_CompatibleJoyCon(default, never):Int;

    /**
     * LarkHvc1
     */
    @:native("HidAppletFooterUiType_LarkHvc1")
    extern public static var HidAppletFooterUiType_LarkHvc1(default, never):Int;

    /**
     * LarkHvc2
     */
    @:native("HidAppletFooterUiType_LarkHvc2")
    extern public static var HidAppletFooterUiType_LarkHvc2(default, never):Int;

    /**
     * LarkNesLeft
     */
    @:native("HidAppletFooterUiType_LarkNesLeft")
    extern public static var HidAppletFooterUiType_LarkNesLeft(default, never):Int;

    /**
     * LarkNesRight
     */
    @:native("HidAppletFooterUiType_LarkNesRight")
    extern public static var HidAppletFooterUiType_LarkNesRight(default, never):Int;

    /**
     * Lucia
     */
    @:native("HidAppletFooterUiType_Lucia")
    extern public static var HidAppletFooterUiType_Lucia(default, never):Int;

    /**
     * Verification
     */
    @:native("HidAppletFooterUiType_Verification")
    extern public static var HidAppletFooterUiType_Verification(default, never):Int;

    /**
     * [13.0.0+] Lagon
     */
    @:native("HidAppletFooterUiType_Lagon")
    extern public static var HidAppletFooterUiType_Lagon(default, never):Int;
}

/**
 * NpadLarkType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadLarkType")
extern class HidNpadLarkType {
    /**
     * Invalid
     */
    @:native("HidNpadLarkType_Invalid")
    extern public static var HidNpadLarkType_Invalid(default, never):Int;

    /**
     * H1
     */
    @:native("HidNpadLarkType_H1")
    extern public static var HidNpadLarkType_H1(default, never):Int;

    /**
     * H2
     */
    @:native("HidNpadLarkType_H2")
    extern public static var HidNpadLarkType_H2(default, never):Int;

    /**
     * NL
     */
    @:native("HidNpadLarkType_NL")
    extern public static var HidNpadLarkType_NL(default, never):Int;

    /**
     * NR
     */
    @:native("HidNpadLarkType_NR")
    extern public static var HidNpadLarkType_NR(default, never):Int;
}

/**
 * NpadLagerType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidNpadLagerType")
extern class HidNpadLagerType {
    /**
     * Invalid
     */
    @:native("HidNpadLagerType_Invalid")
    extern public static var HidNpadLagerType_Invalid(default, never):Int;

    /**
     * J
     */
    @:native("HidNpadLagerType_J")
    extern public static var HidNpadLagerType_J(default, never):Int;

    /**
     * E
     */
    @:native("HidNpadLagerType_E")
    extern public static var HidNpadLagerType_E(default, never):Int;

    /**
     * U
     */
    @:native("HidNpadLagerType_U")
    extern public static var HidNpadLagerType_U(default, never):Int;
}

/**
 * Type values for HidVibrationDeviceInfo::type.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidVibrationDeviceType")
extern class HidVibrationDeviceType {
    /**
     * Unknown
     */
    @:native("HidVibrationDeviceType_Unknown")
    extern public static var HidVibrationDeviceType_Unknown(default, never):Int;

    /**
     * LinearResonantActuator
     */
    @:native("HidVibrationDeviceType_LinearResonantActuator")
    extern public static var HidVibrationDeviceType_LinearResonantActuator(default, never):Int;

    /**
     * GcErm (::HidNpadStyleTag_NpadGc)
     */
    @:native("HidVibrationDeviceType_GcErm")
    extern public static var HidVibrationDeviceType_GcErm(default, never):Int;
}

/**
 * VibrationDevicePosition
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidVibrationDevicePosition")
extern class HidVibrationDevicePosition {
    /**
     * None
     */
    @:native("HidVibrationDevicePosition_None")
    extern public static var HidVibrationDevicePosition_None(default, never):Int;

    /**
     * Left
     */
    @:native("HidVibrationDevicePosition_Left")
    extern public static var HidVibrationDevicePosition_Left(default, never):Int;

    /**
     * Right
     */
    @:native("HidVibrationDevicePosition_Right")
    extern public static var HidVibrationDevicePosition_Right(default, never):Int;
}

/**
 * PalmaOperationType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidPalmaOperationType")
extern class HidPalmaOperationType {
    /**
     * PlayActivity
     */
    @:native("HidPalmaOperationType_PlayActivity")
    extern public static var HidPalmaOperationType_PlayActivity(default, never):Int;

    /**
     * SetFrModeType
     */
    @:native("HidPalmaOperationType_SetFrModeType")
    extern public static var HidPalmaOperationType_SetFrModeType(default, never):Int;

    /**
     * ReadStep
     */
    @:native("HidPalmaOperationType_ReadStep")
    extern public static var HidPalmaOperationType_ReadStep(default, never):Int;

    /**
     * EnableStep
     */
    @:native("HidPalmaOperationType_EnableStep")
    extern public static var HidPalmaOperationType_EnableStep(default, never):Int;

    /**
     * ResetStep
     */
    @:native("HidPalmaOperationType_ResetStep")
    extern public static var HidPalmaOperationType_ResetStep(default, never):Int;

    /**
     * ReadApplicationSection
     */
    @:native("HidPalmaOperationType_ReadApplicationSection")
    extern public static var HidPalmaOperationType_ReadApplicationSection(default, never):Int;

    /**
     * WriteApplicationSection
     */
    @:native("HidPalmaOperationType_WriteApplicationSection")
    extern public static var HidPalmaOperationType_WriteApplicationSection(default, never):Int;

    /**
     * ReadUniqueCode
     */
    @:native("HidPalmaOperationType_ReadUniqueCode")
    extern public static var HidPalmaOperationType_ReadUniqueCode(default, never):Int;

    /**
     * SetUniqueCodeInvalid
     */
    @:native("HidPalmaOperationType_SetUniqueCodeInvalid")
    extern public static var HidPalmaOperationType_SetUniqueCodeInvalid(default, never):Int;

    /**
     * WriteActivityEntry
     */
    @:native("HidPalmaOperationType_WriteActivityEntry")
    extern public static var HidPalmaOperationType_WriteActivityEntry(default, never):Int;

    /**
     * WriteRgbLedPatternEntry
     */
    @:native("HidPalmaOperationType_WriteRgbLedPatternEntry")
    extern public static var HidPalmaOperationType_WriteRgbLedPatternEntry(default, never):Int;

    /**
     * WriteWaveEntry
     */
    @:native("HidPalmaOperationType_WriteWaveEntry")
    extern public static var HidPalmaOperationType_WriteWaveEntry(default, never):Int;

    /**
     * ReadDataBaseIdentificationVersion
     */
    @:native("HidPalmaOperationType_ReadDataBaseIdentificationVersion")
    extern public static var HidPalmaOperationType_ReadDataBaseIdentificationVersion(default, never):Int;

    /**
     * WriteDataBaseIdentificationVersion
     */
    @:native("HidPalmaOperationType_WriteDataBaseIdentificationVersion")
    extern public static var HidPalmaOperationType_WriteDataBaseIdentificationVersion(default, never):Int;

    /**
     * SuspendFeature
     */
    @:native("HidPalmaOperationType_SuspendFeature")
    extern public static var HidPalmaOperationType_SuspendFeature(default, never):Int;

    /**
     * [5.1.0+] ReadPlayLog
     */
    @:native("HidPalmaOperationType_ReadPlayLog")
    extern public static var HidPalmaOperationType_ReadPlayLog(default, never):Int;

    /**
     * [5.1.0+] ResetPlayLog
     */
    @:native("HidPalmaOperationType_ResetPlayLog")
    extern public static var HidPalmaOperationType_ResetPlayLog(default, never):Int;
}

/**
 * PalmaFeature
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HidPalmaFeature")
extern class HidPalmaFeature {
    /**
     * FrMode
     */
    @:native("HidPalmaFeature_FrMode")
    extern public static var HidPalmaFeature_FrMode(default, never):Int;

    /**
     * RumbleFeedback
     */
    @:native("HidPalmaFeature_RumbleFeedback")
    extern public static var HidPalmaFeature_RumbleFeedback(default, never):Int;

    /**
     * Step
     */
    @:native("HidPalmaFeature_Step")
    extern public static var HidPalmaFeature_Step(default, never):Int;

    /**
     * MuteSwitch
     */
    @:native("HidPalmaFeature_MuteSwitch")
    extern public static var HidPalmaFeature_MuteSwitch(default, never):Int;
}
