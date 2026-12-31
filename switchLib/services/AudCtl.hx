// audctl.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * AudioTarget structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioTarget")
extern class AudioTarget {
    /**
     * AudioTarget Invalid
     */
    @:native("AudioTarget_Invalid")
    extern public static var AudioTarget_Invalid(default, never):Int;

    /**
     * AudioTarget Speaker
     */
    @:native("AudioTarget_Speaker")
    extern public static var AudioTarget_Speaker(default, never):Int;

    /**
     * AudioTarget Headphone
     */
    @:native("AudioTarget_Headphone")
    extern public static var AudioTarget_Headphone(default, never):Int;

    /**
     * AudioTarget Tv
     */
    @:native("AudioTarget_Tv")
    extern public static var AudioTarget_Tv(default, never):Int;

    /**
     * AudioTarget UsbOutputDevice
     */
    @:native("AudioTarget_UsbOutputDevice")
    extern public static var AudioTarget_UsbOutputDevice(default, never):Int;

    /**
     * AudioTarget Bluetooth
     */
    @:native("AudioTarget_Bluetooth")
    extern public static var AudioTarget_Bluetooth(default, never):Int;
}

/**
 * AudioOutputMode structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioOutputMode")
extern class AudioOutputMode {
    /**
     * AudioOutputMode Invalid
     */
    @:native("AudioOutputMode_Invalid")
    extern public static var AudioOutputMode_Invalid(default, never):Int;

    /**
     * AudioOutputMode Pcm1ch
     */
    @:native("AudioOutputMode_Pcm1ch")
    extern public static var AudioOutputMode_Pcm1ch(default, never):Int;

    /**
     * AudioOutputMode Pcm2ch
     */
    @:native("AudioOutputMode_Pcm2ch")
    extern public static var AudioOutputMode_Pcm2ch(default, never):Int;

    /**
     * AudioOutputMode Pcm6ch
     */
    @:native("AudioOutputMode_Pcm6ch")
    extern public static var AudioOutputMode_Pcm6ch(default, never):Int;

    /**
     * AudioOutputMode PcmAuto
     */
    @:native("AudioOutputMode_PcmAuto")
    extern public static var AudioOutputMode_PcmAuto(default, never):Int;
}

/**
 * AudioForceMutePolicy structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioForceMutePolicy")
extern class AudioForceMutePolicy {
    /**
     * AudioForceMutePolicy Disable
     */
    @:native("AudioForceMutePolicy_Disable")
    extern public static var AudioForceMutePolicy_Disable(default, never):Int;

    /**
     * AudioForceMutePolicy SpeakerMuteOnHeadphoneUnplugged
     */
    @:native("AudioForceMutePolicy_SpeakerMuteOnHeadphoneUnplugged")
    extern public static var AudioForceMutePolicy_SpeakerMuteOnHeadphoneUnplugged(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioHeadphoneOutputLevelMode")
extern class AudioHeadphoneOutputLevelMode {
    /**
     * AudioHeadphoneOutputLevelMode Normal
     */
    @:native("AudioHeadphoneOutputLevelMode_Normal")
    extern public static var AudioHeadphoneOutputLevelMode_Normal(default, never):Int;

    /**
     * AudioHeadphoneOutputLevelMode HighPower
     */
    @:native("AudioHeadphoneOutputLevelMode_HighPower")
    extern public static var AudioHeadphoneOutputLevelMode_HighPower(default, never):Int;
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class AudCtl {
    /**
     * @return ResultType
     */
    @:native("audctlInitialize")
    extern public static function audctlInitialize():ResultType;
    @:native("audctlExit")
    extern public static function audctlExit():Void;

    /**
     * @return Pointer<Service>
     */
    @:native("audctlGetServiceSession")
    extern public static function audctlGetServiceSession():Pointer<Service>;

    /**
     * @param volume_out
     * @param target
     *
     * @return ResultType
     */
    @:native("audctlGetTargetVolume")
    extern public static function audctlGetTargetVolume(volume_out:Pointer<Int32>, target:Int):ResultType;

    /**
     * @param target
     * @param volume
     *
     * @return ResultType
     */
    @:native("audctlSetTargetVolume")
    extern public static function audctlSetTargetVolume(target:Int, volume:Int32):ResultType;

    /**
     * @param volume_out
     *
     * @return ResultType
     */
    @:native("audctlGetTargetVolumeMin")
    extern public static function audctlGetTargetVolumeMin(volume_out:Pointer<Int32>):ResultType;

    /**
     * @param volume_out
     *
     * @return ResultType
     */
    @:native("audctlGetTargetVolumeMax")
    extern public static function audctlGetTargetVolumeMax(volume_out:Pointer<Int32>):ResultType;

    /**
     * @param mute_out
     * @param target
     *
     * @return ResultType
     */
    @:native("audctlIsTargetMute")
    extern public static function audctlIsTargetMute(mute_out:Pointer<Bool>, target:Int):ResultType;

    /**
     * @param target
     * @param mute
     *
     * @return ResultType
     */
    @:native("audctlSetTargetMute")
    extern public static function audctlSetTargetMute(target:Int, mute:Bool):ResultType;

    /**
     * @param connected_out
     * @param target
     *
     * @return ResultType
     */
    @:native("audctlIsTargetConnected")
    extern public static function audctlIsTargetConnected(connected_out:Pointer<Bool>, target:Int):ResultType;

    /**
     * @param target
     * @param fade_in_ns
     * @param fade_out_ns
     *
     * @return ResultType
     */
    @:native("audctlSetDefaultTarget")
    extern public static function audctlSetDefaultTarget(target:Int, fade_in_ns:UInt64, fade_out_ns:UInt64):ResultType;

    /**
     * @param target_out
     *
     * @return ResultType
     */
    @:native("audctlGetDefaultTarget")
    extern public static function audctlGetDefaultTarget(target_out:Pointer<AudioTarget>):ResultType;

    /**
     * @param mode_out
     * @param target
     *
     * @return ResultType
     */
    @:native("audctlGetAudioOutputMode")
    extern public static function audctlGetAudioOutputMode(mode_out:Pointer<AudioOutputMode>, target:Int):ResultType;

    /**
     * @param target
     * @param mode
     *
     * @return ResultType
     */
    @:native("audctlSetAudioOutputMode")
    extern public static function audctlSetAudioOutputMode(target:Int, mode:Int):ResultType;

    /**
     * @param policy
     *
     * @return ResultType
     */
    @:native("audctlSetForceMutePolicy")
    extern public static function audctlSetForceMutePolicy(policy:Int):ResultType;

    /**
     * @param policy_out
     *
     * @return ResultType
     */
    @:native("audctlGetForceMutePolicy")
    extern public static function audctlGetForceMutePolicy(policy_out:Pointer<AudioForceMutePolicy>):ResultType;

    /**
     * @param mode_out
     * @param target
     *
     * @return ResultType
     */
    @:native("audctlGetOutputModeSetting")
    extern public static function audctlGetOutputModeSetting(mode_out:Pointer<AudioOutputMode>, target:Int):ResultType;

    /**
     * @param target
     * @param mode
     *
     * @return ResultType
     */
    @:native("audctlSetOutputModeSetting")
    extern public static function audctlSetOutputModeSetting(target:Int, mode:Int):ResultType;

    /**
     * @param target
     *
     * @return ResultType
     */
    @:native("audctlSetOutputTarget")
    extern public static function audctlSetOutputTarget(target:Int):ResultType;

    /**
     * @param enable
     *
     * @return ResultType
     */
    @:native("audctlSetInputTargetForceEnabled")
    extern public static function audctlSetInputTargetForceEnabled(enable:Bool):ResultType;

    /**
     * @param mode
     *
     * @return ResultType
     */
    @:native("audctlSetHeadphoneOutputLevelMode")
    extern public static function audctlSetHeadphoneOutputLevelMode(mode:Int):ResultType;

    /**
     * @param mode_out
     *
     * @return ResultType
     */
    @:native("audctlGetHeadphoneOutputLevelMode")
    extern public static function audctlGetHeadphoneOutputLevelMode(mode_out:Pointer<AudioHeadphoneOutputLevelMode>):ResultType;

    /**
     * @param event_out
     *
     * @return ResultType
     */
    @:native("audctlAcquireAudioVolumeUpdateEventForPlayReport")
    extern public static function audctlAcquireAudioVolumeUpdateEventForPlayReport(event_out:Pointer<Event>):ResultType;

    /**
     * @param event_out
     *
     * @return ResultType
     */
    @:native("audctlAcquireAudioOutputDeviceUpdateEventForPlayReport")
    extern public static function audctlAcquireAudioOutputDeviceUpdateEventForPlayReport(event_out:Pointer<Event>):ResultType;

    /**
     * @param target_out
     *
     * @return ResultType
     */
    @:native("audctlGetAudioOutputTargetForPlayReport")
    extern public static function audctlGetAudioOutputTargetForPlayReport(target_out:Pointer<AudioTarget>):ResultType;

    /**
     * @return ResultType
     */
    @:native("audctlNotifyHeadphoneVolumeWarningDisplayedEvent")
    extern public static function audctlNotifyHeadphoneVolumeWarningDisplayedEvent():ResultType;

    /**
     * @param volume
     *
     * @return ResultType
     */
    @:native("audctlSetSystemOutputMasterVolume")
    extern public static function audctlSetSystemOutputMasterVolume(volume:Float):ResultType;

    /**
     * @param volume_out
     *
     * @return ResultType
     */
    @:native("audctlGetSystemOutputMasterVolume")
    extern public static function audctlGetSystemOutputMasterVolume(volume_out:Pointer<Float>):ResultType;

    /**
     * @param target
     *
     * @return ResultType
     */
    @:native("audctlGetActiveOutputTarget")
    extern public static function audctlGetActiveOutputTarget(target:Pointer<AudioTarget>):ResultType;
}
