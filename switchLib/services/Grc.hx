// grc.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.applets.*;
import switchLib.kernel.Event;
import switchLib.services.Caps;
import switchLib.kernel.Tmem;

/**
 * GameMovieTrimmer
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GrcGameMovieTrimmer")
@:structAccess
extern class GrcGameMovieTrimmer {
    /**
     * IGameMovieTrimmer
     */
    @:native("s")
    extern public var s:Service;

    /**
     * TransferMemory
     */
    @:native("tmem")
    extern public var tmem:TransferMemory;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * In order to use regular linear layout, consider calling \ref framebufferMakeLinear after the \ref
 * Framebuffer object is created.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NWindow")
extern class NWindow {
}

/**
 * Stream type values for grcdTransfer.
 *
 * @see switchLib.services.Grc.grcdTransfer
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GrcStream")
extern class GrcStream {
    /**
     * Video stream with H.264 NAL units. Official sw uses buffer size 0x32000.
     */
    @:native("GrcStream_Video")
    extern public static var GrcStream_Video(default, never):Int;

    /**
     * Audio stream with PcmFormat_Int16, 2 channels, and samplerate = 48000Hz. Official sw uses
     * buffer size 0x1000.
     */
    @:native("GrcStream_Audio")
    extern public static var GrcStream_Audio(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Grc {
    /**
     * Creates a GrcGameMovieTrimmer using appletCreateGameMovieTrimmer, uses the cmds from it to
     * trim the specified video, then closes it.
     *
     * See appletCreateGameMovieTrimmer for the requirements for using this.
     *
     * This will block until video trimming finishes.
     *
     * @param dst_movieid GrcGameMovieId for the output video.
     * @param src_movieid GrcGameMovieId for the input video.
     * @param tmem_size TransferMemory size. Official sw uses size 0x2000000.
     * @param thumbnail Optional, can be NULL. RGBA8 1280x720 thumbnail image data.
     * @param start Start timestamp in 0.5s units.
     * @param end End timestamp in 0.5s units.
     *
     * @see switchLib.services.GrcGameMovieTrimmer
     * @see switchLib.services.Applet.appletCreateGameMovieTrimmer
     * @see switchLib.services.GrcGameMovieId
     *
     * @return ResultType
     */
    @:native("grcTrimGameMovie")
    extern public static function grcTrimGameMovie(dst_movieid:Pointer<GrcGameMovieId>, src_movieid:ConstPointer<GrcGameMovieId>, tmem_size:SizeT, thumbnail:ConstPointer<CppVoid>, start:Int32, end:Int32):ResultType;

    /**
     * Creates a GrcOffscreenRecordingParameter with the default values, see
     * GrcOffscreenRecordingParameter for the default values.
     *
     * @param param GrcOffscreenRecordingParameter
     *
     * @see switchLib.services.GrcOffscreenRecordingParameter
     */
    @:native("grcCreateOffscreenRecordingParameter")
    extern public static function grcCreateOffscreenRecordingParameter(param:Pointer<GrcOffscreenRecordingParameter>):Void;

    /**
     * Creates a GrcMovieMaker using appletCreateMovieMaker, and does the required initialization.
     *
     * See appletCreateMovieMaker for the requirements for using this.
     *
     * @param m GrcMovieMaker
     * @param size TransferMemory WorkMemory size. See GRC_MOVIEMAKER_WORKMEMORY_SIZE_DEFAULT.
     *
     * @see switchLib.services.GrcMovieMaker
     * @see switchLib.services.Applet.appletCreateMovieMaker
     * @see GRC_MOVIEMAKER_WORKMEMORY_SIZE_DEFAULT (switch/services/grc.h)
     *
     * @return ResultType
     */
    @:native("grcCreateMovieMaker")
    extern public static function grcCreateMovieMaker(m:Pointer<GrcMovieMaker>, size:SizeT):ResultType;

    /**
     * Closes a GrcMovieMaker.
     *
     * This also uses grcMovieMakerAbort.
     *
     * @param m GrcMovieMaker
     *
     * @see switchLib.services.GrcMovieMaker
     * @see switchLib.services.Grc.grcMovieMakerAbort
     */
    @:native("grcMovieMakerClose")
    extern public static function grcMovieMakerClose(m:Pointer<GrcMovieMaker>):Void;

    /**
     * Aborts recording with the specified MovieMaker.
     *
     * This is used automatically by grcMovieMakerClose.
     *
     * This will throw an error if grcMovieMakerStart was not used previously, with the flag used
     * for this being cleared afterwards on success.
     *
     * @param m GrcMovieMaker
     *
     * @see switchLib.services.Grc.grcMovieMakerClose
     * @see switchLib.services.Grc.grcMovieMakerStart
     * @see switchLib.services.GrcMovieMaker
     *
     * @return ResultType
     */
    @:native("grcMovieMakerAbort")
    extern public static function grcMovieMakerAbort(m:Pointer<GrcMovieMaker>):ResultType;

    /**
     * Starts recording with the specified MovieMaker and GrcOffscreenRecordingParameter.
     *
     * @param m GrcMovieMaker
     * @param param GrcOffscreenRecordingParameter
     *
     * @see switchLib.services.GrcOffscreenRecordingParameter
     * @see switchLib.services.GrcMovieMaker
     *
     * @return ResultType
     */
    @:native("grcMovieMakerStart")
    extern public static function grcMovieMakerStart(m:Pointer<GrcMovieMaker>, param:ConstPointer<GrcOffscreenRecordingParameter>):ResultType;

    /**
     * Finishes recording with the specified MovieMaker.
     *
     * This automatically uses grcMovieMakerAbort on error.
     *
     * The recorded video will not be accessible via the Album-applet since it's stored separately
     * from other Album data.
     *
     * @param m GrcMovieMaker
     * @param width Width for the thumbnail, must be 1280.
     * @param height Height for the thumbnail, must be 720.
     * @param userdata UserData input buffer for the JPEG thumbnail. Optional, can be NULL.
     * @param userdata_size Size of the UserData input buffer. Optional, can be 0. Must be <=0x400.
     * @param thumbnail RGBA8 image buffer containing the thumbnail. Optional, can be NULL.
     * @param thumbnail_size Size of the thumbnail buffer. Optional, can be 0.
     * @param entry Output CapsApplicationAlbumEntry for the recorded video. Optional, can be NULL.
     * Only available on [7.0.0+], if this is not NULL on pre-7.0.0 an error is thrown.
     *
     * @see switchLib.services.Grc.grcMovieMakerAbort
     * @see switchLib.services.GrcMovieMaker
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
    @:native("grcMovieMakerFinish")
    extern public static function grcMovieMakerFinish(m:Pointer<GrcMovieMaker>, width:Int32, height:Int32, userdata:ConstPointer<CppVoid>, userdata_size:SizeT, thumbnail:ConstPointer<CppVoid>, thumbnail_size:SizeT, entry:Pointer<CapsApplicationAlbumEntry>):ResultType;

    /**
     * Gets the recording error with the specified MovieMaker.
     *
     * @param m GrcMovieMaker
     *
     * @see switchLib.services.GrcMovieMaker
     *
     * @return ResultType
     */
    @:native("grcMovieMakerGetError")
    extern public static function grcMovieMakerGetError(m:Pointer<GrcMovieMaker>):ResultType;

    /**
     * Encodes audio sample data with the specified MovieMaker.
     *
     * This waits on the event and uses the cmd repeatedly until the entire input buffer is handled.
     *
     * If you don't use this the recorded video will be missing audio.
     *
     * @param m GrcMovieMaker
     * @param buffer Audio buffer.
     * @param size Size of the buffer.
     *
     * @see switchLib.services.GrcMovieMaker
     *
     * @return ResultType
     */
    @:native("grcMovieMakerEncodeAudioSample")
    extern public static function grcMovieMakerEncodeAudioSample(m:Pointer<GrcMovieMaker>, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Initialize grc:d.
     *
     * @return ResultType
     */
    @:native("grcdInitialize")
    extern public static function grcdInitialize():ResultType;

    /**
     * Exit grc:d.
     */
    @:native("grcdExit")
    extern public static function grcdExit():Void;

    /**
     * Gets the Service for grc:d.
     *
     * @return Pointer<Service>
     */
    @:native("grcdGetServiceSession")
    extern public static function grcdGetServiceSession():Pointer<Service>;

    /**
     * Begins streaming. This must not be called more than once, even from a different service
     * session: otherwise the sysmodule will assert.
     *
     * @return ResultType
     */
    @:native("grcdBegin")
    extern public static function grcdBegin():ResultType;

    /**
     * Retrieves stream data from the continuous recorder in use (from the video recording of the
     * currently running application).
     *
     * This will block until data is available. This will hang if there is no application running
     * which has video capture enabled.
     *
     * @param stream GrcStream
     * @param buffer Output buffer.
     * @param size Max size of the output buffer.
     * @param num_frames num_frames
     * @param data_size Actual output data size.
     * @param start_timestamp Start timestamp.
     *
     * @see switchLib.services.GrcStream
     *
     * @return ResultType
     */
    @:native("grcdTransfer")
    extern public static function grcdTransfer(stream:Int, buffer:CppVoid, size:SizeT, num_frames:Pointer<UInt32>, data_size:Pointer<UInt32>, start_timestamp:Pointer<UInt64>):ResultType;
}

/**
 * GameMovieId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GrcGameMovieId")
@:structAccess
extern class GrcGameMovieId {
    /**
     * CapsAlbumFileId
     *
     * @see switchLib.services.CapsAlbumFileId
     */
    @:native("file_id")
    extern public var file_id:CapsAlbumFileId;

    /**
     * Unused, always zero.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IMovieMaker
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GrcMovieMaker")
@:structAccess
extern class GrcMovieMaker {
    /**
     * applet IMovieMaker
     */
    @:native("a")
    extern public var a:Service;

    /**
     * grc IMovieMaker
     */
    @:native("s")
    extern public var s:Service;

    /**
     * IHOSBinderDriver VideoProxy
     */
    @:native("video_proxy")
    extern public var video_proxy:Service;

    /**
     * Output Event from GetOffscreenLayerRecordingFinishReadyEvent with autoclear=false.
     */
    @:native("recording_event")
    extern public var recording_event:Event;

    /**
     * Output Event from GetOffscreenLayerAudioEncodeReadyEvent with autoclear=false.
     */
    @:native("audio_event")
    extern public var audio_event:Event;

    /**
     * TransferMemory
     */
    @:native("tmem")
    extern public var tmem:TransferMemory;

    /**
     * NWindow
     *
     * @see switchLib.services.NWindow
     */
    @:native("win")
    extern public var win:NWindow;

    /**
     * LayerHandle
     */
    @:native("layer_handle")
    extern public var layer_handle:UInt64;

    /**
     * Whether OpenOffscreenLayer was used successfully, indicating that CloseOffscreenLayer should
     * be used during grcMovieMakerClose.
     *
     * @see switchLib.services.Grc.grcMovieMakerClose
     */
    @:native("layer_open")
    extern public var layer_open:Bool;

    /**
     * Whether grcMovieMakerStart was used successfully. This is also used by grcMovieMakerAbort.
     *
     * @see switchLib.services.Grc.grcMovieMakerStart
     * @see switchLib.services.Grc.grcMovieMakerAbort
     */
    @:native("started_flag")
    extern public var started_flag:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * OffscreenRecordingParameter
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("GrcOffscreenRecordingParameter")
@:structAccess
extern class GrcOffscreenRecordingParameter {
    /**
     * Unknown. Default value is 0.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;

    /**
     * Unknown. Must match value 0x103, which is the default value.
     */
    @:native("unk_x10")
    extern public var unk_x10:UInt32;

    /**
     * VideoBitRate, 0 is invalid. Default value is 8000000.
     */
    @:native("video_bitrate")
    extern public var video_bitrate:Int32;

    /**
     * VideoWidth, must match 1280 or 1920. Default value is 1280.
     */
    @:native("video_width")
    extern public var video_width:Int32;

    /**
     * VideoHeight, must match 720 or 1080. Default value is 720.
     */
    @:native("video_height")
    extern public var video_height:Int32;

    /**
     * VideoFrameRate, must match 30 or 60. Default value is 30.
     */
    @:native("video_framerate")
    extern public var video_framerate:Int32;

    /**
     * VideoKeyFrameInterval, 0 is invalid. Default value is 30.
     */
    @:native("video_keyFrameInterval")
    extern public var video_keyFrameInterval:Int32;

    /**
     * AudioBitRate. Default value is 128000 ([5.0.0-5.1.0] 1536000).
     */
    @:native("audio_bitrate")
    extern public var audio_bitrate:Int32;

    /**
     * AudioSampleRate, 0 is invalid. Default value is 48000.
     */
    @:native("audio_samplerate")
    extern public var audio_samplerate:Int32;

    /**
     * AudioChannelCount. Must match 2, which is the default value.
     */
    @:native("audio_channel_count")
    extern public var audio_channel_count:Int32;

    /**
     * PcmFormat AudioSampleFormat. Must match PcmFormat_Int16, which is the default value.
     *
     * @see switchLib.audio.PcmFormat
     */
    @:native("audio_sample_format")
    extern public var audio_sample_format:Int32;

    /**
     * AlbumImageOrientation VideoImageOrientation. Default value is
     * ::AlbumImageOrientation_Unknown0.
     *
     * @see switchLib.services.AlbumImageOrientation
     */
    @:native("video_imageOrientation")
    extern public var video_imageOrientation:Int32;

    /**
     * Unknown. Default value is 0.
     */
    @:native("unk_x3c")
    extern public var unk_x3c:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
