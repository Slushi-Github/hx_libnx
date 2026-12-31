// capsa.h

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
@:native("CapsA")
extern class CapsA {
    /**
     * Initialize caps:a.
     *
     * @return ResultType
     */
@:native("capsaInitialize")
    extern public static function capsaInitialize():ResultType;

    /**
     * Exit caps:a.
     */
@:native("capsaExit")
    extern public static function capsaExit():Void;

    /**
     * Gets the Service for caps:a.
     *
     * @return Pointer<Service>
     */
@:native("capsaGetServiceSession")
    extern public static function capsaGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service for IAlbumAccessorSession, only initialized after capsaOpenAlbumMovieStream
     * was used (unaffected by using capsaCloseAlbumMovieStream).
     *
     * @see switchLib.services.CapsA.capsaOpenAlbumMovieStream
     * @see switchLib.services.CapsA.capsaCloseAlbumMovieStream
     *
     * @return Pointer<Service>
     */
@:native("capsaGetServiceSession_Accessor")
    extern public static function capsaGetServiceSession_Accessor():Pointer<Service>;

    /**
     * Gets the amount of files at a AlbumStorage.
     *
     * @param storage CapsAlbumStorage
     * @param count Amount of files.
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
@:native("capsaGetAlbumFileCount")
    extern public static function capsaGetAlbumFileCount(storage:Int, count:Pointer<UInt64>):ResultType;

    /**
     * Gets a listing of CapsAlbumEntry, where the AlbumFile's storage matches the input one.
     *
     * @param storage CapsAlbumStorage
     * @param out Total output entries.
     * @param entries Output array of CapsAlbumEntry.
     * @param count Reserved entry count.
     *
     * @see switchLib.services.CapsAlbumEntry
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
@:native("capsaGetAlbumFileList")
    extern public static function capsaGetAlbumFileList(storage:Int, out:Pointer<UInt64>, entries:Pointer<CapsAlbumEntry>, count:UInt64):ResultType;

    /**
     * Loads a file into the specified buffer.
     *
     * @param file_id CapsAlbumFileId
     * @param out_size Size of the AlbumFile.
     * @param filebuf File output buffer.
     * @param filebuf_size Size of the filebuf.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaLoadAlbumFile")
    extern public static function capsaLoadAlbumFile(file_id:ConstPointer<CapsAlbumFileId>, out_size:Pointer<UInt64>, filebuf:CppVoid, filebuf_size:UInt64):ResultType;

    /**
     * Deletes an AlbumFile corresponding to the specified CapsAlbumFileId.
     *
     * @param file_id CapsAlbumFileId
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaDeleteAlbumFile")
    extern public static function capsaDeleteAlbumFile(file_id:ConstPointer<CapsAlbumFileId>):ResultType;

    /**
     * Copies an AlbumFile to the specified CapsAlbumStorage.
     *
     * @param file_id CapsAlbumFileId
     * @param dst_storage CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaStorageCopyAlbumFile")
    extern public static function capsaStorageCopyAlbumFile(file_id:ConstPointer<CapsAlbumFileId>, dst_storage:Int):ResultType;

    /**
     * Gets the mount status of the specified CapsAlbumStorage.
     *
     * @param storage CapsAlbumStorage
     * @param is_mounted Boolean over whether the storage is mounted or not.
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
@:native("capsaIsAlbumMounted")
    extern public static function capsaIsAlbumMounted(storage:Int, is_mounted:Pointer<Bool>):ResultType;

    /**
     * Returns the AlbumUsage for a specified CapsAlbumStorage.
     *
     * @param storage CapsAlbumStorage
     * @param out CapsAlbumUsage2
     *
     * @see switchLib.services.CapsAlbumStorage
     * @see switchLib.services.CapsAlbumUsage2
     *
     * @return ResultType
     */
@:native("capsaGetAlbumUsage")
    extern public static function capsaGetAlbumUsage(storage:Int, out:Pointer<CapsAlbumUsage2>):ResultType;

    /**
     * Gets the size for the specified AlbumFile.
     *
     * @param file_id CapsAlbumFileId
     * @param size Size of the file.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaGetAlbumFileSize")
    extern public static function capsaGetAlbumFileSize(file_id:ConstPointer<CapsAlbumFileId>, size:Pointer<UInt64>):ResultType;

    /**
     * Load the Thumbnail for the specified AlbumFile.
     *
     * Will always be 320x180.
     *
     * @param file_id CapsAlbumFileId
     * @param out_size Size of the Thumbnail.
     * @param image JPEG image output buffer.
     * @param image_size Image buffer size.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaLoadAlbumFileThumbnail")
    extern public static function capsaLoadAlbumFileThumbnail(file_id:ConstPointer<CapsAlbumFileId>, out_size:Pointer<UInt64>, image:CppVoid, image_size:UInt64):ResultType;

    /**
     * Load the ScreenShotImage for the specified AlbumFile.
     *
     * Only available on [2.0.0+].
     *
     * @param width Output image width. Optional, can be NULL.
     * @param height Output image height. Optional, can be NULL.
     * @param file_id CapsAlbumFileId
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 1280x720.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaLoadAlbumScreenShotImage")
    extern public static function capsaLoadAlbumScreenShotImage(width:Pointer<UInt64>, height:Pointer<UInt64>, file_id:ConstPointer<CapsAlbumFileId>, image:CppVoid, image_size:UInt64, workbuf:CppVoid, workbuf_size:UInt64):ResultType;

    /**
     * Load the ScreenShotThumbnailImage for the specified AlbumFile.
     *
     * Only available on [2.0.0+].
     *
     * @param width Output image width. Optional, can be NULL.
     * @param height Output image height. Optional, can be NULL.
     * @param file_id CapsAlbumFileId
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 320x180.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaLoadAlbumScreenShotThumbnailImage")
    extern public static function capsaLoadAlbumScreenShotThumbnailImage(width:Pointer<UInt64>, height:Pointer<UInt64>, file_id:ConstPointer<CapsAlbumFileId>, image:CppVoid, image_size:UInt64, workbuf:CppVoid, workbuf_size:UInt64):ResultType;

    /**
     * Load an CapsAlbumEntry from a CapsApplicationAlbumEntry and an ApplicationId.
     *
     * Only available on [2.0.0+].
     *
     * @param entry CapsAlbumEntry
     * @param application_entry CapsApplicationAlbumEntry
     * @param application_id ApplicationId
     *
     * @see switchLib.services.CapsAlbumEntry
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
@:native("capsaGetAlbumEntryFromApplicationAlbumEntry")
    extern public static function capsaGetAlbumEntryFromApplicationAlbumEntry(entry:Pointer<CapsAlbumEntry>, application_entry:ConstPointer<CapsApplicationAlbumEntry>, application_id:UInt64):ResultType;

    /**
     * Load the ScreenShotImage for the specified AlbumFile.
     *
     * Only available on [3.0.0+].
     *
     * @param width Output image width. Optional, can be NULL.
     * @param height Output image height. Optional, can be NULL.
     * @param file_id CapsAlbumFileId
     * @param opts CapsScreenShotDecodeOption
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 1280x720.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     *
     * @see switchLib.services.CapsAlbumFileId
     * @see switchLib.services.CapsScreenShotDecodeOption
     *
     * @return ResultType
     */
@:native("capsaLoadAlbumScreenShotImageEx")
    extern public static function capsaLoadAlbumScreenShotImageEx(width:Pointer<UInt64>, height:Pointer<UInt64>, file_id:ConstPointer<CapsAlbumFileId>, opts:ConstPointer<CapsScreenShotDecodeOption>, image:CppVoid, image_size:UInt64, workbuf:CppVoid, workbuf_size:UInt64):ResultType;

    /**
     * Load the ScreenShotThumbnailImage for the specified AlbumFile.
     *
     * Only available on [3.0.0+].
     *
     * @param width Output image width. Optional, can be NULL.
     * @param height Output image height. Optional, can be NULL.
     * @param file_id CapsAlbumFileId
     * @param opts CapsScreenShotDecodeOption
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 320x180.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     *
     * @see switchLib.services.CapsAlbumFileId
     * @see switchLib.services.CapsScreenShotDecodeOption
     *
     * @return ResultType
     */
@:native("capsaLoadAlbumScreenShotThumbnailImageEx")
    extern public static function capsaLoadAlbumScreenShotThumbnailImageEx(width:Pointer<UInt64>, height:Pointer<UInt64>, file_id:ConstPointer<CapsAlbumFileId>, opts:ConstPointer<CapsScreenShotDecodeOption>, image:CppVoid, image_size:UInt64, workbuf:CppVoid, workbuf_size:UInt64):ResultType;

    /**
     * Load the ScreenShotImage for the specified AlbumFile.
     *
     * Only available on [3.0.0+].
     *
     * @param width Output image width. Optional, can be NULL.
     * @param height Output image height. Optional, can be NULL.
     * @param attr CapsScreenShotAttribute
     * @param file_id CapsAlbumFileId
     * @param opts CapsScreenShotDecodeOption
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 1280x720.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     *
     * @see switchLib.services.CapsScreenShotAttribute
     * @see switchLib.services.CapsAlbumFileId
     * @see switchLib.services.CapsScreenShotDecodeOption
     *
     * @return ResultType
     */
@:native("capsaLoadAlbumScreenShotImageEx0")
    extern public static function capsaLoadAlbumScreenShotImageEx0(width:Pointer<UInt64>, height:Pointer<UInt64>, attr:Pointer<CapsScreenShotAttribute>, file_id:ConstPointer<CapsAlbumFileId>, opts:ConstPointer<CapsScreenShotDecodeOption>, image:CppVoid, image_size:UInt64, workbuf:CppVoid, workbuf_size:UInt64):ResultType;

    /**
     * Returns the AlbumUsage for a specified CapsAlbumStorage.
     *
     * Only available on [4.0.0+].
     *
     * @param storage CapsAlbumStorage
     * @param out CapsAlbumUsage3
     *
     * @see switchLib.services.CapsAlbumStorage
     * @see switchLib.services.CapsAlbumUsage3
     *
     * @return ResultType
     */
@:native("capsaGetAlbumUsage3")
    extern public static function capsaGetAlbumUsage3(storage:Int, out:Pointer<CapsAlbumUsage3>):ResultType;

    /**
     * Returns the result for a AlbumStorage mount.
     *
     * Only available on [4.0.0+].
     *
     * @param storage CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
@:native("capsaGetAlbumMountResult")
    extern public static function capsaGetAlbumMountResult(storage:Int):ResultType;

    /**
     * Returns the AlbumUsage for a specified CapsAlbumStorage.
     *
     * Only available on [4.0.0+].
     *
     * @param storage CapsAlbumStorage
     * @param flags CapsAlbumFileContentsFlag
     * @param out CapsAlbumUsage16
     *
     * @see switchLib.services.CapsAlbumStorage
     * @see switchLib.services.CapsAlbumFileContentsFlag
     * @see switchLib.services.CapsAlbumUsage16
     *
     * @return ResultType
     */
@:native("capsaGetAlbumUsage16")
    extern public static function capsaGetAlbumUsage16(storage:Int, flags:UInt8, out:Pointer<CapsAlbumUsage16>):ResultType;

    /**
     * Returns the start and end of the Applet Id range.
     *
     * Only available on [6.0.0+].
     *
     * @param success Returns bool over whether the call was handled or not.
     * @param min Mimimum applet id. Always 0x0100000000001000
     * @param max Maximum applet id. Always 0x0100000000001FFF
     *
     * @return ResultType
     */
@:native("capsaGetMinMaxAppletId")
    extern public static function capsaGetMinMaxAppletId(success:Pointer<Bool>, min:Pointer<UInt64>, max:Pointer<UInt64>):ResultType;

    /**
     * Gets the amount of files of the specified type at a AlbumStorage.
     *
     * Only available on [5.0.0+].
     *
     * @param storage CapsAlbumStorage
     * @param flags CapsAlbumFileContentsFlag
     * @param count Amount of files.
     *
     * @see switchLib.services.CapsAlbumStorage
     * @see switchLib.services.CapsAlbumFileContentsFlag
     *
     * @return ResultType
     */
@:native("capsaGetAlbumFileCountEx0")
    extern public static function capsaGetAlbumFileCountEx0(storage:Int, flags:UInt8, count:Pointer<UInt64>):ResultType;

    /**
     * Gets a listing of CapsAlbumEntry, where the AlbumFile's storage and type matches the input
     * one.
     *
     * Only available on [5.0.0+].
     *
     * @param storage CapsAlbumStorage
     * @param flags CapsAlbumFileContentsFlag
     * @param out Total output entries.
     * @param entries Output array of CapsAlbumEntry.
     * @param count Reserved entry count.
     *
     * @see switchLib.services.CapsAlbumEntry
     * @see switchLib.services.CapsAlbumStorage
     * @see switchLib.services.CapsAlbumFileContentsFlag
     *
     * @return ResultType
     */
@:native("capsaGetAlbumFileListEx0")
    extern public static function capsaGetAlbumFileListEx0(storage:Int, flags:UInt8, out:Pointer<UInt64>, entries:Pointer<CapsAlbumEntry>, count:UInt64):ResultType;

    /**
     * Returns the image from the last shown ScreenShot Overlay.
     *
     * @param file_id CapsAlbumFileId
     * @param out_size Size of the thumbnail image. Always 0x5100.
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 96×54.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaGetLastOverlayScreenShotThumbnail")
    extern public static function capsaGetLastOverlayScreenShotThumbnail(file_id:Pointer<CapsAlbumFileId>, out_size:Pointer<UInt64>, image:CppVoid, image_size:UInt64):ResultType;

    /**
     * Returns the image from the last shown Movie Overlay.
     *
     * Only available on [4.0.0+].
     *
     * @param file_id CapsAlbumFileId
     * @param out_size Size of the thumbnail image. Always 0x5100.
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 96×54.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaGetLastOverlayMovieThumbnail")
    extern public static function capsaGetLastOverlayMovieThumbnail(file_id:Pointer<CapsAlbumFileId>, out_size:Pointer<UInt64>, image:CppVoid, image_size:UInt64):ResultType;

    /**
     * Gets the currently set autosaving storage.
     *
     * Wrapper around setsysGetPrimaryAlbumStorage but defaults to NAND if SD isn't available.
     *
     * @param storage CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
@:native("capsaGetAutoSavingStorage")
    extern public static function capsaGetAutoSavingStorage(storage:Pointer<CapsAlbumStorage>):ResultType;

    /**
     * Gets required size to copy all files from one Storage to another.
     *
     * @param dst_storage CapsAlbumStorage
     * @param src_storage CapsAlbumStorage
     * @param out Required storage space size.
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
@:native("capsaGetRequiredStorageSpaceSizeToCopyAll")
    extern public static function capsaGetRequiredStorageSpaceSizeToCopyAll(dst_storage:Int, src_storage:Int, out:Pointer<UInt64>):ResultType;

    /**
     * Load the ScreenShotThumbnailImage for the specified AlbumFile.
     *
     * Only available on [3.0.0+].
     *
     * @param width Output image width. Optional, can be NULL.
     * @param height Output image height. Optional, can be NULL.
     * @param attr CapsScreenShotAttribute
     * @param file_id CapsAlbumFileId
     * @param opts CapsScreenShotDecodeOption
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 320x180.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     *
     * @see switchLib.services.CapsScreenShotAttribute
     * @see switchLib.services.CapsAlbumFileId
     * @see switchLib.services.CapsScreenShotDecodeOption
     *
     * @return ResultType
     */
@:native("capsLoadAlbumScreenShotThumbnailImageEx0")
    extern public static function capsLoadAlbumScreenShotThumbnailImageEx0(width:Pointer<UInt64>, height:Pointer<UInt64>, attr:Pointer<CapsScreenShotAttribute>, file_id:ConstPointer<CapsAlbumFileId>, opts:ConstPointer<CapsScreenShotDecodeOption>, image:CppVoid, image_size:UInt64, workbuf:CppVoid, workbuf_size:UInt64):ResultType;

    /**
     * Load the ScreenShotImage for the specified AlbumFile.
     *
     * Only available on [4.0.0+].
     *
     * @param file_id CapsAlbumFileId
     * @param opts CapsScreenShotDecodeOption
     * @param out CapsLoadAlbumScreenShotImageOutput
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 1280x720.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     *
     * @see switchLib.services.CapsAlbumFileId
     * @see switchLib.services.CapsScreenShotDecodeOption
     * @see switchLib.services.CapsLoadAlbumScreenShotImageOutput
     *
     * @return ResultType
     */
@:native("capsaLoadAlbumScreenShotImageEx1")
    extern public static function capsaLoadAlbumScreenShotImageEx1(file_id:ConstPointer<CapsAlbumFileId>, opts:ConstPointer<CapsScreenShotDecodeOption>, out:Pointer<CapsLoadAlbumScreenShotImageOutput>, image:CppVoid, image_size:UInt64, workbuf:CppVoid, workbuf_size:UInt64):ResultType;

    /**
     * Load the ScreenShotThumbnailImage for the specified AlbumFile.
     *
     * Only available on [4.0.0+].
     *
     * @param file_id CapsAlbumFileId
     * @param opts CapsScreenShotDecodeOption
     * @param out CapsLoadAlbumScreenShotImageOutput
     * @param image RGBA8 image output buffer.
     * @param image_size Image buffer size, should be at least large enough for RGBA8 320x180.
     * @param workbuf Work buffer, cleared to 0 by the cmd before it returns.
     * @param workbuf_size Work buffer size, must be at least the size of the JPEG within the
     * AlbumFile.
     *
     * @see switchLib.services.CapsAlbumFileId
     * @see switchLib.services.CapsScreenShotDecodeOption
     * @see switchLib.services.CapsLoadAlbumScreenShotImageOutput
     *
     * @return ResultType
     */
@:native("capsaLoadAlbumScreenShotThumbnailImageEx1")
    extern public static function capsaLoadAlbumScreenShotThumbnailImageEx1(file_id:ConstPointer<CapsAlbumFileId>, opts:ConstPointer<CapsScreenShotDecodeOption>, out:Pointer<CapsLoadAlbumScreenShotImageOutput>, image:CppVoid, image_size:UInt64, workbuf:CppVoid, workbuf_size:UInt64):ResultType;

    /**
     * Unmounts the specified AlbumStorage.
     *
     * @param storage CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
@:native("capsaForceAlbumUnmounted")
    extern public static function capsaForceAlbumUnmounted(storage:Int):ResultType;

    /**
     * Resets mount status for the specified AlbumStorage.
     *
     * Mounts the Storage if available.
     *
     * @param storage CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
@:native("capsaResetAlbumMountStatus")
    extern public static function capsaResetAlbumMountStatus(storage:Int):ResultType;

    /**
     * Refreshs Album Cache for the specified AlbumStorage.
     *
     * @param storage CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
@:native("capsaRefreshAlbumCache")
    extern public static function capsaRefreshAlbumCache(storage:Int):ResultType;

    /**
     * Gets the AlbumCache of the specified AlbumStorage.
     *
     * Stubbed on [4.0.0+].
     *
     * use capsaGetAlbumCacheEx instead.
     *
     * @param storage CapsAlbumStorage
     * @param cache CapsAlbumCache
     *
     * @see switchLib.services.CapsA.capsaGetAlbumCacheEx
     * @see switchLib.services.CapsAlbumStorage
     * @see switchLib.services.CapsAlbumCache
     *
     * @return ResultType
     */
@:native("capsaGetAlbumCache")
    extern public static function capsaGetAlbumCache(storage:Int, cache:Pointer<CapsAlbumCache>):ResultType;

    /**
     * Gets the AlbumCache for the specified type of the specified AlbumStorage.
     *
     * @param storage CapsAlbumStorage
     * @param contents CapsAlbumFileContents
     * @param cache CapsAlbumCache
     *
     * @see switchLib.services.CapsAlbumStorage
     * @see switchLib.services.CapsAlbumFileContents
     * @see switchLib.services.CapsAlbumCache
     *
     * @return ResultType
     */
@:native("capsaGetAlbumCacheEx")
    extern public static function capsaGetAlbumCacheEx(storage:Int, contents:Int, cache:Pointer<CapsAlbumCache>):ResultType;

    /**
     * Load an CapsAlbumEntry from a CapsApplicationAlbumEntry and an AppletResourceUserId.
     *
     * Only available on [2.0.0+].
     *
     * @param entry CapsAlbumEntry
     * @param application_entry CapsApplicationAlbumEntry
     *
     * @see switchLib.services.CapsAlbumEntry
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
@:native("capsaGetAlbumEntryFromApplicationAlbumEntryAruid")
    extern public static function capsaGetAlbumEntryFromApplicationAlbumEntryAruid(entry:Pointer<CapsAlbumEntry>, application_entry:ConstPointer<CapsApplicationAlbumEntry>):ResultType;

    /**
     * Opens an AlbumMovieStream.
     *
     * This opens IAlbumAccessorSession if not previously opened, it's closed during capsaExit.
     *
     * Up to 4 streams can be open at the same time. Multiple streams can be open at the same time
     * for the same CapsAlbumFileId.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param file_id CapsAlbumFileId
     *
     * @see switchLib.services.CapsA.capsaExit
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
@:native("capsaOpenAlbumMovieStream")
    extern public static function capsaOpenAlbumMovieStream(stream:Pointer<UInt64>, file_id:ConstPointer<CapsAlbumFileId>):ResultType;

    /**
     * Closes an AlbumMovieStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
@:native("capsaCloseAlbumMovieStream")
    extern public static function capsaCloseAlbumMovieStream(stream:UInt64):ResultType;

    /**
     * Gets the data size of an AlbumMovieStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param size Size of the actual MP4, without the JPEG at the end.
     *
     * @return ResultType
     */
@:native("capsaGetAlbumMovieStreamSize")
    extern public static function capsaGetAlbumMovieStreamSize(stream:UInt64, size:Pointer<UInt64>):ResultType;

    /**
     * Reads data from an AlbumMovieStream.
     *
     * offset(+size) must not be negative. offset and size must be aligned to 0x40000-bytes.
     *
     * When offset(+size) goes beyond the size from capsaGetAlbumMovieStreamSize, the regions of the
     * buffer which goes beyond that are cleared to 0, and actual_size is still set to the input
     * size.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param offset Offset.
     * @param buffer data buffer.
     * @param size Data buffer size.
     * @param actual_size Actual read size.
     *
     * @see switchLib.services.CapsA.capsaGetAlbumMovieStreamSize
     *
     * @return ResultType
     */
@:native("capsaReadMovieDataFromAlbumMovieReadStream")
    extern public static function capsaReadMovieDataFromAlbumMovieReadStream(stream:UInt64, offset:Int64, buffer:CppVoid, size:SizeT, actual_size:Pointer<UInt64>):ResultType;

    /**
     * Gets the BrokenReason for an AlbumMovieStream.
     *
     * Official sw doesn't use this.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
@:native("capsaGetAlbumMovieReadStreamBrokenReason")
    extern public static function capsaGetAlbumMovieReadStreamBrokenReason(stream:UInt64):ResultType;

    /**
     * Gets the data size of an Image taken from an AlbumMovieStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param size Expected size of an Image.
     *
     * @return ResultType
     */
@:native("capsaGetAlbumMovieReadStreamImageDataSize")
    extern public static function capsaGetAlbumMovieReadStreamImageDataSize(stream:UInt64, size:Pointer<UInt64>):ResultType;

    /**
     * Reads data of an Image taken from an AlbumMovieStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param offset Offset.
     * @param buffer data buffer.
     * @param size Data buffer size.
     * @param actual_size Actual read size.
     *
     * @return ResultType
     */
@:native("capsaReadImageDataFromAlbumMovieReadStream")
    extern public static function capsaReadImageDataFromAlbumMovieReadStream(stream:UInt64, offset:Int64, buffer:CppVoid, size:SizeT, actual_size:Pointer<UInt64>):ResultType;

    /**
     * Gets the file attribute of an AlbumMovieStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param attr CapsScreenShotAttribute
     *
     * @see switchLib.services.CapsScreenShotAttribute
     *
     * @return ResultType
     */
@:native("capsaReadFileAttributeFromAlbumMovieReadStream")
    extern public static function capsaReadFileAttributeFromAlbumMovieReadStream(stream:UInt64, attr:Pointer<CapsScreenShotAttribute>):ResultType;
}
