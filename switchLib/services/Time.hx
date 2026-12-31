// time.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.Types;

/**
 * TimeStandardSteadyClockTimePointType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimeStandardSteadyClockTimePointType")
@:structAccess
extern class TimeStandardSteadyClockTimePointType {
    /**
     * base_time
     */
    @:native("base_time")
    extern public var base_time:Int64;

    /**
     * source_id
     */
    @:native("source_id")
    extern public var source_id:Uuid;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Values for __nx_time_service_type.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimeServiceType")
extern class TimeServiceType {
    /**
     * Default. Initializes time:u.
     */
    @:native("TimeServiceType_User")
    extern public static var TimeServiceType_User(default, never):Int;

    /**
     * Initializes time:a
     */
    @:native("TimeServiceType_Menu")
    extern public static var TimeServiceType_Menu(default, never):Int;

    /**
     * Initializes time:s.
     */
    @:native("TimeServiceType_System")
    extern public static var TimeServiceType_System(default, never):Int;

    /**
     * Initializes time:r. Only available with [9.0.0+].
     */
    @:native("TimeServiceType_Repair")
    extern public static var TimeServiceType_Repair(default, never):Int;

    /**
     * Initializes time:su. Only available with [9.0.0+].
     */
    @:native("TimeServiceType_SystemUser")
    extern public static var TimeServiceType_SystemUser(default, never):Int;
}

/**
 * Time clock type.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimeType")
extern class TimeType {
    /**
     * TimeType UserSystemClock
     */
    @:native("TimeType_UserSystemClock")
    extern public static var TimeType_UserSystemClock(default, never):Int;

    /**
     * TimeType NetworkSystemClock
     */
    @:native("TimeType_NetworkSystemClock")
    extern public static var TimeType_NetworkSystemClock(default, never):Int;

    /**
     * TimeType LocalSystemClock
     */
    @:native("TimeType_LocalSystemClock")
    extern public static var TimeType_LocalSystemClock(default, never):Int;

    /**
     * TimeType Default
     */
    @:native("TimeType_Default")
    extern public static var TimeType_Default(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Time {
    /**
     * Initialize time. Used automatically during app startup.
     *
     * @return ResultType
     */
    @:native("timeInitialize")
    extern public static function timeInitialize():ResultType;

    /**
     * Exit time. Used automatically during app startup.
     */
    @:native("timeExit")
    extern public static function timeExit():Void;

    /**
     * Gets the Service object for the actual time service session.
     *
     * @return Pointer<Service>
     */
    @:native("timeGetServiceSession")
    extern public static function timeGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for ISystemClock with the specified TimeType. This will return NULL
     * when the type is invalid.
     *
     * @param type
     *
     * @see switchLib.services.TimeType
     *
     * @return Pointer<Service>
     */
    @:native("timeGetServiceSession_SystemClock")
    extern public static function timeGetServiceSession_SystemClock(type:Int):Pointer<Service>;

    /**
     * Gets the Service object for ISteadyClock.
     *
     * @return Pointer<Service>
     */
    @:native("timeGetServiceSession_SteadyClock")
    extern public static function timeGetServiceSession_SteadyClock():Pointer<Service>;

    /**
     * Gets the Service object for ITimeZoneService.
     *
     * @return Pointer<Service>
     */
    @:native("timeGetServiceSession_TimeZoneService")
    extern public static function timeGetServiceSession_TimeZoneService():Pointer<Service>;

    /**
     * [6.0.0+] Gets the address of the SharedMemory.
     *
     * @return Pointer<Void>
     */
    @:native("timeGetSharedmemAddr")
    extern public static function timeGetSharedmemAddr():Pointer<Void>;

    /**
     * Gets the timepoint for the standard steady clock.
     *
     * @param out Output timepoint (see TimeSteadyClockTimePoint)
     *
     * @remark The standard steady clock counts time since the RTC was configured (usually this
     * happens during manufacturing).
     * @see switchLib.services.TimeSteadyClockTimePoint
     *
     * @return ResultType
     */
    @:native("timeGetStandardSteadyClockTimePoint")
    extern public static function timeGetStandardSteadyClockTimePoint(out:Pointer<TimeSteadyClockTimePoint>):ResultType;

    /**
     * [3.0.0+] Gets the internal offset for the standard steady clock.
     *
     * @param out Output internal offset.
     *
     * @return ResultType
     */
    @:native("timeGetStandardSteadyClockInternalOffset")
    extern public static function timeGetStandardSteadyClockInternalOffset(out:Pointer<Int64>):ResultType;

    /**
     * Gets the time for the specified clock.
     *
     * @param type Clock to use.
     * @param timestamp POSIX UTC timestamp.
     *
     * @return ResultType
     */
    @:native("timeGetCurrentTime")
    extern public static function timeGetCurrentTime(type:Int, timestamp:Pointer<UInt64>):ResultType;

    /**
     * Sets the time for the specified clock.
     *
     * @param type Clock to use.
     * @param timestamp POSIX UTC timestamp.
     *
     * @return ResultType
     */
    @:native("timeSetCurrentTime")
    extern public static function timeSetCurrentTime(type:Int, timestamp:UInt64):ResultType;

    /**
     * @param name
     *
     * @return ResultType
     */
    @:native("timeGetDeviceLocationName")
    extern public static function timeGetDeviceLocationName(name:Pointer<TimeLocationName>):ResultType;

    /**
     * @param name
     *
     * @return ResultType
     */
    @:native("timeSetDeviceLocationName")
    extern public static function timeSetDeviceLocationName(name:ConstPointer<TimeLocationName>):ResultType;

    /**
     * @param total_location_name_count
     *
     * @return ResultType
     */
    @:native("timeGetTotalLocationNameCount")
    extern public static function timeGetTotalLocationNameCount(total_location_name_count:Pointer<Int32>):ResultType;

    /**
     * @param index
     * @param location_name_array
     * @param location_name_max
     * @param location_name_count
     *
     * @return ResultType
     */
    @:native("timeLoadLocationNameList")
    extern public static function timeLoadLocationNameList(index:Int32, location_name_array:Pointer<TimeLocationName>, location_name_max:Int32, location_name_count:Pointer<Int32>):ResultType;

    /**
     * @param name
     * @param rule
     *
     * @return ResultType
     */
    @:native("timeLoadTimeZoneRule")
    extern public static function timeLoadTimeZoneRule(name:ConstPointer<TimeLocationName>, rule:Pointer<TimeZoneRule>):ResultType;

    /**
     * @param rule
     * @param timestamp
     * @param caltime
     * @param info
     *
     * @return ResultType
     */
    @:native("timeToCalendarTime")
    extern public static function timeToCalendarTime(rule:ConstPointer<TimeZoneRule>, timestamp:UInt64, caltime:Pointer<TimeCalendarTime>, info:Pointer<TimeCalendarAdditionalInfo>):ResultType;

    /**
     * @param timestamp
     * @param caltime
     * @param info
     *
     * @return ResultType
     */
    @:native("timeToCalendarTimeWithMyRule")
    extern public static function timeToCalendarTimeWithMyRule(timestamp:UInt64, caltime:Pointer<TimeCalendarTime>, info:Pointer<TimeCalendarAdditionalInfo>):ResultType;

    /**
     * @param rule
     * @param caltime
     * @param timestamp_list
     * @param timestamp_list_count
     * @param timestamp_count
     *
     * @return ResultType
     */
    @:native("timeToPosixTime")
    extern public static function timeToPosixTime(rule:ConstPointer<TimeZoneRule>, caltime:ConstPointer<TimeCalendarTime>, timestamp_list:Pointer<UInt64>, timestamp_list_count:Int32, timestamp_count:Pointer<Int32>):ResultType;

    /**
     * @param caltime
     * @param timestamp_list
     * @param timestamp_list_count
     * @param timestamp_count
     *
     * @return ResultType
     */
    @:native("timeToPosixTimeWithMyRule")
    extern public static function timeToPosixTimeWithMyRule(caltime:ConstPointer<TimeCalendarTime>, timestamp_list:Pointer<UInt64>, timestamp_list_count:Int32, timestamp_count:Pointer<Int32>):ResultType;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimeCalendarAdditionalInfo")
@:structAccess
extern class TimeCalendarAdditionalInfo {
    /**
     * 0-based day-of-week.
     */
    @:native("wday")
    extern public var wday:UInt32;

    /**
     * 0-based day-of-year.
     */
    @:native("yday")
    extern public var yday:UInt32;

    /**
     * Timezone name string.
     */
    @:native("timezoneName")
    extern public var timezoneName:RawPointer<Char>;

    /**
     * 0 = no DST, 1 = DST.
     */
    @:native("DST")
    extern public var DST:UInt32;

    /**
     * Seconds relative to UTC for this timezone.
     */
    @:native("offset")
    extern public var offset:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * TimeCalendarTime structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimeCalendarTime")
@:structAccess
extern class TimeCalendarTime {
    /**
     * year
     */
    @:native("year")
    extern public var year:UInt16;

    /**
     * month
     */
    @:native("month")
    extern public var month:UInt8;

    /**
     * day
     */
    @:native("day")
    extern public var day:UInt8;
    @:native("hour")
    extern public var hour:UInt8;

    /**
     * minute
     */
    @:native("minute")
    extern public var minute:UInt8;

    /**
     * second
     */
    @:native("second")
    extern public var second:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * TimeLocationName structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimeLocationName")
@:structAccess
extern class TimeLocationName {
    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * TimeSteadyClockTimePoint structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimeSteadyClockTimePoint")
@:structAccess
extern class TimeSteadyClockTimePoint {
    /**
     * Monotonic count in seconds.
     */
    @:native("time_point")
    extern public var time_point:Int64;

    /**
     * An ID representing the clock source.
     */
    @:native("source_id")
    extern public var source_id:Uuid;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * TimeSystemClockContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimeSystemClockContext")
@:structAccess
extern class TimeSystemClockContext {
    /**
     * offset
     */
    @:native("offset")
    extern public var offset:Int64;

    /**
     * timestamp
     */
    @:native("timestamp")
    extern public var timestamp:TimeSteadyClockTimePoint;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * TimeZoneRule structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TimeZoneRule")
@:structAccess
extern class TimeZoneRule {
    /**
     * data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
