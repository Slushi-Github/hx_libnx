// pctl.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Pctl {
    /**
     * Initialize pctl.
     *
     * @return ResultType
     */
    @:native("pctlInitialize")
    extern public static function pctlInitialize():ResultType;

    /**
     * Exit pctl.
     */
    @:native("pctlExit")
    extern public static function pctlExit():Void;

    /**
     * Gets the Service object for the actual pctl service session.
     *
     * @return Pointer<Service>
     */
    @:native("pctlGetServiceSession")
    extern public static function pctlGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for IParentalControlService.
     *
     * @return Pointer<Service>
     */
    @:native("pctlGetServiceSession_Service")
    extern public static function pctlGetServiceSession_Service():Pointer<Service>;

    /**
     * Gets whether Parental Controls restrictions are temporarily unlocked.
     *
     * @param flag
     *
     * @return ResultType
     */
    @:native("pctlIsRestrictionTemporaryUnlocked")
    extern public static function pctlIsRestrictionTemporaryUnlocked(flag:Pointer<Bool>):ResultType;

    /**
     * Confirm whether VrMode is allowed. Only available with [4.0.0+].
     *
     * @return ResultType
     */
    @:native("pctlConfirmStereoVisionPermission")
    extern public static function pctlConfirmStereoVisionPermission():ResultType;

    /**
     * Gets whether Parental Controls are enabled.
     *
     * @param flag
     *
     * @return ResultType
     */
    @:native("pctlIsRestrictionEnabled")
    extern public static function pctlIsRestrictionEnabled(flag:Pointer<Bool>):ResultType;

    /**
     * Gets whether Parental Controls are enabled.
     *
     * @param safety_level
     *
     * @return ResultType
     */
    @:native("pctlGetSafetyLevel")
    extern public static function pctlGetSafetyLevel(safety_level:Pointer<UInt32>):ResultType;

    /**
     * Returns the current restrictions settings.
     *
     * @param settings
     *
     * @return ResultType
     */
    @:native("pctlGetCurrentSettings")
    extern public static function pctlGetCurrentSettings(settings:Pointer<PctlRestrictionSettings>):ResultType;

    /**
     * Gets the count of applications that have free communication.
     *
     * @param count
     *
     * @return ResultType
     */
    @:native("pctlGetFreeCommunicationApplicationListCount")
    extern public static function pctlGetFreeCommunicationApplicationListCount(count:Pointer<UInt32>):ResultType;

    /**
     * Reset the confirmation done by pctlConfirmStereoVisionPermission. Only available with
     * [5.0.0+].
     *
     * @see switchLib.services.Pctl.pctlConfirmStereoVisionPermission
     *
     * @return ResultType
     */
    @:native("pctlResetConfirmedStereoVisionPermission")
    extern public static function pctlResetConfirmedStereoVisionPermission():ResultType;

    /**
     * Gets whether VrMode is allowed. Only available with [5.0.0+].
     *
     * @param flag
     *
     * @return ResultType
     */
    @:native("pctlIsStereoVisionPermitted")
    extern public static function pctlIsStereoVisionPermitted(flag:Pointer<Bool>):ResultType;

    /**
     * Confirm whether pairing is active.
     *
     * @param flag
     *
     * @return ResultType
     */
    @:native("pctlIsPairingActive")
    extern public static function pctlIsPairingActive(flag:Pointer<Bool>):ResultType;

    /**
     * Returns the synchronization event.
     *
     * @param out_event
     *
     * @return ResultType
     */
    @:native("pctlGetSynchronizationEvent")
    extern public static function pctlGetSynchronizationEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Returns the supension event.
     *
     * @param out_event
     *
     * @return ResultType
     */
    @:native("pctlGetPlayTimerEventToRequestSuspension")
    extern public static function pctlGetPlayTimerEventToRequestSuspension(out_event:Pointer<Event>):ResultType;

    /**
     * Confirm whether play timer alarm is disabled. Only available with [4.0.0+].
     *
     * @param flag
     *
     * @return ResultType
     */
    @:native("pctlIsPlayTimerAlarmDisabled")
    extern public static function pctlIsPlayTimerAlarmDisabled(flag:Pointer<Bool>):ResultType;

    /**
     * Returns the unlinked event.
     *
     * @param out_event
     *
     * @return ResultType
     */
    @:native("pctlGetUnlinkedEvent")
    extern public static function pctlGetUnlinkedEvent(out_event:Pointer<Event>):ResultType;
}

/**
 * PctlRestrictionSettings structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PctlRestrictionSettings")
@:structAccess
extern class PctlRestrictionSettings {
    /**
     * rating_age
     */
    @:native("rating_age")
    extern public var rating_age:UInt8;

    /**
     * sns_post_restriction
     */
    @:native("sns_post_restriction")
    extern public var sns_post_restriction:Bool;

    /**
     * free_communication_restriction
     */
    @:native("free_communication_restriction")
    extern public var free_communication_restriction:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
