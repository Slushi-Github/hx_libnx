// pdm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;
import switchLib.applets.*;
import switchLib.services.Acc;

/**
 * AppletEventV1. AppletEvent for [1.0.0-15.0.1], converted to PdmAppletEvent when needed.
 * Timestamp format, converted from PosixTime: total minutes since epoch UTC 1999/12/31 00:00:00.
 * See pdmPlayTimestampToPosix.
 *
 * @see switchLib.services.PdmAppletEvent
 * @see pdmPlayTimestampToPosix (switch/services/pdm.h)
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmAppletEventV1")
@:structAccess
extern class PdmAppletEventV1 {
    /**
     * ProgramId.
     */
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * Entry index.
     */
    @:native("entry_index")
    extern public var entry_index:UInt32;

    /**
     * See PdmPlayEvent::timestamp_user, with the above timestamp format.
     */
    @:native("timestamp_user")
    extern public var timestamp_user:UInt32;

    /**
     * See PdmPlayEvent::timestamp_network, with the above timestamp format.
     */
    @:native("timestamp_network")
    extern public var timestamp_network:UInt32;

    /**
     * PdmAppletEventType
     *
     * @see switchLib.services.PdmAppletEventType
     */
    @:native("event_type")
    extern public var event_type:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PlayStatisticsV1. PlayStatistics for [1.0.0-15.0.1], converted to PdmPlayStatistics when needed.
 *
 * @see switchLib.services.PdmPlayStatistics
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmPlayStatisticsV1")
@:structAccess
extern class PdmPlayStatisticsV1 {
    /**
     * ProgramId.
     */
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * Entry index for the first time the program was played.
     */
    @:native("first_entry_index")
    extern public var first_entry_index:UInt32;

    /**
     * See PdmAppletEventV1::timestamp_user. This is for the first time the program was played.
     */
    @:native("first_timestamp_user")
    extern public var first_timestamp_user:UInt32;

    /**
     * See PdmAppletEventV1::timestamp_network. This is for the first time the program was played.
     */
    @:native("first_timestamp_network")
    extern public var first_timestamp_network:UInt32;

    /**
     * Entry index for the last time the program was played.
     */
    @:native("last_entry_index")
    extern public var last_entry_index:UInt32;

    /**
     * See PdmAppletEventV1::timestamp_user. This is for the last time the program was played.
     */
    @:native("last_timestamp_user")
    extern public var last_timestamp_user:UInt32;

    /**
     * See PdmAppletEventV1::timestamp_network. This is for the last time the program was played.
     */
    @:native("last_timestamp_network")
    extern public var last_timestamp_network:UInt32;

    /**
     * Total play-time in minutes.
     */
    @:native("playtime_minutes")
    extern public var playtime_minutes:UInt32;

    /**
     * Total times the program was launched.
     */
    @:native("total_launches")
    extern public var total_launches:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AccountEventV3. AccountEvent for [3.0.0-9.2.0], converted to PdmAccountEvent when needed.
 *
 * @see switchLib.services.PdmAccountEvent
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmAccountEventV3")
@:structAccess
extern class PdmAccountEventV3 {
    /**
     * AccountUid
     *
     * @see switchLib.services.AccountUid
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * Entry index.
     */
    @:native("entry_index")
    extern public var entry_index:UInt32;

    /**
     * See PdmPlayEvent::timestamp_user.
     */
    @:native("timestamp_user")
    extern public var timestamp_user:UInt64;

    /**
     * See PdmPlayEvent::timestamp_network.
     */
    @:native("timestamp_network")
    extern public var timestamp_network:UInt64;

    /**
     * See PdmPlayEvent::timestamp_steady.
     */
    @:native("timestamp_steady")
    extern public var timestamp_steady:UInt64;

    /**
     * See PdmPlayEvent::event_data::account::type.
     */
    @:native("type")
    extern public var type:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AccountEventV10. AccountEvent for [10.0.0-15.0.1], converted to PdmAccountEvent when needed.
 *
 * @see switchLib.services.PdmAccountEvent
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmAccountEventV10")
@:structAccess
extern class PdmAccountEventV10 {
    /**
     * AccountUid
     *
     * @see switchLib.services.AccountUid
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * ProgramId
     */
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * Entry index.
     */
    @:native("entry_index")
    extern public var entry_index:UInt32;

    /**
     * See PdmPlayEvent::timestamp_user.
     */
    @:native("timestamp_user")
    extern public var timestamp_user:UInt64;

    /**
     * See PdmPlayEvent::timestamp_network.
     */
    @:native("timestamp_network")
    extern public var timestamp_network:UInt64;

    /**
     * See PdmPlayEvent::timestamp_steady.
     */
    @:native("timestamp_steady")
    extern public var timestamp_steady:UInt64;

    /**
     * See PdmPlayEvent::event_data::account::type.
     */
    @:native("type")
    extern public var type:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PlayEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmPlayEventType")
extern class PdmPlayEventType {
    /**
     * Applet
     */
    @:native("PdmPlayEventType_Applet")
    extern public static var PdmPlayEventType_Applet(default, never):Int;

    /**
     * Account
     */
    @:native("PdmPlayEventType_Account")
    extern public static var PdmPlayEventType_Account(default, never):Int;

    /**
     * PowerStateChange
     */
    @:native("PdmPlayEventType_PowerStateChange")
    extern public static var PdmPlayEventType_PowerStateChange(default, never):Int;

    /**
     * OperationModeChange
     */
    @:native("PdmPlayEventType_OperationModeChange")
    extern public static var PdmPlayEventType_OperationModeChange(default, never):Int;

    /**
     * Initialize. Used for the very first PlayEvent entry in the log.
     */
    @:native("PdmPlayEventType_Initialize")
    extern public static var PdmPlayEventType_Initialize(default, never):Int;
}

/**
 * AppletEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmAppletEventType")
extern class PdmAppletEventType {
    /**
     * "launch"
     */
    @:native("PdmAppletEventType_Launch")
    extern public static var PdmAppletEventType_Launch(default, never):Int;

    /**
     * "exit"
     */
    @:native("PdmAppletEventType_Exit")
    extern public static var PdmAppletEventType_Exit(default, never):Int;

    /**
     * "in_focus"
     */
    @:native("PdmAppletEventType_InFocus")
    extern public static var PdmAppletEventType_InFocus(default, never):Int;

    /**
     * "out_of_focus"
     */
    @:native("PdmAppletEventType_OutOfFocus")
    extern public static var PdmAppletEventType_OutOfFocus(default, never):Int;

    /**
     * "out_of_focus"
     */
    @:native("PdmAppletEventType_OutOfFocus4")
    extern public static var PdmAppletEventType_OutOfFocus4(default, never):Int;

    /**
     * "exit"
     */
    @:native("PdmAppletEventType_Exit5")
    extern public static var PdmAppletEventType_Exit5(default, never):Int;

    /**
     * "exit"
     */
    @:native("PdmAppletEventType_Exit6")
    extern public static var PdmAppletEventType_Exit6(default, never):Int;
}

/**
 * PlayLogPolicy
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmPlayLogPolicy")
extern class PdmPlayLogPolicy {
    /**
     * All pdm:qry commands which require ::PdmPlayEventType_Applet and AppletId = Application will
     * only return the entry when PlayLogPolicy matches this value.
     */
    @:native("PdmPlayLogPolicy_All")
    extern public static var PdmPlayLogPolicy_All(default, never):Int;

    /**
     * The above commands will filter out the entry with this.
     */
    @:native("PdmPlayLogPolicy_LogOnly")
    extern public static var PdmPlayLogPolicy_LogOnly(default, never):Int;

    /**
     * The pdm:ntfy commands which handle ::PdmPlayEventType_Applet logging will immediately return
     * 0 when the input param matches this value.
     */
    @:native("PdmPlayLogPolicy_None")
    extern public static var PdmPlayLogPolicy_None(default, never):Int;

    /**
     * [10.0.0+] The cmds which require ::PdmPlayLogPolicy_All, now also allow value 3 if the cmd
     * input flag is set.
     */
    @:native("PdmPlayLogPolicy_Unknown3")
    extern public static var PdmPlayLogPolicy_Unknown3(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Pdm {
    /**
     * Initialize pdm:qry.
     *
     * @return ResultType
     */
    @:native("pdmqryInitialize")
    extern public static function pdmqryInitialize():ResultType;

    /**
     * Exit pdm:qry.
     */
    @:native("pdmqryExit")
    extern public static function pdmqryExit():Void;

    /**
     * Gets the Service object for the actual pdm:qry service session.
     *
     * @return Pointer<Service>
     */
    @:native("pdmqryGetServiceSession")
    extern public static function pdmqryGetServiceSession():Pointer<Service>;

    /**
     * Gets a list of PdmAppletEvent.
     *
     * @param entry_index Start entry index.
     * @param flag [10.0.0+] Whether to additionally allow using entries with
     * ::PdmPlayLogPolicy_Unknown3.
     * @param events Output PdmAppletEvent array.
     * @param count Max entries in the output array.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.PdmAppletEvent
     *
     * @return ResultType
     */
    @:native("pdmqryQueryAppletEvent")
    extern public static function pdmqryQueryAppletEvent(entry_index:Int32, flag:Bool, events:Pointer<PdmAppletEvent>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Gets PdmPlayStatistics for the specified ApplicationId.
     *
     * @param application_id ApplicationId
     * @param flag [10.0.0+] Whether to additionally allow using entries with
     * ::PdmPlayLogPolicy_Unknown3.
     * @param stats PdmPlayStatistics
     *
     * @see switchLib.services.PdmPlayStatistics
     *
     * @return ResultType
     */
    @:native("pdmqryQueryPlayStatisticsByApplicationId")
    extern public static function pdmqryQueryPlayStatisticsByApplicationId(application_id:UInt64, flag:Bool, stats:Pointer<PdmPlayStatistics>):ResultType;

    /**
     * Gets PdmPlayStatistics for the specified ApplicationId and account userId.
     *
     * @param application_id ApplicationId
     * @param uid AccountUid
     * @param flag [10.0.0+] Whether to additionally allow using entries with
     * ::PdmPlayLogPolicy_Unknown3.
     * @param stats PdmPlayStatistics
     *
     * @see switchLib.services.PdmPlayStatistics
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("pdmqryQueryPlayStatisticsByApplicationIdAndUserAccountId")
    extern public static function pdmqryQueryPlayStatisticsByApplicationIdAndUserAccountId(application_id:UInt64, uid:AccountUid, flag:Bool, stats:Pointer<PdmPlayStatistics>):ResultType;

    /**
     * Gets PdmLastPlayTime for the specified applications.
     *
     * @param flag [10.0.0+] Whether to additionally allow using entries with
     * ::PdmPlayLogPolicy_Unknown3.
     * @param playtimes Output PdmLastPlayTime array.
     * @param application_ids Input ApplicationIds array.
     * @param count Total entries in the input/output arrays.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.PdmLastPlayTime
     *
     * @return ResultType
     */
    @:native("pdmqryQueryLastPlayTime")
    extern public static function pdmqryQueryLastPlayTime(flag:Bool, playtimes:Pointer<PdmLastPlayTime>, application_ids:ConstPointer<UInt64>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Gets a list of PdmPlayEvent.
     *
     * @param entry_index Start entry index.
     * @param events Output PdmPlayEvent array.
     * @param count Max entries in the output array.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.PdmPlayEvent
     *
     * @return ResultType
     */
    @:native("pdmqryQueryPlayEvent")
    extern public static function pdmqryQueryPlayEvent(entry_index:Int32, events:Pointer<PdmPlayEvent>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Gets range fields which can then be used with the other pdmqry funcs, except for
     * pdmqryQueryAccountPlayEvent.
     *
     * @param total_entries Total entries.
     * @param start_entry_index Start entry index.
     * @param end_entry_index End entry index.
     *
     * @see switchLib.services.Pdm.pdmqryQueryAccountPlayEvent
     *
     * @return ResultType
     */
    @:native("pdmqryGetAvailablePlayEventRange")
    extern public static function pdmqryGetAvailablePlayEventRange(total_entries:Pointer<Int32>, start_entry_index:Pointer<Int32>, end_entry_index:Pointer<Int32>):ResultType;

    /**
     * Gets a list of PdmAccountEvent.
     *
     * Only available with [3.0.0+].
     *
     * @param entry_index Start entry index.
     * @param events Output PdmAccountEvent array.
     * @param count Max entries in the output array.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.PdmAccountEvent
     *
     * @return ResultType
     */
    @:native("pdmqryQueryAccountEvent")
    extern public static function pdmqryQueryAccountEvent(entry_index:Int32, events:Pointer<PdmAccountEvent>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Gets a list of PdmAccountPlayEvent.
     *
     * Only available with [4.0.0+].
     *
     * @param entry_index Start entry index.
     * @param uid AccountUid
     * @param events Output PdmAccountPlayEvent array.
     * @param count Max entries in the output array.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.PdmAccountPlayEvent
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("pdmqryQueryAccountPlayEvent")
    extern public static function pdmqryQueryAccountPlayEvent(entry_index:Int32, uid:AccountUid, events:Pointer<PdmAccountPlayEvent>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Gets range fields which can then be used with pdmqryQueryAccountPlayEvent.
     *
     * @param uid AccountUid
     * @param total_entries Total entries.
     * @param start_entry_index Start entry index.
     * @param end_entry_index End entry index.
     *
     * @see switchLib.services.Pdm.pdmqryQueryAccountPlayEvent
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("pdmqryGetAvailableAccountPlayEventRange")
    extern public static function pdmqryGetAvailableAccountPlayEventRange(uid:AccountUid, total_entries:Pointer<Int32>, start_entry_index:Pointer<Int32>, end_entry_index:Pointer<Int32>):ResultType;

    /**
     * Gets a list of applications played by the specified user.
     *
     * Only available with [6.0.0-14.1.2].
     *
     * @param uid AccountUid
     * @param flag [10.0.0+] Whether to additionally allow using entries with
     * ::PdmPlayLogPolicy_Unknown3.
     * @param application_ids Output ApplicationIds array.
     * @param count Max entries in the output array.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("pdmqryQueryRecentlyPlayedApplication")
    extern public static function pdmqryQueryRecentlyPlayedApplication(uid:AccountUid, flag:Bool, application_ids:Pointer<UInt64>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Gets an Event which is signaled when logging a new PdmPlayEvent which would be available via
     * pdmqryQueryAccountEvent, where PdmPlayEvent::event_data::account::type is 0.
     *
     * Only available with [6.0.0-14.1.2].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.PdmPlayEvent
     * @see switchLib.services.Pdm.pdmqryQueryAccountEvent
     *
     * @return ResultType
     */
    @:native("pdmqryGetRecentlyPlayedApplicationUpdateEvent")
    extern public static function pdmqryGetRecentlyPlayedApplicationUpdateEvent(out_event:Pointer<Event>):ResultType;
}

/**
 * AccountEvent. AccountEvent for [16.0.0+], converted from the older structs when needed.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmAccountEvent")
@:structAccess
extern class PdmAccountEvent {
    /**
     * AccountUid
     *
     * @see switchLib.services.AccountUid
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * [10.0.0+] ProgramId
     */
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * Entry index.
     */
    @:native("entry_index")
    extern public var entry_index:UInt32;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * See PdmPlayEvent::timestamp_user.
     */
    @:native("timestamp_user")
    extern public var timestamp_user:UInt64;

    /**
     * See PdmPlayEvent::timestamp_network.
     */
    @:native("timestamp_network")
    extern public var timestamp_network:UInt64;

    /**
     * See PdmPlayEvent::event_data::account::type.
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * Padding.
     */
    @:native("pad2")
    extern public var pad2:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AccountPlayEvent.
 * This is the raw entry struct directly read from FS, without any entry filtering. This is separate
 * from PdmPlayEvent.
 *
 * @see switchLib.services.PdmPlayEvent
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmAccountPlayEvent")
@:structAccess
extern class PdmAccountPlayEvent {
    /**
     * Unknown.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;

    /**
     * ApplicationId, with the u32 low/high words swapped.
     */
    @:native("application_id")
    extern public var application_id:RawPointer<UInt32>;

    /**
     * Unknown.
     */
    @:native("unk_xc")
    extern public var unk_xc:RawPointer<UInt8>;

    /**
     * POSIX timestamp.
     */
    @:native("timestamp0")
    extern public var timestamp0:UInt64;

    /**
     * POSIX timestamp.
     */
    @:native("timestamp1")
    extern public var timestamp1:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AppletEvent. AppletEvent for [16.0.0+], converted from PdmAppletEventV1 on [1.0.0-15.0.1].
 *
 * @see switchLib.services.PdmAppletEventV1
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmAppletEvent")
@:structAccess
extern class PdmAppletEvent {
    /**
     * ProgramId.
     */
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * Entry index.
     */
    @:native("entry_index")
    extern public var entry_index:UInt32;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * See PdmPlayEvent::timestamp_user.
     */
    @:native("timestamp_user")
    extern public var timestamp_user:UInt64;

    /**
     * See PdmPlayEvent::timestamp_network.
     */
    @:native("timestamp_network")
    extern public var timestamp_network:UInt64;

    /**
     * PdmAppletEventType
     *
     * @see switchLib.services.PdmAppletEventType
     */
    @:native("event_type")
    extern public var event_type:UInt8;

    /**
     * Padding.
     */
    @:native("pad2")
    extern public var pad2:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationPlayStatistics
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmApplicationPlayStatistics")
@:structAccess
extern class PdmApplicationPlayStatistics {
    /**
     * ApplicationId.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Total play-time in nanoseconds.
     */
    @:native("playtime")
    extern public var playtime:UInt64;

    /**
     * Total times the application was launched.
     */
    @:native("total_launches")
    extern public var total_launches:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LastPlayTime.
 * This contains data from the last time the application was played.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmLastPlayTime")
@:structAccess
extern class PdmLastPlayTime {
    /**
     * ApplicationId.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * See PdmAppletEventV1::timestamp_user.
     */
    @:native("timestamp_user")
    extern public var timestamp_user:UInt32;

    /**
     * See PdmAppletEventV1::timestamp_network.
     */
    @:native("timestamp_network")
    extern public var timestamp_network:UInt32;

    /**
     * Total minutes since the application was last played.
     */
    @:native("last_played_minutes")
    extern public var last_played_minutes:UInt32;

    /**
     * Flag indicating whether the above field is set.
     */
    @:native("flag")
    extern public var flag:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PlayEvent.
 * This is the raw entry struct directly read from FS, without any entry filtering.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmPlayEvent")
@:structAccess
extern class PdmPlayEvent {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PlayStatistics. PlayStatistics for [16.0.0+], converted from PdmPlayStatisticsV1 on
 * [1.0.0-15.0.1].
 *
 * @see switchLib.services.PdmPlayStatisticsV1
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PdmPlayStatistics")
@:structAccess
extern class PdmPlayStatistics {
    /**
     * ProgramId.
     */
    @:native("program_id")
    extern public var program_id:UInt64;

    /**
     * Entry index for the first time the program was played.
     */
    @:native("first_entry_index")
    extern public var first_entry_index:UInt32;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * See PdmAppletEvent::timestamp_user. This is for the first time the program was played, in
     * PosixTime.
     */
    @:native("first_timestamp_user")
    extern public var first_timestamp_user:UInt64;

    /**
     * See PdmAppletEvent::timestamp_network. This is for the first time the program was played, in
     * PosixTime.
     */
    @:native("first_timestamp_network")
    extern public var first_timestamp_network:UInt64;

    /**
     * Entry index for the last time the program was played.
     */
    @:native("last_entry_index")
    extern public var last_entry_index:UInt32;

    /**
     * Padding
     */
    @:native("pad2")
    extern public var pad2:UInt32;

    /**
     * See PdmAppletEvent::timestamp_user. This is for the last time the program was played, in
     * PosixTime.
     */
    @:native("last_timestamp_user")
    extern public var last_timestamp_user:UInt64;

    /**
     * See PdmAppletEvent::timestamp_network. This is for the last time the program was played, in
     * PosixTime.
     */
    @:native("last_timestamp_network")
    extern public var last_timestamp_network:UInt64;

    /**
     * Total play-time in nanoseconds.
     */
    @:native("playtime")
    extern public var playtime:UInt64;

    /**
     * Total times the program was launched.
     */
    @:native("total_launches")
    extern public var total_launches:UInt32;

    /**
     * Padding
     */
    @:native("pad3")
    extern public var pad3:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
