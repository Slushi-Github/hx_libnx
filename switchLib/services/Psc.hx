// psc.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.kernel.Event;

/**
 * PscPmState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PscPmState")
extern class PscPmState {
    /**
     * Everything is awake.
     */
    @:native("PscPmState_Awake")
    extern public static var PscPmState_Awake(default, never):Int;

    /**
     * Preparing to transition to awake.
     */
    @:native("PscPmState_ReadyAwaken")
    extern public static var PscPmState_ReadyAwaken(default, never):Int;

    /**
     * Preparing to transition to sleep.
     */
    @:native("PscPmState_ReadySleep")
    extern public static var PscPmState_ReadySleep(default, never):Int;

    /**
     * Critical services are ready to sleep.
     */
    @:native("PscPmState_ReadySleepCritical")
    extern public static var PscPmState_ReadySleepCritical(default, never):Int;

    /**
     * Critical services are ready to wake up.
     */
    @:native("PscPmState_ReadyAwakenCritical")
    extern public static var PscPmState_ReadyAwakenCritical(default, never):Int;

    /**
     * Preparing to transition to shutdown.
     */
    @:native("PscPmState_ReadyShutdown")
    extern public static var PscPmState_ReadyShutdown(default, never):Int;
}

/**
 * PscPmModuleId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PscPmModuleId")
extern class PscPmModuleId {
    /**
     * Usb
     */
    @:native("PscPmModuleId_Usb")
    extern public static var PscPmModuleId_Usb(default, never):Int;

    /**
     * Ethernet
     */
    @:native("PscPmModuleId_Ethernet")
    extern public static var PscPmModuleId_Ethernet(default, never):Int;

    /**
     * Fgm
     */
    @:native("PscPmModuleId_Fgm")
    extern public static var PscPmModuleId_Fgm(default, never):Int;

    /**
     * PcvClock
     */
    @:native("PscPmModuleId_PcvClock")
    extern public static var PscPmModuleId_PcvClock(default, never):Int;

    /**
     * PcvVoltage
     */
    @:native("PscPmModuleId_PcvVoltage")
    extern public static var PscPmModuleId_PcvVoltage(default, never):Int;

    /**
     * Gpio
     */
    @:native("PscPmModuleId_Gpio")
    extern public static var PscPmModuleId_Gpio(default, never):Int;

    /**
     * Pinmux
     */
    @:native("PscPmModuleId_Pinmux")
    extern public static var PscPmModuleId_Pinmux(default, never):Int;

    /**
     * Uart
     */
    @:native("PscPmModuleId_Uart")
    extern public static var PscPmModuleId_Uart(default, never):Int;

    /**
     * I2c
     */
    @:native("PscPmModuleId_I2c")
    extern public static var PscPmModuleId_I2c(default, never):Int;

    /**
     * I2cPcv
     */
    @:native("PscPmModuleId_I2cPcv")
    extern public static var PscPmModuleId_I2cPcv(default, never):Int;

    /**
     * Spi
     */
    @:native("PscPmModuleId_Spi")
    extern public static var PscPmModuleId_Spi(default, never):Int;

    /**
     * Pwm
     */
    @:native("PscPmModuleId_Pwm")
    extern public static var PscPmModuleId_Pwm(default, never):Int;

    /**
     * Psm
     */
    @:native("PscPmModuleId_Psm")
    extern public static var PscPmModuleId_Psm(default, never):Int;

    /**
     * Tc
     */
    @:native("PscPmModuleId_Tc")
    extern public static var PscPmModuleId_Tc(default, never):Int;

    /**
     * Omm
     */
    @:native("PscPmModuleId_Omm")
    extern public static var PscPmModuleId_Omm(default, never):Int;

    /**
     * Pcie
     */
    @:native("PscPmModuleId_Pcie")
    extern public static var PscPmModuleId_Pcie(default, never):Int;

    /**
     * Lbl
     */
    @:native("PscPmModuleId_Lbl")
    extern public static var PscPmModuleId_Lbl(default, never):Int;

    /**
     * Display
     */
    @:native("PscPmModuleId_Display")
    extern public static var PscPmModuleId_Display(default, never):Int;

    /**
     * Hid
     */
    @:native("PscPmModuleId_Hid")
    extern public static var PscPmModuleId_Hid(default, never):Int;

    /**
     * WlanSockets
     */
    @:native("PscPmModuleId_WlanSockets")
    extern public static var PscPmModuleId_WlanSockets(default, never):Int;

    /**
     * Fs
     */
    @:native("PscPmModuleId_Fs")
    extern public static var PscPmModuleId_Fs(default, never):Int;

    /**
     * Audio
     */
    @:native("PscPmModuleId_Audio")
    extern public static var PscPmModuleId_Audio(default, never):Int;

    /**
     * TmaHostIo
     */
    @:native("PscPmModuleId_TmaHostIo")
    extern public static var PscPmModuleId_TmaHostIo(default, never):Int;

    /**
     * Bluetooth
     */
    @:native("PscPmModuleId_Bluetooth")
    extern public static var PscPmModuleId_Bluetooth(default, never):Int;

    /**
     * Bpc
     */
    @:native("PscPmModuleId_Bpc")
    extern public static var PscPmModuleId_Bpc(default, never):Int;

    /**
     * Fan
     */
    @:native("PscPmModuleId_Fan")
    extern public static var PscPmModuleId_Fan(default, never):Int;

    /**
     * Pcm
     */
    @:native("PscPmModuleId_Pcm")
    extern public static var PscPmModuleId_Pcm(default, never):Int;
    @:native("PscPmModuleId_Nfc")
    extern public static var PscPmModuleId_Nfc(default, never):Int;

    /**
     * Apm
     */
    @:native("PscPmModuleId_Apm")
    extern public static var PscPmModuleId_Apm(default, never):Int;

    /**
     * Btm
     */
    @:native("PscPmModuleId_Btm")
    extern public static var PscPmModuleId_Btm(default, never):Int;

    /**
     * Nifm
     */
    @:native("PscPmModuleId_Nifm")
    extern public static var PscPmModuleId_Nifm(default, never):Int;

    /**
     * GpioLow
     */
    @:native("PscPmModuleId_GpioLow")
    extern public static var PscPmModuleId_GpioLow(default, never):Int;

    /**
     * Npns
     */
    @:native("PscPmModuleId_Npns")
    extern public static var PscPmModuleId_Npns(default, never):Int;

    /**
     * Lm
     */
    @:native("PscPmModuleId_Lm")
    extern public static var PscPmModuleId_Lm(default, never):Int;

    /**
     * Bcat
     */
    @:native("PscPmModuleId_Bcat")
    extern public static var PscPmModuleId_Bcat(default, never):Int;

    /**
     * Time
     */
    @:native("PscPmModuleId_Time")
    extern public static var PscPmModuleId_Time(default, never):Int;

    /**
     * Pctl
     */
    @:native("PscPmModuleId_Pctl")
    extern public static var PscPmModuleId_Pctl(default, never):Int;

    /**
     * Erpt
     */
    @:native("PscPmModuleId_Erpt")
    extern public static var PscPmModuleId_Erpt(default, never):Int;
    @:native("PscPmModuleId_Eupld")
    extern public static var PscPmModuleId_Eupld(default, never):Int;

    /**
     * Friends
     */
    @:native("PscPmModuleId_Friends")
    extern public static var PscPmModuleId_Friends(default, never):Int;

    /**
     * Bgtc
     */
    @:native("PscPmModuleId_Bgtc")
    extern public static var PscPmModuleId_Bgtc(default, never):Int;

    /**
     * Account
     */
    @:native("PscPmModuleId_Account")
    extern public static var PscPmModuleId_Account(default, never):Int;

    /**
     * Sasbus
     */
    @:native("PscPmModuleId_Sasbus")
    extern public static var PscPmModuleId_Sasbus(default, never):Int;

    /**
     * Ntc
     */
    @:native("PscPmModuleId_Ntc")
    extern public static var PscPmModuleId_Ntc(default, never):Int;

    /**
     * Idle
     */
    @:native("PscPmModuleId_Idle")
    extern public static var PscPmModuleId_Idle(default, never):Int;

    /**
     * Tcap
     */
    @:native("PscPmModuleId_Tcap")
    extern public static var PscPmModuleId_Tcap(default, never):Int;

    /**
     * PsmLow
     */
    @:native("PscPmModuleId_PsmLow")
    extern public static var PscPmModuleId_PsmLow(default, never):Int;

    /**
     * Ndd
     */
    @:native("PscPmModuleId_Ndd")
    extern public static var PscPmModuleId_Ndd(default, never):Int;

    /**
     * Olsc
     */
    @:native("PscPmModuleId_Olsc")
    extern public static var PscPmModuleId_Olsc(default, never):Int;

    /**
     * Ns
     */
    @:native("PscPmModuleId_Ns")
    extern public static var PscPmModuleId_Ns(default, never):Int;

    /**
     * Nvservices
     */
    @:native("PscPmModuleId_Nvservices")
    extern public static var PscPmModuleId_Nvservices(default, never):Int;

    /**
     * Spsm
     */
    @:native("PscPmModuleId_Spsm")
    extern public static var PscPmModuleId_Spsm(default, never):Int;
}

/**
 * PscPmModule structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PscPmModule")
@:structAccess
extern class PscPmModule {
    /**
     * event
     */
    @:native("event")
    extern public var event:Event;

    /**
     * srv
     */
    @:native("srv")
    extern public var srv:Service;

    /**
     * module_id
     */
    @:native("module_id")
    extern public var module_id:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Psc {
    /**
     * @param module
     * @param state
     *
     * @return ResultType
     */
    @:native("pscPmModuleAcknowledge")
    extern public static function pscPmModuleAcknowledge(module:Pointer<PscPmModule>, state:Int):ResultType;

    /**
     * @param module
     */
    @:native("pscPmModuleClose")
    extern public static function pscPmModuleClose(module:Pointer<PscPmModule>):Void;

    /**
     * @param module
     *
     * @return ResultType
     */
    @:native("pscPmModuleFinalize")
    extern public static function pscPmModuleFinalize(module:Pointer<PscPmModule>):ResultType;

    /**
     * @param module
     * @param out_state
     * @param out_flags
     *
     * @return ResultType
     */
    @:native("pscPmModuleGetRequest")
    extern public static function pscPmModuleGetRequest(module:Pointer<PscPmModule>, out_state:Pointer<PscPmState>, out_flags:Pointer<UInt32>):ResultType;

    /**
     * Exit psc:m.
     */
    @:native("pscmExit")
    extern public static function pscmExit():Void;

    /**
     * @param out
     * @param module_id
     * @param dependencies
     * @param dependency_count
     * @param autoclear
     *
     * @return ResultType
     */
    @:native("pscmGetPmModule")
    extern public static function pscmGetPmModule(out:Pointer<PscPmModule>, module_id:Int, dependencies:ConstPointer<UInt32>, dependency_count:SizeT, autoclear:Bool):ResultType;

    /**
     * Gets the Service object for the actual psc:m service session.
     *
     * @return Pointer<Service>
     */
    @:native("pscmGetServiceSession")
    extern public static function pscmGetServiceSession():Pointer<Service>;

    /**
     * Initialize psc:m.
     *
     * @return ResultType
     */
    @:native("pscmInitialize")
    extern public static function pscmInitialize():ResultType;
}
