// notif.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.services.Acc;

/**
 * WeeklyScheduleAlarmSetting
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NotifWeeklyScheduleAlarmSetting")
@:structAccess
extern class NotifWeeklyScheduleAlarmSetting {
    /**
     * Unknown.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;

    /**
     * Schedule settings for each day of the week, Sun-Sat. High byte is the hour, low byte is the
     * minute. This uses local-time.
     */
    @:native("settings")
    extern public var settings:RawPointer<Int16>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ServiceType for notifInitialize.
 *
 * @see switchLib.services.Notif.notifInitialize
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NotifServiceType")
extern class NotifServiceType {
    /**
     * Initializes notif:a, for Application.
     */
    @:native("NotifServiceType_Application")
    extern public static var NotifServiceType_Application(default, never):Int;

    /**
     * Initializes notif:s, for System.
     */
    @:native("NotifServiceType_System")
    extern public static var NotifServiceType_System(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Notif {
    /**
     * Initialize notif. Only available on [9.0.0+].
     *
     * @param service_type
     *
     * @return ResultType
     */
    @:native("notifInitialize")
    extern public static function notifInitialize(service_type:Int):ResultType;

    /**
     * Exit notif.
     */
    @:native("notifExit")
    extern public static function notifExit():Void;

    /**
     * Gets the Service object for the actual notif:* service session.
     *
     * @return Pointer<Service>
     */
    @:native("notifGetServiceSession")
    extern public static function notifGetServiceSession():Pointer<Service>;

    /**
     * Creates a NotifAlarmSetting.
     *
     * This clears the struct, with all schedule settings set the same as notifAlarmSettingDisable.
     *
     * @param alarm_setting NotifAlarmSetting
     *
     * @see switchLib.services.NotifAlarmSetting
     * @see switchLib.services.Notif.notifAlarmSettingDisable
     */
    @:native("notifAlarmSettingCreate")
    extern public static function notifAlarmSettingCreate(alarm_setting:Pointer<NotifAlarmSetting>):Void;

    /**
     * Gets whether the schedule setting for the specified day_of_week is enabled, for the
     * NotifAlarmSetting.
     *
     * @param alarm_setting NotifAlarmSetting
     * @param day_of_week Day-of-week, must be 0-6 (Sun-Sat).
     * @param out Whether the setting is enabled.
     *
     * @see switchLib.services.NotifAlarmSetting
     *
     * @return ResultType
     */
    @:native("notifAlarmSettingIsEnabled")
    extern public static function notifAlarmSettingIsEnabled(alarm_setting:Pointer<NotifAlarmSetting>, day_of_week:UInt32, out:Pointer<Bool>):ResultType;

    /**
     * Gets the schedule setting for the specified day_of_week, for the NotifAlarmSetting.
     *
     * Should not be used if the output from notifAlarmSettingIsEnabled is false.
     *
     * @param alarm_setting NotifAlarmSetting
     * @param day_of_week Day-of-week, must be 0-6 (Sun-Sat).
     * @param out NotifAlarmTime
     *
     * @see switchLib.services.NotifAlarmSetting
     * @see switchLib.services.Notif.notifAlarmSettingIsEnabled
     * @see switchLib.services.NotifAlarmTime
     *
     * @return ResultType
     */
    @:native("notifAlarmSettingGet")
    extern public static function notifAlarmSettingGet(alarm_setting:Pointer<NotifAlarmSetting>, day_of_week:UInt32, out:Pointer<NotifAlarmTime>):ResultType;

    /**
     * Enables the schedule setting for the specified day_of_week, for the NotifAlarmSetting. This
     * uses local-time.
     *
     * @param alarm_setting NotifAlarmSetting
     * @param day_of_week Day-of-week, must be 0-6 (Sun-Sat).
     * @param hour Hour.
     * @param minute Minute.
     *
     * @see switchLib.services.NotifAlarmSetting
     *
     * @return ResultType
     */
    @:native("notifAlarmSettingEnable")
    extern public static function notifAlarmSettingEnable(alarm_setting:Pointer<NotifAlarmSetting>, day_of_week:UInt32, hour:Int32, minute:Int32):ResultType;

    /**
     * Disables the schedule setting for the specified day_of_week, for the NotifAlarmSetting.
     *
     * Schedule settings are disabled by default (notifAlarmSettingCreate).
     *
     * @param alarm_setting NotifAlarmSetting
     * @param day_of_week Day-of-week, must be 0-6 (Sun-Sat).
     *
     * @see switchLib.services.NotifAlarmSetting
     * @see switchLib.services.Notif.notifAlarmSettingCreate
     *
     * @return ResultType
     */
    @:native("notifAlarmSettingDisable")
    extern public static function notifAlarmSettingDisable(alarm_setting:Pointer<NotifAlarmSetting>, day_of_week:UInt32):ResultType;

    /**
     * Registers the specified AlarmSetting.
     *
     * See NOTIF_MAX_ALARMS for the maximum alarms.
     *
     * When indicated by the output from hidIsFirmwareUpdateNeededForNotification, this will use
     * hidLaShowControllerFirmwareUpdate.
     *
     * @param alarm_setting_id AlarmSettingId
     * @param alarm_setting NotifAlarmSetting
     * @param buffer Input buffer containing the ApplicationParameter. Optional, can be NULL.
     * @param size Input buffer size, must be <=0x400. Optional, can be 0.
     *
     * @see NOTIF_MAX_ALARMS (switch/services/notif.h)
     * @see switchLib.services.Hid.hidIsFirmwareUpdateNeededForNotification
     * @see hidLaShowControllerFirmwareUpdate (switch/applets/hid_la.h)
     * @see switchLib.services.NotifAlarmSetting
     *
     * @return ResultType
     */
    @:native("notifRegisterAlarmSetting")
    extern public static function notifRegisterAlarmSetting(alarm_setting_id:Pointer<UInt16>, alarm_setting:ConstPointer<NotifAlarmSetting>, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Updates the specified AlarmSetting.
     *
     * @param alarm_setting NotifAlarmSetting
     * @param buffer Input buffer containing the ApplicationParameter. Optional, can be NULL.
     * @param size Input buffer size, must be <=0x400. Optional, can be 0.
     *
     * @see switchLib.services.NotifAlarmSetting
     *
     * @return ResultType
     */
    @:native("notifUpdateAlarmSetting")
    extern public static function notifUpdateAlarmSetting(alarm_setting:ConstPointer<NotifAlarmSetting>, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Gets a listing of AlarmSettings.
     *
     * @param alarm_settings Output NotifAlarmSetting array.
     * @param count Total entries in the alarm_settings array.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.NotifAlarmSetting
     *
     * @return ResultType
     */
    @:native("notifListAlarmSettings")
    extern public static function notifListAlarmSettings(alarm_settings:Pointer<NotifAlarmSetting>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Loads the ApplicationParameter for the specified AlarmSetting.
     *
     * @param alarm_setting_id AlarmSettingId
     * @param buffer Output buffer containing the ApplicationParameter.
     * @param size Output buffer size.
     * @param actual_size Actual output size.
     *
     * @return ResultType
     */
    @:native("notifLoadApplicationParameter")
    extern public static function notifLoadApplicationParameter(alarm_setting_id:UInt16, buffer:CppVoid, size:SizeT, actual_size:Pointer<UInt32>):ResultType;

    /**
     * Deletes the specified AlarmSetting.
     *
     * @param alarm_setting_id AlarmSettingId
     *
     * @return ResultType
     */
    @:native("notifDeleteAlarmSetting")
    extern public static function notifDeleteAlarmSetting(alarm_setting_id:UInt16):ResultType;

    /**
     * Uses appletTryPopFromNotificationStorageChannel then reads the data from there into the
     * output params.
     *
     * This is a wrapper for appletTryPopFromNotificationStorageChannel, see that for the usage
     * requirements.
     *
     * The system will only push data for this when launching the Application when the Alarm was
     * triggered, where the system was previously in sleep-mode.
     *
     * Some official apps don't use this.
     *
     * @param buffer Output buffer.
     * @param size Output buffer size.
     * @param out_size Size of the data which was written into the output buffer. Optional, can be
     * NULL.
     *
     * @see switchLib.services.Applet.appletTryPopFromNotificationStorageChannel
     *
     * @return ResultType
     */
    @:native("notifTryPopNotifiedApplicationParameter")
    extern public static function notifTryPopNotifiedApplicationParameter(buffer:CppVoid, size:UInt64, out_size:Pointer<UInt64>):ResultType;
}

/**
 * AlarmSetting
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NotifAlarmSetting")
@:structAccess
extern class NotifAlarmSetting {
    /**
     * AlarmSettingId
     */
    @:native("alarm_setting_id")
    extern public var alarm_setting_id:UInt16;

    /**
     * Kind: 0 = WeeklySchedule.
     */
    @:native("kind")
    extern public var kind:UInt8;

    /**
     * u8 bool flag for whether this AlarmSetting is muted (non-zero = AlarmSetting turned off, zero
     * = on).
     */
    @:native("muted")
    extern public var muted:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * AccountUid. User account associated with this AlarmSetting. Used for the preselected_user
     * (accountGetPreselectedUser) when launching the Application when the system was previously in
     * sleep-mode, instead of launching the applet for selecting the user.
     *
     * @see switchLib.services.AccountUid
     * @see switchLib.services.Acc.accountGetPreselectedUser
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * ApplicationId
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Unknown.
     */
    @:native("unk_x20")
    extern public var unk_x20:UInt64;

    /**
     * NotifWeeklyScheduleAlarmSetting
     *
     * @see switchLib.services.NotifWeeklyScheduleAlarmSetting
     */
    @:native("schedule")
    extern public var schedule:NotifWeeklyScheduleAlarmSetting;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Data extracted from NotifWeeklyScheduleAlarmSetting::settings. This uses local-time.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NotifAlarmTime")
@:structAccess
extern class NotifAlarmTime {
    /**
     * Hour.
     */
    @:native("hour")
    extern public var hour:Int32;

    /**
     * Minute.
     */
    @:native("minute")
    extern public var minute:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
