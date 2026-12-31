// lbl.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * @author SciresM, exelix
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LblBacklightSwitchStatus")
@:structAccess
extern class LblBacklightSwitchStatus {
    @:native("LblBacklightSwitchStatus_Disabled") 
    public static var LblBacklightSwitchStatus_Disabled:Any;
    @:native("LblBacklightSwitchStatus_Enabled") 
    public static var LblBacklightSwitchStatus_Enabled:Any;
    @:native("LblBacklightSwitchStatus_Enabling")  
    public static var LblBacklightSwitchStatus_Enabling:Any;
    @:native("LblBacklightSwitchStatus_Disabling") 
    public static var LblBacklightSwitchStatus_Disabling:Any;
}

/**
 * Lbl structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
extern class Lbl {
    /**
     * Initialize lbl.
     *
     * @return ResultType
     */
    @:native("lblInitialize")
    extern public static function lblInitialize():ResultType;

    /**
     * Exit lbl.
     */
    @:native("lblExit")
    extern public static function lblExit():Void;

    /**
     * @return ResultType
     */
    @:native("lblSaveCurrentSetting")
    extern public static function lblSaveCurrentSetting():ResultType;

    /**
     * @return ResultType
     */
    @:native("lblLoadCurrentSetting")
    extern public static function lblLoadCurrentSetting():ResultType;

    /**
     * The brightness goes from 0 to 1.0.
     *
     * @param brightness
     *
     * @return ResultType
     */
    @:native("lblSetCurrentBrightnessSetting")
    extern public static function lblSetCurrentBrightnessSetting(brightness:Float32):ResultType;

    /**
     * @param out_value
     *
     * @return ResultType
     */
    @:native("lblGetCurrentBrightnessSetting")
    extern public static function lblGetCurrentBrightnessSetting(out_value:Pointer<Float32>):ResultType;

    /**
     * @return ResultType
     */
    @:native("lblApplyCurrentBrightnessSettingToBacklight")
    extern public static function lblApplyCurrentBrightnessSettingToBacklight():ResultType;

    /**
     * @param out_value
     *
     * @return ResultType
     */
    @:native("lblGetBrightnessSettingAppliedToBacklight")
    extern public static function lblGetBrightnessSettingAppliedToBacklight(out_value:Pointer<Float32>):ResultType;

    /**
     * @param fade_time
     *
     * @return ResultType
     */
    @:native("lblSwitchBacklightOn")
    extern public static function lblSwitchBacklightOn(fade_time:UInt64):ResultType;

    /**
     * @param fade_time
     *
     * @return ResultType
     */
    @:native("lblSwitchBacklightOff")
    extern public static function lblSwitchBacklightOff(fade_time:UInt64):ResultType;

    /**
     * @param out_value
     *
     * @return ResultType
     */
    @:native("lblGetBacklightSwitchStatus")
    extern public static function lblGetBacklightSwitchStatus(out_value:Pointer<LblBacklightSwitchStatus>):ResultType;

    /**
     * @return ResultType
     */
    @:native("lblEnableDimming")
    extern public static function lblEnableDimming():ResultType;

    /**
     * @return ResultType
     */
    @:native("lblDisableDimming")
    extern public static function lblDisableDimming():ResultType;

    /**
     * @param out_value
     *
     * @return ResultType
     */
    @:native("lblIsDimmingEnabled")
    extern public static function lblIsDimmingEnabled(out_value:Pointer<Bool>):ResultType;

    /**
     * Used internally by appletGetAmbientLightSensorValue and appletGetCurrentIlluminanceEx.
     *
     * @param over_limit
     * @param lux
     *
     * @see appletGetAmbientLightSensorValue (switch/services/lbl.h)
     * @see switchLib.services.Applet.appletGetCurrentIlluminanceEx
     *
     * @return ResultType
     */
    @:native("lblGetAmbientLightSensorValue")
    extern public static function lblGetAmbientLightSensorValue(over_limit:Pointer<Bool>, lux:Pointer<Float32>):ResultType;

    /**
     * Only available on [3.0.0+].
     *
     * Used internally by appletIsIlluminanceAvailable.
     *
     * @param out_value
     *
     * @see switchLib.services.Applet.appletIsIlluminanceAvailable
     *
     * @return ResultType
     */
    @:native("lblIsAmbientLightSensorAvailable")
    extern public static function lblIsAmbientLightSensorAvailable(out_value:Pointer<Bool>):ResultType;

    /**
     * @return ResultType
     */
    @:native("lblEnableAutoBrightnessControl")
    extern public static function lblEnableAutoBrightnessControl():ResultType;

    /**
     * @return ResultType
     */
    @:native("lblDisableAutoBrightnessControl")
    extern public static function lblDisableAutoBrightnessControl():ResultType;

    /**
     * @param out_value
     *
     * @return ResultType
     */
    @:native("lblIsAutoBrightnessControlEnabled")
    extern public static function lblIsAutoBrightnessControlEnabled(out_value:Pointer<Bool>):ResultType;

    /**
     * @param value
     *
     * @return ResultType
     */
    @:native("lblSetAmbientLightSensorValue")
    extern public static function lblSetAmbientLightSensorValue(value:Float):ResultType;

    /**
     * Only available on [3.0.0+].
     *
     * @param brightness
     *
     * @return ResultType
     */
    @:native("lblSetCurrentBrightnessSettingForVrMode")
    extern public static function lblSetCurrentBrightnessSettingForVrMode(brightness:Float32):ResultType;

    /**
     * Only available on [3.0.0+].
     *
     * @param out_value
     *
     * @return ResultType
     */
    @:native("lblGetCurrentBrightnessSettingForVrMode")
    extern public static function lblGetCurrentBrightnessSettingForVrMode(out_value:Pointer<Float32>):ResultType;

    /**
     * Only available on [3.0.0+].
     *
     * Used internally by appletSetVrModeEnabled.
     *
     * @see switchLib.services.Applet.appletSetVrModeEnabled
     *
     * @return ResultType
     */
    @:native("lblEnableVrMode")
    extern public static function lblEnableVrMode():ResultType;

    /**
     * Only available on [3.0.0+].
     *
     * Used internally by appletSetVrModeEnabled.
     *
     * @see switchLib.services.Applet.appletSetVrModeEnabled
     *
     * @return ResultType
     */
    @:native("lblDisableVrMode")
    extern public static function lblDisableVrMode():ResultType;

    /**
     * Only available on [3.0.0+].
     *
     * Used internally by appletIsVrModeEnabled.
     *
     * @param out_value
     *
     * @see switchLib.services.Applet.appletIsVrModeEnabled
     *
     * @return ResultType
     */
    @:native("lblIsVrModeEnabled")
    extern public static function lblIsVrModeEnabled(out_value:Pointer<Bool>):ResultType;

    /**
     * Gets the Service object for the actual lbl service session.
     *
     * @return Pointer<Service>
     */
@:native("lblGetServiceSession")
    extern public static function lblGetServiceSession():Pointer<Service>;
}
