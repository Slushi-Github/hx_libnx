// capsc.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Caps;
import switchLib.sf.Service;

/**
 * CapsApplicationId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("CapsApplicationId")
@:structAccess
extern class CapsApplicationId {
    /**
     * application_id
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Padding / reserved space.
     */
    @:native("unknown_08")
    extern public var unknown_08:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unknown_09")
    extern public var unknown_09:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("reserved")
    extern public var reserved:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author Behemoth
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class CapsC {
    /**
     * Checks whether an ApplicationId is registered.
     *
     * Only available on [2.0.0+].
     *
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("capscCheckApplicationIdRegistered")
    extern public static function capscCheckApplicationIdRegistered(application_id:UInt64):ResultType;

    /**
     * Closes an AlbumMovieReadStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscCloseAlbumMovieStream")
    extern public static function capscCloseAlbumMovieStream(stream:UInt64):ResultType;

    /**
     * Closes a finished AlbumMovieWriteStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscCommitAlbumMovieWriteStream")
    extern public static function capscCommitAlbumMovieWriteStream(stream:UInt64):ResultType;

    /**
     * Closes a finished AlbumMovieWriteStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param entry CapsAlbumEntry
     *
     * @see switchLib.services.CapsAlbumEntry
     *
     * @return ResultType
     */
    @:native("capscCommitAlbumMovieWriteStreamEx")
    extern public static function capscCommitAlbumMovieWriteStreamEx(stream:UInt64, entry:Pointer<CapsAlbumEntry>):ResultType;

    /**
     * Closes an AlbumMovieWriteStream in any state.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscDiscardAlbumMovieWriteStream")
    extern public static function capscDiscardAlbumMovieWriteStream(stream:UInt64):ResultType;

    /**
     * Closes an AlbumMovieWriteStream in any state without deleting the temporary file.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscDiscardAlbumMovieWriteStreamNoDelete")
    extern public static function capscDiscardAlbumMovieWriteStreamNoDelete(stream:UInt64):ResultType;

    /**
     * End AlbumMovieWriteStream data section.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscEndAlbumMovieWriteStreamDataSection")
    extern public static function capscEndAlbumMovieWriteStreamDataSection(stream:UInt64):ResultType;

    /**
     * End AlbumMovieWriteStream meta section.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscEndAlbumMovieWriteStreamMetaSection")
    extern public static function capscEndAlbumMovieWriteStreamMetaSection(stream:UInt64):ResultType;

    /**
     * Exit caps:c.
     */
    @:native("capscExit")
    extern public static function capscExit():Void;

    /**
     * Finish write to AlbumMovieWriteStream.
     *
     * Copies file from save to destination storage and deletes the temporary file.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscFinishAlbumMovieWriteStream")
    extern public static function capscFinishAlbumMovieWriteStream(stream:UInt64):ResultType;

    /**
     * Generate an ApplicationAlbumEntry based on parameters.
     *
     * Output will be different between Shim Version 0 and 1.
     *
     * Only available on [2.0.0+].
     *
     * @param appEntry CapsApplicationAlbumEntry
     * @param entry CapsAlbumEntry
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.CapsApplicationAlbumEntry
     * @see switchLib.services.CapsAlbumEntry
     *
     * @return ResultType
     */
    @:native("capscGenerateApplicationAlbumEntry")
    extern public static function capscGenerateApplicationAlbumEntry(appEntry:Pointer<CapsApplicationAlbumEntry>, entry:ConstPointer<CapsAlbumEntry>, application_id:UInt64):ResultType;

    /**
     * Generate an AlbumFileId based on parameters and current time.
     *
     * Only available on [2.0.0+].
     *
     * @param application_id ApplicationId.
     * @param contents CapsAlbumFileContents
     * @param file_id CapsAlbumFileId
     *
     * @see switchLib.services.CapsAlbumFileContents
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
    @:native("capscGenerateCurrentAlbumFileId")
    extern public static function capscGenerateCurrentAlbumFileId(application_id:ConstPointer<CapsApplicationId>, contents:Int, file_id:Pointer<CapsAlbumFileId>):ResultType;

    /**
     * Gets the BrokenReason for an AlbumMovieReadStream.
     *
     * Official sw doesn't use this.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscGetAlbumMovieReadStreamBrokenReason")
    extern public static function capscGetAlbumMovieReadStreamBrokenReason(stream:UInt64):ResultType;

    /**
     * Gets the data size of an Image taken from an AlbumMovieReadStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param size Expected size of an Image.
     *
     * @return ResultType
     */
    @:native("capscGetAlbumMovieReadStreamImageDataSize")
    extern public static function capscGetAlbumMovieReadStreamImageDataSize(stream:UInt64, size:Pointer<UInt64>):ResultType;

    /**
     * Gets the data size of an AlbumMovieReadStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param size Size of the actual MP4, without the JPEG at the end.
     *
     * @return ResultType
     */
    @:native("capscGetAlbumMovieStreamSize")
    extern public static function capscGetAlbumMovieStreamSize(stream:UInt64, size:Pointer<UInt64>):ResultType;

    /**
     * Gets the BrokenReason for an AlbumMovieWriteStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscGetAlbumMovieWriteStreamBrokenReason")
    extern public static function capscGetAlbumMovieWriteStreamBrokenReason(stream:UInt64):ResultType;

    /**
     * Gets the data size of an AlbumMovieWriteStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param size Size of the data section.
     *
     * @return ResultType
     */
    @:native("capscGetAlbumMovieWriteStreamDataSize")
    extern public static function capscGetAlbumMovieWriteStreamDataSize(stream:UInt64, size:Pointer<UInt64>):ResultType;

    /**
     * Get an ApplicationId that corresponds to an AppletResourceUserId.
     *
     * Returns value set by capscRegisterAppletResourceUserId.
     *
     * Only available on [2.0.0+].
     *
     * @param application_id ApplicationId.
     * @param aruid AppletResourceUserId.
     *
     * @see switchLib.services.CapsC.capscRegisterAppletResourceUserId
     *
     * @return ResultType
     */
    @:native("capscGetApplicationIdFromAruid")
    extern public static function capscGetApplicationIdFromAruid(application_id:Pointer<CapsApplicationId>, aruid:UInt64):ResultType;

    /**
     * Gets the Service for caps:c.
     *
     * @return Pointer<Service>
     */
    @:native("capscGetServiceSession")
    extern public static function capscGetServiceSession():Pointer<Service>;

    /**
     * Initialize caps:c
     *
     * @return ResultType
     */
    @:native("capscInitialize")
    extern public static function capscInitialize():ResultType;

    /**
     * Notify the service that a storage is now available.
     *
     * This will result in capsrv mounting the image directory on that storage medium.
     *
     * @param storage CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
    @:native("capscNotifyAlbumStorageIsAvailable")
    extern public static function capscNotifyAlbumStorageIsAvailable(storage:Int):ResultType;

    /**
     * Notify the service that a storage is now unavailable.
     *
     * This will result in capsrv unmounting the image directory on that storage medium.
     *
     * @param storage CapsAlbumStorage
     *
     * @see switchLib.services.CapsAlbumStorage
     *
     * @return ResultType
     */
    @:native("capscNotifyAlbumStorageIsUnAvailable")
    extern public static function capscNotifyAlbumStorageIsUnAvailable(storage:Int):ResultType;

    /**
     * Opens an AlbumMovieReadStream.
     *
     * This opens IAlbumControlSession if not previously opened, it's closed during capscExit.
     *
     * Up to 4 streams can be open at the same time. Multiple streams can be open at the same time
     * for the same CapsAlbumFileId.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param file_id CapsAlbumFileId
     *
     * @see switchLib.services.CapsC.capscExit
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
    @:native("capscOpenAlbumMovieReadStream")
    extern public static function capscOpenAlbumMovieReadStream(stream:Pointer<UInt64>, file_id:ConstPointer<CapsAlbumFileId>):ResultType;

    /**
     * Opens an AlbumMovieWriteStream.
     *
     * This opens IAlbumControlSession if not previously opened, it's closed during capsaExit.
     *
     * Up to 2 streams can be open at the same time.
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
    @:native("capscOpenAlbumMovieWriteStream")
    extern public static function capscOpenAlbumMovieWriteStream(stream:Pointer<UInt64>, file_id:ConstPointer<CapsAlbumFileId>):ResultType;

    /**
     * Reads data from an AlbumMovieWriteStream.
     *
     * offset(+size) must not be negative. offset and size must be aligned to 0x40000-bytes.
     *
     * When offset(+size) goes beyond the size from capscGetAlbumMovieStreamSize, the regions of the
     * buffer which goes beyond that are cleared to 0, and actual_size is still set to the input
     * size.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param offset Offset.
     * @param buffer Output data buffer.
     * @param size Data buffer size.
     * @param actual_size Actual read size.
     *
     * @see switchLib.services.CapsC.capscGetAlbumMovieStreamSize
     *
     * @return ResultType
     */
    @:native("capscReadDataFromAlbumMovieWriteStream")
    extern public static function capscReadDataFromAlbumMovieWriteStream(stream:UInt64, offset:UInt64, buffer:CppVoid, size:UInt64, actual_size:Pointer<UInt64>):ResultType;

    /**
     * Gets the file attribute of an AlbumMovieReadStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param attribute CapsScreenShotAttribute
     *
     * @see switchLib.services.CapsScreenShotAttribute
     *
     * @return ResultType
     */
    @:native("capscReadFileAttributeFromAlbumMovieReadStream")
    extern public static function capscReadFileAttributeFromAlbumMovieReadStream(stream:UInt64, attribute:Pointer<CapsScreenShotAttribute>):ResultType;

    /**
     * Reads data of an Image taken from an AlbumMovieReadStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param offset Offset.
     * @param buffer Output data buffer.
     * @param size Data buffer size.
     * @param actual_size Actual read size.
     *
     * @return ResultType
     */
    @:native("capscReadImageDataFromAlbumMovieReadStream")
    extern public static function capscReadImageDataFromAlbumMovieReadStream(stream:UInt64, offset:UInt64, buffer:CppVoid, size:SizeT, actual_size:Pointer<UInt64>):ResultType;

    /**
     * Reads data from an AlbumMovieReadStream.
     *
     * offset(+size) must not be negative. offset and size must be aligned to 0x40000-bytes.
     *
     * When offset(+size) goes beyond the size from capscGetAlbumMovieStreamSize, the regions of the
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
     * @see switchLib.services.CapsC.capscGetAlbumMovieStreamSize
     *
     * @return ResultType
     */
    @:native("capscReadMovieDataFromAlbumMovieReadStream")
    extern public static function capscReadMovieDataFromAlbumMovieReadStream(stream:UInt64, offset:UInt64, buffer:CppVoid, size:SizeT, actual_size:Pointer<UInt64>):ResultType;

    /**
     * Register an applet for later usage.
     *
     * Called at application launch by the system.
     *
     * Will generate a random AES-256 key for this application for use on Shim-Version 0.
     *
     * Only available on [2.0.0+].
     *
     * @param appletResourceUserId AppletResourceUserId.
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("capscRegisterAppletResourceUserId")
    extern public static function capscRegisterAppletResourceUserId(appletResourceUserId:UInt64, application_id:ConstPointer<CapsApplicationId>):ResultType;

    /**
     * Save a jpeg image.
     *
     * Only available on [2.0.0-3.0.2].
     *
     * @param file_id CapsAlbumFileId
     * @param buffer JPEG image buffer.
     * @param buffer_size Size of the JPEG image.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
    @:native("capscSaveAlbumScreenShotFile")
    extern public static function capscSaveAlbumScreenShotFile(file_id:ConstPointer<CapsAlbumFileId>, buffer:ConstPointer<CppVoid>, buffer_size:UInt64):ResultType;

    /**
     * Save a jpeg image.
     *
     * Only available on [4.0.0+].
     *
     * Version 3 as of [9.1.0].
     *
     * @param file_id CapsAlbumFileId
     * @param version Revision number.
     * @param makernote_offset Offset to makernote in JPEG buffer.
     * @param makernote_size Size of the makernote in JPEG buffer.
     * @param buffer JPEG image buffer.
     * @param buffer_size Size of the JPEG image.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
    @:native("capscSaveAlbumScreenShotFileEx")
    extern public static function capscSaveAlbumScreenShotFileEx(file_id:ConstPointer<CapsAlbumFileId>, version:UInt64, makernote_offset:UInt64, makernote_size:UInt64, buffer:ConstPointer<CppVoid>, buffer_size:UInt64):ResultType;

    /**
     * Sets the data size of an AlbumMovieWriteStream.
     *
     * Must not be bigger than 2GiB.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param size Size of the data section.
     *
     * @return ResultType
     */
    @:native("capscSetAlbumMovieWriteStreamDataSize")
    extern public static function capscSetAlbumMovieWriteStreamDataSize(stream:UInt64, size:UInt64):ResultType;

    /**
     * Sets thumbnail data for the last recorded movie.
     *
     * Only availabe on [4.0.0+].
     *
     * 96×54 Image will get saved.
     *
     * @param file_id CapsAlbumFileId
     * @param image RGBA8 image buffer.
     * @param image_size size of the RGBA8 image buffer.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
    @:native("capscSetOverlayMovieThumbnailData")
    extern public static function capscSetOverlayMovieThumbnailData(file_id:ConstPointer<CapsAlbumFileId>, image:ConstPointer<CppVoid>, image_size:UInt64):ResultType;

    /**
     * Sets thumbnail data for the last taken screenshot.
     *
     * 96×54 Image will get saved.
     *
     * @param file_id CapsAlbumFileId
     * @param image RGBA8 image buffer.
     * @param image_size size of the RGBA8 image buffer.
     *
     * @see switchLib.services.CapsAlbumFileId
     *
     * @return ResultType
     */
    @:native("capscSetOverlayScreenShotThumbnailData")
    extern public static function capscSetOverlayScreenShotThumbnailData(file_id:ConstPointer<CapsAlbumFileId>, image:ConstPointer<CppVoid>, image_size:UInt64):ResultType;

    /**
     * Start AlbumMovieWriteStream data section.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscStartAlbumMovieWriteStreamDataSection")
    extern public static function capscStartAlbumMovieWriteStreamDataSection(stream:UInt64):ResultType;

    /**
     * Start AlbumMovieWriteStream meta section.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     *
     * @return ResultType
     */
    @:native("capscStartAlbumMovieWriteStreamMetaSection")
    extern public static function capscStartAlbumMovieWriteStreamMetaSection(stream:UInt64):ResultType;

    /**
     * Unregister an applet.
     *
     * Called at application exit by the system.
     *
     * Only available on [2.0.0+].
     *
     * @param appletResourceUserId AppletResourceUserId.
     * @param application_id ApplicationId.
     *
     * @return ResultType
     */
    @:native("capscUnregisterAppletResourceUserId")
    extern public static function capscUnregisterAppletResourceUserId(appletResourceUserId:UInt64, application_id:ConstPointer<CapsApplicationId>):ResultType;

    /**
     * Write data to an AlbumMovieWriteStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param offset Offset.
     * @param buffer Input data buffer.
     * @param size Data buffer size.
     *
     * @return ResultType
     */
    @:native("capscWriteDataToAlbumMovieWriteStream")
    extern public static function capscWriteDataToAlbumMovieWriteStream(stream:UInt64, offset:UInt64, buffer:ConstPointer<CppVoid>, size:UInt64):ResultType;

    /**
     * Write meta data to an AlbumMovieWriteStream.
     *
     * Only available on [4.0.0+].
     *
     * @param stream Stream handle.
     * @param offset Offset.
     * @param buffer Input data buffer.
     * @param size Data buffer size.
     *
     * @return ResultType
     */
    @:native("capscWriteMetaToAlbumMovieWriteStream")
    extern public static function capscWriteMetaToAlbumMovieWriteStream(stream:UInt64, offset:UInt64, buffer:ConstPointer<CppVoid>, size:UInt64):ResultType;
}
