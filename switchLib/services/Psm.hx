// psm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Event;
import switchLib.sf.Service;

/**
 * ChargerType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PsmChargerType")
extern class PsmChargerType {
    /**
     * No charger
     */
    @:native("PsmChargerType_Unconnected")
    extern public static var PsmChargerType_Unconnected(default, never):Int;

    /**
     * Full supported power
     */
    @:native("PsmChargerType_EnoughPower")
    extern public static var PsmChargerType_EnoughPower(default, never):Int;

    /**
     * Lower power supported USB-PD mode
     */
    @:native("PsmChargerType_LowPower")
    extern public static var PsmChargerType_LowPower(default, never):Int;

    /**
     * No common supported USB-PD modes
     */
    @:native("PsmChargerType_NotSupported")
    extern public static var PsmChargerType_NotSupported(default, never):Int;
}

/**
 * Vdd50State
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PsmVdd50State")
extern class PsmVdd50State {
    /**
     * PsmVdd50State Unknown
     */
    @:native("PsmVdd50State_Unknown")
    extern public static var PsmVdd50State_Unknown(default, never):Int;

    /**
     * PsmVdd50State Vdd50AOffVdd50BOff
     */
    @:native("PsmVdd50State_Vdd50AOffVdd50BOff")
    extern public static var PsmVdd50State_Vdd50AOffVdd50BOff(default, never):Int;

    /**
     * PsmVdd50State Vdd50AOnVdd50BOff
     */
    @:native("PsmVdd50State_Vdd50AOnVdd50BOff")
    extern public static var PsmVdd50State_Vdd50AOnVdd50BOff(default, never):Int;

    /**
     * PsmVdd50State Vdd50AOffVdd50BOn
     */
    @:native("PsmVdd50State_Vdd50AOffVdd50BOn")
    extern public static var PsmVdd50State_Vdd50AOffVdd50BOn(default, never):Int;
}

/**
 * BatteryVoltageState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PsmBatteryVoltageState")
extern class PsmBatteryVoltageState {
    /**
     * Power state should transition to shutdown
     */
    @:native("PsmBatteryVoltageState_NeedsShutdown")
    extern public static var PsmBatteryVoltageState_NeedsShutdown(default, never):Int;

    /**
     * Power state should transition to sleep
     */
    @:native("PsmBatteryVoltageState_NeedsSleep")
    extern public static var PsmBatteryVoltageState_NeedsSleep(default, never):Int;

    /**
     * Performance boost modes cannot be entered
     */
    @:native("PsmBatteryVoltageState_NoPerformanceBoost")
    extern public static var PsmBatteryVoltageState_NoPerformanceBoost(default, never):Int;

    /**
     * Everything is normal
     */
    @:native("PsmBatteryVoltageState_Normal")
    extern public static var PsmBatteryVoltageState_Normal(default, never):Int;
}

/**
 * BatteryChargeInfoFieldsOld [1.0.0-16.1.0]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PsmBatteryChargeInfoFieldsOld")
@:structAccess
extern class PsmBatteryChargeInfoFieldsOld {
    /**
     * input_current_limit
     */
    @:native("input_current_limit")
    extern public var input_current_limit:UInt32;

    /**
     * boost_mode_current_limit
     */
    @:native("boost_mode_current_limit")
    extern public var boost_mode_current_limit:UInt32;

    /**
     * fast_charge_current_limit
     */
    @:native("fast_charge_current_limit")
    extern public var fast_charge_current_limit:UInt32;

    /**
     * charge_voltage_limit
     */
    @:native("charge_voltage_limit")
    extern public var charge_voltage_limit:UInt32;

    /**
     * charger_type
     */
    @:native("charger_type")
    extern public var charger_type:Int;

    /**
     * hi_z_mode
     */
    @:native("hi_z_mode")
    extern public var hi_z_mode:UInt8;

    /**
     * battery_charging
     */
    @:native("battery_charging")
    extern public var battery_charging:Bool;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * vdd50_state
     */
    @:native("vdd50_state")
    extern public var vdd50_state:Int;

    /**
     * temperature_celcius
     */
    @:native("temperature_celcius")
    extern public var temperature_celcius:UInt32;

    /**
     * battery_charge_percentage
     */
    @:native("battery_charge_percentage")
    extern public var battery_charge_percentage:UInt32;

    /**
     * battery_charge_milli_voltage
     */
    @:native("battery_charge_milli_voltage")
    extern public var battery_charge_milli_voltage:UInt32;

    /**
     * battery_age_percentage
     */
    @:native("battery_age_percentage")
    extern public var battery_age_percentage:UInt32;

    /**
     * usb_power_role
     */
    @:native("usb_power_role")
    extern public var usb_power_role:UInt32;

    /**
     * usb_charger_type
     */
    @:native("usb_charger_type")
    extern public var usb_charger_type:UInt32;

    /**
     * charger_input_voltage_limit
     */
    @:native("charger_input_voltage_limit")
    extern public var charger_input_voltage_limit:UInt32;

    /**
     * charger_input_current_limit
     */
    @:native("charger_input_current_limit")
    extern public var charger_input_current_limit:UInt32;

    /**
     * fast_battery_charging
     */
    @:native("fast_battery_charging")
    extern public var fast_battery_charging:Bool;
    @:native("controller_power_supply")
    extern public var controller_power_supply:Bool;

    /**
     * otg_request
     */
    @:native("otg_request")
    extern public var otg_request:Bool;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BatteryChargeInfoFields [17.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PsmBatteryChargeInfoFields")
@:structAccess
extern class PsmBatteryChargeInfoFields {
    /**
     * Input (Sink) current limit in mA
     */
    @:native("input_current_limit")
    extern public var input_current_limit:UInt32;

    /**
     * Output (Source/VBUS/OTG) current limit in mA
     */
    @:native("boost_mode_current_limit")
    extern public var boost_mode_current_limit:UInt32;

    /**
     * Battery charging current limit in mA
     */
    @:native("fast_charge_current_limit")
    extern public var fast_charge_current_limit:UInt32;

    /**
     * Battery charging voltage limit in mV
     */
    @:native("charge_voltage_limit")
    extern public var charge_voltage_limit:UInt32;

    /**
     * charger_type
     */
    @:native("charger_type")
    extern public var charger_type:Int;

    /**
     * hi_z_mode
     */
    @:native("hi_z_mode")
    extern public var hi_z_mode:UInt8;

    /**
     * battery_charging
     */
    @:native("battery_charging")
    extern public var battery_charging:Bool;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * Power Delivery Controller State
     */
    @:native("vdd50_state")
    extern public var vdd50_state:Int;

    /**
     * Battery temperature in milli C
     */
    @:native("temperature_celcius")
    extern public var temperature_celcius:UInt32;

    /**
     * Raw battery charged capacity per cent-mille
     */
    @:native("battery_charge_percentage")
    extern public var battery_charge_percentage:UInt32;

    /**
     * Voltage average in mV
     */
    @:native("battery_charge_milli_voltage")
    extern public var battery_charge_milli_voltage:UInt32;

    /**
     * Battery age per cent-mille
     */
    @:native("battery_age_percentage")
    extern public var battery_age_percentage:UInt32;

    /**
     * usb_power_role
     */
    @:native("usb_power_role")
    extern public var usb_power_role:UInt32;

    /**
     * usb_charger_type
     */
    @:native("usb_charger_type")
    extern public var usb_charger_type:UInt32;

    /**
     * Charger and external device voltage limit in mV
     */
    @:native("charger_input_voltage_limit")
    extern public var charger_input_voltage_limit:UInt32;

    /**
     * Charger and external device current limit in mA
     */
    @:native("charger_input_current_limit")
    extern public var charger_input_current_limit:UInt32;

    /**
     * fast_battery_charging
     */
    @:native("fast_battery_charging")
    extern public var fast_battery_charging:Bool;
    @:native("controller_power_supply")
    extern public var controller_power_supply:Bool;

    /**
     * otg_request
     */
    @:native("otg_request")
    extern public var otg_request:Bool;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IPsmSession
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PsmSession")
@:structAccess
extern class PsmSession {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;

    /**
     * autoclear=false
     */
    @:native("StateChangeEvent")
    extern public var StateChangeEvent:Event;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author XorTroll, endrift, and yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Psm {
    /**
     * AcquireControllerPowerSupply
     *
     * @return ResultType
     */
    @:native("psmAcquireControllerPowerSupply")
    extern public static function psmAcquireControllerPowerSupply():ResultType;

    /**
     * Wrapper func which opens a PsmSession and handles event setup.
     *
     * Uses the actual BindStateChangeEvent cmd internally.
     *
     * The event is not signalled on BatteryChargePercentage changes.
     *
     * @param s PsmSession object.
     * @param ChargerType Passed to SetChargerTypeChangeEventEnabled.
     * @param PowerSupply Passed to SetPowerSupplyChangeEventEnabled.
     * @param BatteryVoltage Passed to SetBatteryVoltageStateChangeEventEnabled.
     *
     * @return ResultType
     */
    @:native("psmBindStateChangeEvent")
    extern public static function psmBindStateChangeEvent(s:Pointer<PsmSession>, ChargerType:Bool, PowerSupply:Bool, BatteryVoltage:Bool):ResultType;

    /**
     * DisableBatteryCharging
     *
     * @return ResultType
     */
    @:native("psmDisableBatteryCharging")
    extern public static function psmDisableBatteryCharging():ResultType;

    /**
     * DisableEnoughPowerChargeEmulation
     *
     * @return ResultType
     */
    @:native("psmDisableEnoughPowerChargeEmulation")
    extern public static function psmDisableEnoughPowerChargeEmulation():ResultType;

    /**
     * DisableFastBatteryCharging
     *
     * @return ResultType
     */
    @:native("psmDisableFastBatteryCharging")
    extern public static function psmDisableFastBatteryCharging():ResultType;

    /**
     * EnableBatteryCharging
     *
     * @return ResultType
     */
    @:native("psmEnableBatteryCharging")
    extern public static function psmEnableBatteryCharging():ResultType;

    /**
     * EnableEnoughPowerChargeEmulation
     *
     * @return ResultType
     */
    @:native("psmEnableEnoughPowerChargeEmulation")
    extern public static function psmEnableEnoughPowerChargeEmulation():ResultType;

    /**
     * EnableFastBatteryCharging
     *
     * @return ResultType
     */
    @:native("psmEnableFastBatteryCharging")
    extern public static function psmEnableFastBatteryCharging():ResultType;

    /**
     * Exit psm.
     */
    @:native("psmExit")
    extern public static function psmExit():Void;

    /**
     * GetBatteryAgePercentage
     *
     * @param out Battery age percentage.
     *
     * @return ResultType
     */
    @:native("psmGetBatteryAgePercentage")
    extern public static function psmGetBatteryAgePercentage(out:Pointer<Float>):ResultType;

    /**
     * GetBatteryChargeCalibratedEvent
     *
     * Only available on [3.0.0+].
     *
     * @param out_event Event object.
     * @param autoclear Event autoclear.
     *
     * @return ResultType
     */
    @:native("psmGetBatteryChargeCalibratedEvent")
    extern public static function psmGetBatteryChargeCalibratedEvent(out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * GetBatteryChargeInfoEvent
     *
     * @param out_event Event object.
     * @param autoclear Event autoclear.
     *
     * @return ResultType
     */
    @:native("psmGetBatteryChargeInfoEvent")
    extern public static function psmGetBatteryChargeInfoEvent(out_event:Pointer<Event>, autoclear:Bool):ResultType;

    /**
     * GetBatteryChargeInfoFields
     *
     * @param out_fields PsmBatteryChargeInfoFields
     *
     * @see switchLib.services.PsmBatteryChargeInfoFields
     *
     * @return ResultType
     */
    @:native("psmGetBatteryChargeInfoFields")
    extern public static function psmGetBatteryChargeInfoFields(out_fields:Pointer<PsmBatteryChargeInfoFields>):ResultType;

    /**
     * GetBatteryChargePercentage
     *
     * @param out Battery charge percentage.
     *
     * @return ResultType
     */
    @:native("psmGetBatteryChargePercentage")
    extern public static function psmGetBatteryChargePercentage(out:Pointer<UInt32>):ResultType;

    /**
     * GetBatteryVoltageState
     *
     * @param out PsmBatteryVoltageState
     *
     * @see switchLib.services.PsmBatteryVoltageState
     *
     * @return ResultType
     */
    @:native("psmGetBatteryVoltageState")
    extern public static function psmGetBatteryVoltageState(out:Pointer<PsmBatteryVoltageState>):ResultType;

    /**
     * GetChargerType
     *
     * @param out PsmChargerType
     *
     * @see switchLib.services.PsmChargerType
     *
     * @return ResultType
     */
    @:native("psmGetChargerType")
    extern public static function psmGetChargerType(out:Pointer<PsmChargerType>):ResultType;

    /**
     * GetRawBatteryChargePercentage
     *
     * @param out Raw battery charge percentage.
     *
     * @return ResultType
     */
    @:native("psmGetRawBatteryChargePercentage")
    extern public static function psmGetRawBatteryChargePercentage(out:Pointer<Float>):ResultType;

    /**
     * Gets the Service object for the actual psm service session.
     *
     * @return Pointer<Service>
     */
    @:native("psmGetServiceSession")
    extern public static function psmGetServiceSession():Pointer<Service>;

    /**
     * Initialize psm.
     *
     * @return ResultType
     */
    @:native("psmInitialize")
    extern public static function psmInitialize():ResultType;

    /**
     * IsBatteryChargingEnabled
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("psmIsBatteryChargingEnabled")
    extern public static function psmIsBatteryChargingEnabled(out:Pointer<Bool>):ResultType;

    /**
     * IsEnoughPowerSupplied
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("psmIsEnoughPowerSupplied")
    extern public static function psmIsEnoughPowerSupplied(out:Pointer<Bool>):ResultType;

    /**
     * ReleaseControllerPowerSupply
     *
     * @return ResultType
     */
    @:native("psmReleaseControllerPowerSupply")
    extern public static function psmReleaseControllerPowerSupply():ResultType;

    /**
     * Cleanup version of psmBindStateChangeEvent. Must be called by the user once the PsmSession is
     * done being used.
     *
     * @param s
     *
     * @see switchLib.services.Psm.psmBindStateChangeEvent
     *
     * @return ResultType
     */
    @:native("psmUnbindStateChangeEvent")
    extern public static function psmUnbindStateChangeEvent(s:Pointer<PsmSession>):ResultType;

    /**
     * Wait on the Event setup by psmBindStateChangeEvent.
     *
     * @param s
     * @param timeout
     *
     * @see switchLib.services.Psm.psmBindStateChangeEvent
     *
     * @return ResultType
     */
    @:native("psmWaitStateChangeEvent")
    extern public static function psmWaitStateChangeEvent(s:Pointer<PsmSession>, timeout:UInt64):ResultType;
}
