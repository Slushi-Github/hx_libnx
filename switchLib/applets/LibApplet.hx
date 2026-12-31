// libapplet.h

package switchLib.applets;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Applet;
import switchLib.services.Acc;

/**
 * CommonArguments
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LibAppletArgs")
@:structAccess
extern class LibAppletArgs {
    /**
     * libappletArgsCreate sets this to 1, and libappletArgsPop requires value 1. v0 is not
     * supported.
     *
     * @see switchLib.applets.LibApplet.libappletArgsCreate
     * @see switchLib.applets.LibApplet.libappletArgsPop
     */
    @:native("CommonArgs_version")
    extern public var CommonArgs_version:UInt32;

    /**
     * Size of this struct.
     */
    @:native("CommonArgs_size")
    extern public var CommonArgs_size:UInt32;

    /**
     * LibraryApplet API version.
     */
    @:native("LaVersion")
    extern public var LaVersion:UInt32;

    /**
     * Set to the output from appletGetThemeColorType by libappletArgsCreate.
     *
     * @see switchLib.services.Applet.appletGetThemeColorType
     * @see switchLib.applets.LibApplet.libappletArgsCreate
     */
    @:native("ExpectedThemeColor")
    extern public var ExpectedThemeColor:Int32;

    /**
     * bool flag, default is false.
     */
    @:native("PlayStartupSound")
    extern public var PlayStartupSound:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * System tick. Set to the output from armGetSystemTick during libappletArgsPush.
     *
     * @see switchLib.arm.Counter.armGetSystemTick
     * @see switchLib.applets.LibApplet.libappletArgsPush
     */
    @:native("tick")
    extern public var tick:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SecmonArgs structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SecmonArgs")
@:structAccess
extern class SecmonArgs {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class LibApplet {
    /**
     * Creates a LibAppletArgs struct.
     *
     * @param a LibAppletArgs struct.
     * @param version LaVersion for LibAppletArgs.
     *
     * @see switchLib.applets.LibAppletArgs
     */
    @:native("libappletArgsCreate")
    extern public static function libappletArgsCreate(a:Pointer<LibAppletArgs>, version:UInt32):Void;

    /**
     * Sets the PlayStartupSound field in LibAppletArgs.
     *
     * @param a LibAppletArgs struct.
     * @param flag Value for LibAppletArgs PlayStartupSound.
     *
     * @see switchLib.applets.LibAppletArgs
     */
    @:native("libappletArgsSetPlayStartupSound")
    extern public static function libappletArgsSetPlayStartupSound(a:Pointer<LibAppletArgs>, flag:Bool):Void;

    /**
     * Creates an AppletStorage with the specified size and writes the buffer contents to that
     * storage at offset 0.
     *
     * @param s Storage object.
     * @param buffer Input buffer.
     * @param size Size to write.
     *
     * @return ResultType
     */
    @:native("libappletCreateWriteStorage")
    extern public static function libappletCreateWriteStorage(s:Pointer<AppletStorage>, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Reads data from offset 0 from the specified storage into the buffer. If the storage-size is
     * smaller than the size param, the storage-size is used instead.
     *
     * @param s Storage object.
     * @param buffer Output buffer.
     * @param size Size to read.
     * @param transfer_size Optional output size field for the actual size used for the read, can be
     * NULL.
     *
     * @return ResultType
     */
    @:native("libappletReadStorage")
    extern public static function libappletReadStorage(s:Pointer<AppletStorage>, buffer:CppVoid, size:SizeT, transfer_size:Pointer<SizeT>):ResultType;

    /**
     * Sets the tick field in LibAppletArgs, then creates a storage with it which is pushed to the
     * AppletHolder via appletHolderPushInData.
     *
     * @param a LibAppletArgs struct.
     * @param h AppletHolder object.
     *
     * @see switchLib.services.Applet.appletHolderPushInData
     *
     * @return ResultType
     */
    @:native("libappletArgsPush")
    extern public static function libappletArgsPush(a:Pointer<LibAppletArgs>, h:Pointer<AppletHolder>):ResultType;

    /**
     * Uses appletPopInData and reads it to the specified LibAppletArgs. The LibAppletArgs is
     * validated, an error is thrown when invalid.
     *
     * @param a LibAppletArgs struct.
     *
     * @see switchLib.services.Applet.appletPopInData
     *
     * @return ResultType
     */
    @:native("libappletArgsPop")
    extern public static function libappletArgsPop(a:Pointer<LibAppletArgs>):ResultType;

    /**
     * Creates a storage using the input buffer which is pushed to the AppletHolder via
     * appletHolderPushInData.
     *
     * @param h AppletHolder object.
     * @param buffer Input data buffer.
     * @param size Input data size.
     *
     * @see switchLib.services.Applet.appletHolderPushInData
     *
     * @return ResultType
     */
    @:native("libappletPushInData")
    extern public static function libappletPushInData(h:Pointer<AppletHolder>, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Pops a storage via appletHolderPopOutData, uses libappletReadStorage, then closes the
     * storage.
     *
     * @param h AppletHolder object.
     * @param buffer Output buffer.
     * @param size Size to read.
     * @param transfer_size Optional output size field for the actual size used for the read, can be
     * NULL.
     *
     * @see switchLib.services.Applet.appletHolderPopOutData
     * @see switchLib.applets.LibApplet.libappletReadStorage
     *
     * @return ResultType
     */
    @:native("libappletPopOutData")
    extern public static function libappletPopOutData(h:Pointer<AppletHolder>, buffer:CppVoid, size:SizeT, transfer_size:Pointer<SizeT>):ResultType;

    /**
     * Sets whether libappletStart uses appletHolderJump.
     *
     * @param flag Flag. Value true should not be used unless running as AppletType_LibraryApplet.
     *
     * @see switchLib.applets.LibApplet.libappletStart
     * @see switchLib.services.Applet.appletHolderJump
     */
    @:native("libappletSetJumpFlag")
    extern public static function libappletSetJumpFlag(flag:Bool):Void;

    /**
     * If the flag from libappletSetJumpFlag is set, this just uses appletHolderJump. Otherwise,
     * starts the applet and waits for it to finish, then checks the LibAppletExitReason.
     *
     * Uses appletHolderStart and appletHolderJoin.
     *
     * @param h AppletHolder object.
     *
     * @see switchLib.applets.LibApplet.libappletSetJumpFlag
     * @see switchLib.services.Applet.appletHolderJump
     * @see switchLib.services.LibAppletExitReason
     * @see switchLib.services.Applet.appletHolderStart
     * @see switchLib.services.Applet.appletHolderJoin
     *
     * @return ResultType
     */
    @:native("libappletStart")
    extern public static function libappletStart(h:Pointer<AppletHolder>):ResultType;

    /**
     * Creates a LibraryApplet with the specified input storage data, uses libappletStart, and reads
     * the output storage reply data via libappletPopOutData.
     *
     * @param id AppletId
     * @param commonargs LibAppletArgs struct.
     * @param arg Input storage data buffer. Optional, can be NULL.
     * @param arg_size Size of the arg buffer.
     * @param reply Output storage data buffer. Optional, can be NULL.
     * @param reply_size Size to read for the reply buffer.
     * @param out_reply_size Actual read reply data size, see libappletPopOutData.
     *
     * @see switchLib.applets.LibApplet.libappletStart
     * @see switchLib.applets.LibApplet.libappletPopOutData
     * @see switchLib.services.AppletId
     * @see switchLib.applets.LibAppletArgs
     *
     * @return ResultType
     */
    @:native("libappletLaunch")
    extern public static function libappletLaunch(id:AppletId, commonargs:Pointer<LibAppletArgs>, arg:ConstPointer<CppVoid>, arg_size:SizeT, reply:CppVoid, reply_size:SizeT, out_reply_size:Pointer<SizeT>):ResultType;

    /**
     * Wrapper for appletPushToGeneralChannel, see appletPushToGeneralChannel regarding the
     * requirements for using this.
     * Returns to the main Home Menu, equivalent to pressing the HOME button.
     *
     * @see switchLib.services.Applet.appletPushToGeneralChannel
     *
     * @return ResultType
     */
    @:native("libappletRequestHomeMenu")
    extern public static function libappletRequestHomeMenu():ResultType;

    /**
     * Wrapper for appletPushToGeneralChannel, see appletPushToGeneralChannel regarding the
     * requirements for using this.
     * Equivalent to entering "System Update" under System Settings. When leaving this, it returns
     * to the main Home Menu.
     *
     * @see switchLib.services.Applet.appletPushToGeneralChannel
     *
     * @return ResultType
     */
    @:native("libappletRequestJumpToSystemUpdate")
    extern public static function libappletRequestJumpToSystemUpdate():ResultType;

    /**
     * Wrapper for appletPushToGeneralChannel, see appletPushToGeneralChannel regarding the
     * requirements for using this.
     *
     * Only available on [11.0.0+].
     *
     * @param application_id ApplicationId
     * @param uid AccountUid
     * @param buffer Input buffer.
     * @param size Input buffer size.
     * @param sender LaunchApplicationRequestSender
     *
     * @see switchLib.services.Applet.appletPushToGeneralChannel
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("libappletRequestToLaunchApplication")
    extern public static function libappletRequestToLaunchApplication(application_id:UInt64, uid:AccountUid, buffer:ConstPointer<CppVoid>, size:SizeT, sender:UInt32):ResultType;

    /**
     * Wrapper for appletPushToGeneralChannel, see appletPushToGeneralChannel regarding the
     * requirements for using this.
     *
     * Only available on [11.0.0+].
     *
     * @param uid AccountUid
     * @param application_id Optional ApplicationId, can be 0.
     *
     * @see switchLib.services.Applet.appletPushToGeneralChannel
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("libappletRequestJumpToStory")
    extern public static function libappletRequestJumpToStory(uid:AccountUid, application_id:UInt64):ResultType;
}
