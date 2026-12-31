// audrec.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.kernel.Event;

/**
 * FinalOutputRecorderBuffer structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FinalOutputRecorderBuffer")
@:structAccess
extern class FinalOutputRecorderBuffer {
    /**
     * released_ns
     */
    @:native("released_ns")
    extern public var released_ns:UInt64;

    /**
     * next_buffer_ptr
     */
    @:native("next_buffer_ptr")
    extern public var next_buffer_ptr:UInt64;

    /**
     * sample_buffer_ptr
     */
    @:native("sample_buffer_ptr")
    extern public var sample_buffer_ptr:UInt64;

    /**
     * sample_buffer_capacity
     */
    @:native("sample_buffer_capacity")
    extern public var sample_buffer_capacity:UInt64;

    /**
     * data_size
     */
    @:native("data_size")
    extern public var data_size:UInt64;

    /**
     * data_offset
     */
    @:native("data_offset")
    extern public var data_offset:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FinalOutputRecorderParameter structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FinalOutputRecorderParameter")
@:structAccess
extern class FinalOutputRecorderParameter {
    /**
     * sample_rate
     */
    @:native("sample_rate")
    extern public var sample_rate:UInt32;

    /**
     * channel_count
     */
    @:native("channel_count")
    extern public var channel_count:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FinalOutputRecorderParameterInternal structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FinalOutputRecorderParameterInternal")
@:structAccess
extern class FinalOutputRecorderParameterInternal {
    /**
     * sample_rate
     */
    @:native("sample_rate")
    extern public var sample_rate:UInt32;

    /**
     * channel_count
     */
    @:native("channel_count")
    extern public var channel_count:UInt32;

    /**
     * sample_format
     */
    @:native("sample_format")
    extern public var sample_format:UInt32;

    /**
     * state
     */
    @:native("state")
    extern public var state:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AudrecRecorder structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AudrecRecorder")
@:structAccess
extern class AudrecRecorder {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class AudRec {
    /**
     * @return ResultType
     */
    @:native("audrecInitialize")
    extern public static function audrecInitialize():ResultType;
    @:native("audrecExit")
    extern public static function audrecExit():Void;

    /**
     * @return Pointer<Service>
     */
    @:native("audrecGetServiceSession")
    extern public static function audrecGetServiceSession():Pointer<Service>;

    /**
     * @param recorder_out
     * @param param_in
     * @param aruid
     * @param param_out
     *
     * @return ResultType
     */
    @:native("audrecOpenFinalOutputRecorder")
    extern public static function audrecOpenFinalOutputRecorder(recorder_out:Pointer<AudrecRecorder>, param_in:Pointer<FinalOutputRecorderParameter>, aruid:UInt64, param_out:Pointer<FinalOutputRecorderParameterInternal>):ResultType;

    /**
     * @param recorder
     *
     * @return ResultType
     */
    @:native("audrecRecorderStart")
    extern public static function audrecRecorderStart(recorder:Pointer<AudrecRecorder>):ResultType;

    /**
     * @param recorder
     *
     * @return ResultType
     */
    @:native("audrecRecorderStop")
    extern public static function audrecRecorderStop(recorder:Pointer<AudrecRecorder>):ResultType;

    /**
     * @param recorder
     * @param out_event
     *
     * @return ResultType
     */
    @:native("audrecRecorderRegisterBufferEvent")
    extern public static function audrecRecorderRegisterBufferEvent(recorder:Pointer<AudrecRecorder>, out_event:Pointer<Event>):ResultType;

    /**
     * @param recorder
     * @param buffer_client_ptr
     * @param param
     *
     * @return ResultType
     */
    @:native("audrecRecorderAppendFinalOutputRecorderBuffer")
    extern public static function audrecRecorderAppendFinalOutputRecorderBuffer(recorder:Pointer<AudrecRecorder>, buffer_client_ptr:UInt64, param:Pointer<FinalOutputRecorderBuffer>):ResultType;

    /**
     * @param recorder
     * @param out_buffers
     * @param inout_count
     * @param out_released
     *
     * @return ResultType
     */
    @:native("audrecRecorderGetReleasedFinalOutputRecorderBuffers")
    extern public static function audrecRecorderGetReleasedFinalOutputRecorderBuffers(recorder:Pointer<AudrecRecorder>, out_buffers:Pointer<UInt64>, inout_count:Pointer<UInt64>, out_released:Pointer<UInt64>):ResultType;

    /**
     * @param recorder
     */
    @:native("audrecRecorderClose")
    extern public static function audrecRecorderClose(recorder:Pointer<AudrecRecorder>):Void;
}
