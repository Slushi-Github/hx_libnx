// capssc.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.services.Vi;

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsSc")
extern class CapsSc {
    /**
     * Initialize caps:sc. Only available on [2.0.0+].
     *
     * @return ResultType
     */
@:native("capsscInitialize")
    extern public static function capsscInitialize():ResultType;

    /**
     * Exit caps:sc.
     */
@:native("capsscExit")
    extern public static function capsscExit():Void;

    /**
     * Gets the Service for caps:sc.
     *
     * @return Pointer<Service>
     */
@:native("capsscGetServiceSession")
    extern public static function capsscGetServiceSession():Pointer<Service>;

    /**
     * This takes a screenshot, with the screenshot being written into the output buffer.
     *
     * Not available with [5.0.0+] (stubbed).
     *
     * buffer_index and buffer_count correspond to buffers with size 0x384000(1280*720*4). These
     * must not be negative.
     *
     * @param buf Output buffer containing the RGBA8 image.
     * @param size Size of buf, should be 0x384000(1280*720*4) * buffer_count.
     * @param layer_stack ViLayerStack
     * @param width Image width, must be 1280.
     * @param height Image height, must be 720.
     * @param buffer_count Total number of output image buffers.
     * @param buffer_index Starting image buffer index. Must be < buffer_count.
     * @param timeout Timeout in nanoseconds. A default value of 100000000 can be used.
     *
     * @see switchLib.services.ViLayerStack
     *
     * @return ResultType
     */
@:native("capsscCaptureRawImageWithTimeout")
    extern public static function capsscCaptureRawImageWithTimeout(buf:CppVoid, size:SizeT, layer_stack:Int, width:UInt64, height:UInt64, buffer_count:Int64, buffer_index:Int64, timeout:Int64):ResultType;

    /**
     * This takes a raw screenshot, with the screenshot being held until
     * capsscCloseRawScreenShotReadStream is called.
     *
     * Only available on [3.0.0+]. Requires debug mode.
     *
     * @param out_size Pointer to write the size of the captured raw image to. Always
     * 0x384000(1280*720*4).
     * @param out_width Pointer to write the width of the captured raw image to. Always 1280.
     * @param out_height Pointer to write the height of the captured raw image to. Always 720.
     * @param layer_stack ViLayerStack
     * @param timeout Timeout in nanoseconds.
     *
     * @see switchLib.services.CapsSc.capsscCloseRawScreenShotReadStream
     * @see switchLib.services.ViLayerStack
     *
     * @return ResultType
     */
@:native("capsscOpenRawScreenShotReadStream")
    extern public static function capsscOpenRawScreenShotReadStream(out_size:Pointer<UInt64>, out_width:Pointer<UInt64>, out_height:Pointer<UInt64>, layer_stack:Int, timeout:Int64):ResultType;

    /**
     * Discards a stream opened by capsscOpenRawScreenShotReadStream.
     *
     * Only available on [3.0.0+]. Requires debug mode.
     *
     * @see switchLib.services.CapsSc.capsscOpenRawScreenShotReadStream
     *
     * @return ResultType
     */
@:native("capsscCloseRawScreenShotReadStream")
    extern public static function capsscCloseRawScreenShotReadStream():ResultType;

    /**
     * Reads from a stream opened by capsscOpenRawScreenShotReadStream.
     *
     * Only available on [3.0.0+]. Requires debug mode.
     *
     * @param bytes_read Pointer to write the amounts of bytes written to buffer.
     * @param buf Output buffer containing the RGBA8 image.
     * @param size Size of buf.
     * @param offset Offset in image where read should start.
     *
     * @see switchLib.services.CapsSc.capsscOpenRawScreenShotReadStream
     *
     * @return ResultType
     */
@:native("capsscReadRawScreenShotReadStream")
    extern public static function capsscReadRawScreenShotReadStream(bytes_read:Pointer<UInt64>, buf:CppVoid, size:SizeT, offset:UInt64):ResultType;

    /**
     * This takes a screenshot, with the screenshot being written as jpeg into the output buffer.
     *
     * Only available on [9.0.0+]. Requires debug mode before [10.0.0].
     *
     * @param out_jpeg_size Pointer to write the size of the captured jpeg to.
     * @param jpeg_buf Output buffer containing the JPEG image.
     * @param jpeg_buf_size Size of jpeg_buf, official software uses 0x80000.
     * @param layer_stack ViLayerStack
     * @param timeout Timeout in nanoseconds.
     *
     * @see switchLib.services.ViLayerStack
     *
     * @return ResultType
     */
@:native("capsscCaptureJpegScreenShot")
    extern public static function capsscCaptureJpegScreenShot(out_jpeg_size:Pointer<UInt64>, jpeg_buf:CppVoid, jpeg_buf_size:SizeT, layer_stack:Int, timeout:Int64):ResultType;
}
