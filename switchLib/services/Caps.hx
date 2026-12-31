// caps.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.runtime.Env;
import switchLib.services.Acc;

/**
 * ImageOrientation
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AlbumImageOrientation")
extern class AlbumImageOrientation {
    /**
     * Unknown. Default.
     */
    @:native("AlbumImageOrientation_Unknown0")
    extern public static var AlbumImageOrientation_Unknown0(default, never):Int;

    /**
     * Unknown.
     */
    @:native("AlbumImageOrientation_Unknown1")
    extern public static var AlbumImageOrientation_Unknown1(default, never):Int;

    /**
     * Unknown.
     */
    @:native("AlbumImageOrientation_Unknown2")
    extern public static var AlbumImageOrientation_Unknown2(default, never):Int;

    /**
     * Unknown.
     */
    @:native("AlbumImageOrientation_Unknown3")
    extern public static var AlbumImageOrientation_Unknown3(default, never):Int;
}

/**
 * AlbumReportOption
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AlbumReportOption")
extern class AlbumReportOption {
    /**
     * Don't display the screenshot-taken Overlay-applet notification.
     */
    @:native("AlbumReportOption_Disable")
    extern public static var AlbumReportOption_Disable(default, never):Int;

    /**
     * Display the screenshot-taken Overlay notification.
     */
    @:native("AlbumReportOption_Enable")
    extern public static var AlbumReportOption_Enable(default, never):Int;
}

/**
 * CapsAlbumStorage structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumStorage")
extern class CapsAlbumStorage {
    /**
     * Nand
     */
    @:native("CapsAlbumStorage_Nand")
    extern public static var CapsAlbumStorage_Nand(default, never):Int;

    /**
     * Sd
     */
    @:native("CapsAlbumStorage_Sd")
    extern public static var CapsAlbumStorage_Sd(default, never):Int;
}

/**
 * ContentType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsContentType")
extern class CapsContentType {
    /**
     * Album screenshots.
     */
    @:native("CapsContentType_Screenshot")
    extern public static var CapsContentType_Screenshot(default, never):Int;

    /**
     * Album videos.
     */
    @:native("CapsContentType_Movie")
    extern public static var CapsContentType_Movie(default, never):Int;

    /**
     * Videos recorded by the current host Application via grcCreateMovieMaker.
     *
     * @see switchLib.services.Grc.grcCreateMovieMaker
     */
    @:native("CapsContentType_ExtraMovie")
    extern public static var CapsContentType_ExtraMovie(default, never):Int;
}

/**
 * ScreenShotAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsScreenShotAttribute")
@:structAccess
extern class CapsScreenShotAttribute {
    /**
     * Always set to 0 by official sw.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * AlbumImageOrientation
     *
     * @see switchLib.services.AlbumImageOrientation
     */
    @:native("orientation")
    extern public var orientation:UInt32;

    /**
     * Always set to 0 by official sw.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt32;

    /**
     * Always set to 1 by official sw.
     */
    @:native("unk_xc")
    extern public var unk_xc:UInt32;

    /**
     * Always set to 0 by official sw.
     */
    @:native("unk_x10")
    extern public var unk_x10:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ScreenShotAttributeForApplication. Only unk_x0 is used by official sw.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsScreenShotAttributeForApplication")
@:structAccess
extern class CapsScreenShotAttributeForApplication {
    /**
     * Unknown.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt8;

    /**
     * Unknown.
     */
    @:native("unk_x5")
    extern public var unk_x5:UInt8;

    /**
     * Unknown.
     */
    @:native("unk_x6")
    extern public var unk_x6:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:UInt8;

    /**
     * Unknown.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_xc")
    extern public var unk_xc:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x10")
    extern public var unk_x10:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x14")
    extern public var unk_x14:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x18")
    extern public var unk_x18:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x1c")
    extern public var unk_x1c:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x20")
    extern public var unk_x20:UInt16;

    /**
     * Unknown.
     */
    @:native("unk_x22")
    extern public var unk_x22:UInt16;

    /**
     * Unknown.
     */
    @:native("unk_x24")
    extern public var unk_x24:UInt16;

    /**
     * Unknown.
     */
    @:native("unk_x26")
    extern public var unk_x26:UInt16;

    /**
     * Always zero.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ScreenShotDecoderFlag
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsScreenShotDecoderFlag")
extern class CapsScreenShotDecoderFlag {
    /**
     * No special processing.
     */
    @:native("CapsScreenShotDecoderFlag_None")
    extern public static var CapsScreenShotDecoderFlag_None(default, never):Int;

    /**
     * See libjpeg-turbo do_fancy_upsampling.
     */
    @:native("CapsScreenShotDecoderFlag_EnableFancyUpsampling")
    extern public static var CapsScreenShotDecoderFlag_EnableFancyUpsampling(default, never):Int;

    /**
     * See libjpeg-turbo do_block_smoothing.
     */
    @:native("CapsScreenShotDecoderFlag_EnableBlockSmoothing")
    extern public static var CapsScreenShotDecoderFlag_EnableBlockSmoothing(default, never):Int;
}

/**
 * ScreenShotDecodeOption
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsScreenShotDecodeOption")
@:structAccess
extern class CapsScreenShotDecodeOption {
    /**
     * Bitflags, see CapsScreenShotDecoderFlag.
     *
     * @see switchLib.services.CapsScreenShotDecoderFlag
     */
    @:native("flags")
    extern public var flags:UInt64;

    /**
     * Reserved. Unused by official sw.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt64>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AlbumFileDateTime. This corresponds to each field in the Album entry filename, prior to the "-":
 * "YYYYMMDDHHMMSSII".
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumFileDateTime")
@:structAccess
extern class CapsAlbumFileDateTime {
    /**
     * Year.
     */
    @:native("year")
    extern public var year:UInt16;

    /**
     * Month.
     */
    @:native("month")
    extern public var month:UInt8;

    /**
     * Day of the month.
     */
    @:native("day")
    extern public var day:UInt8;

    /**
     * Hour.
     */
    @:native("hour")
    extern public var hour:UInt8;

    /**
     * Minute.
     */
    @:native("minute")
    extern public var minute:UInt8;

    /**
     * Second.
     */
    @:native("second")
    extern public var second:UInt8;

    /**
     * Unique ID for when there's multiple Album files with the same timestamp.
     */
    @:native("id")
    extern public var id:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AlbumEntryId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumFileId")
@:structAccess
extern class CapsAlbumFileId {
    /**
     * ApplicationId
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * CapsAlbumFileDateTime
     *
     * @see switchLib.services.CapsAlbumFileDateTime
     */
    @:native("datetime")
    extern public var datetime:CapsAlbumFileDateTime;

    /**
     * CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     */
    @:native("storage")
    extern public var storage:UInt8;

    /**
     * CapsAlbumFileContents
     *
     * @see switchLib.services.CapsAlbumFileContents
     */
    @:native("content")
    extern public var content:UInt8;

    /**
     * [19.0.0+]
     */
    @:native("unknown_12")
    extern public var unknown_12:UInt8;

    /**
     * [19.0.0+]
     */
    @:native("unknown_13")
    extern public var unknown_13:UInt8;

    /**
     * padding
     */
    @:native("pad_x14")
    extern public var pad_x14:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AlbumEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumEntry")
@:structAccess
extern class CapsAlbumEntry {
    /**
     * Size.
     */
    @:native("size")
    extern public var size:UInt64;

    /**
     * CapsAlbumFileId
     *
     * @see switchLib.services.CapsAlbumFileId
     */
    @:native("file_id")
    extern public var file_id:CapsAlbumFileId;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationAlbumEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsApplicationAlbumEntry")
@:structAccess
extern class CapsApplicationAlbumEntry {
    /**
     * size of the entry
     */
    @:native("size")
    extern public var size:UInt64;

    /**
     * aes256 with hardcoded key over AlbumEntry.
     *
     * @see AlbumEntry (switch/applets/web.h)
     */
    @:native("hash")
    extern public var hash:UInt64;

    /**
     * CapsAlbumFileDateTime
     *
     * @see switchLib.services.CapsAlbumFileDateTime
     */
    @:native("datetime")
    extern public var datetime:CapsAlbumFileDateTime;

    /**
     * CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     */
    @:native("storage")
    extern public var storage:UInt8;

    /**
     * CapsAlbumFileContents
     *
     * @see switchLib.services.CapsAlbumFileContents
     */
    @:native("content")
    extern public var content:UInt8;

    /**
     * padding
     */
    @:native("pad_x1a")
    extern public var pad_x1a:RawPointer<UInt8>;

    /**
     * Set to 1 by official software
     */
    @:native("unk_x1f")
    extern public var unk_x1f:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationAlbumFileEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsApplicationAlbumFileEntry")
@:structAccess
extern class CapsApplicationAlbumFileEntry {
    /**
     * CapsApplicationAlbumEntry
     *
     * @see switchLib.services.CapsApplicationAlbumEntry
     */
    @:native("entry")
    extern public var entry:CapsApplicationAlbumEntry;

    /**
     * CapsAlbumFileDateTime
     *
     * @see switchLib.services.CapsAlbumFileDateTime
     */
    @:native("datetime")
    extern public var datetime:CapsAlbumFileDateTime;

    /**
     * Unknown.
     */
    @:native("unk_x28")
    extern public var unk_x28:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsApplicationData")
@:structAccess
extern class CapsApplicationData {
    /**
     * UserData.
     */
    @:native("userdata")
    extern public var userdata:RawPointer<UInt8>;

    /**
     * UserData size.
     */
    @:native("size")
    extern public var size:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AlbumFileContents
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumFileContents")
extern class CapsAlbumFileContents {
    /**
     * CapsAlbumFileContents ScreenShot
     */
    @:native("CapsAlbumFileContents_ScreenShot")
    extern public static var CapsAlbumFileContents_ScreenShot(default, never):Int;

    /**
     * CapsAlbumFileContents Movie
     */
    @:native("CapsAlbumFileContents_Movie")
    extern public static var CapsAlbumFileContents_Movie(default, never):Int;

    /**
     * CapsAlbumFileContents ExtraScreenShot
     */
    @:native("CapsAlbumFileContents_ExtraScreenShot")
    extern public static var CapsAlbumFileContents_ExtraScreenShot(default, never):Int;
    @:native("CapsAlbumFileContents_ExtraMovie")
    extern public static var CapsAlbumFileContents_ExtraMovie(default, never):Int;
}

/**
 * CapsAlbumContentsUsageFlag structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumContentsUsageFlag")
extern class CapsAlbumContentsUsageFlag {
    /**
     * Indicates that there are additional files not captured by the count/size fields of
     * CapsAlbumContentsUsage
     */
    @:native("CapsAlbumContentsUsageFlag_HasGreaterUsage")
    extern public static var CapsAlbumContentsUsageFlag_HasGreaterUsage(default, never):Int;

    /**
     * Indicates that the file is not a known content type
     */
    @:native("CapsAlbumContentsUsageFlag_IsUnknownContents")
    extern public static var CapsAlbumContentsUsageFlag_IsUnknownContents(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumContentsUsage")
@:structAccess
extern class CapsAlbumContentsUsage {
    /**
     * Count.
     */
    @:native("count")
    extern public var count:Int64;

    /**
     * Size. Used storage space.
     */
    @:native("size")
    extern public var size:Int64;

    /**
     * CapsAlbumContentsUsageFlag
     *
     * @see switchLib.services.CapsAlbumContentsUsageFlag
     */
    @:native("flags")
    extern public var flags:UInt32;

    /**
     * CapsAlbumFileContents
     *
     * @see switchLib.services.CapsAlbumFileContents
     */
    @:native("file_contents")
    extern public var file_contents:UInt8;

    /**
     * Unused
     */
    @:native("pad_x15")
    extern public var pad_x15:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * CapsAlbumUsage2 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumUsage2")
@:structAccess
extern class CapsAlbumUsage2 {
    /**
     * CapsAlbumContentsUsage
     *
     * @see switchLib.services.CapsAlbumContentsUsage
     */
    @:native("usages")
    extern public var usages:RawPointer<CapsAlbumContentsUsage>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * CapsAlbumUsage3 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumUsage3")
@:structAccess
extern class CapsAlbumUsage3 {
    /**
     * CapsAlbumContentsUsage
     *
     * @see switchLib.services.CapsAlbumContentsUsage
     */
    @:native("usages")
    extern public var usages:RawPointer<CapsAlbumContentsUsage>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumUsage16")
@:structAccess
extern class CapsAlbumUsage16 {
    /**
     * CapsAlbumContentsUsage
     *
     * @see switchLib.services.CapsAlbumContentsUsage
     */
    @:native("usages")
    extern public var usages:RawPointer<CapsAlbumContentsUsage>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UserIdList
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsUserIdList")
@:structAccess
extern class CapsUserIdList {
    /**
     * AccountUid
     *
     * @see switchLib.services.AccountUid
     */
    @:native("uids")
    extern public var uids:RawPointer<AccountUid>;

    /**
     * Total userIDs.
     */
    @:native("count")
    extern public var count:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LoadAlbumScreenShotImageOutputForApplication
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsLoadAlbumScreenShotImageOutputForApplication")
@:structAccess
extern class CapsLoadAlbumScreenShotImageOutputForApplication {
    /**
     * Width. Official sw copies this to a s32 output field.
     */
    @:native("width")
    extern public var width:Int64;

    /**
     * Height. Official sw copies this to a s32 output field.
     */
    @:native("height")
    extern public var height:Int64;

    /**
     * CapsScreenShotAttributeForApplication
     *
     * @see switchLib.services.CapsScreenShotAttributeForApplication
     */
    @:native("attr")
    extern public var attr:CapsScreenShotAttributeForApplication;

    /**
     * CapsApplicationData
     *
     * @see switchLib.services.CapsApplicationData
     */
    @:native("appdata")
    extern public var appdata:CapsApplicationData;

    /**
     * Unused.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LoadAlbumScreenShotImageOutput
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsLoadAlbumScreenShotImageOutput")
@:structAccess
extern class CapsLoadAlbumScreenShotImageOutput {
    /**
     * Width. Official sw copies this to a s32 output field.
     */
    @:native("width")
    extern public var width:Int64;

    /**
     * Height. Official sw copies this to a s32 output field.
     */
    @:native("height")
    extern public var height:Int64;

    /**
     * CapsScreenShotAttribute
     *
     * @see switchLib.services.CapsScreenShotAttribute
     */
    @:native("attr")
    extern public var attr:CapsScreenShotAttribute;

    /**
     * Unused.
     */
    @:native("unk_x50")
    extern public var unk_x50:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AlbumFileContentsFlag
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumFileContentsFlag")
extern class CapsAlbumFileContentsFlag {
    /**
     * Query for ScreenShot files.
     */
    @:native("CapsAlbumFileContentsFlag_ScreenShot")
    extern public static var CapsAlbumFileContentsFlag_ScreenShot(default, never):Int;

    /**
     * Query for Movie files.
     */
    @:native("CapsAlbumFileContentsFlag_Movie")
    extern public static var CapsAlbumFileContentsFlag_Movie(default, never):Int;
}

/**
 * AlbumCache
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsAlbumCache")
@:structAccess
extern class CapsAlbumCache {
    /**
     * Count
     */
    @:native("count")
    extern public var count:UInt64;

    /**
     * Unknown
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Caps {
    /**
     * Gets the ShimLibraryVersion.
     *
     * @return UInt64
     */
    @:native("capsGetShimLibraryVersion")
    extern public static function capsGetShimLibraryVersion():UInt64;
}
