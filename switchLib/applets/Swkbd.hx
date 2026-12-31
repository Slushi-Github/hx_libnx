// swkbd.h

package switchLib.applets;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Applet;
import switchLib.Types;

/**
 * Output result returned by SwkbdTextCheckCb.
 *
 * @see switchLib.applets.SwkbdTextCheckCb
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdTextCheckResult")
extern class SwkbdTextCheckResult {
    /**
     * Success, valid string.
     */
    @:native("SwkbdTextCheckResult_OK")
    extern public static var SwkbdTextCheckResult_OK(default, never):Int;

    /**
     * Failure, invalid string. Error message is displayed in a message-box, pressing OK will return
     * to swkbd again.
     */
    @:native("SwkbdTextCheckResult_Bad")
    extern public static var SwkbdTextCheckResult_Bad(default, never):Int;

    /**
     * Failure, invalid string. Error message is displayed in a message-box, pressing Cancel will
     * return to swkbd again, while pressing OK will continue as if the text was valid.
     */
    @:native("SwkbdTextCheckResult_Prompt")
    extern public static var SwkbdTextCheckResult_Prompt(default, never):Int;

    /**
     * Failure, invalid string. With value 3 and above, swkbd will silently not accept the string,
     * without displaying any error.
     */
    @:native("SwkbdTextCheckResult_Silent")
    extern public static var SwkbdTextCheckResult_Silent(default, never):Int;
}

/**
 * Type of keyboard.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdType")
extern class SwkbdType {
    /**
     * Normal keyboard.
     */
    @:native("SwkbdType_Normal")
    extern public static var SwkbdType_Normal(default, never):Int;

    /**
     * Number pad. The buttons at the bottom left/right are only available when they're set by
     * swkbdConfigSetLeftOptionalSymbolKey / swkbdConfigSetRightOptionalSymbolKey.
     *
     * @see switchLib.applets.Swkbd.swkbdConfigSetLeftOptionalSymbolKey
     * @see switchLib.applets.Swkbd.swkbdConfigSetRightOptionalSymbolKey
     */
    @:native("SwkbdType_NumPad")
    extern public static var SwkbdType_NumPad(default, never):Int;

    /**
     * QWERTY (and variants) keyboard only.
     */
    @:native("SwkbdType_QWERTY")
    extern public static var SwkbdType_QWERTY(default, never):Int;

    /**
     * The same as SwkbdType_Normal keyboard.
     */
    @:native("SwkbdType_Unknown3")
    extern public static var SwkbdType_Unknown3(default, never):Int;

    /**
     * All Latin like languages keyboard only (without CJK keyboard).
     */
    @:native("SwkbdType_Latin")
    extern public static var SwkbdType_Latin(default, never):Int;

    /**
     * Chinese Simplified keyboard only.
     */
    @:native("SwkbdType_ZhHans")
    extern public static var SwkbdType_ZhHans(default, never):Int;

    /**
     * Chinese Traditional keyboard only.
     */
    @:native("SwkbdType_ZhHant")
    extern public static var SwkbdType_ZhHant(default, never):Int;

    /**
     * Korean keyboard only.
     */
    @:native("SwkbdType_Korean")
    extern public static var SwkbdType_Korean(default, never):Int;

    /**
     * All language keyboards.
     */
    @:native("SwkbdType_All")
    extern public static var SwkbdType_All(default, never):Int;

    /**
     * Unknown
     */
    @:native("SwkbdType_Unknown9")
    extern public static var SwkbdType_Unknown9(default, never):Int;
}

/**
 * Value for SwkbdArgCommon::textDrawType. Only applies when stringLenMax is 1..32, otherwise swkbd
 * will only use SwkbdTextDrawType_Box.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdTextDrawType")
extern class SwkbdTextDrawType {
    /**
     * The text will be displayed on a line. Also enables displaying the Header and Sub text.
     */
    @:native("SwkbdTextDrawType_Line")
    extern public static var SwkbdTextDrawType_Line(default, never):Int;

    /**
     * The text will be displayed in a box.
     */
    @:native("SwkbdTextDrawType_Box")
    extern public static var SwkbdTextDrawType_Box(default, never):Int;

    /**
     * Used by swkbdConfigMakePresetDownloadCode on [5.0.0+]. Enables using SwkbdArgV7 unk_x3e0.
     *
     * @see switchLib.applets.Swkbd.swkbdConfigMakePresetDownloadCode
     * @see switchLib.applets.SwkbdArgV7
     */
    @:native("SwkbdTextDrawType_DownloadCode")
    extern public static var SwkbdTextDrawType_DownloadCode(default, never):Int;
}

/**
 * SwkbdInline Interactive input storage request ID.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdRequestCommand")
extern class SwkbdRequestCommand {
    /**
     * SwkbdRequestCommand Finalize
     */
    @:native("SwkbdRequestCommand_Finalize")
    extern public static var SwkbdRequestCommand_Finalize(default, never):Int;

    /**
     * SwkbdRequestCommand SetUserWordInfo
     */
    @:native("SwkbdRequestCommand_SetUserWordInfo")
    extern public static var SwkbdRequestCommand_SetUserWordInfo(default, never):Int;

    /**
     * SwkbdRequestCommand SetCustomizeDic
     */
    @:native("SwkbdRequestCommand_SetCustomizeDic")
    extern public static var SwkbdRequestCommand_SetCustomizeDic(default, never):Int;

    /**
     * SwkbdRequestCommand Calc
     */
    @:native("SwkbdRequestCommand_Calc")
    extern public static var SwkbdRequestCommand_Calc(default, never):Int;

    /**
     * SwkbdRequestCommand SetCustomizedDictionaries
     */
    @:native("SwkbdRequestCommand_SetCustomizedDictionaries")
    extern public static var SwkbdRequestCommand_SetCustomizedDictionaries(default, never):Int;

    /**
     * SwkbdRequestCommand UnsetCustomizedDictionaries
     */
    @:native("SwkbdRequestCommand_UnsetCustomizedDictionaries")
    extern public static var SwkbdRequestCommand_UnsetCustomizedDictionaries(default, never):Int;

    /**
     * SwkbdRequestCommand SetChangedStringV2Flag
     */
    @:native("SwkbdRequestCommand_SetChangedStringV2Flag")
    extern public static var SwkbdRequestCommand_SetChangedStringV2Flag(default, never):Int;

    /**
     * SwkbdRequestCommand SetMovedCursorV2Flag
     */
    @:native("SwkbdRequestCommand_SetMovedCursorV2Flag")
    extern public static var SwkbdRequestCommand_SetMovedCursorV2Flag(default, never):Int;
}

/**
 * SwkbdInline Interactive output storage reply ID.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdReplyType")
extern class SwkbdReplyType {
    /**
     * SwkbdReplyType FinishedInitialize
     */
    @:native("SwkbdReplyType_FinishedInitialize")
    extern public static var SwkbdReplyType_FinishedInitialize(default, never):Int;

    /**
     * SwkbdReplyType ChangedString
     */
    @:native("SwkbdReplyType_ChangedString")
    extern public static var SwkbdReplyType_ChangedString(default, never):Int;

    /**
     * SwkbdReplyType MovedCursor
     */
    @:native("SwkbdReplyType_MovedCursor")
    extern public static var SwkbdReplyType_MovedCursor(default, never):Int;

    /**
     * SwkbdReplyType MovedTab
     */
    @:native("SwkbdReplyType_MovedTab")
    extern public static var SwkbdReplyType_MovedTab(default, never):Int;

    /**
     * SwkbdReplyType DecidedEnter
     */
    @:native("SwkbdReplyType_DecidedEnter")
    extern public static var SwkbdReplyType_DecidedEnter(default, never):Int;

    /**
     * SwkbdReplyType DecidedCancel
     */
    @:native("SwkbdReplyType_DecidedCancel")
    extern public static var SwkbdReplyType_DecidedCancel(default, never):Int;
    @:native("SwkbdReplyType_ChangedStringUtf8")
    extern public static var SwkbdReplyType_ChangedStringUtf8(default, never):Int;

    /**
     * SwkbdReplyType MovedCursorUtf8
     */
    @:native("SwkbdReplyType_MovedCursorUtf8")
    extern public static var SwkbdReplyType_MovedCursorUtf8(default, never):Int;

    /**
     * SwkbdReplyType DecidedEnterUtf8
     */
    @:native("SwkbdReplyType_DecidedEnterUtf8")
    extern public static var SwkbdReplyType_DecidedEnterUtf8(default, never):Int;
    @:native("SwkbdReplyType_UnsetCustomizeDic")
    extern public static var SwkbdReplyType_UnsetCustomizeDic(default, never):Int;

    /**
     * SwkbdReplyType ReleasedUserWordInfo
     */
    @:native("SwkbdReplyType_ReleasedUserWordInfo")
    extern public static var SwkbdReplyType_ReleasedUserWordInfo(default, never):Int;

    /**
     * SwkbdReplyType UnsetCustomizedDictionaries
     */
    @:native("SwkbdReplyType_UnsetCustomizedDictionaries")
    extern public static var SwkbdReplyType_UnsetCustomizedDictionaries(default, never):Int;

    /**
     * SwkbdReplyType ChangedStringV2
     */
    @:native("SwkbdReplyType_ChangedStringV2")
    extern public static var SwkbdReplyType_ChangedStringV2(default, never):Int;

    /**
     * SwkbdReplyType MovedCursorV2
     */
    @:native("SwkbdReplyType_MovedCursorV2")
    extern public static var SwkbdReplyType_MovedCursorV2(default, never):Int;

    /**
     * SwkbdReplyType ChangedStringUtf8V2
     */
    @:native("SwkbdReplyType_ChangedStringUtf8V2")
    extern public static var SwkbdReplyType_ChangedStringUtf8V2(default, never):Int;

    /**
     * SwkbdReplyType MovedCursorUtf8V2
     */
    @:native("SwkbdReplyType_MovedCursorUtf8V2")
    extern public static var SwkbdReplyType_MovedCursorUtf8V2(default, never):Int;
}

/**
 * SwkbdInline State
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdState")
extern class SwkbdState {
    /**
     * Default state from swkbdInlineCreate, before a state is set by swkbdInlineUpdate when a reply
     * is received. Also indicates that the applet is no longer running.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineCreate
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("SwkbdState_Inactive")
    extern public static var SwkbdState_Inactive(default, never):Int;

    /**
     * Applet is initialized but hidden.
     */
    @:native("SwkbdState_Initialized")
    extern public static var SwkbdState_Initialized(default, never):Int;

    /**
     * Applet is appearing.
     */
    @:native("SwkbdState_Appearing")
    extern public static var SwkbdState_Appearing(default, never):Int;

    /**
     * Applet is fully shown and ready to accept text input.
     */
    @:native("SwkbdState_Shown")
    extern public static var SwkbdState_Shown(default, never):Int;

    /**
     * The user pressed the ok or cancel button, causing the applet to disappear.
     */
    @:native("SwkbdState_Disappearing")
    extern public static var SwkbdState_Disappearing(default, never):Int;

    /**
     * SwkbdState Unknown5
     */
    @:native("SwkbdState_Unknown5")
    extern public static var SwkbdState_Unknown5(default, never):Int;

    /**
     * SwkbdState Unknown6
     */
    @:native("SwkbdState_Unknown6")
    extern public static var SwkbdState_Unknown6(default, never):Int;
}

/**
 * Value for SwkbdInitializeArg mode. Controls the LibAppletMode when launching the applet.
 *
 * @see switchLib.applets.SwkbdInitializeArg
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdInlineMode")
extern class SwkbdInlineMode {
    /**
     * LibAppletMode_BackgroundIndirect. This is the default. The user-process must handle
     * displaying the swkbd gfx on the screen, by loading the image with swkbdInlineGetImage.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineGetImage
     */
    @:native("SwkbdInlineMode_UserDisplay")
    extern public static var SwkbdInlineMode_UserDisplay(default, never):Int;

    /**
     * LibAppletMode_Background. The applet will handle displaying gfx on the screen.
     */
    @:native("SwkbdInlineMode_AppletDisplay")
    extern public static var SwkbdInlineMode_AppletDisplay(default, never):Int;
}

/**
 * User dictionary word.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdDictWord")
@:structAccess
extern class SwkbdDictWord {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Input data for SwkbdInline request SetCustomizeDic.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdCustomizeDicInfo")
@:structAccess
extern class SwkbdCustomizeDicInfo {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Base swkbd arg struct.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdArgCommon")
@:structAccess
extern class SwkbdArgCommon {
    /**
     * See SwkbdType.
     *
     * @see switchLib.applets.SwkbdType
     */
    @:native("type")
    extern public var type:Int;

    /**
     * okButtonText
     */
    @:native("okButtonText")
    extern public var okButtonText:RawPointer<UInt16>;

    /**
     * leftButtonText
     */
    @:native("leftButtonText")
    extern public var leftButtonText:UInt16;

    /**
     * rightButtonText
     */
    @:native("rightButtonText")
    extern public var rightButtonText:UInt16;

    /**
     * Enables dictionary usage when non-zero (including the system dictionary).
     */
    @:native("dicFlag")
    extern public var dicFlag:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x1b")
    extern public var pad_x1b:UInt8;

    /**
     * See SwkbdKeyDisableBitmask_*.
     */
    @:native("keySetDisableBitmask")
    extern public var keySetDisableBitmask:UInt32;

    /**
     * Initial cursor position in the string: 0 = start, 1 = end.
     */
    @:native("initialCursorPos")
    extern public var initialCursorPos:UInt32;

    /**
     * headerText
     */
    @:native("headerText")
    extern public var headerText:RawPointer<UInt16>;

    /**
     * subText
     */
    @:native("subText")
    extern public var subText:RawPointer<UInt16>;

    /**
     * guideText
     */
    @:native("guideText")
    extern public var guideText:RawPointer<UInt16>;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x3aa")
    extern public var pad_x3aa:UInt16;

    /**
     * When non-zero, specifies the max string length. When the input is too long, swkbd will stop
     * accepting more input until text is deleted via the B button (Backspace). See also
     * SwkbdTextDrawType.
     *
     * @see switchLib.applets.SwkbdTextDrawType
     */
    @:native("stringLenMax")
    extern public var stringLenMax:UInt32;

    /**
     * When non-zero, specifies the min string length. When the input is too short, swkbd will
     * display an icon and disable the ok-button.
     */
    @:native("stringLenMin")
    extern public var stringLenMin:UInt32;

    /**
     * Use password: 0 = disable, 1 = enable.
     */
    @:native("passwordFlag")
    extern public var passwordFlag:UInt32;

    /**
     * See SwkbdTextDrawType.
     *
     * @see switchLib.applets.SwkbdTextDrawType
     */
    @:native("textDrawType")
    extern public var textDrawType:Int;

    /**
     * Controls whether the Return button is enabled, for newlines input. 0 = disabled, non-zero =
     * enabled.
     */
    @:native("returnButtonFlag")
    extern public var returnButtonFlag:UInt16;

    /**
     * When enabled with value 1, the background is blurred.
     */
    @:native("blurBackground")
    extern public var blurBackground:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x3bf")
    extern public var pad_x3bf:UInt8;

    /**
     * initialStringOffset
     */
    @:native("initialStringOffset")
    extern public var initialStringOffset:UInt32;

    /**
     * initialStringSize
     */
    @:native("initialStringSize")
    extern public var initialStringSize:UInt32;

    /**
     * userDicOffset
     */
    @:native("userDicOffset")
    extern public var userDicOffset:UInt32;

    /**
     * userDicEntries
     */
    @:native("userDicEntries")
    extern public var userDicEntries:Int32;

    /**
     * textCheckFlag
     */
    @:native("textCheckFlag")
    extern public var textCheckFlag:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SwkbdArgV0 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdArgV0")
@:structAccess
extern class SwkbdArgV0 {
    /**
     * + @oaram[in] id Player controller, must be <8.
     */
    @:native("arg")
    extern public var arg:SwkbdArgCommon;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x3d1")
    extern public var pad_x3d1:RawPointer<UInt8>;

    /**
     * This really doesn't belong in a struct sent to another process, but official sw does this.
     */
    @:native("textCheckCb")
    extern public var textCheckCb:SwkbdTextCheckCb;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Arg struct for version 0x30007+.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdArgV7")
@:structAccess
extern class SwkbdArgV7 {
    /**
     * + @oaram[in] id Player controller, must be <8.
     */
    @:native("arg")
    extern public var arg:SwkbdArgV0;

    /**
     * When set and enabled via SwkbdTextDrawType, controls displayed text grouping (inserts spaces,
     * without affecting output string).
     *
     * @see switchLib.applets.SwkbdTextDrawType
     */
    @:native("textGrouping")
    extern public var textGrouping:RawPointer<UInt32>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Arg struct for version 0x6000B+.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdArgVB")
@:structAccess
extern class SwkbdArgVB {
    /**
     * + @oaram[in] id Player controller, must be <8.
     */
    @:native("arg")
    extern public var arg:SwkbdArgCommon;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x3d1")
    extern public var pad_x3d1:RawPointer<UInt8>;

    /**
     * Same as SwkbdArgV7::textGrouping.
     */
    @:native("textGrouping")
    extern public var textGrouping:RawPointer<UInt32>;

    /**
     * This is SwkbdCustomizedDictionarySet::entries.
     */
    @:native("entries")
    extern public var entries:RawPointer<UInt64>;

    /**
     * This is SwkbdCustomizedDictionarySet::total_entries.
     */
    @:native("total_entries")
    extern public var total_entries:UInt8;

    /**
     * [8.0.0+]
     */
    @:native("unkFlag")
    extern public var unkFlag:UInt8;
    @:native("pad_x4b6")
    extern public var pad_x4b6:RawPointer<UInt8>;

    /**
     * [8.0.0+]
     */
    @:native("trigger")
    extern public var trigger:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x4c4")
    extern public var pad_x4c4:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SwkbdConfig structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdConfig")
@:structAccess
extern class SwkbdConfig {
    /**
     * + @oaram[in] id Player controller, must be <8.
     */
    @:native("arg")
    extern public var arg:SwkbdArgV7;
    @:native("workbuf")
    extern public var workbuf:Pointer<UInt8>;

    /**
     * workbuf_size
     */
    @:native("workbuf_size")
    extern public var workbuf_size:SizeT;

    /**
     * max_dictwords
     */
    @:native("max_dictwords")
    extern public var max_dictwords:Int32;

    /**
     * customizedDictionarySet
     */
    @:native("customizedDictionarySet")
    extern public var customizedDictionarySet:SwkbdCustomizedDictionarySet;

    /**
     * Padding / reserved space.
     */
    @:native("unkFlag")
    extern public var unkFlag:UInt8;

    /**
     * trigger
     */
    @:native("trigger")
    extern public var trigger:UInt8;

    /**
     * version
     */
    @:native("version")
    extern public var version:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Rect
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdRect")
@:structAccess
extern class SwkbdRect {
    /**
     * X
     */
    @:native("x")
    extern public var x:Int16;

    /**
     * Y
     */
    @:native("y")
    extern public var y:Int16;

    /**
     * Width
     */
    @:native("width")
    extern public var width:Int16;

    /**
     * Height
     */
    @:native("height")
    extern public var height:Int16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * InitializeArg for SwkbdInline.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdInitializeArg")
@:structAccess
extern class SwkbdInitializeArg {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * See SwkbdInlineMode. (u8 bool)
     *
     * @see switchLib.applets.SwkbdInlineMode
     */
    @:native("mode")
    extern public var mode:UInt8;

    /**
     * Only set on [5.0.0+].
     */
    @:native("unk_x5")
    extern public var unk_x5:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SwkbdAppearArg structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdAppearArg")
@:structAccess
extern class SwkbdAppearArg {
    /**
     * See SwkbdType.
     *
     * @see switchLib.applets.SwkbdType
     */
    @:native("type")
    extern public var type:Int;

    /**
     * okButtonText
     */
    @:native("okButtonText")
    extern public var okButtonText:RawPointer<UInt16>;
    @:native("leftButtonText")
    extern public var leftButtonText:UInt16;

    /**
     * rightButtonText
     */
    @:native("rightButtonText")
    extern public var rightButtonText:UInt16;

    /**
     * Enables dictionary usage when non-zero (including the system dictionary).
     */
    @:native("dicFlag")
    extern public var dicFlag:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x1b")
    extern public var unk_x1b:UInt8;

    /**
     * See SwkbdKeyDisableBitmask_*.
     */
    @:native("keySetDisableBitmask")
    extern public var keySetDisableBitmask:UInt32;

    /**
     * When non-negative and non-zero, specifies the max string length. When the input is too long,
     * swkbd will stop accepting more input until text is deleted via the B button (Backspace).
     */
    @:native("stringLenMax")
    extern public var stringLenMax:Int32;

    /**
     * When non-negative and non-zero, specifies the min string length. When the input is too short,
     * swkbd will display an icon and disable the ok-button.
     */
    @:native("stringLenMin")
    extern public var stringLenMin:Int32;

    /**
     * Controls whether the Return button is enabled, for newlines input. 0 = disabled, non-zero =
     * enabled.
     */
    @:native("returnButtonFlag")
    extern public var returnButtonFlag:UInt8;

    /**
     * [10.0.0+] When value 1-2, swkbdInlineAppear / swkbdInlineAppearEx will set keytopAsFloating=0
     * and footerScalable=1.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineAppear
     * @see switchLib.applets.Swkbd.swkbdInlineAppearEx
     */
    @:native("unk_x29")
    extern public var unk_x29:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x2a")
    extern public var unk_x2a:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x2b")
    extern public var unk_x2b:UInt8;

    /**
     * Bitmask 0x4: unknown.
     */
    @:native("flags")
    extern public var flags:UInt32;
    @:native("unk_x30")
    extern public var unk_x30:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x31")
    extern public var unk_x31:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SwkbdInlineCalcArg structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdInlineCalcArg")
@:structAccess
extern class SwkbdInlineCalcArg {
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Size of this struct.
     */
    @:native("size")
    extern public var size:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x6")
    extern public var unk_x6:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x7")
    extern public var unk_x7:UInt8;

    /**
     * flags
     */
    @:native("flags")
    extern public var flags:UInt64;

    /**
     * Flags bitmask 0x1.
     */
    @:native("initArg")
    extern public var initArg:SwkbdInitializeArg;

    /**
     * Flags bitmask 0x2.
     */
    @:native("volume")
    extern public var volume:Float;

    /**
     * Flags bitmask 0x10.
     */
    @:native("cursorPos")
    extern public var cursorPos:Int32;
    @:native("appearArg")
    extern public var appearArg:SwkbdAppearArg;

    /**
     * Flags bitmask 0x8.
     */
    @:native("inputText")
    extern public var inputText:RawPointer<UInt16>;

    /**
     * Flags bitmask 0x20.
     */
    @:native("utf8Mode")
    extern public var utf8Mode:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x45d")
    extern public var unk_x45d:UInt8;

    /**
     * Flags bitmask 0x8000. Only available with [5.0.0+].
     */
    @:native("enableBackspace")
    extern public var enableBackspace:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x45f")
    extern public var unk_x45f:RawPointer<UInt8>;

    /**
     * Flags bitmask 0x200.
     */
    @:native("keytopAsFloating")
    extern public var keytopAsFloating:UInt8;

    /**
     * Flags bitmask 0x100.
     */
    @:native("footerScalable")
    extern public var footerScalable:UInt8;

    /**
     * Flags bitmask 0x100.
     */
    @:native("alphaEnabledInInputMode")
    extern public var alphaEnabledInInputMode:UInt8;

    /**
     * Flags bitmask 0x100.
     */
    @:native("inputModeFadeType")
    extern public var inputModeFadeType:UInt8;

    /**
     * Flags bitmask 0x200.
     */
    @:native("disableTouch")
    extern public var disableTouch:UInt8;

    /**
     * Flags bitmask 0x800.
     */
    @:native("disableHardwareKeyboard")
    extern public var disableHardwareKeyboard:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x468")
    extern public var unk_x468:RawPointer<UInt8>;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x46d")
    extern public var unk_x46d:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x46e")
    extern public var unk_x46e:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x46f")
    extern public var unk_x46f:UInt8;

    /**
     * Flags bitmask 0x200.
     */
    @:native("keytopScaleX")
    extern public var keytopScaleX:Float;

    /**
     * Flags bitmask 0x200.
     */
    @:native("keytopScaleY")
    extern public var keytopScaleY:Float;

    /**
     * Flags bitmask 0x200.
     */
    @:native("keytopTranslateX")
    extern public var keytopTranslateX:Float;

    /**
     * Flags bitmask 0x200.
     */
    @:native("keytopTranslateY")
    extern public var keytopTranslateY:Float;

    /**
     * Flags bitmask 0x100.
     */
    @:native("keytopBgAlpha")
    extern public var keytopBgAlpha:Float;

    /**
     * Flags bitmask 0x100.
     */
    @:native("footerBgAlpha")
    extern public var footerBgAlpha:Float;

    /**
     * Flags bitmask 0x200.
     */
    @:native("balloonScale")
    extern public var balloonScale:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x48c")
    extern public var unk_x48c:Float;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x490")
    extern public var unk_x490:RawPointer<UInt8>;

    /**
     * Flags bitmask: enable=0x2000, disable=0x4000. Only available with [5.0.0+].
     */
    @:native("seGroup")
    extern public var seGroup:UInt8;

    /**
     * [6.0.0+] Enables using the trigger field when set.
     */
    @:native("triggerFlag")
    extern public var triggerFlag:UInt8;

    /**
     * [6.0.0+] Trigger
     */
    @:native("trigger")
    extern public var trigger:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x49f")
    extern public var pad_x49f:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Struct data for SwkbdInline Interactive reply storage ChangedString*, at the end following the
 * string.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdChangedStringArg")
@:structAccess
extern class SwkbdChangedStringArg {
    /**
     * String length in characters, without NUL-terminator.
     */
    @:native("stringLen")
    extern public var stringLen:UInt32;

    /**
     * Starting cursorPos for the current dictionary word in the current text string. -1 for none.
     */
    @:native("dicStartCursorPos")
    extern public var dicStartCursorPos:Int32;

    /**
     * Ending cursorPos for the current dictionary word in the current text string. -1 for none.
     */
    @:native("dicEndCursorPos")
    extern public var dicEndCursorPos:Int32;

    /**
     * Cursor position.
     */
    @:native("cursorPos")
    extern public var cursorPos:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Struct data for SwkbdInline Interactive reply storage MovedCursor*, at the end following the
 * string.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdMovedCursorArg")
@:structAccess
extern class SwkbdMovedCursorArg {
    /**
     * String length in characters, without NUL-terminator.
     */
    @:native("stringLen")
    extern public var stringLen:UInt32;

    /**
     * Cursor position.
     */
    @:native("cursorPos")
    extern public var cursorPos:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Struct data for SwkbdInline Interactive reply storage MovedTab*, at the end following the string.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdMovedTabArg")
@:structAccess
extern class SwkbdMovedTabArg {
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
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Struct data for SwkbdInline Interactive reply storage DecidedEnter*, at the end following the
 * string.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdDecidedEnterArg")
@:structAccess
extern class SwkbdDecidedEnterArg {
    /**
     * String length in characters, without NUL-terminator.
     */
    @:native("stringLen")
    extern public var stringLen:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * InlineKeyboard
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdInline")
@:structAccess
extern class SwkbdInline {
    /**
     * version
     */
    @:native("version")
    extern public var version:UInt32;
    @:native("holder")
    extern public var holder:AppletHolder;

    /**
     * calcArg
     */
    @:native("calcArg")
    extern public var calcArg:SwkbdInlineCalcArg;

    /**
     * directionalButtonAssignFlag
     */
    @:native("directionalButtonAssignFlag")
    extern public var directionalButtonAssignFlag:Bool;

    /**
     * state
     */
    @:native("state")
    extern public var state:Int;

    /**
     * dicCustomInitialized
     */
    @:native("dicCustomInitialized")
    extern public var dicCustomInitialized:Bool;

    /**
     * customizedDictionariesInitialized
     */
    @:native("customizedDictionariesInitialized")
    extern public var customizedDictionariesInitialized:Bool;

    /**
     * dicStorage
     */
    @:native("dicStorage")
    extern public var dicStorage:AppletStorage;

    /**
     * wordInfoInitialized
     */
    @:native("wordInfoInitialized")
    extern public var wordInfoInitialized:Bool;

    /**
     * wordInfoStorage
     */
    @:native("wordInfoStorage")
    extern public var wordInfoStorage:AppletStorage;

    /**
     * interactive_tmpbuf
     */
    @:native("interactive_tmpbuf")
    extern public var interactive_tmpbuf:Pointer<UInt8>;

    /**
     * interactive_tmpbuf_size
     */
    @:native("interactive_tmpbuf_size")
    extern public var interactive_tmpbuf_size:SizeT;

    /**
     * interactive_strbuf
     */
    @:native("interactive_strbuf")
    extern public var interactive_strbuf:RawPointer<Char>;

    /**
     * interactive_strbuf_size
     */
    @:native("interactive_strbuf_size")
    extern public var interactive_strbuf_size:SizeT;

    /**
     * finishedInitializeCb
     */
    @:native("finishedInitializeCb")
    extern public var finishedInitializeCb:VoidFn;

    /**
     * decidedCancelCb
     */
    @:native("decidedCancelCb")
    extern public var decidedCancelCb:VoidFn;

    /**
     * changedStringCb
     */
    @:native("changedStringCb")
    extern public var changedStringCb:SwkbdChangedStringCb;

    /**
     * changedStringV2Cb
     */
    @:native("changedStringV2Cb")
    extern public var changedStringV2Cb:SwkbdChangedStringV2Cb;

    /**
     * movedCursorCb
     */
    @:native("movedCursorCb")
    extern public var movedCursorCb:SwkbdMovedCursorCb;

    /**
     * movedCursorV2Cb
     */
    @:native("movedCursorV2Cb")
    extern public var movedCursorV2Cb:SwkbdMovedCursorV2Cb;

    /**
     * movedTabCb
     */
    @:native("movedTabCb")
    extern public var movedTabCb:SwkbdMovedTabCb;

    /**
     * decidedEnterCb
     */
    @:native("decidedEnterCb")
    extern public var decidedEnterCb:SwkbdDecidedEnterCb;

    /**
     * releasedUserWordInfoCb
     */
    @:native("releasedUserWordInfoCb")
    extern public var releasedUserWordInfoCb:VoidFn;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Swkbd {
    /**
     * Creates a SwkbdConfig struct.
     *
     * @param c SwkbdConfig struct.
     * @param max_dictwords Max SwkbdDictWord entries, 0 for none.
     *
     * @see switchLib.applets.SwkbdDictWord
     *
     * @return ResultType
     */
    @:native("swkbdCreate")
    extern public static function swkbdCreate(c:Pointer<SwkbdConfig>, max_dictwords:Int32):ResultType;

    /**
     * Closes a SwkbdConfig struct.
     *
     * @param c SwkbdConfig struct.
     */
    @:native("swkbdClose")
    extern public static function swkbdClose(c:Pointer<SwkbdConfig>):Void;

    /**
     * Clears the args in the SwkbdConfig struct and initializes it with the Default Preset.
     *
     * Do not use this before swkbdCreate.
     *
     * Uses the following: swkbdConfigSetType() with SwkbdType_QWERTY,
     * swkbdConfigSetInitialCursorPos() with value 1, swkbdConfigSetReturnButtonFlag() with value 1,
     * and swkbdConfigSetBlurBackground() with value 1. Pre-5.0.0: swkbdConfigSetTextDrawType() with
     * SwkbdTextDrawType_Box.
     *
     * @param c SwkbdConfig struct.
     *
     * @see switchLib.applets.Swkbd.swkbdCreate
     * @see switchLib.applets.SwkbdType.SwkbdType_QWERTY
     * @see switchLib.applets.SwkbdTextDrawType.SwkbdTextDrawType_Box
     */
    @:native("swkbdConfigMakePresetDefault")
    extern public static function swkbdConfigMakePresetDefault(c:Pointer<SwkbdConfig>):Void;

    /**
     * Clears the args in the SwkbdConfig struct and initializes it with the Password Preset.
     *
     * Do not use this before swkbdCreate.
     *
     * Uses the following: swkbdConfigSetType() with SwkbdType_QWERTY,
     * swkbdConfigSetInitialCursorPos() with value 1, swkbdConfigSetPasswordFlag() with value 1, and
     * swkbdConfigSetBlurBackground() with value 1.
     *
     * @param c SwkbdConfig struct.
     *
     * @see switchLib.applets.Swkbd.swkbdCreate
     * @see switchLib.applets.SwkbdType.SwkbdType_QWERTY
     */
    @:native("swkbdConfigMakePresetPassword")
    extern public static function swkbdConfigMakePresetPassword(c:Pointer<SwkbdConfig>):Void;

    /**
     * Clears the args in the SwkbdConfig struct and initializes it with the UserName Preset.
     *
     * Do not use this before swkbdCreate.
     *
     * Uses the following: swkbdConfigSetType() with SwkbdType_Normal,
     * swkbdConfigSetKeySetDisableBitmask() with SwkbdKeyDisableBitmask_UserName,
     * swkbdConfigSetInitialCursorPos() with value 1, and swkbdConfigSetBlurBackground() with value
     * 1.
     *
     * @param c SwkbdConfig struct.
     *
     * @see switchLib.applets.Swkbd.swkbdCreate
     * @see switchLib.applets.SwkbdType.SwkbdType_Normal
     */
    @:native("swkbdConfigMakePresetUserName")
    extern public static function swkbdConfigMakePresetUserName(c:Pointer<SwkbdConfig>):Void;

    /**
     * Clears the args in the SwkbdConfig struct and initializes it with the DownloadCode Preset.
     *
     * Do not use this before swkbdCreate.
     *
     * Uses the following: swkbdConfigSetType() with SwkbdType_Normal (SwkbdType_QWERTY on
     * [5.0.0+]), swkbdConfigSetKeySetDisableBitmask() with SwkbdKeyDisableBitmask_DownloadCode,
     * swkbdConfigSetInitialCursorPos() with value 1, and swkbdConfigSetBlurBackground() with value
     * 1. [5.0.0+]: swkbdConfigSetStringLenMax() with value 16, swkbdConfigSetStringLenMin() with
     * value 1, and swkbdConfigSetTextDrawType() with SwkbdTextDrawType_DownloadCode. Uses
     * swkbdConfigSetTextGrouping() for [0-2] with: 0x3, 0x7, and 0xb.
     *
     * @param c SwkbdConfig struct.
     *
     * @see switchLib.applets.Swkbd.swkbdCreate
     * @see switchLib.applets.SwkbdType.SwkbdType_Normal
     * @see switchLib.applets.SwkbdType.SwkbdType_QWERTY
     */
    @:native("swkbdConfigMakePresetDownloadCode")
    extern public static function swkbdConfigMakePresetDownloadCode(c:Pointer<SwkbdConfig>):Void;

    /**
     * Sets the Ok button text. The default is "".
     *
     * @param c SwkbdConfig struct.
     * @param str UTF-8 input string.
     */
    @:native("swkbdConfigSetOkButtonText")
    extern public static function swkbdConfigSetOkButtonText(c:Pointer<SwkbdConfig>, str:ConstCharStar):Void;

    /**
     * Sets the LeftOptionalSymbolKey, for SwkbdType_NumPad. The default is "".
     *
     * @param c SwkbdConfig struct.
     * @param str UTF-8 input string.
     *
     * @see switchLib.applets.SwkbdType.SwkbdType_NumPad
     */
    @:native("swkbdConfigSetLeftOptionalSymbolKey")
    extern public static function swkbdConfigSetLeftOptionalSymbolKey(c:Pointer<SwkbdConfig>, str:ConstCharStar):Void;

    /**
     * Sets the RightOptionalSymbolKey, for SwkbdType_NumPad. The default is "".
     *
     * @param c SwkbdConfig struct.
     * @param str UTF-8 input string.
     *
     * @see switchLib.applets.SwkbdType.SwkbdType_NumPad
     */
    @:native("swkbdConfigSetRightOptionalSymbolKey")
    extern public static function swkbdConfigSetRightOptionalSymbolKey(c:Pointer<SwkbdConfig>, str:ConstCharStar):Void;

    /**
     * Sets the Header text. The default is "".
     *
     * See SwkbdArgCommon::stringLenMax.
     *
     * @param c SwkbdConfig struct.
     * @param str UTF-8 input string.
     */
    @:native("swkbdConfigSetHeaderText")
    extern public static function swkbdConfigSetHeaderText(c:Pointer<SwkbdConfig>, str:ConstCharStar):Void;

    /**
     * Sets the Sub text. The default is "".
     *
     * See SwkbdArgCommon::stringLenMax.
     *
     * @param c SwkbdConfig struct.
     * @param str UTF-8 input string.
     */
    @:native("swkbdConfigSetSubText")
    extern public static function swkbdConfigSetSubText(c:Pointer<SwkbdConfig>, str:ConstCharStar):Void;

    /**
     * Sets the Guide text. The default is "".
     *
     * The swkbd applet only displays this when the current displayed cursor position is 0.
     *
     * @param c SwkbdConfig struct.
     * @param str UTF-8 input string.
     */
    @:native("swkbdConfigSetGuideText")
    extern public static function swkbdConfigSetGuideText(c:Pointer<SwkbdConfig>, str:ConstCharStar):Void;

    /**
     * Sets the Initial text. The default is "".
     *
     * @param c SwkbdConfig struct.
     * @param str UTF-8 input string.
     */
    @:native("swkbdConfigSetInitialText")
    extern public static function swkbdConfigSetInitialText(c:Pointer<SwkbdConfig>, str:ConstCharStar):Void;

    /**
     * Sets SwkbdArgCommon::stringLenMax.
     *
     * @param c SwkbdConfig struct.
     * @param pos stringLenMax
     */
    @:native("swkbdConfigSetStringLenMax")
    extern public static function swkbdConfigSetStringLenMax(c:Pointer<SwkbdConfig>, pos:UInt32):Void;

    /**
     * Sets SwkbdArgCommon::stringLenMin.
     *
     * @param c SwkbdConfig struct.
     * @param pos stringLenMin
     */
    @:native("swkbdConfigSetStringLenMin")
    extern public static function swkbdConfigSetStringLenMin(c:Pointer<SwkbdConfig>, pos:UInt32):Void;

    /**
     * Sets SwkbdArgCommon::blurBackground.
     *
     * @param c SwkbdConfig struct.
     * @param blurBackground blurBackground
     */
    @:native("swkbdConfigSetBlurBackground")
    extern public static function swkbdConfigSetBlurBackground(c:Pointer<SwkbdConfig>, blurBackground:UInt8):Void;

    /**
     * Sets the user dictionary.
     *
     * @param c SwkbdConfig struct.
     * @param input Input data.
     * @param entries Total entries in the buffer.
     */
    @:native("swkbdConfigSetDictionary")
    extern public static function swkbdConfigSetDictionary(c:Pointer<SwkbdConfig>, input:ConstPointer<SwkbdDictWord>, entries:Int32):Void;

    /**
     * Sets the CustomizedDictionaries.
     *
     * Only available on [6.0.0+].
     *
     * @param c SwkbdConfig struct.
     * @param dic Input SwkbdCustomizedDictionarySet
     *
     * @see switchLib.applets.SwkbdCustomizedDictionarySet
     *
     * @return ResultType
     */
    @:native("swkbdConfigSetCustomizedDictionaries")
    extern public static function swkbdConfigSetCustomizedDictionaries(c:Pointer<SwkbdConfig>, dic:ConstPointer<SwkbdCustomizedDictionarySet>):ResultType;

    /**
     * Sets the TextCheck callback.
     *
     * @param c SwkbdConfig struct.
     * @param cb SwkbdTextCheckCb callback.
     *
     * @see switchLib.applets.SwkbdTextCheckCb
     */
    @:native("swkbdConfigSetTextCheckCallback")
    extern public static function swkbdConfigSetTextCheckCallback(c:Pointer<SwkbdConfig>, cb:SwkbdTextCheckCb):Void;

    /**
     * Launch swkbd with the specified config. This will return once swkbd is finished running.
     *
     * The string buffer is also used for the buffer passed to the SwkbdTextCheckCb, when it's set.
     * Hence, in that case this buffer should be large enough to handle TextCheck string
     * input/output. The size passed to the callback is the same size passed here, -1.
     *
     * @param c SwkbdConfig struct.
     * @param out_string UTF-8 Output string buffer.
     * @param out_string_size UTF-8 Output string buffer size, including NUL-terminator.
     *
     * @see switchLib.applets.SwkbdTextCheckCb
     *
     * @return ResultType
     */
    @:native("swkbdShow")
    extern public static function swkbdShow(c:Pointer<SwkbdConfig>, out_string:Pointer<Char>, out_string_size:SizeT):ResultType;

    /**
     * Creates a SwkbdInline object. Only available on [2.0.0+].
     *
     * This is essentially an asynchronous version of the regular swkbd.
     *
     * This calls swkbdInlineSetUtf8Mode internally with flag=true.
     *
     * @param s SwkbdInline object.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineSetUtf8Mode
     *
     * @return ResultType
     */
    @:native("swkbdInlineCreate")
    extern public static function swkbdInlineCreate(s:Pointer<SwkbdInline>):ResultType;

    /**
     * Closes a SwkbdInline object. If the applet is running, this will tell the applet to exit,
     * then wait for the applet to exit + applet exit handling.
     *
     * @param s SwkbdInline object.
     *
     * @return ResultType
     */
    @:native("swkbdInlineClose")
    extern public static function swkbdInlineClose(s:Pointer<SwkbdInline>):ResultType;

    /**
     * Does setup for SwkbdInitializeArg and launches the applet with the SwkbdInline object.
     *
     * The initArg is cleared, and on [5.0.0+] unk_x5 is set to 1.
     *
     * @param s SwkbdInline object.
     *
     * @see switchLib.applets.SwkbdInitializeArg
     *
     * @return ResultType
     */
    @:native("swkbdInlineLaunch")
    extern public static function swkbdInlineLaunch(s:Pointer<SwkbdInline>):ResultType;

    /**
     * Same as swkbdInlineLaunch, except mode and unk_x5 for SwkbdInitializeArg are set to the input
     * params.
     *
     * @param s SwkbdInline object.
     * @param mode Value for SwkbdInitializeArg::mode.
     * @param unk_x5 Value for SwkbdInitializeArg::unk_x5.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineLaunch
     * @see switchLib.applets.SwkbdInitializeArg
     *
     * @return ResultType
     */
    @:native("swkbdInlineLaunchForLibraryApplet")
    extern public static function swkbdInlineLaunchForLibraryApplet(s:Pointer<SwkbdInline>, mode:UInt8, unk_x5:UInt8):ResultType;

    /**
     * GetImageMemoryRequirement
     *
     * Wrapper for viGetIndirectLayerImageRequiredMemoryInfo.
     *
     * @param out_size Output size.
     * @param out_alignment Output alignment.
     *
     * @see switchLib.services.Vi.viGetIndirectLayerImageRequiredMemoryInfo
     *
     * @return ResultType
     */
    @:native("swkbdInlineGetImageMemoryRequirement")
    extern public static function swkbdInlineGetImageMemoryRequirement(out_size:Pointer<UInt64>, out_alignment:Pointer<UInt64>):ResultType;

    /**
     * GetImage
     *
     * Only available with ::SwkbdInlineMode_UserDisplay.
     *
     * For width/height, see swkbdInlineGetWindowSize.
     *
     * @param s SwkbdInline object.
     * @param buffer Output RGBA8 image buffer, this must use the alignment from
     * swkbdInlineGetImageMemoryRequirement.
     * @param size Output buffer size, this must match the size from
     * swkbdInlineGetImageMemoryRequirement.
     * @param data_available Whether data is available.
     *
     * @see swkbdInlineGetWindowSize (switch/applets/swkbd.h)
     * @see switchLib.applets.Swkbd.swkbdInlineGetImageMemoryRequirement
     *
     * @return ResultType
     */
    @:native("swkbdInlineGetImage")
    extern public static function swkbdInlineGetImage(s:Pointer<SwkbdInline>, buffer:Pointer<CppVoid>, size:UInt64, data_available:Pointer<Bool>):ResultType;

    /**
     * Gets the image max height, relative to the bottom of the screen.
     *
     * @param s SwkbdInline object.
     *
     * @return Int32
     */
    @:native("swkbdInlineGetMaxHeight")
    extern public static function swkbdInlineGetMaxHeight(s:Pointer<SwkbdInline>):Int32;

    /**
     * Gets the MiniaturizedHeight, relative to the bottom of the screen.
     *
     * @param s SwkbdInline object.
     *
     * @return Int32
     */
    @:native("swkbdInlineGetMiniaturizedHeight")
    extern public static function swkbdInlineGetMiniaturizedHeight(s:Pointer<SwkbdInline>):Int32;

    /**
     * GetTouchRectangles. Returns number of valid Rects: 1 for only keytop, 2 for keytop/footer.
     *
     * @param s SwkbdInline object.
     * @param keytop SwkbdRect for keytop. Optional, can be NULL.
     * @param footer SwkbdRect for footer. Optional, can be NULL.
     *
     * @see switchLib.applets.SwkbdRect
     *
     * @return Int32
     */
    @:native("swkbdInlineGetTouchRectangles")
    extern public static function swkbdInlineGetTouchRectangles(s:Pointer<SwkbdInline>, keytop:Pointer<SwkbdRect>, footer:Pointer<SwkbdRect>):Int32;

    /**
     * Gets whether the input x/y are within the output from swkbdInlineGetTouchRectangles.
     *
     * @param s SwkbdInline object.
     * @param x X
     * @param y Y
     *
     * @see switchLib.applets.Swkbd.swkbdInlineGetTouchRectangles
     *
     * @return Bool
     */
    @:native("swkbdInlineIsUsedTouchPointByKeyboard")
    extern public static function swkbdInlineIsUsedTouchPointByKeyboard(s:Pointer<SwkbdInline>, x:Int32, y:Int32):Bool;

    /**
     * Handles updating SwkbdInline state, this should be called periodically.
     *
     * Handles applet exit if needed, and also sends the SwkbdInlineCalcArg to the applet if needed.
     * Hence, this should be called at some point after writing to SwkbdInlineCalcArg.
     *
     * Handles applet Interactive storage output when needed.
     *
     * @param s SwkbdInline object.
     * @param out_state Optional output SwkbdState.
     *
     * @see switchLib.applets.SwkbdInlineCalcArg
     * @see switchLib.applets.SwkbdState
     *
     * @return ResultType
     */
    @:native("swkbdInlineUpdate")
    extern public static function swkbdInlineUpdate(s:Pointer<SwkbdInline>, out_state:Pointer<SwkbdState>):ResultType;

    /**
     * Sets the FinishedInitialize callback, used by swkbdInlineUpdate. The default is NULL for
     * none.
     *
     * @param s SwkbdInline object.
     * @param cb Callback
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetFinishedInitializeCallback")
    extern public static function swkbdInlineSetFinishedInitializeCallback(s:Pointer<SwkbdInline>, cb:VoidFn):Void;

    /**
     * Sets the DecidedCancel callback, used by swkbdInlineUpdate. The default is NULL for none.
     *
     * @param s SwkbdInline object.
     * @param cb Callback
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetDecidedCancelCallback")
    extern public static function swkbdInlineSetDecidedCancelCallback(s:Pointer<SwkbdInline>, cb:VoidFn):Void;

    /**
     * Sets the ChangedString callback, used by swkbdInlineUpdate. The default is NULL for none.
     *
     * This clears the callback set by swkbdInlineSetChangedStringV2Callback.
     *
     * This should be called after swkbdInlineLaunch / swkbdInlineLaunchForLibraryApplet.
     *
     * @param s SwkbdInline object.
     * @param cb SwkbdChangedStringCb Callback
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.Swkbd.swkbdInlineSetChangedStringV2Callback
     * @see switchLib.applets.Swkbd.swkbdInlineLaunch
     * @see switchLib.applets.Swkbd.swkbdInlineLaunchForLibraryApplet
     * @see switchLib.applets.SwkbdChangedStringCb
     */
    @:native("swkbdInlineSetChangedStringCallback")
    extern public static function swkbdInlineSetChangedStringCallback(s:Pointer<SwkbdInline>, cb:SwkbdChangedStringCb):Void;

    /**
     * Sets the ChangedStringV2 callback, used by swkbdInlineUpdate. The default is NULL for none.
     *
     * Only available with [8.0.0+].
     *
     * This must be called after swkbdInlineLaunch / swkbdInlineLaunchForLibraryApplet.
     *
     * @param s SwkbdInline object.
     * @param cb SwkbdChangedStringV2Cb Callback
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.Swkbd.swkbdInlineLaunch
     * @see switchLib.applets.Swkbd.swkbdInlineLaunchForLibraryApplet
     * @see switchLib.applets.SwkbdChangedStringV2Cb
     */
    @:native("swkbdInlineSetChangedStringV2Callback")
    extern public static function swkbdInlineSetChangedStringV2Callback(s:Pointer<SwkbdInline>, cb:SwkbdChangedStringV2Cb):Void;

    /**
     * Sets the MovedCursor callback, used by swkbdInlineUpdate. The default is NULL for none.
     *
     * This clears the callback set by swkbdInlineSetMovedCursorV2Callback.
     *
     * This should be called after swkbdInlineLaunch / swkbdInlineLaunchForLibraryApplet.
     *
     * @param s SwkbdInline object.
     * @param cb SwkbdMovedCursorCb Callback
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.Swkbd.swkbdInlineSetMovedCursorV2Callback
     * @see switchLib.applets.Swkbd.swkbdInlineLaunch
     * @see switchLib.applets.Swkbd.swkbdInlineLaunchForLibraryApplet
     * @see switchLib.applets.SwkbdMovedCursorCb
     */
    @:native("swkbdInlineSetMovedCursorCallback")
    extern public static function swkbdInlineSetMovedCursorCallback(s:Pointer<SwkbdInline>, cb:SwkbdMovedCursorCb):Void;

    /**
     * Sets the MovedCursorV2 callback, used by swkbdInlineUpdate. The default is NULL for none.
     *
     * Only available with [8.0.0+].
     *
     * This must be called after swkbdInlineLaunch / swkbdInlineLaunchForLibraryApplet.
     *
     * @param s SwkbdInline object.
     * @param cb SwkbdMovedCursorV2Cb Callback
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.Swkbd.swkbdInlineLaunch
     * @see switchLib.applets.Swkbd.swkbdInlineLaunchForLibraryApplet
     * @see switchLib.applets.SwkbdMovedCursorV2Cb
     */
    @:native("swkbdInlineSetMovedCursorV2Callback")
    extern public static function swkbdInlineSetMovedCursorV2Callback(s:Pointer<SwkbdInline>, cb:SwkbdMovedCursorV2Cb):Void;

    /**
     * Sets the MovedTab callback, used by swkbdInlineUpdate. The default is NULL for none.
     *
     * @param s SwkbdInline object.
     * @param cb SwkbdMovedTabCb Callback
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.SwkbdMovedTabCb
     */
    @:native("swkbdInlineSetMovedTabCallback")
    extern public static function swkbdInlineSetMovedTabCallback(s:Pointer<SwkbdInline>, cb:SwkbdMovedTabCb):Void;

    /**
     * Sets the DecidedEnter callback, used by swkbdInlineUpdate. The default is NULL for none.
     *
     * @param s SwkbdInline object.
     * @param cb SwkbdDecidedEnterCb Callback
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.SwkbdDecidedEnterCb
     */
    @:native("swkbdInlineSetDecidedEnterCallback")
    extern public static function swkbdInlineSetDecidedEnterCallback(s:Pointer<SwkbdInline>, cb:SwkbdDecidedEnterCb):Void;

    /**
     * Sets the ReleasedUserWordInfo callback, used by swkbdInlineUpdate. The default is NULL for
     * none.
     *
     * @param s SwkbdInline object.
     * @param cb Callback
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetReleasedUserWordInfoCallback")
    extern public static function swkbdInlineSetReleasedUserWordInfoCallback(s:Pointer<SwkbdInline>, cb:VoidFn):Void;

    /**
     * Appear the kbd and set SwkbdAppearArg.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * Wrapper for swkbdInlineAppearEx, with trigger=0.
     *
     * @param s SwkbdInline object.
     * @param arg Input SwkbdAppearArg.
     *
     * @see switchLib.applets.SwkbdAppearArg
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.Swkbd.swkbdInlineAppearEx
     */
    @:native("swkbdInlineAppear")
    extern public static function swkbdInlineAppear(s:Pointer<SwkbdInline>, arg:ConstPointer<SwkbdAppearArg>):Void;

    /**
     * Appear the kbd and set SwkbdAppearArg.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param arg Input SwkbdAppearArg.
     * @param trigger Trigger, default is 0. Requires [6.0.0+], on eariler versions this will always
     * use value 0 internally.
     *
     * @see switchLib.applets.SwkbdAppearArg
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineAppearEx")
    extern public static function swkbdInlineAppearEx(s:Pointer<SwkbdInline>, arg:ConstPointer<SwkbdAppearArg>, trigger:UInt8):Void;

    /**
     * Disappear the kbd.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineDisappear")
    extern public static function swkbdInlineDisappear(s:Pointer<SwkbdInline>):Void;

    /**
     * Creates a SwkbdAppearArg which can then be passed to swkbdInlineAppear. arg is initialized
     * with the defaults, with type being set to the input type.
     *
     * @param arg Output SwkbdAppearArg.
     * @param type SwkbdType type
     *
     * @see switchLib.applets.SwkbdAppearArg
     * @see switchLib.applets.Swkbd.swkbdInlineAppear
     * @see switchLib.applets.SwkbdType
     */
    @:native("swkbdInlineMakeAppearArg")
    extern public static function swkbdInlineMakeAppearArg(arg:Pointer<SwkbdAppearArg>, type:Int):Void;

    /**
     * Sets okButtonText for the specified SwkbdAppearArg, which was previously initialized with
     * swkbdInlineMakeAppearArg.
     *
     * @param arg SwkbdAppearArg
     * @param str Input UTF-8 string for the Ok button text, this can be empty/NULL to use the
     * default.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineMakeAppearArg
     * @see switchLib.applets.SwkbdAppearArg
     */
    @:native("swkbdInlineAppearArgSetOkButtonText")
    extern public static function swkbdInlineAppearArgSetOkButtonText(arg:Pointer<SwkbdAppearArg>, str:ConstCharStar):Void;

    /**
     * Sets the LeftButtonText, for SwkbdType_NumPad. The default is "". Equivalent to
     * swkbdConfigSetLeftOptionalSymbolKey.
     *
     * @param arg SwkbdAppearArg, previously initialized by swkbdInlineMakeAppearArg.
     * @param str UTF-8 input string.
     *
     * @see switchLib.applets.SwkbdType.SwkbdType_NumPad
     * @see switchLib.applets.Swkbd.swkbdConfigSetLeftOptionalSymbolKey
     * @see switchLib.applets.SwkbdAppearArg
     * @see switchLib.applets.Swkbd.swkbdInlineMakeAppearArg
     */
    @:native("swkbdInlineAppearArgSetLeftButtonText")
    extern public static function swkbdInlineAppearArgSetLeftButtonText(arg:Pointer<SwkbdAppearArg>, str:ConstCharStar):Void;

    /**
     * Sets the RightButtonText, for SwkbdType_NumPad. The default is "". Equivalent to
     * swkbdConfigSetRightOptionalSymbolKey.
     *
     * @param arg SwkbdAppearArg, previously initialized by swkbdInlineMakeAppearArg.
     * @param str UTF-8 input string.
     *
     * @see switchLib.applets.SwkbdType.SwkbdType_NumPad
     * @see switchLib.applets.Swkbd.swkbdConfigSetRightOptionalSymbolKey
     * @see switchLib.applets.SwkbdAppearArg
     * @see switchLib.applets.Swkbd.swkbdInlineMakeAppearArg
     */
    @:native("swkbdInlineAppearArgSetRightButtonText")
    extern public static function swkbdInlineAppearArgSetRightButtonText(arg:Pointer<SwkbdAppearArg>, str:ConstCharStar):Void;

    /**
     * Sets the audio volume.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param volume Volume
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetVolume")
    extern public static function swkbdInlineSetVolume(s:Pointer<SwkbdInline>, volume:Float):Void;

    /**
     * Sets the current input text string. Overrides the entire user input string if the user
     * previously entered any text.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * This will not affect the cursor position, see swkbdInlineSetCursorPos for that.
     *
     * @param s SwkbdInline object.
     * @param str UTF-8 input string.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.Swkbd.swkbdInlineSetCursorPos
     */
    @:native("swkbdInlineSetInputText")
    extern public static function swkbdInlineSetInputText(s:Pointer<SwkbdInline>, str:ConstCharStar):Void;

    /**
     * Sets the cursor character position in the string.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param pos Position
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetCursorPos")
    extern public static function swkbdInlineSetCursorPos(s:Pointer<SwkbdInline>, pos:Int32):Void;

    /**
     * Sets the UserWordInfo.
     *
     * Not available when SwkbdState is above ::SwkbdState_Initialized. Can't be used if this was
     * already used previously.
     *
     * The specified buffer must not be used after this, until swkbdInlineClose is used.
     *
     * swkbdInlineUpdate must be called at some point afterwards.
     *
     * If input==NULL or total_entries==0, this will just call swkbdInlineUnsetUserWordInfo
     * internally.
     *
     * @param s SwkbdInline object.
     * @param input Input data.
     * @param entries Total entries in the buffer.
     *
     * @see switchLib.applets.SwkbdState
     * @see switchLib.applets.Swkbd.swkbdInlineClose
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.Swkbd.swkbdInlineUnsetUserWordInfo
     *
     * @return ResultType
     */
    @:native("swkbdInlineSetUserWordInfo")
    extern public static function swkbdInlineSetUserWordInfo(s:Pointer<SwkbdInline>, input:ConstPointer<SwkbdDictWord>, entries:Int32):ResultType;

    /**
     * Request UnsetUserWordInfo.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * Not available when SwkbdState is above ::SwkbdState_Initialized.
     *
     * @param s SwkbdInline object.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.SwkbdState
     *
     * @return ResultType
     */
    @:native("swkbdInlineUnsetUserWordInfo")
    extern public static function swkbdInlineUnsetUserWordInfo(s:Pointer<SwkbdInline>):ResultType;

    /**
     * Sets the utf8Mode.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * Automatically used internally by swkbdInlineCreate.
     *
     * @param s SwkbdInline object.
     * @param flag Flag
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.Swkbd.swkbdInlineCreate
     */
    @:native("swkbdInlineSetUtf8Mode")
    extern public static function swkbdInlineSetUtf8Mode(s:Pointer<SwkbdInline>, flag:Bool):Void;

    /**
     * Sets the CustomizeDic.
     *
     * Not available when SwkbdState is above ::SwkbdState_Initialized. Can't be used if this or
     * swkbdInlineSetCustomizedDictionaries was already used previously.
     *
     * The specified buffer must not be used after this, until swkbdInlineClose is used. However, it
     * will also become available once swkbdInlineUpdate handles SwkbdReplyType_UnsetCustomizeDic
     * internally.
     *
     * @param s SwkbdInline object.
     * @param buffer 0x1000-byte aligned buffer.
     * @param size 0x1000-byte aligned buffer size.
     * @param info Input SwkbdCustomizeDicInfo
     *
     * @see switchLib.applets.SwkbdState
     * @see switchLib.applets.Swkbd.swkbdInlineSetCustomizedDictionaries
     * @see switchLib.applets.Swkbd.swkbdInlineClose
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.SwkbdCustomizeDicInfo
     *
     * @return ResultType
     */
    @:native("swkbdInlineSetCustomizeDic")
    extern public static function swkbdInlineSetCustomizeDic(s:Pointer<SwkbdInline>, buffer:Pointer<CppVoid>, size:SizeT, info:Pointer<SwkbdCustomizeDicInfo>):ResultType;

    /**
     * Request UnsetCustomizeDic.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * Not available when SwkbdState is above ::SwkbdState_Initialized.
     *
     * @param s SwkbdInline object.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.SwkbdState
     */
    @:native("swkbdInlineUnsetCustomizeDic")
    extern public static function swkbdInlineUnsetCustomizeDic(s:Pointer<SwkbdInline>):Void;

    /**
     * Sets the CustomizedDictionaries.
     *
     * Not available when SwkbdState is above ::SwkbdState_Initialized. Can't be used if this or
     * swkbdInlineSetCustomizeDic was already used previously.
     *
     * The specified buffer in dic must not be used after this, until swkbdInlineClose is used.
     * However, it will also become available once swkbdInlineUpdate handles
     * SwkbdReplyType_UnsetCustomizedDictionaries internally.
     *
     * Only available on [6.0.0+].
     *
     * @param s SwkbdInline object.
     * @param dic Input SwkbdCustomizedDictionarySet
     *
     * @see switchLib.applets.SwkbdState
     * @see switchLib.applets.Swkbd.swkbdInlineSetCustomizeDic
     * @see switchLib.applets.Swkbd.swkbdInlineClose
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.SwkbdCustomizedDictionarySet
     *
     * @return ResultType
     */
    @:native("swkbdInlineSetCustomizedDictionaries")
    extern public static function swkbdInlineSetCustomizedDictionaries(s:Pointer<SwkbdInline>, dic:ConstPointer<SwkbdCustomizedDictionarySet>):ResultType;

    /**
     * Request UnsetCustomizedDictionaries.
     *
     * Not available when SwkbdState is above ::SwkbdState_Initialized.
     *
     * Only available on [6.0.0+].
     *
     * @param s SwkbdInline object.
     *
     * @see switchLib.applets.SwkbdState
     *
     * @return ResultType
     */
    @:native("swkbdInlineUnsetCustomizedDictionaries")
    extern public static function swkbdInlineUnsetCustomizedDictionaries(s:Pointer<SwkbdInline>):ResultType;

    /**
     * Sets InputModeFadeType.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param type Type
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetInputModeFadeType")
    extern public static function swkbdInlineSetInputModeFadeType(s:Pointer<SwkbdInline>, type:UInt8):Void;

    /**
     * Sets AlphaEnabledInInputMode.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param flag Flag
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetAlphaEnabledInInputMode")
    extern public static function swkbdInlineSetAlphaEnabledInInputMode(s:Pointer<SwkbdInline>, flag:Bool):Void;

    /**
     * Sets KeytopBgAlpha.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param alpha Alpha, clamped to range 0.0f..1.0f.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetKeytopBgAlpha")
    extern public static function swkbdInlineSetKeytopBgAlpha(s:Pointer<SwkbdInline>, alpha:Float):Void;

    /**
     * Sets FooterBgAlpha.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param alpha Alpha, clamped to range 0.0f..1.0f.
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetFooterBgAlpha")
    extern public static function swkbdInlineSetFooterBgAlpha(s:Pointer<SwkbdInline>, alpha:Float):Void;

    /**
     * Sets gfx scaling. Configures KeytopScale* and BalloonScale based on the input value.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * The BalloonScale is not updated when SwkbdState is above ::SwkbdState_Initialized.
     *
     * @param s SwkbdInline object.
     * @param scale Scale
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.SwkbdState
     */
    @:native("swkbdInlineSetKeytopScale")
    extern public static function swkbdInlineSetKeytopScale(s:Pointer<SwkbdInline>, scale:Float):Void;

    /**
     * Sets gfx translation for the displayed swkbd image position.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param x X
     * @param y Y
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetKeytopTranslate")
    extern public static function swkbdInlineSetKeytopTranslate(s:Pointer<SwkbdInline>, x:Float, y:Float):Void;

    /**
     * Sets KeytopAsFloating.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * Not available when SwkbdState is above ::SwkbdState_Initialized.
     *
     * @param s SwkbdInline object.
     * @param flag Flag
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     * @see switchLib.applets.SwkbdState
     */
    @:native("swkbdInlineSetKeytopAsFloating")
    extern public static function swkbdInlineSetKeytopAsFloating(s:Pointer<SwkbdInline>, flag:Bool):Void;

    /**
     * Sets FooterScalable.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param flag Flag
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetFooterScalable")
    extern public static function swkbdInlineSetFooterScalable(s:Pointer<SwkbdInline>, flag:Bool):Void;

    /**
     * Sets whether touch is enabled. The default is enabled.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param flag Flag
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetTouchFlag")
    extern public static function swkbdInlineSetTouchFlag(s:Pointer<SwkbdInline>, flag:Bool):Void;

    /**
     * Sets whether Hardware-keyboard is enabled. The default is enabled.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * @param s SwkbdInline object.
     * @param flag Flag
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetHardwareKeyboardFlag")
    extern public static function swkbdInlineSetHardwareKeyboardFlag(s:Pointer<SwkbdInline>, flag:Bool):Void;

    /**
     * Sets whether DirectionalButtonAssign is enabled. The default is disabled.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * Only available on [4.0.0+].
     *
     * @param s SwkbdInline object.
     * @param flag Flag
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetDirectionalButtonAssignFlag")
    extern public static function swkbdInlineSetDirectionalButtonAssignFlag(s:Pointer<SwkbdInline>, flag:Bool):Void;

    /**
     * Sets whether the specified SeGroup (sound effect) is enabled. The default is enabled.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect. If called
     * again with a different seGroup, swkbdInlineUpdate must be called prior to calling this again.
     *
     * Only available on [5.0.0+].
     *
     * @param s SwkbdInline object.
     * @param seGroup SeGroup
     * @param flag Flag
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetSeGroup")
    extern public static function swkbdInlineSetSeGroup(s:Pointer<SwkbdInline>, seGroup:UInt8, flag:Bool):Void;

    /**
     * Sets whether the backspace button is enabled. The default is enabled.
     *
     * swkbdInlineUpdate must be called at some point afterwards for this to take affect.
     *
     * Only available on [5.0.0+].
     *
     * @param s SwkbdInline object.
     * @param flag Flag
     *
     * @see switchLib.applets.Swkbd.swkbdInlineUpdate
     */
    @:native("swkbdInlineSetBackspaceFlag")
    extern public static function swkbdInlineSetBackspaceFlag(s:Pointer<SwkbdInline>, flag:Bool):Void;
}

/**
 * This callback is used by swkbdInlineUpdate when handling ChangedString* replies (text changed by
 * the user or by swkbdInlineSetInputText).
 * str is the UTF-8 string for the current text.
 *
 * @see switchLib.applets.Swkbd.swkbdInlineUpdate
 * @see switchLib.applets.Swkbd.swkbdInlineSetInputText
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdChangedStringCb")
@:structAccess
extern class SwkbdChangedStringCb {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This callback is used by swkbdInlineUpdate when handling ChangedString*V2 replies (text changed
 * by the user or by swkbdInlineSetInputText).
 * str is the UTF-8 string for the current text.
 *
 * @see switchLib.applets.Swkbd.swkbdInlineUpdate
 * @see switchLib.applets.Swkbd.swkbdInlineSetInputText
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdChangedStringV2Cb")
@:structAccess
extern class SwkbdChangedStringV2Cb {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This callback is used by swkbdInlineUpdate when handling DecidedEnter* replies (when the final
 * text was submitted via the button).
 * str is the UTF-8 string for the current text.
 *
 * @see switchLib.applets.Swkbd.swkbdInlineUpdate
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdDecidedEnterCb")
@:structAccess
extern class SwkbdDecidedEnterCb {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This callback is used by swkbdInlineUpdate when handling MovedCursor* replies.
 * str is the UTF-8 string for the current text.
 *
 * @see switchLib.applets.Swkbd.swkbdInlineUpdate
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdMovedCursorCb")
@:structAccess
extern class SwkbdMovedCursorCb {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This callback is used by swkbdInlineUpdate when handling MovedCursor*V2 replies.
 * str is the UTF-8 string for the current text.
 *
 * @see switchLib.applets.Swkbd.swkbdInlineUpdate
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdMovedCursorV2Cb")
@:structAccess
extern class SwkbdMovedCursorV2Cb {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This callback is used by swkbdInlineUpdate when handling MovedTab* replies.
 * str is the UTF-8 string for the current text.
 *
 * @see switchLib.applets.Swkbd.swkbdInlineUpdate
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdMovedTabCb")
@:structAccess
extern class SwkbdMovedTabCb {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * TextCheck callback set by swkbdConfigSetTextCheckCallback, for validating the input string when
 * the swkbd ok-button is pressed. This buffer contains an UTF-8 string. This callback should
 * validate the input string, then return a SwkbdTextCheckResult indicating success/failure. On
 * failure, this function must write an error message to the tmp_string buffer, which will then be
 * displayed by swkbd.
 *
 * @see switchLib.applets.Swkbd.swkbdConfigSetTextCheckCallback
 * @see switchLib.applets.SwkbdTextCheckResult
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdTextCheckCb")
@:structAccess
extern class SwkbdTextCheckCb {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SwkbdCustomizedDictionarySet structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SwkbdCustomizedDictionarySet")
@:structAccess
extern class SwkbdCustomizedDictionarySet {
    /**
     * entries
     */
    @:native("entries")
    extern public var entries:RawPointer<UInt64>;

    /**
     * total_entries
     */
    @:native("total_entries")
    extern public var total_entries:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
