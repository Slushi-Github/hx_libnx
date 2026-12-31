// pctlauth.h

package switchLib.applets;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Input arg storage for the applet.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PctlAuthArg")
@:structAccess
extern class PctlAuthArg {
    /**
     * Always set to 0 by the user-process.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * PctlAuthType
     *
     * @see switchLib.applets.PctlAuthType
     */
    @:native("type")
    extern public var type:Int;

    /**
     * Arg0
     */
    @:native("arg0")
    extern public var arg0:UInt8;

    /**
     * Arg1
     */
    @:native("arg1")
    extern public var arg1:UInt8;

    /**
     * Arg2
     */
    @:native("arg2")
    extern public var arg2:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Type values for PctlAuthArg::type.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PctlAuthType")
extern class PctlAuthType {
    /**
     * ShowParentalAuthentication
     */
    @:native("PctlAuthType_Show")
    extern public static var PctlAuthType_Show(default, never):Int;

    /**
     * RegisterParentalPasscode
     */
    @:native("PctlAuthType_RegisterPasscode")
    extern public static var PctlAuthType_RegisterPasscode(default, never):Int;

    /**
     * ChangeParentalPasscode
     */
    @:native("PctlAuthType_ChangePasscode")
    extern public static var PctlAuthType_ChangePasscode(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Pctlauth {
    /**
     * Launches the applet.
     *
     * Should not be used if a PIN is not already registered. See pctlIsRestrictionEnabled.
     *
     * @param flag Input flag. false = temporarily disable Parental Controls. true = validate the
     * input PIN.
     *
     * @see switchLib.services.Pctl.pctlIsRestrictionEnabled
     *
     * @return ResultType
     */
    @:native("pctlauthShow")
    extern public static function pctlauthShow(flag:Bool):ResultType;

    /**
     * Launches the applet. Only available with [4.0.0+].
     *
     * @param arg0 Value for PctlAuthArg.arg0.
     * @param arg1 Value for PctlAuthArg.arg1.
     * @param arg2 Value for PctlAuthArg.arg2.
     *
     * @return ResultType
     */
    @:native("pctlauthShowEx")
    extern public static function pctlauthShowEx(arg0:UInt8, arg1:UInt8, arg2:UInt8):ResultType;

    /**
     * Just calls: pctlauthShowEx(1, 0, 1). Launches the applet for checking the PIN, used when
     * changing system-settings.
     *
     * Should not be used if a PIN is not already registered. See pctlIsRestrictionEnabled.
     *
     * @see switchLib.services.Pctl.pctlIsRestrictionEnabled
     *
     * @return ResultType
     */
    @:native("pctlauthShowForConfiguration")
    extern public static function pctlauthShowForConfiguration():ResultType;

    /**
     * Launches the applet for registering the Parental Controls PIN.
     *
     * @return ResultType
     */
    @:native("pctlauthRegisterPasscode")
    extern public static function pctlauthRegisterPasscode():ResultType;

    /**
     * Launches the applet for changing the Parental Controls PIN.
     *
     * Should not be used if a PIN is not already registered. See pctlIsRestrictionEnabled.
     *
     * @see switchLib.services.Pctl.pctlIsRestrictionEnabled
     *
     * @return ResultType
     */
    @:native("pctlauthChangePasscode")
    extern public static function pctlauthChangePasscode():ResultType;
}
