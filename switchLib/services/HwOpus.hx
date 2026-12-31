// hwopus.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.kernel.Tmem;

/**
 * HwopusDecoder structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HwopusDecoder")
@:structAccess
extern class HwopusDecoder {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;

    /**
     * tmem
     */
    @:native("tmem")
    extern public var tmem:TransferMemory;

    /**
     * multistream
     */
    @:native("multistream")
    extern public var multistream:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This structure is the start of opusin for hwopusDecodeInterleaved, with the actual opus packet
 * following this.
 * These fields are big-endian.
 *
 * @see switchLib.services.HwOpus.hwopusDecodeInterleaved
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HwopusHeader")
@:structAccess
extern class HwopusHeader {
    /**
     * Size of the packet following this header.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * Indicates the final range of the codec encoder's entropy coder. This can be left at zero.
     */
    @:native("final_range")
    extern public var final_range:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Used internally.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("HwopusMultistreamState")
@:structAccess
extern class HwopusMultistreamState {
    /**
     * SampleRate
     */
    @:native("SampleRate")
    extern public var SampleRate:Int32;

    /**
     * ChannelCount
     */
    @:native("ChannelCount")
    extern public var ChannelCount:Int32;

    /**
     * TotalStreamCount
     */
    @:native("TotalStreamCount")
    extern public var TotalStreamCount:Int32;

    /**
     * StereoStreamCount
     */
    @:native("StereoStreamCount")
    extern public var StereoStreamCount:Int32;

    /**
     * channel_mapping
     */
    @:native("channel_mapping")
    extern public var channel_mapping:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class HwOpus {
    /**
     * Decodes opus data.
     *
     * @param decoder
     * @param DecodedDataSize
     * @param DecodedSampleCount
     * @param opusin
     * @param opusin_size
     * @param pcmbuf
     * @param pcmbuf_size
     *
     * @return ResultType
     */
    @:native("hwopusDecodeInterleaved")
    extern public static function hwopusDecodeInterleaved(decoder:Pointer<HwopusDecoder>, DecodedDataSize:Pointer<Int32>, DecodedSampleCount:Pointer<Int32>, opusin:ConstPointer<CppVoid>, opusin_size:SizeT, pcmbuf:Pointer<Int16>, pcmbuf_size:SizeT):ResultType;

    /**
     * @param decoder
     */
    @:native("hwopusDecoderExit")
    extern public static function hwopusDecoderExit(decoder:Pointer<HwopusDecoder>):Void;

    /**
     * @param decoder
     * @param SampleRate
     * @param ChannelCount
     *
     * @return ResultType
     */
    @:native("hwopusDecoderInitialize")
    extern public static function hwopusDecoderInitialize(decoder:Pointer<HwopusDecoder>, SampleRate:Int32, ChannelCount:Int32):ResultType;

    /**
     * Only available on [3.0.0+].
     * See libopus multistream docs.
     *
     * @param decoder
     * @param SampleRate
     * @param ChannelCount
     * @param TotalStreamCount
     * @param StereoStreamCount
     * @param channel_mapping
     *
     * @return ResultType
     */
    @:native("hwopusDecoderMultistreamInitialize")
    extern public static function hwopusDecoderMultistreamInitialize(decoder:Pointer<HwopusDecoder>, SampleRate:Int32, ChannelCount:Int32, TotalStreamCount:Int32, StereoStreamCount:Int32, channel_mapping:Pointer<UInt8>):ResultType;
}
