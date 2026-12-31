// romfs_dev.h

package switchLib.runtime.devices;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.services.Fs;
import switchLib.services.Acc;

/**
 * @author yellows8
 * @author mtheall
 * @author fincs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
extern class Romfs_dev {
    /**
     * Wrapper for romfsMountSelf with the default "romfs" device name.
     *
     * @see switchLib.runtime.devices.Romfs_dev.romfsMountSelf
     *
     * @return ResultType
     */
    @:native("romfsInit")
    extern public static function romfsInit():ResultType;

    /**
     * Wrapper for romfsUnmount with the default "romfs" device name.
     *
     * @see switchLib.runtime.devices.Romfs_dev.romfsUnmount
     *
     * @return ResultType
     */
    @:native("romfsExit")
    extern public static function romfsExit():ResultType;

    /**
     * Mounts the Application's RomFS.
     *
     * @param name Device mount name.
     *
     * @remark This function is intended to be used to access one's own RomFS. If the application is
     * running as NRO, it mounts the embedded RomFS section inside the NRO. If on the other hand
     * it's an NSO, it behaves identically to romfsMountFromCurrentProcess.
     * @see switchLib.runtime.devices.Romfs_dev.romfsMountFromCurrentProcess
     *
     * @return ResultType
     */
    @:native("romfsMountSelf")
    extern public static function romfsMountSelf(name:ConstCharStar):ResultType;

    /**
     * Mounts RomFS from an open file.
     *
     * @param file FsFile of the RomFS image.
     * @param offset Offset of the RomFS within the file.
     * @param name Device mount name.
     *
     * @return ResultType
     */
    @:native("romfsMountFromFile")
    extern public static function romfsMountFromFile(file:Pointer<FsFile>, offset:UInt64, name:ConstCharStar):ResultType;

    /**
     * Mounts RomFS from an open storage.
     *
     * @param storage FsStorage of the RomFS image.
     * @param offset Offset of the RomFS within the storage.
     * @param name Device mount name.
     *
     * @return ResultType
     */
    @:native("romfsMountFromStorage")
    extern public static function romfsMountFromStorage(storage:Pointer<FsStorage>, offset:UInt64, name:ConstCharStar):ResultType;

    /**
     * Mounts RomFS using the current process host program RomFS.
     *
     * @param name Device mount name.
     *
     * @return ResultType
     */
    @:native("romfsMountFromCurrentProcess")
    extern public static function romfsMountFromCurrentProcess(name:ConstCharStar):ResultType;

    /**
     * Mounts RomFS of a running program.
     *
     * Permission needs to be set in the NPDM.
     *
     * @param program_id ProgramId to mount.
     * @param name Device mount name.
     *
     * @return ResultType
     */
    @:native("romfsMountDataStorageFromProgram")
    extern public static function romfsMountDataStorageFromProgram(program_id:UInt64, name:ConstCharStar):ResultType;

    /**
     * Mounts RomFS from a file path in a mounted fsdev device.
     *
     * @param path File path.
     * @param offset Offset of the RomFS within the file.
     * @param name Device mount name.
     *
     * @return ResultType
     */
    @:native("romfsMountFromFsdev")
    extern public static function romfsMountFromFsdev(path:ConstCharStar, offset:UInt64, name:ConstCharStar):ResultType;

    /**
     * Mounts RomFS from SystemData.
     *
     * @param dataId SystemDataId to mount.
     * @param storageId Storage ID to mount from.
     * @param name Device mount name.
     *
     * @return ResultType
     */
    @:native("romfsMountFromDataArchive")
    extern public static function romfsMountFromDataArchive(dataId:UInt64, storageId:Int32, name:ConstCharStar):ResultType;

    /**
     * Unmounts the RomFS device.
     *
     * @param name
     *
     * @return ResultType
     */
    @:native("romfsUnmount")
    extern public static function romfsUnmount(name:ConstCharStar):ResultType;

    /**
     * @param name
     *
     * @return ResultType
     */
    @:native("fsdevCommitDevice")
    extern public static function fsdevCommitDevice(name:ConstCharStar):ResultType;

    /**
     * @param path
     * @param size
     * @param flags
     *
     * @return ResultType
     */
    @:native("fsdevCreateFile")
    extern public static function fsdevCreateFile(path:ConstCharStar, size:SizeT, flags:UInt32):ResultType;

    /**
     * @param path
     *
     * @return ResultType
     */
    @:native("fsdevDeleteDirectoryRecursively")
    extern public static function fsdevDeleteDirectoryRecursively(path:ConstCharStar):ResultType;

    /**
     * @param name
     *
     * @return Pointer<FsFileSystem>
     */
    @:native("fsdevGetDeviceFileSystem")
    extern public static function fsdevGetDeviceFileSystem(name:ConstCharStar):Pointer<FsFileSystem>;

    /**
     * @return ResultType
     */
    @:native("fsdevGetLastResult")
    extern public static function fsdevGetLastResult():ResultType;

    /**
     * @param name
     * @param out
     *
     * @return ResultType
     */
    @:native("fsdevIsValidSignedSystemPartitionOnSdCard")
    extern public static function fsdevIsValidSignedSystemPartitionOnSdCard(name:ConstCharStar, out:Pointer<Bool>):ResultType;

    /**
     * @param name
     * @param application_id
     *
     * @return ResultType
     */
    @:native("fsdevMountBcatSaveData")
    extern public static function fsdevMountBcatSaveData(name:ConstCharStar, application_id:UInt64):ResultType;

    /**
     * @param name
     * @param application_id
     * @param save_data_index
     *
     * @return ResultType
     */
    @:native("fsdevMountCacheStorage")
    extern public static function fsdevMountCacheStorage(name:ConstCharStar, application_id:UInt64, save_data_index:UInt16):ResultType;

    /**
     * @param name
     * @param fs
     *
     * @return Int
     */
    @:native("fsdevMountDevice")
    extern public static function fsdevMountDevice(name:ConstCharStar, fs:FsFileSystem):Int;

    /**
     * @param name
     * @param application_id
     *
     * @return ResultType
     */
    @:native("fsdevMountDeviceSaveData")
    extern public static function fsdevMountDeviceSaveData(name:ConstCharStar, application_id:UInt64):ResultType;

    /**
     * @param name
     * @param application_id
     * @param uid
     *
     * @return ResultType
     */
    @:native("fsdevMountSaveData")
    extern public static function fsdevMountSaveData(name:ConstCharStar, application_id:UInt64, uid:AccountUid):ResultType;

    /**
     * @param name
     * @param application_id
     * @param uid
     *
     * @return ResultType
     */
    @:native("fsdevMountSaveDataReadOnly")
    extern public static function fsdevMountSaveDataReadOnly(name:ConstCharStar, application_id:UInt64, uid:AccountUid):ResultType;

    /**
     * @return ResultType
     */
    @:native("fsdevMountSdmc")
    extern public static function fsdevMountSdmc():ResultType;

    /**
     * @param name
     * @param system_save_data_id
     *
     * @return ResultType
     */
    @:native("fsdevMountSystemBcatSaveData")
    extern public static function fsdevMountSystemBcatSaveData(name:ConstCharStar, system_save_data_id:UInt64):ResultType;

    /**
     * @param name
     * @param save_data_space_id
     * @param system_save_data_id
     * @param uid
     *
     * @return ResultType
     */
    @:native("fsdevMountSystemSaveData")
    extern public static function fsdevMountSystemSaveData(name:ConstCharStar, save_data_space_id:Int, system_save_data_id:UInt64, uid:AccountUid):ResultType;

    /**
     * @param name
     *
     * @return ResultType
     */
    @:native("fsdevMountTemporaryStorage")
    extern public static function fsdevMountTemporaryStorage(name:ConstCharStar):ResultType;

    /**
     * @param path
     *
     * @return ResultType
     */
    @:native("fsdevSetConcatenationFileAttribute")
    extern public static function fsdevSetConcatenationFileAttribute(path:ConstCharStar):ResultType;

    /**
     * @param path
     * @param device
     * @param outpath
     *
     * @return Int
     */
    @:native("fsdevTranslatePath")
    extern public static function fsdevTranslatePath(path:ConstCharStar, device:Pointer<Pointer<FsFileSystem>>, outpath:Pointer<Char>):Int;

    /**
     * @return ResultType
     */
    @:native("fsdevUnmountAll")
    extern public static function fsdevUnmountAll():ResultType;

    /**
     * @param name
     *
     * @return Int
     */
    @:native("fsdevUnmountDevice")
    extern public static function fsdevUnmountDevice(name:ConstCharStar):Int;
}

/**
 * FsFile structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsFile")
@:structAccess
extern class FsFile {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FsStorage structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FsStorage")
@:structAccess
extern class FsStorage {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
