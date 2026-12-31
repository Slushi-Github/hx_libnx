// ectx.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Ectx")
extern class Ectx {
    /**
     * Initialize ectx:r.
     *
     * @return ResultType
     */
@:native("ectxrInitialize")
    extern public static function ectxrInitialize():ResultType;

    /**
     * Exit ectx:r.
     */
@:native("ectxrExit")
    extern public static function ectxrExit():Void;

    /**
     * Gets the Service object for the actual ectx:r service session.
     *
     * @return Pointer<Service>
     */
@:native("ectxrGetServiceSession")
    extern public static function ectxrGetServiceSession():Pointer<Service>;

    /**
     * Retrieves the error context associated with an error descriptor and result.
     *
     * @param out0 Output value.
     * @param out_total_size Total error context size.
     * @param out_size Error context size.
     * @param dst Buffer for output error context.
     * @param dst_size Buffer size for output error context.
     * @param descriptor Error descriptor.
     * @param result Error result.
     *
     * @return ResultType
     */
@:native("ectxrPullContext")
    extern public static function ectxrPullContext(out0:Pointer<Int32>, out_total_size:Pointer<UInt32>, out_size:Pointer<UInt32>, dst:Pointer<Void>, dst_size:SizeT, descriptor:UInt32, result:Result):ResultType;
}
