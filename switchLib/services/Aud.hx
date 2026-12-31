// aud.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * @author TotalJustice
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Aud {
    /**
     * Initialize aud:a. Only available on [11.0.0+].
     *
     * @return ResultType
     */
    @:native("audaInitialize")
    extern public static function audaInitialize():ResultType;

    /**
     * Exit aud:a.
     */
    @:native("audaExit")
    extern public static function audaExit():Void;

    /**
     * Initialize aud:d. Only available on [11.0.0+].
     *
     * @return ResultType
     */
    @:native("auddInitialize")
    extern public static function auddInitialize():ResultType;

    /**
     * Exit aud:d.
     */
    @:native("auddExit")
    extern public static function auddExit():Void;

    /**
     * Gets the Service for aud:a.
     *
     * @return Pointer<Service>
     */
    @:native("audaGetServiceSession")
    extern public static function audaGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service for aud:d.
     *
     * @return Pointer<Service>
     */
    @:native("auddGetServiceSession")
    extern public static function auddGetServiceSession():Pointer<Service>;

    /**
     * @param pid
     * @param delay
     *
     * @return ResultType
     */
    @:native("audaRequestSuspendAudio")
    extern public static function audaRequestSuspendAudio(pid:UInt64, delay:UInt64):ResultType;

    /**
     * @param pid
     * @param delay
     *
     * @return ResultType
     */
    @:native("audaRequestResumeAudio")
    extern public static function audaRequestResumeAudio(pid:UInt64, delay:UInt64):ResultType;

    /**
     * @param pid
     * @param volume_out
     *
     * @return ResultType
     */
    @:native("audaGetAudioOutputProcessMasterVolume")
    extern public static function audaGetAudioOutputProcessMasterVolume(pid:UInt64, volume_out:Pointer<Float>):ResultType;

    /**
     * @param pid
     * @param delay
     * @param volume
     *
     * @return ResultType
     */
    @:native("audaSetAudioOutputProcessMasterVolume")
    extern public static function audaSetAudioOutputProcessMasterVolume(pid:UInt64, delay:UInt64, volume:Float):ResultType;

    /**
     * @param pid
     * @param volume_out
     *
     * @return ResultType
     */
    @:native("audaGetAudioInputProcessMasterVolume")
    extern public static function audaGetAudioInputProcessMasterVolume(pid:UInt64, volume_out:Pointer<Float>):ResultType;

    /**
     * @param pid
     * @param delay
     * @param volume
     *
     * @return ResultType
     */
    @:native("audaSetAudioInputProcessMasterVolume")
    extern public static function audaSetAudioInputProcessMasterVolume(pid:UInt64, delay:UInt64, volume:Float):ResultType;

    /**
     * @param pid
     * @param volume_out
     *
     * @return ResultType
     */
    @:native("audaGetAudioOutputProcessRecordVolume")
    extern public static function audaGetAudioOutputProcessRecordVolume(pid:UInt64, volume_out:Pointer<Float>):ResultType;

    /**
     * @param pid
     * @param delay
     * @param volume
     *
     * @return ResultType
     */
    @:native("audaSetAudioOutputProcessRecordVolume")
    extern public static function audaSetAudioOutputProcessRecordVolume(pid:UInt64, delay:UInt64, volume:Float):ResultType;

    /**
     * @param pid
     * @param delay
     *
     * @return ResultType
     */
    @:native("auddRequestSuspendAudioForDebug")
    extern public static function auddRequestSuspendAudioForDebug(pid:UInt64, delay:UInt64):ResultType;

    /**
     * @param pid
     * @param delay
     *
     * @return ResultType
     */
    @:native("auddRequestResumeAudioForDebug")
    extern public static function auddRequestResumeAudioForDebug(pid:UInt64, delay:UInt64):ResultType;
}
