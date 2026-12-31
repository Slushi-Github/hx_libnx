// audout.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.audio.Audio;

/**
 * AudioOutState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioOutState")
extern class AudioOutState {
    /**
     * AudioOutState Started
     */
    @:native("AudioOutState_Started")
    extern public static var AudioOutState_Started(default, never):Int;

    /**
     * AudioOutState Stopped
     */
    @:native("AudioOutState_Stopped")
    extern public static var AudioOutState_Stopped(default, never):Int;
}

/**
 * @author hexkyz, TotalJustice
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class AudOut {
    /**
     * Initialize audout.
     *
     * @return ResultType
     */
    @:native("audoutInitialize")
    extern public static function audoutInitialize():ResultType;

    /**
     * Exit audout.
     */
    @:native("audoutExit")
    extern public static function audoutExit():Void;

    /**
     * Initialize audout:a. Removed in [11.0.0].
     *
     * @return ResultType
     */
    @:native("audoutaInitialize")
    extern public static function audoutaInitialize():ResultType;

    /**
     * Exit audout:a.
     */
    @:native("audoutaExit")
    extern public static function audoutaExit():Void;

    /**
     * Initialize audout:d. Removed in [11.0.0].
     *
     * @return ResultType
     */
    @:native("audoutdInitialize")
    extern public static function audoutdInitialize():ResultType;

    /**
     * Exit audout:d.
     */
    @:native("audoutdExit")
    extern public static function audoutdExit():Void;

    /**
     * Gets the Service object for the actual audout service session.
     *
     * @return Pointer<Service>
     */
    @:native("audoutGetServiceSession")
    extern public static function audoutGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for IAudioOut.
     *
     * @return Pointer<Service>
     */
    @:native("audoutGetServiceSession_AudioOut")
    extern public static function audoutGetServiceSession_AudioOut():Pointer<Service>;

    /**
     * Gets the Service for audout:a.
     *
     * @return Pointer<Service>
     */
    @:native("audoutaGetServiceSession")
    extern public static function audoutaGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service for audout:d.
     *
     * @return Pointer<Service>
     */
    @:native("audoutdGetServiceSession")
    extern public static function audoutdGetServiceSession():Pointer<Service>;

    /**
     * @param DeviceNames
     * @param count
     * @param DeviceNamesCount
     *
     * @return ResultType
     */
    @:native("audoutListAudioOuts")
    extern public static function audoutListAudioOuts(DeviceNames:Pointer<Char>, count:Int32, DeviceNamesCount:Pointer<UInt32>):ResultType;

    /**
     * @param DeviceNameIn
     * @param DeviceNameOut
     * @param SampleRateIn
     * @param ChannelCountIn
     * @param SampleRateOut
     * @param ChannelCountOut
     * @param Format
     * @param State
     *
     * @return ResultType
     */
    @:native("audoutOpenAudioOut")
    extern public static function audoutOpenAudioOut(DeviceNameIn:ConstCharStar, DeviceNameOut:Pointer<Char>, SampleRateIn:UInt32, ChannelCountIn:UInt32, SampleRateOut:Pointer<UInt32>, ChannelCountOut:Pointer<UInt32>, Format:Pointer<PcmFormat>, State:Pointer<AudioOutState>):ResultType;

    /**
     * @param State
     *
     * @return ResultType
     */
    @:native("audoutGetAudioOutState")
    extern public static function audoutGetAudioOutState(State:Pointer<AudioOutState>):ResultType;

    /**
     * @return ResultType
     */
    @:native("audoutStartAudioOut")
    extern public static function audoutStartAudioOut():ResultType;

    /**
     * @return ResultType
     */
    @:native("audoutStopAudioOut")
    extern public static function audoutStopAudioOut():ResultType;

    /**
     * Submits an AudioOutBuffer for playing.
     *
     * @param Buffer
     *
     * @see switchLib.services.AudioOutBuffer
     *
     * @return ResultType
     */
    @:native("audoutAppendAudioOutBuffer")
    extern public static function audoutAppendAudioOutBuffer(Buffer:Pointer<AudioOutBuffer>):ResultType;

    /**
     * @param Buffer
     * @param ReleasedBuffersCount
     *
     * @return ResultType
     */
    @:native("audoutGetReleasedAudioOutBuffer")
    extern public static function audoutGetReleasedAudioOutBuffer(Buffer:Pointer<Pointer<AudioOutBuffer>>, ReleasedBuffersCount:Pointer<UInt32>):ResultType;

    /**
     * @param Buffer
     * @param ContainsBuffer
     *
     * @return ResultType
     */
    @:native("audoutContainsAudioOutBuffer")
    extern public static function audoutContainsAudioOutBuffer(Buffer:Pointer<AudioOutBuffer>, ContainsBuffer:Pointer<Bool>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param count
     *
     * @return ResultType
     */
    @:native("audoutGetAudioOutBufferCount")
    extern public static function audoutGetAudioOutBufferCount(count:Pointer<UInt32>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param count
     *
     * @return ResultType
     */
    @:native("audoutGetAudioOutPlayedSampleCount")
    extern public static function audoutGetAudioOutPlayedSampleCount(count:Pointer<UInt64>):ResultType;

    /**
     * Only available with [4.0.0+].
     *
     * @param flushed
     *
     * @return ResultType
     */
    @:native("audoutFlushAudioOutBuffers")
    extern public static function audoutFlushAudioOutBuffers(flushed:Pointer<Bool>):ResultType;

    /**
     * Only available with [6.0.0+].
     *
     * @param volume
     *
     * @return ResultType
     */
    @:native("audoutSetAudioOutVolume")
    extern public static function audoutSetAudioOutVolume(volume:Float):ResultType;

    /**
     * Only available with [6.0.0+].
     *
     * @param volume
     *
     * @return ResultType
     */
    @:native("audoutGetAudioOutVolume")
    extern public static function audoutGetAudioOutVolume(volume:Pointer<Float>):ResultType;

    /**
     * Submits an audio sample data buffer for playing and waits for it to finish playing.
     * Uses audoutAppendAudioOutBuffer and audoutWaitPlayFinish internally.
     *
     * @param source AudioOutBuffer containing the source sample data to be played.
     * @param released AudioOutBuffer to receive the played buffer after being released.
     *
     * @see switchLib.services.AudOut.audoutAppendAudioOutBuffer
     * @see switchLib.services.AudOut.audoutWaitPlayFinish
     *
     * @return ResultType
     */
    @:native("audoutPlayBuffer")
    extern public static function audoutPlayBuffer(source:Pointer<AudioOutBuffer>, released:Pointer<Pointer<AudioOutBuffer>>):ResultType;

    /**
     * Waits for audio playback to finish.
     *
     * @param released AudioOutBuffer to receive the first played buffer after being released.
     * @param released_count Pointer to receive the number of played buffers.
     * @param timeout Timeout value, use UINT64_MAX to wait until all finished.
     *
     * @return ResultType
     */
    @:native("audoutWaitPlayFinish")
    extern public static function audoutWaitPlayFinish(released:Pointer<Pointer<AudioOutBuffer>>, released_count:Pointer<UInt32>, timeout:UInt64):ResultType;

    /**
     * These return the state associated with the currently active audio output device.
     *
     * @return UInt32
     */
    @:native("audoutGetSampleRate")
    extern public static function audoutGetSampleRate():UInt32;

    /**
     * @return UInt32
     */
    @:native("audoutGetChannelCount")
    extern public static function audoutGetChannelCount():UInt32;

    /**
     * @return Int
     */
    @:native("audoutGetPcmFormat")
    extern public static function audoutGetPcmFormat():Int;

    /**
     * @return Int
     */
    @:native("audoutGetDeviceState")
    extern public static function audoutGetDeviceState():Int;

    /**
     * @param pid
     * @param delay
     *
     * @return ResultType
     */
    @:native("audoutaRequestSuspend")
    extern public static function audoutaRequestSuspend(pid:UInt64, delay:UInt64):ResultType;

    /**
     * @param pid
     * @param delay
     *
     * @return ResultType
     */
    @:native("audoutaRequestResume")
    extern public static function audoutaRequestResume(pid:UInt64, delay:UInt64):ResultType;

    /**
     * @param pid
     * @param volume_out
     *
     * @return ResultType
     */
    @:native("audoutaGetProcessMasterVolume")
    extern public static function audoutaGetProcessMasterVolume(pid:UInt64, volume_out:Pointer<Float>):ResultType;

    /**
     * @param pid
     * @param delay
     * @param volume
     *
     * @return ResultType
     */
    @:native("audoutaSetProcessMasterVolume")
    extern public static function audoutaSetProcessMasterVolume(pid:UInt64, delay:UInt64, volume:Float):ResultType;

    /**
     * @param pid
     * @param volume_out
     *
     * @return ResultType
     */
    @:native("audoutaGetProcessRecordVolume")
    extern public static function audoutaGetProcessRecordVolume(pid:UInt64, volume_out:Pointer<Float>):ResultType;

    /**
     * @param pid
     * @param delay
     * @param volume
     *
     * @return ResultType
     */
    @:native("audoutaSetProcessRecordVolume")
    extern public static function audoutaSetProcessRecordVolume(pid:UInt64, delay:UInt64, volume:Float):ResultType;

    /**
     * @param pid
     * @param delay
     *
     * @return ResultType
     */
    @:native("audoutdRequestSuspendForDebug")
    extern public static function audoutdRequestSuspendForDebug(pid:UInt64, delay:UInt64):ResultType;

    /**
     * @param pid
     * @param delay
     *
     * @return ResultType
     */
    @:native("audoutdRequestResumeForDebug")
    extern public static function audoutdRequestResumeForDebug(pid:UInt64, delay:UInt64):ResultType;
}

/**
 * AudioOutBuffer structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioOutBuffer")
@:structAccess
extern class AudioOutBuffer {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
