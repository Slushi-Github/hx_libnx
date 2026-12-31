// gpio.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * GpioPadName structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GpioPadName")
extern class GpioPadName {
    /**
     * GpioPadName AudioCodec
     */
    @:native("GpioPadName_AudioCodec")
    extern public static var GpioPadName_AudioCodec(default, never):Int;

    /**
     * GpioPadName ButtonVolUp
     */
    @:native("GpioPadName_ButtonVolUp")
    extern public static var GpioPadName_ButtonVolUp(default, never):Int;

    /**
     * GpioPadName ButtonVolDown
     */
    @:native("GpioPadName_ButtonVolDown")
    extern public static var GpioPadName_ButtonVolDown(default, never):Int;

    /**
     * GpioPadName SdCd
     */
    @:native("GpioPadName_SdCd")
    extern public static var GpioPadName_SdCd(default, never):Int;
}

/**
 * GpioDirection structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GpioDirection")
extern class GpioDirection {
    /**
     * GpioDirection Input
     */
    @:native("GpioDirection_Input")
    extern public static var GpioDirection_Input(default, never):Int;

    /**
     * GpioDirection Output
     */
    @:native("GpioDirection_Output")
    extern public static var GpioDirection_Output(default, never):Int;
}

/**
 * GpioValue structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GpioValue")
extern class GpioValue {
    /**
     * GpioValue Low
     */
    @:native("GpioValue_Low")
    extern public static var GpioValue_Low(default, never):Int;

    /**
     * GpioValue High
     */
    @:native("GpioValue_High")
    extern public static var GpioValue_High(default, never):Int;
}

/**
 * GpioInterruptMode structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GpioInterruptMode")
extern class GpioInterruptMode {
    /**
     * GpioInterruptMode LowLevel
     */
    @:native("GpioInterruptMode_LowLevel")
    extern public static var GpioInterruptMode_LowLevel(default, never):Int;

    /**
     * GpioInterruptMode HighLevel
     */
    @:native("GpioInterruptMode_HighLevel")
    extern public static var GpioInterruptMode_HighLevel(default, never):Int;

    /**
     * GpioInterruptMode RisingEdge
     */
    @:native("GpioInterruptMode_RisingEdge")
    extern public static var GpioInterruptMode_RisingEdge(default, never):Int;

    /**
     * GpioInterruptMode FallingEdge
     */
    @:native("GpioInterruptMode_FallingEdge")
    extern public static var GpioInterruptMode_FallingEdge(default, never):Int;

    /**
     * GpioInterruptMode AnyEdge
     */
    @:native("GpioInterruptMode_AnyEdge")
    extern public static var GpioInterruptMode_AnyEdge(default, never):Int;
}

/**
 * GpioInterruptStatus structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GpioInterruptStatus")
extern class GpioInterruptStatus {
    /**
     * GpioInterruptStatus Inactive
     */
    @:native("GpioInterruptStatus_Inactive")
    extern public static var GpioInterruptStatus_Inactive(default, never):Int;

    /**
     * GpioInterruptStatus Active
     */
    @:native("GpioInterruptStatus_Active")
    extern public static var GpioInterruptStatus_Active(default, never):Int;
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Gpio {
    /**
     * Initialize gpio.
     *
     * @return ResultType
     */
    @:native("gpioInitialize")
    extern public static function gpioInitialize():ResultType;

    /**
     * Exit gpio.
     */
    @:native("gpioExit")
    extern public static function gpioExit():Void;

    /**
     * Gets the Service object for the actual gpio service session.
     *
     * @return Pointer<Service>
     */
    @:native("gpioGetServiceSession")
    extern public static function gpioGetServiceSession():Pointer<Service>;

    /**
     * @param out
     * @param name
     *
     * @return ResultType
     */
    @:native("gpioOpenSession")
    extern public static function gpioOpenSession(out:Pointer<GpioPadSession>, name:Int):ResultType;

    /**
     * @param out
     * @param device_code
     * @param access_mode
     *
     * @return ResultType
     */
    @:native("gpioOpenSession2")
    extern public static function gpioOpenSession2(out:Pointer<GpioPadSession>, device_code:UInt32, access_mode:UInt32):ResultType;

    /**
     * @param out
     * @param name
     *
     * @return ResultType
     */
    @:native("gpioIsWakeEventActive")
    extern public static function gpioIsWakeEventActive(out:Pointer<Bool>, name:Int):ResultType;

    /**
     * @param out
     * @param device_code
     *
     * @return ResultType
     */
    @:native("gpioIsWakeEventActive2")
    extern public static function gpioIsWakeEventActive2(out:Pointer<Bool>, device_code:UInt32):ResultType;

    /**
     * @param p
     * @param dir
     *
     * @return ResultType
     */
    @:native("gpioPadSetDirection")
    extern public static function gpioPadSetDirection(p:Pointer<GpioPadSession>, dir:Int):ResultType;

    /**
     * @param p
     * @param out
     *
     * @return ResultType
     */
    @:native("gpioPadGetDirection")
    extern public static function gpioPadGetDirection(p:Pointer<GpioPadSession>, out:Pointer<GpioDirection>):ResultType;

    /**
     * @param p
     * @param mode
     *
     * @return ResultType
     */
    @:native("gpioPadSetInterruptMode")
    extern public static function gpioPadSetInterruptMode(p:Pointer<GpioPadSession>, mode:Int):ResultType;

    /**
     * @param p
     * @param out
     *
     * @return ResultType
     */
    @:native("gpioPadGetInterruptMode")
    extern public static function gpioPadGetInterruptMode(p:Pointer<GpioPadSession>, out:Pointer<GpioInterruptMode>):ResultType;

    /**
     * @param p
     * @param en
     *
     * @return ResultType
     */
    @:native("gpioPadSetInterruptEnable")
    extern public static function gpioPadSetInterruptEnable(p:Pointer<GpioPadSession>, en:Bool):ResultType;

    /**
     * @param p
     * @param out
     *
     * @return ResultType
     */
    @:native("gpioPadGetInterruptEnable")
    extern public static function gpioPadGetInterruptEnable(p:Pointer<GpioPadSession>, out:Pointer<Bool>):ResultType;

    /**
     * @param p
     * @param out
     *
     * @return ResultType
     */
    @:native("gpioPadGetInterruptStatus")
    extern public static function gpioPadGetInterruptStatus(p:Pointer<GpioPadSession>, out:Pointer<GpioInterruptStatus>):ResultType;

    /**
     * @param p
     *
     * @return ResultType
     */
    @:native("gpioPadClearInterruptStatus")
    extern public static function gpioPadClearInterruptStatus(p:Pointer<GpioPadSession>):ResultType;

    /**
     * @param p
     * @param val
     *
     * @return ResultType
     */
    @:native("gpioPadSetValue")
    extern public static function gpioPadSetValue(p:Pointer<GpioPadSession>, val:Int):ResultType;

    /**
     * @param p
     * @param out
     *
     * @return ResultType
     */
    @:native("gpioPadGetValue")
    extern public static function gpioPadGetValue(p:Pointer<GpioPadSession>, out:Pointer<GpioValue>):ResultType;

    /**
     * @param p
     * @param out
     *
     * @return ResultType
     */
    @:native("gpioPadBindInterrupt")
    extern public static function gpioPadBindInterrupt(p:Pointer<GpioPadSession>, out:Pointer<Event>):ResultType;

    /**
     * @param p
     *
     * @return ResultType
     */
    @:native("gpioPadUnbindInterrupt")
    extern public static function gpioPadUnbindInterrupt(p:Pointer<GpioPadSession>):ResultType;

    /**
     * @param p
     * @param en
     *
     * @return ResultType
     */
    @:native("gpioPadSetDebounceEnabled")
    extern public static function gpioPadSetDebounceEnabled(p:Pointer<GpioPadSession>, en:Bool):ResultType;

    /**
     * @param p
     * @param out
     *
     * @return ResultType
     */
    @:native("gpioPadGetDebounceEnabled")
    extern public static function gpioPadGetDebounceEnabled(p:Pointer<GpioPadSession>, out:Pointer<Bool>):ResultType;

    /**
     * @param p
     * @param ms
     *
     * @return ResultType
     */
    @:native("gpioPadSetDebounceTime")
    extern public static function gpioPadSetDebounceTime(p:Pointer<GpioPadSession>, ms:Int32):ResultType;

    /**
     * @param p
     * @param out
     *
     * @return ResultType
     */
    @:native("gpioPadGetDebounceTime")
    extern public static function gpioPadGetDebounceTime(p:Pointer<GpioPadSession>, out:Pointer<Int32>):ResultType;

    /**
     * @param p
     */
    @:native("gpioPadClose")
    extern public static function gpioPadClose(p:Pointer<GpioPadSession>):Void;
}

/**
 * GpioPadSession structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GpioPadSession")
@:structAccess
extern class GpioPadSession {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
