// audren.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;
import switchLib.audio.Driver;
import switchLib.audio.Audio;

/**
 * AudioRendererUpdateDataHeader structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererUpdateDataHeader")
@:structAccess
extern class AudioRendererUpdateDataHeader {
    /**
     * revision
     */
    @:native("revision")
    extern public var revision:UInt32;

    /**
     * behavior_sz
     */
    @:native("behavior_sz")
    extern public var behavior_sz:UInt32;

    /**
     * mempools_sz
     */
    @:native("mempools_sz")
    extern public var mempools_sz:UInt32;

    /**
     * voices_sz
     */
    @:native("voices_sz")
    extern public var voices_sz:UInt32;

    /**
     * channels_sz
     */
    @:native("channels_sz")
    extern public var channels_sz:UInt32;

    /**
     * effects_sz
     */
    @:native("effects_sz")
    extern public var effects_sz:UInt32;

    /**
     * mixes_sz
     */
    @:native("mixes_sz")
    extern public var mixes_sz:UInt32;

    /**
     * sinks_sz
     */
    @:native("sinks_sz")
    extern public var sinks_sz:UInt32;

    /**
     * perfmgr_sz
     */
    @:native("perfmgr_sz")
    extern public var perfmgr_sz:UInt32;

    /**
     * total_sz
     */
    @:native("total_sz")
    extern public var total_sz:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererBehaviorInfoIn structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererBehaviorInfoIn")
@:structAccess
extern class AudioRendererBehaviorInfoIn {
    /**
     * revision
     */
    @:native("revision")
    extern public var revision:UInt32;

    /**
     * _padding1
     */
    @:native("_padding1")
    extern public var _padding1:UInt32;

    /**
     * flags
     */
    @:native("flags")
    extern public var flags:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererBehaviorInfoOut structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererBehaviorInfoOut")
@:structAccess
extern class AudioRendererBehaviorInfoOut {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererMemPoolInfoOut structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererMemPoolInfoOut")
@:structAccess
extern class AudioRendererMemPoolInfoOut {
    /**
     * new_state
     */
    @:native("new_state")
    extern public var new_state:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererBiquadFilter structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererBiquadFilter")
@:structAccess
extern class AudioRendererBiquadFilter {
    /**
     * enable
     */
    @:native("enable")
    extern public var enable:Bool;

    /**
     * _padding
     */
    @:native("_padding")
    extern public var _padding:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererAdpcmParameters structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererAdpcmParameters")
@:structAccess
extern class AudioRendererAdpcmParameters {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererAdpcmContext structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererAdpcmContext")
@:structAccess
extern class AudioRendererAdpcmContext {
    /**
     * index
     */
    @:native("index")
    extern public var index:UInt16;

    /**
     * history0
     */
    @:native("history0")
    extern public var history0:Int16;

    /**
     * history1
     */
    @:native("history1")
    extern public var history1:Int16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererWaveBuf structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererWaveBuf")
@:structAccess
extern class AudioRendererWaveBuf {
    /**
     * address
     */
    @:native("address")
    extern public var address:Pointer<CppVoid>;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt64;

    /**
     * start_sample_offset
     */
    @:native("start_sample_offset")
    extern public var start_sample_offset:Int32;

    /**
     * end_sample_offset
     */
    @:native("end_sample_offset")
    extern public var end_sample_offset:Int32;

    /**
     * is_looping
     */
    @:native("is_looping")
    extern public var is_looping:Bool;

    /**
     * end_of_stream
     */
    @:native("end_of_stream")
    extern public var end_of_stream:Bool;

    /**
     * sent_to_server
     */
    @:native("sent_to_server")
    extern public var sent_to_server:Bool;

    /**
     * context_addr
     */
    @:native("context_addr")
    extern public var context_addr:Pointer<CppVoid>;

    /**
     * context_sz
     */
    @:native("context_sz")
    extern public var context_sz:UInt64;

    /**
     * _padding2
     */
    @:native("_padding2")
    extern public var _padding2:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererVoiceInfoOut structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererVoiceInfoOut")
@:structAccess
extern class AudioRendererVoiceInfoOut {
    /**
     * played_sample_count
     */
    @:native("played_sample_count")
    extern public var played_sample_count:UInt64;

    /**
     * num_wavebufs_consumed
     */
    @:native("num_wavebufs_consumed")
    extern public var num_wavebufs_consumed:UInt32;

    /**
     * voice_drops_count
     */
    @:native("voice_drops_count")
    extern public var voice_drops_count:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererDownMixParameters structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererDownMixParameters")
@:structAccess
extern class AudioRendererDownMixParameters {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererDeviceSinkInfoIn structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererDeviceSinkInfoIn")
@:structAccess
extern class AudioRendererDeviceSinkInfoIn {
    /**
     * _padding1
     */
    @:native("_padding1")
    extern public var _padding1:UInt8;

    /**
     * input_count
     */
    @:native("input_count")
    extern public var input_count:UInt32;
    @:native("_padding2")
    extern public var _padding2:UInt8;

    /**
     * downmix_params_enabled
     */
    @:native("downmix_params_enabled")
    extern public var downmix_params_enabled:Bool;

    /**
     * downmix_params
     */
    @:native("downmix_params")
    extern public var downmix_params:AudioRendererDownMixParameters;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererCircularBufferSinkInfoIn structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererCircularBufferSinkInfoIn")
@:structAccess
extern class AudioRendererCircularBufferSinkInfoIn {
    /**
     * buffer_ptr
     */
    @:native("buffer_ptr")
    extern public var buffer_ptr:Pointer<CppVoid>;

    /**
     * buffer_sz
     */
    @:native("buffer_sz")
    extern public var buffer_sz:UInt32;

    /**
     * input_count
     */
    @:native("input_count")
    extern public var input_count:UInt32;

    /**
     * sample_count
     */
    @:native("sample_count")
    extern public var sample_count:UInt32;

    /**
     * last_read_offset
     */
    @:native("last_read_offset")
    extern public var last_read_offset:UInt32;

    /**
     * sample_format
     */
    @:native("sample_format")
    extern public var sample_format:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererSinkInfoOut structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererSinkInfoOut")
@:structAccess
extern class AudioRendererSinkInfoOut {
    /**
     * last_written_offset
     */
    @:native("last_written_offset")
    extern public var last_written_offset:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk1")
    extern public var unk1:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk2")
    extern public var unk2:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererPerformanceBufferInfoIn structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererPerformanceBufferInfoIn")
@:structAccess
extern class AudioRendererPerformanceBufferInfoIn {
    /**
     * detail_target
     */
    @:native("detail_target")
    extern public var detail_target:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererPerformanceBufferInfoOut structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererPerformanceBufferInfoOut")
@:structAccess
extern class AudioRendererPerformanceBufferInfoOut {
    /**
     * written_sz
     */
    @:native("written_sz")
    extern public var written_sz:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererOutputRate structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererOutputRate")
extern class AudioRendererOutputRate {
    /**
     * AudioRendererOutputRate 32kHz
     */
    @:native("AudioRendererOutputRate_32kHz")
    extern public static var AudioRendererOutputRate_32kHz(default, never):Int;

    /**
     * AudioRendererOutputRate 48kHz
     */
    @:native("AudioRendererOutputRate_48kHz")
    extern public static var AudioRendererOutputRate_48kHz(default, never):Int;
}

/**
 * AudioRendererMemPoolState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererMemPoolState")
extern class AudioRendererMemPoolState {
    /**
     * AudioRendererMemPoolState Invalid
     */
    @:native("AudioRendererMemPoolState_Invalid")
    extern public static var AudioRendererMemPoolState_Invalid(default, never):Int;

    /**
     * AudioRendererMemPoolState New
     */
    @:native("AudioRendererMemPoolState_New")
    extern public static var AudioRendererMemPoolState_New(default, never):Int;

    /**
     * AudioRendererMemPoolState RequestDetach
     */
    @:native("AudioRendererMemPoolState_RequestDetach")
    extern public static var AudioRendererMemPoolState_RequestDetach(default, never):Int;

    /**
     * AudioRendererMemPoolState Detached
     */
    @:native("AudioRendererMemPoolState_Detached")
    extern public static var AudioRendererMemPoolState_Detached(default, never):Int;

    /**
     * AudioRendererMemPoolState RequestAttach
     */
    @:native("AudioRendererMemPoolState_RequestAttach")
    extern public static var AudioRendererMemPoolState_RequestAttach(default, never):Int;

    /**
     * AudioRendererMemPoolState Attached
     */
    @:native("AudioRendererMemPoolState_Attached")
    extern public static var AudioRendererMemPoolState_Attached(default, never):Int;

    /**
     * AudioRendererMemPoolState Released
     */
    @:native("AudioRendererMemPoolState_Released")
    extern public static var AudioRendererMemPoolState_Released(default, never):Int;
}

/**
 * AudioRendererVoicePlayState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererVoicePlayState")
extern class AudioRendererVoicePlayState {
    /**
     * AudioRendererVoicePlayState Started
     */
    @:native("AudioRendererVoicePlayState_Started")
    extern public static var AudioRendererVoicePlayState_Started(default, never):Int;

    /**
     * AudioRendererVoicePlayState Stopped
     */
    @:native("AudioRendererVoicePlayState_Stopped")
    extern public static var AudioRendererVoicePlayState_Stopped(default, never):Int;

    /**
     * AudioRendererVoicePlayState Paused
     */
    @:native("AudioRendererVoicePlayState_Paused")
    extern public static var AudioRendererVoicePlayState_Paused(default, never):Int;
}

/**
 * AudioRendererSinkType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererSinkType")
extern class AudioRendererSinkType {
    /**
     * AudioRendererSinkType Invalid
     */
    @:native("AudioRendererSinkType_Invalid")
    extern public static var AudioRendererSinkType_Invalid(default, never):Int;

    /**
     * AudioRendererSinkType Device
     */
    @:native("AudioRendererSinkType_Device")
    extern public static var AudioRendererSinkType_Device(default, never):Int;

    /**
     * AudioRendererSinkType CircularBuffer
     */
    @:native("AudioRendererSinkType_CircularBuffer")
    extern public static var AudioRendererSinkType_CircularBuffer(default, never):Int;
}

/**
 * @author fincs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class AudRen {
    /**
     * Initialize audren.
     *
     * @param config
     *
     * @return ResultType
     */
    @:native("audrenInitialize")
    extern public static function audrenInitialize(config:ConstPointer<AudioRendererConfig>):ResultType;

    /**
     * Exit audren.
     */
    @:native("audrenExit")
    extern public static function audrenExit():Void;

    /**
     * Gets the Service object for IAudioRenderer.
     *
     * @return Pointer<Service>
     */
    @:native("audrenGetServiceSession_AudioRenderer")
    extern public static function audrenGetServiceSession_AudioRenderer():Pointer<Service>;

    /**
     * Returns event that is signalled on new frame (autoclear=true).
     *
     * @return Pointer<Event>
     */
    @:native("audrenGetFrameEvent")
    extern public static function audrenGetFrameEvent():Pointer<Event>;
    @:native("audrenWaitFrame")
    extern public static function audrenWaitFrame():Void;

    /**
     * @param out_state
     *
     * @return ResultType
     */
    @:native("audrenGetState")
    extern public static function audrenGetState(out_state:Pointer<UInt32>):ResultType;

    /**
     * @param in_param_buf
     * @param in_param_buf_size
     * @param out_param_buf
     * @param out_param_buf_size
     * @param perf_buf
     * @param perf_buf_size
     *
     * @return ResultType
     */
    @:native("audrenRequestUpdateAudioRenderer")
    extern public static function audrenRequestUpdateAudioRenderer(in_param_buf:ConstPointer<CppVoid>, in_param_buf_size:SizeT, out_param_buf:CppVoid, out_param_buf_size:SizeT, perf_buf:CppVoid, perf_buf_size:SizeT):ResultType;

    /**
     * @return ResultType
     */
    @:native("audrenStartAudioRenderer")
    extern public static function audrenStartAudioRenderer():ResultType;

    /**
     * @return ResultType
     */
    @:native("audrenStopAudioRenderer")
    extern public static function audrenStopAudioRenderer():ResultType;

    /**
     * @param percent
     *
     * @return ResultType
     */
    @:native("audrenSetAudioRendererRenderingTimeLimit")
    extern public static function audrenSetAudioRendererRenderingTimeLimit(percent:Int):ResultType;
}
