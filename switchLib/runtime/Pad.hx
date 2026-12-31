// pad.h

package switchLib.runtime;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Hid;

/**
 * @author fincs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PAD_ANY_ID_MASK")
extern class PadConst {
    /**
     * Mask including all existing controller IDs.
     */
    @:native("PAD_ANY_ID_MASK")
    extern public static var PAD_ANY_ID_MASK(default, never):UInt64;
}

/**
 * Pad state object.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PadState")
@:structAccess
extern class PadState {
    /**
     * id_mask
     */
    @:native("id_mask")
    extern public var id_mask:UInt8;

    /**
     * active_id_mask
     */
    @:native("active_id_mask")
    extern public var active_id_mask:UInt8;

    /**
     * read_handheld
     */
    @:native("read_handheld")
    extern public var read_handheld:Bool;

    /**
     * active_handheld
     */
    @:native("active_handheld")
    extern public var active_handheld:Bool;

    /**
     * style_set
     */
    @:native("style_set")
    extern public var style_set:UInt32;

    /**
     * attributes
     */
    @:native("attributes")
    extern public var attributes:UInt32;

    /**
     * buttons_cur
     */
    @:native("buttons_cur")
    extern public var buttons_cur:UInt64;

    /**
     * buttons_old
     */
    @:native("buttons_old")
    extern public var buttons_old:UInt64;

    /**
     * sticks
     */
    @:native("sticks")
    extern public var sticks:RawPointer<HidAnalogStickState>;

    /**
     * gc_triggers
     */
    @:native("gc_triggers")
    extern public var gc_triggers:RawPointer<UInt32>;
    @:haxe.warning("-WExternWithExpr")
    public function new () {
    }
}

/**
 * Pad button repeater state object.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PadRepeater")
@:structAccess
extern class PadRepeater {
    /**
     * button_mask
     */
    @:native("button_mask")
    extern public var button_mask:UInt64;

    /**
     * counter
     */
    @:native("counter")
    extern public var counter:Int32;

    /**
     * delay
     */
    @:native("delay")
    extern public var delay:UInt16;

    /**
     * repeat
     */
    @:native("repeat")
    extern public var repeat:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new () {
    }
}

/**
 * Pad structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
extern class Pad {
    /**
     * Configures the input layout supported by the application.
     *
     * @param max_players The maximum supported number of players (1 to 8).
     * @param style_set Bitfield of supported controller styles (see HidNpadStyleTag).
     *
     * @see switchLib.services.HidNpadStyleTag
     */
    @:native("padConfigureInput")
    extern public static function padConfigureInput(max_players:UInt32, style_set:UInt32):Void;

    /**
     * Same as padInitialize, but including HidNpadIdType_No1 and HidNpadIdType_Handheld.
     *
     * @param pad Pointer to PadState.
     *
     * @remark Use this function if you just want to accept input for a single-player application.
     * @see padInitialize (switch/runtime/pad.h)
     * @see switchLib.services.HidNpadIdType.HidNpadIdType_No1
     * @see switchLib.services.HidNpadIdType.HidNpadIdType_Handheld
     * @see switchLib.runtime.PadState
     */
    @:native("padInitializeDefault")
    extern public static function padInitializeDefault(pad:Pointer<PadState>):Void;

    /**
     * Updates pad state by reading from the controller input sources specified during
     * initialization.
     *
     * @param pad Pointer to PadState.
     *
     * @see switchLib.runtime.PadState
     */
    @:native("padUpdate")
    extern public static function padUpdate(pad:Pointer<PadState>):Void;

    /**
     * Retrieves the current set of pressed buttons across all selected controller input sources.
     *
     * @param pad Pointer to PadState.
     *
     * @remark padUpdate must have been previously called.
     * @see switchLib.runtime.PadState
     * @see switchLib.services.HidNpadButton
     * @see switchLib.runtime.Pad.padUpdate
     *
     * @return UInt64 Bitfield of HidNpadButton.
     */
    @:native("padGetButtons")
    extern public static function padGetButtons(pad:ConstPointer<PadState>):UInt64;

    /**
     * Retrieves the set of buttons that are newly pressed.
     *
     * @param pad Pointer to PadState.
     *
     * @remark padUpdate must have been previously called.
     * @see switchLib.runtime.PadState
     * @see switchLib.services.HidNpadButton
     * @see switchLib.runtime.Pad.padUpdate
     *
     * @return UInt64 Bitfield of HidNpadButton.
     */
    @:native("padGetButtonsDown")
    extern public static function padGetButtonsDown(pad:ConstPointer<PadState>):UInt64;

    /**
     * Retrieves the set of buttons that are newly released.
     *
     * @param pad Pointer to PadState.
     *
     * @remark padUpdate must have been previously called.
     * @see switchLib.runtime.PadState
     * @see switchLib.services.HidNpadButton
     * @see switchLib.runtime.Pad.padUpdate
     *
     * @return UInt64 Bitfield of HidNpadButton.
     */
    @:native("padGetButtonsUp")
    extern public static function padGetButtonsUp(pad:ConstPointer<PadState>):UInt64;

    /**
     * Retrieves the position of an analog stick in a controller.
     *
     * @param pad Pointer to PadState.
     * @param stick ID of the analog stick to read (0=left, 1=right).
     *
     * @remark padUpdate must have been previously called.
     * @see switchLib.runtime.PadState
     * @see switchLib.services.HidAnalogStickState
     * @see switchLib.runtime.Pad.padUpdate
     *
     * @return HidAnalogStickState HidAnalogStickState.
     */
    @:native("padGetStickPos")
    extern public static function padGetStickPos(pad:ConstPointer<PadState>, stick:Int):HidAnalogStickState;

    /**
     * Retrieves whether HidNpadIdType_Handheld is an active input source (i.e. it was possible to
     * read from it).
     *
     * @param pad Pointer to PadState.
     *
     * @remark padUpdate must have been previously called.
     * @see switchLib.services.HidNpadIdType.HidNpadIdType_Handheld
     * @see switchLib.runtime.PadState
     * @see switchLib.runtime.Pad.padUpdate
     *
     * @return Bool Boolean value.
     */
    @:native("padIsHandheld")
    extern public static function padIsHandheld(pad:ConstPointer<PadState>):Bool;

    /**
     * Retrieves the set of input styles supported by the selected controller input sources.
     *
     * @param pad Pointer to PadState.
     *
     * @remark padUpdate must have been previously called.
     * @see switchLib.runtime.PadState
     * @see switchLib.services.HidNpadStyleTag
     * @see switchLib.runtime.Pad.padUpdate
     *
     * @return Bool Bitfield of HidNpadStyleTag.
     */
    @:native("padGetStyleSet")
    extern public static function padGetStyleSet(pad:ConstPointer<PadState>):Bool;

    /**
     * Same as padInitialize, but taking a bitfield of controller IDs directly.
     *
     * @param pad Pointer to PadState.
     * @param mask Bitfield of controller IDs (each bit's position indicates a different
     * HidNpadIdType value).
     *
     * @see padInitialize (switch/runtime/pad.h)
     * @see switchLib.runtime.PadState
     * @see switchLib.services.HidNpadIdType
     */
    @:native("padInitializeWithMask")
    extern public static function padInitializeWithMask(pad:Pointer<PadState>, mask:UInt64):Void;

    /**
     * Updates pad repeat state.
     *
     * @param r Pointer to PadRepeater.
     * @param button_mask Bitfield of currently pressed HidNpadButton that will be considered for
     * repeat.
     *
     * @see switchLib.runtime.PadRepeater
     * @see switchLib.services.HidNpadButton
     */
    @:native("padRepeaterUpdate")
    extern public static function padRepeaterUpdate(r:Pointer<PadRepeater>, button_mask:UInt64):Void;
}
