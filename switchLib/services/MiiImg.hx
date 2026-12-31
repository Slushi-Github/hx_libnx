// miiimg.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.Types;
import switchLib.services.Mii;
import switchLib.sf.Service;

/**
 * MiiimgImageAttribute structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiimgImageAttribute")
@:structAccess
extern class MiiimgImageAttribute {
    /**
     * image_id
     */
    @:native("image_id")
    extern public var image_id:MiiimgImageId;

    /**
     * create_id
     */
    @:native("create_id")
    extern public var create_id:MiiCreateId;

    /**
     * Padding / reserved space.
     */
    @:native("unk")
    extern public var unk:UInt32;

    /**
     * mii_name
     */
    @:native("mii_name")
    extern public var mii_name:RawPointer<UInt16>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Image ID.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiimgImageId")
@:structAccess
extern class MiiimgImageId {
    /**
     * uuid
     */
    @:native("uuid")
    extern public var uuid:Uuid;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author XorTroll
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class MiiImg {
    /**
     * Exit miiimg.
     */
    @:native("miiimgExit")
    extern public static function miiimgExit():Void;

    /**
     * Gets the image attribute for the specified image index.
     *
     * @param index Image index.
     * @param out_attr Out image attribute.
     *
     * @return ResultType
     */
    @:native("miiimgGetAttribute")
    extern public static function miiimgGetAttribute(index:Int32, out_attr:Pointer<MiiimgImageAttribute>):ResultType;

    /**
     * Gets the number of mii images in the database.
     *
     * @param out_count Mii image count.
     *
     * @return ResultType
     */
    @:native("miiimgGetCount")
    extern public static function miiimgGetCount(out_count:Pointer<Int32>):ResultType;

    /**
     * Gets the Service object for the actual miiimg service session.
     *
     * @return Pointer<Service>
     */
    @:native("miiimgGetServiceSession")
    extern public static function miiimgGetServiceSession():Pointer<Service>;

    /**
     * Initialize miiimg.
     *
     * @return ResultType
     */
    @:native("miiimgInitialize")
    extern public static function miiimgInitialize():ResultType;

    /**
     * Gets whether the image database is empty.
     *
     * @param out_empty Whether the database is empty.
     *
     * @return ResultType
     */
    @:native("miiimgIsEmpty")
    extern public static function miiimgIsEmpty(out_empty:Pointer<Bool>):ResultType;

    /**
     * Gets whether the image database is full.
     *
     * @param out_full Whether the database is full.
     *
     * @return ResultType
     */
    @:native("miiimgIsFull")
    extern public static function miiimgIsFull(out_full:Pointer<Bool>):ResultType;

    /**
     * Loads the image data (raw RGBA8) for the specified image ID.
     *
     * Server doesn't seem to check the image buffer size, but 0x40000 is the optimal size.
     *
     * @param id Input image ID.
     * @param out_image Out iamge buffer.
     * @param out_image_size Out image buffer size.
     *
     * @return ResultType
     */
    @:native("miiimgLoadImage")
    extern public static function miiimgLoadImage(id:MiiimgImageId, out_image:CppVoid, out_image_size:SizeT):ResultType;

    /**
     * Reloads the image database.
     *
     * @return ResultType
     */
    @:native("miiimgReload")
    extern public static function miiimgReload():ResultType;
}
