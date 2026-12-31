// capsu.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Acc;
import switchLib.sf.Service;
import switchLib.services.Caps;

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsU")
extern class CapsU {
    /**
     * Initialize caps:u. Only available on [5.0.0+].
     *
     * @return ResultType
     */
@:native("capsuInitialize")
    extern public static function capsuInitialize():ResultType;

    /**
     * Exit caps:u.
     */
@:native("capsuExit")
    extern public static function capsuExit():Void;

    /**
     * Gets the Service for caps:u.
     *
     * @return Pointer<Service>
     */
@:native("capsuGetServiceSession")
    extern public static function capsuGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service for IAlbumAccessorApplicationSession, only initialized after
     * capsuOpenAlbumMovieStream was used (unaffected by using capsuCloseAlbumMovieStream).
     *
     * @see switchLib.services.CapsU.capsuOpenAlbumMovieStream
     * @see switchLib.services.CapsU.capsuCloseAlbumMovieStream
     *
     * @return Pointer<Service>
     */
@:native("capsuGetServiceSession_Accessor")
    extern public static function capsuGetServiceSession_Accessor():Pointer<Service>;

    /**
     * Gets a listing of CapsApplicationAlbumFileEntry.
     *
     * On [6.0.0+] this uses GetAlbumFileList1AafeAruidDeprecated, otherwise this uses
     * GetAlbumFileList0AafeAruidDeprecated.
     *
     * This is an old version of capsuGetAlbumFileList3.
     *
     * @param entries Output array of CapsApplicationAlbumFileEntry.
     * @param count Max size of the output array in entries.
     * @param type CapsContentType
     * @param start_datetime Start CapsAlbumFileDateTime, when NULL the default is used.
     * @param end_datetime End CapsAlbumFileDateTime, when NULL the default is used.
     * @param total_entries Total output entries.
     *
     * @see switchLib.services.CapsApplicationAlbumFileEntry
     * @see switchLib.services.CapsU.capsuGetAlbumFileList3
     * @see switchLib.services.CapsContentType
     * @see switchLib.services.CapsAlbumFileDateTime
     *
     * @return ResultType
     */
@:native("capsuGetAlbumFileListDeprecated1")
    extern public static function capsuGetAlbumFileListDeprecated1(entries:Pointer<CapsApplicationAlbumFileEntry>, count:Int32, type:Int, start_datetime:ConstPointer<CapsAlbumFileDateTime>, end_datetime:ConstPointer<CapsAlbumFileDateTime>, total_entries:Pointer<Int32>):ResultType;

    /**
     * Gets a listing of CapsApplicationAlbumFileEntry, where the AlbumFile has an UserId which
     * matches the input one. See also capssuSaveScreenShotWithUserIds.
     *
     * Only available on [6.0.0+].
     *
     * This is an old version of capsuGetAlbumFileList4.
     *
     * @param entries Output array of CapsApplicationAlbumFileEntry.
     * @param count Max size of the output array in entries.
     * @param type CapsContentType
     * @param start_datetime Start CapsAlbumFileDateTime, when NULL the default is used.
     * @param end_datetime End CapsAlbumFileDateTime, when NULL the default is used.
     * @param uid AccountUid
     * @param total_entries Total output entries.
     *
     * @see switchLib.services.CapsApplicationAlbumFileEntry
     * @see switchLib.services.CapsSu.capssuSaveScreenShotWithUserIds
     * @see switchLib.services.CapsU.capsuGetAlbumFileList4
     * @see switchLib.services.CapsContentType
     * @see switchLib.services.CapsAlbumFileDateTime
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
@:native("capsuGetAlbumFileListDeprecated2")
    extern public static function capsuGetAlbumFileListDeprecated2(entries:Pointer<CapsApplicationAlbumFileEntry>, count:Int32, type:Int, start_datetime:ConstPointer<CapsAlbumFileDateTime>, end_datetime:ConstPointer<CapsAlbumFileDateTime>, uid:AccountUid, total_entries:Pointer<Int32>):ResultType;

    /**
     * Gets a listing of CapsApplicationAlbumEntry.
     *
     * Only available on [7.0.0+], on prior sysvers use capsuGetAlbumFileListDeprecated1 instead.
     *
     * @param entries Output array of CapsApplicationAlbumEntry.
     * @param count Max size of the output array in entries.
     * @param type CapsContentType
     * @param start_datetime Start CapsAlbumFileDateTime, when NULL the default is used.
     * @param end_datetime End CapsAlbumFileDateTime, when NULL the default is used.
     * @param total_entries Total output entries.
     *
     * @see switchLib.services.CapsApplicationAlbumEntry
     * @see switchLib.services.CapsU.capsuGetAlbumFileListDeprecated1
     * @see switchLib.services.CapsContentType
     * @see switchLib.services.CapsAlbumFileDateTime
     *
     * @return ResultType
     */
@:native("capsuGetAlbumFileList3")
    extern public static function capsuGetAlbumFileList3(entries:Pointer<CapsApplicationAlbumEntry>, count:Int32, type:Int, start_datetime:ConstPointer<CapsAlbumFileDateTime>, end_datetime:ConstPointer<CapsAlbumFileDateTime>, total_entries:Pointer<Int32>):ResultType;

    /**
     * Gets a listing of CapsApplicationAlbumEntry, where the AlbumFile has an UserId which matches
     * the input one. See also capssuSaveScreenShotWithUserIds.
     *
     * Only available on [7.0.0+], on prior sysvers use capsuGetAlbumFileListDeprecated2 instead.
     *
     * @param entries Output array of CapsApplicationAlbumEntry.
     * @param count Max size of the output array in entries.
     * @param type CapsContentType
     * @param start_datetime Start CapsAlbumFileDateTime, when NULL the default is used.
     * @param end_datetime End CapsAlbumFileDateTime, when NULL the default is used.
     * @param uid AccountUid
     * @param total_entries Total output entries.
     *
     * @see switchLib.services.CapsApplicationAlbumEntry
     * @see switchLib.services.CapsSu.capssuSaveScreenShotWithUserIds
     * @see switchLib.services.CapsU.capsuGetAlbumFileListDeprecated2
     * @see switchLib.services.CapsContentType
     * @see switchLib.services.CapsAlbumFileDateTime
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
@:native("capsuGetAlbumFileList4")
    extern public static function capsuGetAlbumFileList4(entries:Pointer<CapsApplicationAlbumEntry>, count:Int32, type:Int, start_datetime:ConstPointer<CapsAlbumFileDateTime>, end_datetime:ConstPointer<CapsAlbumFileDateTime>, uid:AccountUid, total_entries:Pointer<Int32>):ResultType;

    /**
     * Deletes the specified AlbumFile.
     *
     * @param type CapsContentType, must match ::CapsContentType_ExtraMovie.
     * @param entry CapsApplicationAlbumFileEntry
     *
     * @see switchLib.services.CapsContentType
     * @see switchLib.services.CapsApplicationAlbumFileEntry
     *
     * @return ResultType
     */
@:native("capsuDeleteAlbumFile")
    extern public static function capsuDeleteAlbumFile(type:Int, entry:ConstPointer<CapsApplicationAlbumFileEntry>):ResultType;

    /**
     * Gets the filesize for the entire specified AlbumFile.
     *
     * @param entry CapsApplicationAlbumFileEntry
     * @param size Output filesize.
     *
     * @see switchLib.services.CapsApplicationAlbumFileEntry
     *
     * @return ResultType
     */
@:native("capsuGetAlbumFileSize")
    extern public static function capsuGetAlbumFileSize(entry:ConstPointer<CapsApplicationAlbumFileEntry>, size:Pointer<UInt64>):ResultType;

    /**
     * Load the ScreenShotImage for the specified AlbumFile.
     *
     * @param width Output image width. Optional, can be NULL.
     * @param height Output image height. Optional, can be NULL.
     * @param attr CapsScreenShotAttributeForApplication
     * @param userdata Output buffer containing the UserData. Optional, can be NULL. This buffer is
     * cleared to 0 using userdata_maxsize, prior to doing the memcpy.
     * @param userdata_maxsize Max size of the userdata buffer. Optional, can be 0.
     * @param userdata_size Userdata size field, clamped to max size
     * sizeof(CapsApplicationData::userdata) when needed.
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 1280x720.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     * @param entry CapsApplicationAlbumFileEntry
     * @param option CapsScreenShotDecodeOption
     *
     * @see switchLib.services.CapsScreenShotAttributeForApplication
     * @see switchLib.services.CapsApplicationAlbumFileEntry
     * @see switchLib.services.CapsScreenShotDecodeOption
     *
     * @return ResultType
     */
@:native("capsuLoadAlbumScreenShotImage")
    extern public static function capsuLoadAlbumScreenShotImage(width:Pointer<Int32>, height:Pointer<Int32>, attr:Pointer<CapsScreenShotAttributeForApplication>, userdata:CppVoid, userdata_maxsize:SizeT, userdata_size:Pointer<UInt32>, image:CppVoid, image_size:SizeT, workbuf:CppVoid, workbuf_size:SizeT, entry:ConstPointer<CapsApplicationAlbumFileEntry>, option:ConstPointer<CapsScreenShotDecodeOption>):ResultType;

    /**
     * Load the ScreenShotThumbnailImage for the specified AlbumFile.
     *
     * @param width Output image width. Optional, can be NULL.
     * @param height Output image height. Optional, can be NULL.
     * @param attr CapsScreenShotAttributeForApplication
     * @param userdata Output buffer containing the UserData. Optional, can be NULL. This buffer is
     * cleared to 0 using userdata_maxsize, prior to doing the memcpy.
     * @param userdata_maxsize Max size of the userdata buffer. Optional, can be 0.
     * @param userdata_size Userdata size field, clamped to max size
     * sizeof(CapsApplicationData::userdata) when needed.
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 320x180.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     * @param entry CapsApplicationAlbumFileEntry
     * @param option CapsScreenShotDecodeOption
     *
     * @see switchLib.services.CapsScreenShotAttributeForApplication
     * @see switchLib.services.CapsApplicationAlbumFileEntry
     * @see switchLib.services.CapsScreenShotDecodeOption
     *
     * @return ResultType
     */
@:native("capsuLoadAlbumScreenShotThumbnailImage")
    extern public static function capsuLoadAlbumScreenShotThumbnailImage(width:Pointer<Int32>, height:Pointer<Int32>, attr:Pointer<CapsScreenShotAttributeForApplication>, userdata:CppVoid, userdata_maxsize:SizeT, userdata_size:Pointer<UInt32>, image:CppVoid, image_size:SizeT, workbuf:CppVoid, workbuf_size:SizeT, entry:ConstPointer<CapsApplicationAlbumFileEntry>, option:ConstPointer<CapsScreenShotDecodeOption>):ResultType;

    /**
     * PrecheckToCreateContents. Official sw only uses this with ::CapsContentType_ExtraMovie.
     *
     * @param type CapsContentType
     * @param unk Unknown.
     *
     * @see switchLib.services.CapsContentType
     *
     * @return ResultType
     */
@:native("capsuPrecheckToCreateContents")
    extern public static function capsuPrecheckToCreateContents(type:Int, unk:UInt64):ResultType;

    /**
     * Opens an AlbumMovieStream.
     *
     * This opens IAlbumAccessorApplicationSession if not previously opened, it's closed during
     * capsuExit.
     *
     * Up to 4 streams can be open at the same time. Multiple streams can be open at the same time
     * for the same CapsApplicationAlbumFileEntry.
     *
     * @param stream Stream handle.
     * @param entry CapsApplicationAlbumFileEntry
     *
     * @see switchLib.services.CapsU.capsuExit
     * @see switchLib.services.CapsApplicationAlbumFileEntry
     *
     * @return ResultType
     */
@:native("capsuOpenAlbumMovieStream")
    extern public static function capsuOpenAlbumMovieStream(stream:Pointer<UInt64>, entry:ConstPointer<CapsApplicationAlbumFileEntry>):ResultType;

    /**
     * Closes an AlbumMovieStream.
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
@:native("capsuCloseAlbumMovieStream")
    extern public static function capsuCloseAlbumMovieStream(stream:UInt64):ResultType;

    /**
     * Gets the data size of an AlbumMovieStream.
     *
     * @param stream Stream handle.
     * @param size Size of the actual MP4, without the JPEG at the end.
     *
     * @return ResultType
     */
@:native("capsuGetAlbumMovieStreamSize")
    extern public static function capsuGetAlbumMovieStreamSize(stream:UInt64, size:Pointer<UInt64>):ResultType;

    /**
     * Reads data from an AlbumMovieStream.
     *
     * offset(+size) must not be negative. offset and size must be aligned to 0x40000-bytes.
     *
     * When offset(+size) goes beyond the size from capsuGetAlbumMovieStreamSize, the regions of the
     * buffer which goes beyond that are cleared to 0, and actual_size is still set to the input
     * size.
     *
     * @param stream Stream handle.
     * @param offset Offset.
     * @param buffer data buffer.
     * @param size Data buffer size.
     * @param actual_size Actual read size.
     *
     * @see switchLib.services.CapsU.capsuGetAlbumMovieStreamSize
     *
     * @return ResultType
     */
@:native("capsuReadAlbumMovieStream")
    extern public static function capsuReadAlbumMovieStream(stream:UInt64, offset:Int64, buffer:CppVoid, size:SizeT, actual_size:Pointer<UInt64>):ResultType;

    /**
     * Gets the BrokenReason for an AlbumMovieStream.
     *
     * Official sw doesn't use this.
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
@:native("capsuGetAlbumMovieStreamBrokenReason")
    extern public static function capsuGetAlbumMovieStreamBrokenReason(stream:UInt64):ResultType;
}
