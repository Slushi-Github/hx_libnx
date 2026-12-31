// i2c.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * I2cDevice structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("I2cDevice")
extern class I2cDevice {
    /**
     * I2cDevice DebugPad
     */
    @:native("I2cDevice_DebugPad")
    extern public static var I2cDevice_DebugPad(default, never):Int;

    /**
     * I2cDevice TouchPanel
     */
    @:native("I2cDevice_TouchPanel")
    extern public static var I2cDevice_TouchPanel(default, never):Int;

    /**
     * I2cDevice Tmp451
     */
    @:native("I2cDevice_Tmp451")
    extern public static var I2cDevice_Tmp451(default, never):Int;

    /**
     * I2cDevice Nct72
     */
    @:native("I2cDevice_Nct72")
    extern public static var I2cDevice_Nct72(default, never):Int;

    /**
     * I2cDevice Alc5639
     */
    @:native("I2cDevice_Alc5639")
    extern public static var I2cDevice_Alc5639(default, never):Int;

    /**
     * I2cDevice Max77620Rtc
     */
    @:native("I2cDevice_Max77620Rtc")
    extern public static var I2cDevice_Max77620Rtc(default, never):Int;

    /**
     * I2cDevice Max77620Pmic
     */
    @:native("I2cDevice_Max77620Pmic")
    extern public static var I2cDevice_Max77620Pmic(default, never):Int;

    /**
     * I2cDevice Max77621Cpu
     */
    @:native("I2cDevice_Max77621Cpu")
    extern public static var I2cDevice_Max77621Cpu(default, never):Int;

    /**
     * I2cDevice Max77621Gpu
     */
    @:native("I2cDevice_Max77621Gpu")
    extern public static var I2cDevice_Max77621Gpu(default, never):Int;

    /**
     * I2cDevice Bq24193
     */
    @:native("I2cDevice_Bq24193")
    extern public static var I2cDevice_Bq24193(default, never):Int;

    /**
     * I2cDevice Max17050
     */
    @:native("I2cDevice_Max17050")
    extern public static var I2cDevice_Max17050(default, never):Int;

    /**
     * I2cDevice Bm92t30mwv
     */
    @:native("I2cDevice_Bm92t30mwv")
    extern public static var I2cDevice_Bm92t30mwv(default, never):Int;

    /**
     * I2cDevice Ina226Vdd15v0Hb
     */
    @:native("I2cDevice_Ina226Vdd15v0Hb")
    extern public static var I2cDevice_Ina226Vdd15v0Hb(default, never):Int;

    /**
     * I2cDevice Ina226VsysCpuDs
     */
    @:native("I2cDevice_Ina226VsysCpuDs")
    extern public static var I2cDevice_Ina226VsysCpuDs(default, never):Int;

    /**
     * I2cDevice Ina226VsysGpuDs
     */
    @:native("I2cDevice_Ina226VsysGpuDs")
    extern public static var I2cDevice_Ina226VsysGpuDs(default, never):Int;

    /**
     * I2cDevice Ina226VsysDdrDs
     */
    @:native("I2cDevice_Ina226VsysDdrDs")
    extern public static var I2cDevice_Ina226VsysDdrDs(default, never):Int;

    /**
     * I2cDevice Ina226VsysAp
     */
    @:native("I2cDevice_Ina226VsysAp")
    extern public static var I2cDevice_Ina226VsysAp(default, never):Int;

    /**
     * I2cDevice Ina226VsysBlDs
     */
    @:native("I2cDevice_Ina226VsysBlDs")
    extern public static var I2cDevice_Ina226VsysBlDs(default, never):Int;

    /**
     * I2cDevice Bh1730
     */
    @:native("I2cDevice_Bh1730")
    extern public static var I2cDevice_Bh1730(default, never):Int;

    /**
     * I2cDevice Ina226VsysCore
     */
    @:native("I2cDevice_Ina226VsysCore")
    extern public static var I2cDevice_Ina226VsysCore(default, never):Int;

    /**
     * I2cDevice Ina226Soc1V8
     */
    @:native("I2cDevice_Ina226Soc1V8")
    extern public static var I2cDevice_Ina226Soc1V8(default, never):Int;

    /**
     * I2cDevice Ina226Lpddr1V8
     */
    @:native("I2cDevice_Ina226Lpddr1V8")
    extern public static var I2cDevice_Ina226Lpddr1V8(default, never):Int;
    @:native("I2cDevice_Ina226Reg1V32")
    extern public static var I2cDevice_Ina226Reg1V32(default, never):Int;

    /**
     * I2cDevice Ina226Vdd3V3Sys
     */
    @:native("I2cDevice_Ina226Vdd3V3Sys")
    extern public static var I2cDevice_Ina226Vdd3V3Sys(default, never):Int;

    /**
     * I2cDevice HdmiDdc
     */
    @:native("I2cDevice_HdmiDdc")
    extern public static var I2cDevice_HdmiDdc(default, never):Int;

    /**
     * I2cDevice HdmiScdc
     */
    @:native("I2cDevice_HdmiScdc")
    extern public static var I2cDevice_HdmiScdc(default, never):Int;

    /**
     * I2cDevice HdmiHdcp
     */
    @:native("I2cDevice_HdmiHdcp")
    extern public static var I2cDevice_HdmiHdcp(default, never):Int;
    @:native("I2cDevice_Fan53528")
    extern public static var I2cDevice_Fan53528(default, never):Int;

    /**
     * I2cDevice Max77812 3
     */
    @:native("I2cDevice_Max77812_3")
    extern public static var I2cDevice_Max77812_3(default, never):Int;

    /**
     * I2cDevice Max77812 2
     */
    @:native("I2cDevice_Max77812_2")
    extern public static var I2cDevice_Max77812_2(default, never):Int;
    @:native("I2cDevice_Ina226VddDdr0V6")
    extern public static var I2cDevice_Ina226VddDdr0V6(default, never):Int;

    /**
     * I2cDevice Count
     */
    @:native("I2cDevice_Count")
    extern public static var I2cDevice_Count(default, never):Int;
}

/**
 * I2cTransactionOption structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("I2cTransactionOption")
extern class I2cTransactionOption {
    /**
     * I2cTransactionOption Start
     */
    @:native("I2cTransactionOption_Start")
    extern public static var I2cTransactionOption_Start(default, never):Int;

    /**
     * I2cTransactionOption Stop
     */
    @:native("I2cTransactionOption_Stop")
    extern public static var I2cTransactionOption_Stop(default, never):Int;

    /**
     * I2cTransactionOption All
     */
    @:native("I2cTransactionOption_All")
    extern public static var I2cTransactionOption_All(default, never):Int;
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class I2c {
    /**
     * Initialize i2c.
     *
     * @return ResultType
     */
    @:native("i2cInitialize")
    extern public static function i2cInitialize():ResultType;

    /**
     * Exit i2c.
     */
    @:native("i2cExit")
    extern public static function i2cExit():Void;

    /**
     * Gets the Service object for the actual i2c service session.
     *
     * @return Pointer<Service>
     */
    @:native("i2cGetServiceSession")
    extern public static function i2cGetServiceSession():Pointer<Service>;

    /**
     * @param out
     * @param dev
     *
     * @return ResultType
     */
    @:native("i2cOpenSession")
    extern public static function i2cOpenSession(out:Pointer<I2cSession>, dev:Int):ResultType;

    /**
     * @param s
     * @param buf
     * @param size
     * @param option
     *
     * @return ResultType
     */
    @:native("i2csessionSendAuto")
    extern public static function i2csessionSendAuto(s:Pointer<I2cSession>, buf:ConstPointer<CppVoid>, size:SizeT, option:Int):ResultType;

    /**
     * @param s
     * @param buf
     * @param size
     * @param option
     *
     * @return ResultType
     */
    @:native("i2csessionReceiveAuto")
    extern public static function i2csessionReceiveAuto(s:Pointer<I2cSession>, buf:Pointer<Void>, size:SizeT, option:Int):ResultType;

    /**
     * @param s
     * @param dst
     * @param dst_size
     * @param cmd_list
     * @param cmd_list_size
     *
     * @return ResultType
     */
    @:native("i2csessionExecuteCommandList")
    extern public static function i2csessionExecuteCommandList(s:Pointer<I2cSession>, dst:Pointer<Void>, dst_size:SizeT, cmd_list:ConstPointer<CppVoid>, cmd_list_size:SizeT):ResultType;

    /**
     * @param s
     */
    @:native("i2csessionClose")
    extern public static function i2csessionClose(s:Pointer<I2cSession>):Void;
}

/**
 * I2cSession structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("I2cSession")
@:structAccess
extern class I2cSession {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
