// capssu.h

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
@:native("CapsSu")
extern class CapsSu {
    /**
     * Initialize caps:su. Only available on [4.0.0+].
     *
     * @return ResultType
     */
@:native("capssuInitialize")
    extern public static function capssuInitialize():ResultType;

    /**
     * Exit caps:su.
     */
@:native("capssuExit")
    extern public static function capssuExit():Void;

    /**
     * Gets the Service for caps:su.
     *
     * @return Pointer<Service>
     */
@:native("capssuGetServiceSession")
    extern public static function capssuGetServiceSession():Pointer<Service>;

    /**
     * This is a wrapper for capssuSaveScreenShotEx0.
     *
     * This uses an all-zero CapsScreenShotAttribute with orientation = input orientation, and
     * unk_xc = 1.
     *
     * @param buffer RGBA8 1280x720 image buffer.
     * @param size Size of the buffer.
     * @param reportoption AlbumReportOption
     * @param orientation AlbumImageOrientation
     * @param out CapsApplicationAlbumEntry. Optional, can be NULL.
     *
     * @see switchLib.services.CapsSu.capssuSaveScreenShotEx0
     * @see switchLib.services.CapsScreenShotAttribute
     * @see switchLib.services.AlbumReportOption
     * @see switchLib.services.AlbumImageOrientation
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
@:native("capssuSaveScreenShot")
    extern public static function capssuSaveScreenShot(buffer:ConstPointer<CppVoid>, size:SizeT, reportoption:Int, orientation:Int, out:Pointer<CapsApplicationAlbumEntry>):ResultType;

    /**
     * Similar to capssuSaveScreenShot, except this is a wrapper for capssuSaveScreenShotEx1.
     *
     * This uses an all-zero CapsScreenShotAttribute with orientation = input orientation, and
     * unk_xc = 1.
     *
     * Only available on [8.0.0+].
     *
     * @param buffer RGBA8 1280x720 image data buffer.
     * @param size Size of the buffer.
     * @param reportoption AlbumReportOption
     * @param orientation AlbumImageOrientation
     * @param userdata Input UserData buffer. If NULL, the CapsApplicationData will be empty.
     * @param userdata_size Input UserData size, must be within bounds for
     * CapsApplicationData::userdata. If 0, the CapsApplicationData will be empty.
     * @param out CapsApplicationAlbumEntry. Optional, can be NULL.
     *
     * @see switchLib.services.CapsSu.capssuSaveScreenShot
     * @see switchLib.services.CapsSu.capssuSaveScreenShotEx1
     * @see switchLib.services.CapsScreenShotAttribute
     * @see switchLib.services.AlbumReportOption
     * @see switchLib.services.AlbumImageOrientation
     * @see switchLib.services.CapsApplicationData
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
@:native("capssuSaveScreenShotWithUserData")
    extern public static function capssuSaveScreenShotWithUserData(buffer:ConstPointer<CppVoid>, size:SizeT, reportoption:Int, orientation:Int, userdata:ConstPointer<CppVoid>, userdata_size:SizeT, out:Pointer<CapsApplicationAlbumEntry>):ResultType;

    /**
     * Similar to capssuSaveScreenShot, except this is a wrapper for capssuSaveScreenShotEx2.
     *
     * This uses an all-zero CapsScreenShotAttribute with orientation = input orientation, and
     * unk_xc = 1.
     *
     * Only available on [6.0.0+].
     *
     * @param buffer RGBA8 1280x720 image data buffer.
     * @param size Size of the buffer.
     * @param reportoption AlbumReportOption
     * @param orientation AlbumImageOrientation
     * @param uids Input array of AccountUid. If NULL, the CapsUserIdList will be empty.
     * @param uid_count Size of the uids array in entries, must be within bounds for
     * CapsUserIdList::uids. If 0, the CapsUserIdList will be empty.
     * @param out CapsApplicationAlbumEntry. Optional, can be NULL.
     *
     * @see switchLib.services.CapsSu.capssuSaveScreenShot
     * @see switchLib.services.CapsSu.capssuSaveScreenShotEx2
     * @see switchLib.services.CapsScreenShotAttribute
     * @see switchLib.services.AlbumReportOption
     * @see switchLib.services.AlbumImageOrientation
     * @see switchLib.services.AccountUid
     * @see switchLib.services.CapsUserIdList
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
@:native("capssuSaveScreenShotWithUserIds")
    extern public static function capssuSaveScreenShotWithUserIds(buffer:ConstPointer<CppVoid>, size:SizeT, reportoption:Int, orientation:Int, uids:ConstPointer<AccountUid>, uid_count:SizeT, out:Pointer<CapsApplicationAlbumEntry>):ResultType;

    /**
     * Saves an Album screenshot using the specified gfx data in the buffer, with the specified
     * CapsScreenShotAttribute.
     *
     * @param buffer RGBA8 1280x720 image data buffer.
     * @param size Size of the buffer, must be at least 0x384000.
     * @param attr CapsScreenShotAttribute
     * @param reportoption AlbumReportOption
     * @param out CapsApplicationAlbumEntry. Optional, can be NULL.
     *
     * @see switchLib.services.CapsScreenShotAttribute
     * @see switchLib.services.AlbumReportOption
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
@:native("capssuSaveScreenShotEx0")
    extern public static function capssuSaveScreenShotEx0(buffer:ConstPointer<CppVoid>, size:SizeT, attr:ConstPointer<CapsScreenShotAttribute>, reportoption:Int, out:Pointer<CapsApplicationAlbumEntry>):ResultType;

    /**
     * Same as capssuSaveScreenShotEx0, except this allows specifying the CapsApplicationData.
     *
     * Only available on [8.0.0+].
     *
     * @param buffer RGBA8 1280x720 image data buffer.
     * @param size Size of the buffer, must be at least 0x384000.
     * @param attr CapsScreenShotAttribute
     * @param reportoption AlbumReportOption
     * @param appdata CapsApplicationData
     * @param out CapsApplicationAlbumEntry. Optional, can be NULL.
     *
     * @see switchLib.services.CapsSu.capssuSaveScreenShotEx0
     * @see switchLib.services.CapsApplicationData
     * @see switchLib.services.CapsScreenShotAttribute
     * @see switchLib.services.AlbumReportOption
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
@:native("capssuSaveScreenShotEx1")
    extern public static function capssuSaveScreenShotEx1(buffer:ConstPointer<CppVoid>, size:SizeT, attr:ConstPointer<CapsScreenShotAttribute>, reportoption:Int, appdata:Pointer<CapsApplicationData>, out:Pointer<CapsApplicationAlbumEntry>):ResultType;

    /**
     * Same as capssuSaveScreenShotEx0, except this allows specifying the CapsUserIdList.
     *
     * Only available on [6.0.0+].
     *
     * @param buffer RGBA8 1280x720 image data buffer.
     * @param size Size of the buffer, must be at least 0x384000.
     * @param attr CapsScreenShotAttribute
     * @param reportoption AlbumReportOption
     * @param list CapsUserIdList
     * @param out CapsApplicationAlbumEntry. Optional, can be NULL.
     *
     * @see switchLib.services.CapsSu.capssuSaveScreenShotEx0
     * @see switchLib.services.CapsUserIdList
     * @see switchLib.services.CapsScreenShotAttribute
     * @see switchLib.services.AlbumReportOption
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
@:native("capssuSaveScreenShotEx2")
    extern public static function capssuSaveScreenShotEx2(buffer:ConstPointer<CppVoid>, size:SizeT, attr:ConstPointer<CapsScreenShotAttribute>, reportoption:Int, list:Pointer<CapsUserIdList>, out:Pointer<CapsApplicationAlbumEntry>):ResultType;
}
