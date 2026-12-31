// driver.h

package switchLib.audio;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.*;
import switchLib.services.*;
import switchLib.services.*;
import switchLib.services.*;
import switchLib.audio.Audio;
import switchLib.services.AudRen;

/**
 * AudioDriverEtc structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioDriverEtc")
@:structAccess
extern class AudioDriverEtc {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererChannelInfoIn structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererChannelInfoIn")
@:structAccess
extern class AudioRendererChannelInfoIn {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererMemPoolInfoIn structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererMemPoolInfoIn")
@:structAccess
extern class AudioRendererMemPoolInfoIn {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererMixInfoIn structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererMixInfoIn")
@:structAccess
extern class AudioRendererMixInfoIn {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererSinkInfoIn structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererSinkInfoIn")
@:structAccess
extern class AudioRendererSinkInfoIn {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererVoiceInfoIn structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererVoiceInfoIn")
@:structAccess
extern class AudioRendererVoiceInfoIn {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioDriverWaveBufState structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioDriverWaveBufState")
extern class AudioDriverWaveBufState {
    /**
     * AudioDriverWaveBufState Free
     */
    @:native("AudioDriverWaveBufState_Free")
    extern public static var AudioDriverWaveBufState_Free(default, never):Int;
    @:native("AudioDriverWaveBufState_Waiting")
    extern public static var AudioDriverWaveBufState_Waiting(default, never):Int;

    /**
     * AudioDriverWaveBufState Queued
     */
    @:native("AudioDriverWaveBufState_Queued")
    extern public static var AudioDriverWaveBufState_Queued(default, never):Int;

    /**
     * AudioDriverWaveBufState Playing
     */
    @:native("AudioDriverWaveBufState_Playing")
    extern public static var AudioDriverWaveBufState_Playing(default, never):Int;

    /**
     * AudioDriverWaveBufState Done
     */
    @:native("AudioDriverWaveBufState_Done")
    extern public static var AudioDriverWaveBufState_Done(default, never):Int;
}

/**
 * @author fincs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Driver {
    /**
     * @param d
     * @param config
     * @param num_final_mix_channels
     *
     * @return ResultType
     */
    @:native("audrvCreate")
    extern public static function audrvCreate(d:Pointer<AudioDriver>, config:ConstPointer<AudioRendererConfig>, num_final_mix_channels:Int):ResultType;

    /**
     * @param d
     *
     * @return ResultType
     */
    @:native("audrvUpdate")
    extern public static function audrvUpdate(d:Pointer<AudioDriver>):ResultType;

    /**
     * @param d
     */
    @:native("audrvClose")
    extern public static function audrvClose(d:Pointer<AudioDriver>):Void;

    /**
     * @param d
     * @param buffer
     * @param size
     *
     * @return Int
     */
    @:native("audrvMemPoolAdd")
    extern public static function audrvMemPoolAdd(d:Pointer<AudioDriver>, buffer:CppVoid, size:SizeT):Int;

    /**
     * @param d
     * @param id
     *
     * @return Bool
     */
    @:native("audrvMemPoolRemove")
    extern public static function audrvMemPoolRemove(d:Pointer<AudioDriver>, id:Int):Bool;

    /**
     * @param d
     * @param id
     *
     * @return Bool
     */
    @:native("audrvMemPoolAttach")
    extern public static function audrvMemPoolAttach(d:Pointer<AudioDriver>, id:Int):Bool;

    /**
     * @param d
     * @param id
     *
     * @return Bool
     */
    @:native("audrvMemPoolDetach")
    extern public static function audrvMemPoolDetach(d:Pointer<AudioDriver>, id:Int):Bool;

    /**
     * @param d
     * @param id
     * @param num_channels
     * @param format
     * @param sample_rate
     *
     * @return Bool
     */
    @:native("audrvVoiceInit")
    extern public static function audrvVoiceInit(d:Pointer<AudioDriver>, id:Int, num_channels:Int, format:Int, sample_rate:Int):Bool;

    /**
     * @param d
     * @param id
     */
    @:native("audrvVoiceDrop")
    extern public static function audrvVoiceDrop(d:Pointer<AudioDriver>, id:Int):Void;

    /**
     * @param d
     * @param id
     */
    @:native("audrvVoiceStop")
    extern public static function audrvVoiceStop(d:Pointer<AudioDriver>, id:Int):Void;

    /**
     * @param d
     * @param id
     *
     * @return Bool
     */
    @:native("audrvVoiceIsPaused")
    extern public static function audrvVoiceIsPaused(d:Pointer<AudioDriver>, id:Int):Bool;

    /**
     * @param d
     * @param id
     *
     * @return Bool
     */
    @:native("audrvVoiceIsPlaying")
    extern public static function audrvVoiceIsPlaying(d:Pointer<AudioDriver>, id:Int):Bool;

    /**
     * @param d
     * @param id
     * @param wavebuf
     *
     * @return Bool
     */
    @:native("audrvVoiceAddWaveBuf")
    extern public static function audrvVoiceAddWaveBuf(d:Pointer<AudioDriver>, id:Int, wavebuf:Pointer<AudioDriverWaveBuf>):Bool;

    /**
     * @param d
     * @param id
     *
     * @return UInt32
     */
    @:native("audrvVoiceGetWaveBufSeq")
    extern public static function audrvVoiceGetWaveBufSeq(d:Pointer<AudioDriver>, id:Int):UInt32;

    /**
     * @param d
     * @param id
     *
     * @return UInt32
     */
    @:native("audrvVoiceGetPlayedSampleCount")
    extern public static function audrvVoiceGetPlayedSampleCount(d:Pointer<AudioDriver>, id:Int):UInt32;

    /**
     * @param d
     * @param id
     *
     * @return UInt32
     */
    @:native("audrvVoiceGetVoiceDropsCount")
    extern public static function audrvVoiceGetVoiceDropsCount(d:Pointer<AudioDriver>, id:Int):UInt32;

    /**
     * @param d
     * @param id
     * @param biquad_id
     * @param a0
     * @param a1
     * @param a2
     * @param b0
     * @param b1
     * @param b2
     */
    @:native("audrvVoiceSetBiquadFilter")
    extern public static function audrvVoiceSetBiquadFilter(d:Pointer<AudioDriver>, id:Int, biquad_id:Int, a0:Float, a1:Float, a2:Float, b0:Float, b1:Float, b2:Float):Void;

    /**
     * @param d
     * @param sample_rate
     * @param num_channels
     *
     * @return Int
     */
    @:native("audrvMixAdd")
    extern public static function audrvMixAdd(d:Pointer<AudioDriver>, sample_rate:Int, num_channels:Int):Int;

    /**
     * @param d
     * @param id
     */
    @:native("audrvMixRemove")
    extern public static function audrvMixRemove(d:Pointer<AudioDriver>, id:Int):Void;

    /**
     * @param d
     * @param device_name
     * @param num_channels
     * @param channel_ids
     *
     * @return Int
     */
    @:native("audrvDeviceSinkAdd")
    extern public static function audrvDeviceSinkAdd(d:Pointer<AudioDriver>, device_name:ConstCharStar, num_channels:Int, channel_ids:ConstPointer<UInt8>):Int;

    /**
     * @param d
     * @param id
     */
    @:native("audrvSinkRemove")
    extern public static function audrvSinkRemove(d:Pointer<AudioDriver>, id:Int):Void;
}

/**
 * AudioDriver structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioDriver")
@:structAccess
extern class AudioDriver {
    /**
     * etc
     */
    @:native("etc")
    extern public var etc:Pointer<AudioDriverEtc>;

    /**
     * Gets the default configuration for MomentProcessor.
     */
    @:native("config")
    extern public var config:AudioRendererConfig;

    /**
     * in_mempools
     */
    @:native("in_mempools")
    extern public var in_mempools:Pointer<AudioRendererMemPoolInfoIn>;

    /**
     * in_channels
     */
    @:native("in_channels")
    extern public var in_channels:Pointer<AudioRendererChannelInfoIn>;

    /**
     * in_voices
     */
    @:native("in_voices")
    extern public var in_voices:Pointer<AudioRendererVoiceInfoIn>;

    /**
     * in_mixes
     */
    @:native("in_mixes")
    extern public var in_mixes:Pointer<AudioRendererMixInfoIn>;

    /**
     * in_sinks
     */
    @:native("in_sinks")
    extern public var in_sinks:Pointer<AudioRendererSinkInfoIn>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioDriverWaveBuf structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioDriverWaveBuf")
@:structAccess
extern class AudioDriverWaveBuf {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudioRendererConfig structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudioRendererConfig")
@:structAccess
extern class AudioRendererConfig {
    /**
     * output_rate
     */
    @:native("output_rate")
    extern public var output_rate:Int;

    /**
     * num_voices
     */
    @:native("num_voices")
    extern public var num_voices:Int;

    /**
     * num_effects
     */
    @:native("num_effects")
    extern public var num_effects:Int;

    /**
     * num_sinks
     */
    @:native("num_sinks")
    extern public var num_sinks:Int;

    /**
     * num_mix_objs
     */
    @:native("num_mix_objs")
    extern public var num_mix_objs:Int;

    /**
     * num_mix_buffers
     */
    @:native("num_mix_buffers")
    extern public var num_mix_buffers:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
