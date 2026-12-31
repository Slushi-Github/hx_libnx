// ringcon.h

package switchLib.runtime;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Hid;
import switchLib.services.HidBus;

/**
 * Ring-Con state object.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RingCon")
@:structAccess
extern class RingCon {
    /**
     * bus_initialized
     */
    @:native("bus_initialized")
    extern public var bus_initialized:Bool;

    /**
     * This might result in the kernel freeing the object.
     */
    @:native("handle")
    extern public var handle:HidbusBusHandle;

    /**
     * workbuf
     */
    @:native("workbuf")
    extern public var workbuf:Pointer<CppVoid>;

    /**
     * workbuf_size
     */
    @:native("workbuf_size")
    extern public var workbuf_size:SizeT;

    /**
     * polling_last_sampling_number
     */
    @:native("polling_last_sampling_number")
    extern public var polling_last_sampling_number:UInt64;

    /**
     * error_flags
     */
    @:native("error_flags")
    extern public var error_flags:UInt32;

    /**
     * fw_ver
     */
    @:native("fw_ver")
    extern public var fw_ver:RingConFwVersion;

    /**
     * flag
     */
    @:native("flag")
    extern public var flag:UInt32;
    @:native("unk_cal")
    extern public var unk_cal:Int16;

    /**
     * total_push_count
     */
    @:native("total_push_count")
    extern public var total_push_count:Int32;

    /**
     * manu_cal
     */
    @:native("manu_cal")
    extern public var manu_cal:RingConManuCal;

    /**
     * user_cal
     */
    @:native("user_cal")
    extern public var user_cal:RingConUserCal;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Whether the output data is valid.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RingConDataValid")
extern class RingConDataValid {
    /**
     * Valid.
     */
    @:native("RingConDataValid_Ok")
    extern public static var RingConDataValid_Ok(default, never):Int;

    /**
     * Bad CRC.
     */
    @:native("RingConDataValid_CRC")
    extern public static var RingConDataValid_CRC(default, never):Int;

    /**
     * Only used with ringconReadUserCal. Calibration is needed via ringconUpdateUserCal.
     *
     * @see switchLib.runtime.Ringcon.ringconReadUserCal
     * @see switchLib.runtime.Ringcon.ringconUpdateUserCal
     */
    @:native("RingConDataValid_Cal")
    extern public static var RingConDataValid_Cal(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RingConErrorFlag")
extern class RingConErrorFlag {
    /**
     * The output from ringconReadUserCal doesn't match the input used with ringconWriteUserCal, or
     * the RingConDataValid is not ::RingConDataValid_Ok.
     *
     * @see switchLib.runtime.Ringcon.ringconReadUserCal
     * @see switchLib.runtime.Ringcon.ringconWriteUserCal
     * @see switchLib.runtime.RingConDataValid
     */
    @:native("RingConErrorFlag_BadUserCalUpdate")
    extern public static var RingConErrorFlag_BadUserCalUpdate(default, never):Int;

    /**
     * The output flag from ringconCmdx00020105 when successful is invalid.
     *
     * @see switchLib.runtime.Ringcon.ringconCmdx00020105
     */
    @:native("RingConErrorFlag_BadFlag")
    extern public static var RingConErrorFlag_BadFlag(default, never):Int;

    /**
     * BadUserCal
     */
    @:native("RingConErrorFlag_BadUserCal")
    extern public static var RingConErrorFlag_BadUserCal(default, never):Int;

    /**
     * BadManuCal
     */
    @:native("RingConErrorFlag_BadManuCal")
    extern public static var RingConErrorFlag_BadManuCal(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Ringcon {
    /**
     * Creates a RingCon object, and handles the various initialization for it.
     *
     * @param c RingCon
     * @param id HidNpadIdType. A Ring-Con must be attached to this controller.
     *
     * @see switchLib.runtime.RingCon
     * @see switchLib.services.HidNpadIdType
     *
     * @return ResultType
     */
    @:native("ringconCreate")
    extern public static function ringconCreate(c:Pointer<Ringcon>, id:Int):ResultType;

    /**
     * Close a RingCon.
     *
     * @param c RingCon
     *
     * @see switchLib.runtime.RingCon
     */
    @:native("ringconClose")
    extern public static function ringconClose(c:Pointer<Ringcon>):Void;

    /**
     * Updates the RingConUserCal.
     *
     * The input RingConUserCal is used with ringconWriteUserCal, and the output from
     * ringconReadUserCal is verified with the input RingConUserCal. This does not update the
     * RingConUserCal returned by ringconGetUserCal.
     *
     * The Ring-Con UserCal doesn't seem to be calibrated normally?
     *
     * @param c RingCon
     * @param cal RingConUserCal
     *
     * @see switchLib.runtime.RingConUserCal
     * @see switchLib.runtime.Ringcon.ringconWriteUserCal
     * @see switchLib.runtime.Ringcon.ringconReadUserCal
     * @see ringconGetUserCal (switch/runtime/ringcon.h)
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconUpdateUserCal")
    extern public static function ringconUpdateUserCal(c:Pointer<Ringcon>, cal:RingConUserCal):ResultType;

    /**
     * Reads the RingConFwVersion.
     *
     * This is used internally by ringconCreate. Normally you should use ringconGetFwVersion
     * instead.
     *
     * @param c RingCon
     * @param out RingConFwVersion
     *
     * @see switchLib.runtime.RingConFwVersion
     * @see switchLib.runtime.Ringcon.ringconCreate
     * @see ringconGetFwVersion (switch/runtime/ringcon.h)
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconReadFwVersion")
    extern public static function ringconReadFwVersion(c:Pointer<Ringcon>, out:Pointer<RingConFwVersion>):ResultType;

    /**
     * Reads the Id.
     *
     * This is used internally by ringconCreate. Normally you should use ringconGetId instead.
     *
     * @param c RingCon
     * @param id_l Id low.
     * @param id_h Id high.
     *
     * @see switchLib.runtime.Ringcon.ringconCreate
     * @see ringconGetId (switch/runtime/ringcon.h)
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconReadId")
    extern public static function ringconReadId(c:Pointer<Ringcon>, id_l:Pointer<UInt64>, id_h:Pointer<UInt64>):ResultType;

    /**
     * Gets the RingConPollingData. Only returns entries which are new since the last time this was
     * called (or if not previously called, all available entries up to count).
     *
     * @param c RingCon
     * @param out Output array of RingConPollingData. Entry order is newest -> oldest.
     * @param count Total size of the out array in entries, max value is 0x9.
     * @param total_out Total output entries.
     *
     * @see switchLib.runtime.RingConPollingData
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconGetPollingData")
    extern public static function ringconGetPollingData(c:Pointer<Ringcon>, out:Pointer<RingConPollingData>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Uses cmd 0x00020105.
     *
     * Used internally by ringconCreate.
     *
     * @param c RingCon
     * @param out Output value.
     *
     * @see switchLib.runtime.Ringcon.ringconCreate
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconCmdx00020105")
    extern public static function ringconCmdx00020105(c:Pointer<Ringcon>, out:Pointer<UInt32>):ResultType;

    /**
     * Reads the RingConManuCal.
     *
     * Used internally by ringconCreate and ringconReadUnkCal.
     *
     * @param c RingCon
     * @param out RingConManuCal
     *
     * @see switchLib.runtime.RingConManuCal
     * @see switchLib.runtime.Ringcon.ringconCreate
     * @see switchLib.runtime.Ringcon.ringconReadUnkCal
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconReadManuCal")
    extern public static function ringconReadManuCal(c:Pointer<Ringcon>, out:Pointer<RingConManuCal>):ResultType;

    /**
     * Gets the unknown value derived from the output of cmd 0x00020504 and ringconReadManuCal.
     *
     * Used internally by ringconCreate.
     *
     * @param c RingCon
     * @param out Output value.
     *
     * @see switchLib.runtime.Ringcon.ringconReadManuCal
     * @see switchLib.runtime.Ringcon.ringconCreate
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconReadUnkCal")
    extern public static function ringconReadUnkCal(c:Pointer<Ringcon>, out:Pointer<Int16>):ResultType;

    /**
     * Reads the RingConUserCal.
     *
     * Used internally by ringconCreate and ringconUpdateUserCal.
     *
     * @param c RingCon
     * @param out RingConUserCal
     *
     * @see switchLib.runtime.RingConUserCal
     * @see switchLib.runtime.Ringcon.ringconCreate
     * @see switchLib.runtime.Ringcon.ringconUpdateUserCal
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconReadUserCal")
    extern public static function ringconReadUserCal(c:Pointer<Ringcon>, out:Pointer<RingConUserCal>):ResultType;

    /**
     * Reads the rep-count for Multitask Mode.
     *
     * @param c RingCon
     * @param out Output value. Official sw using this clamps the output to range 0-500.
     * @param data_valid RingConDataValid
     *
     * @see switchLib.runtime.RingCon
     * @see switchLib.runtime.RingConDataValid
     *
     * @return ResultType
     */
    @:native("ringconReadRepCount")
    extern public static function ringconReadRepCount(c:Pointer<Ringcon>, out:Pointer<Int32>, data_valid:Pointer<RingConDataValid>):ResultType;

    /**
     * Reads the total-push-count, for Multitask Mode.
     *
     * Used internally by ringconCreate. Normally ringconGetTotalPushCount should be used instead.
     *
     * @param c RingCon
     * @param out Output value.
     * @param data_valid RingConDataValid
     *
     * @see switchLib.runtime.Ringcon.ringconCreate
     * @see ringconGetTotalPushCount (switch/runtime/ringcon.h)
     * @see switchLib.runtime.RingCon
     * @see switchLib.runtime.RingConDataValid
     *
     * @return ResultType
     */
    @:native("ringconReadTotalPushCount")
    extern public static function ringconReadTotalPushCount(c:Pointer<Ringcon>, out:Pointer<Int32>, data_valid:Pointer<RingConDataValid>):ResultType;

    /**
     * This resets the value returned by ringconReadRepCount to 0.
     *
     * @param c RingCon
     *
     * @see switchLib.runtime.Ringcon.ringconReadRepCount
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconResetRepCount")
    extern public static function ringconResetRepCount(c:Pointer<Ringcon>):ResultType;

    /**
     * Writes the RingConUserCal.
     *
     * Used internally by ringconUpdateUserCal.
     *
     * @param c RingCon
     * @param cal RingConUserCal
     *
     * @see switchLib.runtime.RingConUserCal
     * @see switchLib.runtime.Ringcon.ringconUpdateUserCal
     * @see switchLib.runtime.RingCon
     *
     * @return ResultType
     */
    @:native("ringconWriteUserCal")
    extern public static function ringconWriteUserCal(c:Pointer<Ringcon>, cal:RingConUserCal):ResultType;
}

/**
 * Ring-Con firmware version.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RingConFwVersion")
@:structAccess
extern class RingConFwVersion {
    /**
     * Main firmware version.
     */
    @:native("fw_main_ver")
    extern public var fw_main_ver:UInt8;

    /**
     * Sub firmware version.
     */
    @:native("fw_sub_ver")
    extern public var fw_sub_ver:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Ring-Con manufacturer calibration.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RingConManuCal")
@:structAccess
extern class RingConManuCal {
    /**
     * (manu_)os_max
     */
    @:native("os_max")
    extern public var os_max:Int16;

    /**
     * (manu_)hk_max
     */
    @:native("hk_max")
    extern public var hk_max:Int16;

    /**
     * (manu_)zero_min
     */
    @:native("zero_min")
    extern public var zero_min:Int16;

    /**
     * (manu_)zero_max
     */
    @:native("zero_max")
    extern public var zero_max:Int16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Polling data extracted from HidbusJoyPollingReceivedData.
 *
 * @see switchLib.services.HidbusJoyPollingReceivedData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RingConPollingData")
@:structAccess
extern class RingConPollingData {
    /**
     * Sensor state data.
     */
    @:native("data")
    extern public var data:Int16;

    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Ring-Con user calibration.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("RingConUserCal")
@:structAccess
extern class RingConUserCal {
    /**
     * (user_)os_max
     */
    @:native("os_max")
    extern public var os_max:Int16;

    /**
     * (user_)hk_max
     */
    @:native("hk_max")
    extern public var hk_max:Int16;

    /**
     * (user_)zero
     */
    @:native("zero")
    extern public var zero:Int16;

    /**
     * RingConDataValid
     *
     * @see switchLib.runtime.RingConDataValid
     */
    @:native("data_valid")
    extern public var data_valid:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
