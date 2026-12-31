// audin.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.audio.Audio;

/**
 * AudioInState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioInState")
extern class AudioInState {
    /**
     * AudioInState Started
     */
    @:native("AudioInState_Started")
    extern public static var AudioInState_Started(default, never):Int;

    /**
     * AudioInState Stopped
     */
    @:native("AudioInState_Stopped")
    extern public static var AudioInState_Stopped(default, never):Int;
}

/**
 * @author hexkyz
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class AudIn {
    /**
     * Initialize audin.
     *
     * @return ResultType
     */
    @:native("audinInitialize")
    extern public static function audinInitialize():ResultType;

    /**
     * Exit audin.
     */
    @:native("audinExit")
    extern public static function audinExit():Void;

    /**
     * Gets the Service object for the actual audin service session.
     *
     * @return Pointer<Service>
     */
    @:native("audinGetServiceSession")
    extern public static function audinGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for IAudioIn.
     *
     * @return Pointer<Service>
     */
    @:native("audinGetServiceSession_AudioIn")
    extern public static function audinGetServiceSession_AudioIn():Pointer<Service>;

    /**
     * @param DeviceNames
     * @param count
     * @param DeviceNamesCount
     *
     * @return ResultType
     */
    @:native("audinListAudioIns")
    extern public static function audinListAudioIns(DeviceNames:Pointer<Char>, count:Int32, DeviceNamesCount:Pointer<UInt32>):ResultType;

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
    @:native("audinOpenAudioIn")
    extern public static function audinOpenAudioIn(DeviceNameIn:ConstCharStar, DeviceNameOut:Pointer<Char>, SampleRateIn:UInt32, ChannelCountIn:UInt32, SampleRateOut:Pointer<UInt32>, ChannelCountOut:Pointer<UInt32>, Format:Pointer<PcmFormat>, State:Pointer<AudioInState>):ResultType;

    /**
     * @param State
     *
     * @return ResultType
     */
    @:native("audinGetAudioInState")
    extern public static function audinGetAudioInState(State:Pointer<AudioInState>):ResultType;

    /**
     * @return ResultType
     */
    @:native("audinStartAudioIn")
    extern public static function audinStartAudioIn():ResultType;

    /**
     * @return ResultType
     */
    @:native("audinStopAudioIn")
    extern public static function audinStopAudioIn():ResultType;

    /**
     * Submits an AudioInBuffer for capturing.
     *
     * @param Buffer
     *
     * @see switchLib.services.AudioInBuffer
     *
     * @return ResultType
     */
    @:native("audinAppendAudioInBuffer")
    extern public static function audinAppendAudioInBuffer(Buffer:Pointer<AudioInBuffer>):ResultType;

    /**
     * @param Buffer
     * @param ReleasedBuffersCount
     *
     * @return ResultType
     */
    @:native("audinGetReleasedAudioInBuffer")
    extern public static function audinGetReleasedAudioInBuffer(Buffer:Pointer<Pointer<AudioInBuffer>>, ReleasedBuffersCount:Pointer<UInt32>):ResultType;

    /**
     * @param Buffer
     * @param ContainsBuffer
     *
     * @return ResultType
     */
    @:native("audinContainsAudioInBuffer")
    extern public static function audinContainsAudioInBuffer(Buffer:Pointer<AudioInBuffer>, ContainsBuffer:Pointer<Bool>):ResultType;

    /**
     * Submits an audio sample data buffer for capturing and waits for it to finish capturing.
     * Uses audinAppendAudioInBuffer and audinWaitCaptureFinish internally.
     *
     * @param source AudioInBuffer containing the buffer to hold the captured sample data.
     * @param released AudioInBuffer to receive the captured buffer after being released.
     *
     * @see switchLib.services.AudIn.audinAppendAudioInBuffer
     * @see switchLib.services.AudIn.audinWaitCaptureFinish
     *
     * @return ResultType
     */
    @:native("audinCaptureBuffer")
    extern public static function audinCaptureBuffer(source:Pointer<AudioInBuffer>, released:Pointer<Pointer<AudioInBuffer>>):ResultType;

    /**
     * Waits for audio capture to finish.
     *
     * @param released AudioInBuffer to receive the first captured buffer after being released.
     * @param released_count Pointer to receive the number of captured buffers.
     * @param timeout Timeout value, use UINT64_MAX to wait until all finished.
     *
     * @return ResultType
     */
    @:native("audinWaitCaptureFinish")
    extern public static function audinWaitCaptureFinish(released:Pointer<Pointer<AudioInBuffer>>, released_count:Pointer<UInt32>, timeout:UInt64):ResultType;

    /**
     * These return the state associated with the currently active audio input device.
     *
     * @return UInt32
     */
    @:native("audinGetSampleRate")
    extern public static function audinGetSampleRate():UInt32;

    /**
     * @return UInt32
     */
    @:native("audinGetChannelCount")
    extern public static function audinGetChannelCount():UInt32;

    /**
     * @return Int
     */
    @:native("audinGetPcmFormat")
    extern public static function audinGetPcmFormat():Int;

    /**
     * @return Int
     */
    @:native("audinGetDeviceState")
    extern public static function audinGetDeviceState():Int;
}

/**
 * AudioInBuffer structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioInBuffer")
@:structAccess
extern class AudioInBuffer {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
