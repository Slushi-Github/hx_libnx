// capsdc.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.services.Caps;

/**
 * @author Behemoth
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsDc")
extern class CapsDc {
    /**
     * Initialize caps:dc
     *
     * @return ResultType
     */
@:native("capsdcInitialize")
    extern public static function capsdcInitialize():ResultType;

    /**
     * Exit caps:dc.
     */
@:native("capsdcExit")
    extern public static function capsdcExit():Void;

    /**
     * Gets the Service for caps:dc.
     *
     * @return Pointer<Service>
     */
@:native("capsdcGetServiceSession")
    extern public static function capsdcGetServiceSession():Pointer<Service>;

    /**
     * Decodes a jpeg buffer into RGBX.
     *
     * @param width Image width.
     * @param height Image height.
     * @param opts CapsScreenShotDecodeOption.
     * @param jpeg Jpeg image input buffer.
     * @param jpeg_size Input image buffer size.
     * @param out_image RGBA8 image output buffer.
     * @param out_image_size Output image buffer size, should be at least large enough for RGBA8
     * width x height.
     *
     * @see switchLib.services.CapsScreenShotDecodeOption
     *
     * @return ResultType
     */
@:native("capsdcDecodeJpeg")
    extern public static function capsdcDecodeJpeg(width:UInt32, height:UInt32, opts:ConstPointer<CapsScreenShotDecodeOption>, jpeg:ConstPointer<CppVoid>, jpeg_size:SizeT, out_image:CppVoid, out_image_size:SizeT):ResultType;

    /**
     * Shrinks a jpeg's dimensions by 2.
     *
     * Tries to compress with jpeg quality in this order: 98, 95, 90, 80, 70, 60, 50, 40, 30, 20,
     * 10, 0.
     *
     * Only available on [17.0.0+].
     *
     * @param width Input image width.
     * @param height Input image width.
     * @param opts CapsScreenShotDecodeOption.
     * @param jpeg Jpeg image input buffer.
     * @param jpeg_size Input image buffer size.
     * @param out_jpeg Jpeg image output buffer
     * @param out_jpeg_size Output image buffer size.
     * @param out_result_size size of the resulting JPEG.
     *
     * @see switchLib.services.CapsScreenShotDecodeOption
     *
     * @return ResultType
     */
@:native("capsdcShrinkJpeg")
    extern public static function capsdcShrinkJpeg(width:UInt32, height:UInt32, opts:ConstPointer<CapsScreenShotDecodeOption>, jpeg:ConstPointer<CppVoid>, jpeg_size:SizeT, out_jpeg:CppVoid, out_jpeg_size:SizeT, out_result_size:Pointer<UInt64>):ResultType;

    /**
     * Shrinks a jpeg.
     *
     * Fails if the scaled size is larger than the original or the output buffer isn't large enough.
     *
     * Only available on [19.0.0+].
     *
     * @param scaled_width Wanted image width.
     * @param scaled_height Wanted image width.
     * @param jpeg_quality has to be in range 0-100.
     * @param opts CapsScreenShotDecodeOption.
     * @param jpeg Jpeg image input buffer.
     * @param jpeg_size Input image buffer size.
     * @param out_jpeg Jpeg image output buffer
     * @param out_jpeg_size Output image buffer size.
     * @param out_result_size size of the resulting jpeg.
     *
     * @see switchLib.services.CapsScreenShotDecodeOption
     *
     * @return ResultType
     */
@:native("capsdcShrinkJpegEx")
    extern public static function capsdcShrinkJpegEx(scaled_width:UInt32, scaled_height:UInt32, jpeg_quality:UInt32, opts:ConstPointer<CapsScreenShotDecodeOption>, jpeg:ConstPointer<CppVoid>, jpeg_size:SizeT, out_jpeg:CppVoid, out_jpeg_size:SizeT, out_result_size:Pointer<UInt64>):ResultType;
}
