// web.h

package switchLib.applets;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.*;
import switchLib.Types;
import switchLib.runtime.Env;
import switchLib.services.Caps;
import switchLib.services.Acc;
import switchLib.services.Applet;

/**
 * This indicates the type of web-applet.
 */

/**
 * @author p-sam, yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebShimKind")
extern class WebShimKind {
    /**
     * WebShimKind Shop
     */
    @:native("WebShimKind_Shop")
    extern public static var WebShimKind_Shop(default, never):Int;

    /**
     * WebShimKind Login
     */
    @:native("WebShimKind_Login")
    extern public static var WebShimKind_Login(default, never):Int;

    /**
     * WebShimKind Offline
     */
    @:native("WebShimKind_Offline")
    extern public static var WebShimKind_Offline(default, never):Int;

    /**
     * WebShimKind Share
     */
    @:native("WebShimKind_Share")
    extern public static var WebShimKind_Share(default, never):Int;
    @:native("WebShimKind_Web")
    extern public static var WebShimKind_Web(default, never):Int;

    /**
     * WebShimKind Wifi
     */
    @:native("WebShimKind_Wifi")
    extern public static var WebShimKind_Wifi(default, never):Int;
    @:native("WebShimKind_Lobby")
    extern public static var WebShimKind_Lobby(default, never):Int;
}

/**
 * WebSessionSendMessageKind
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebSessionSendMessageKind")
extern class WebSessionSendMessageKind {
    /**
     * BrowserEngine Content
     */
    @:native("WebSessionSendMessageKind_BrowserEngineContent")
    extern public static var WebSessionSendMessageKind_BrowserEngineContent(default, never):Int;

    /**
     * SystemMessage Appear
     */
    @:native("WebSessionSendMessageKind_SystemMessageAppear")
    extern public static var WebSessionSendMessageKind_SystemMessageAppear(default, never):Int;

    /**
     * Ack
     */
    @:native("WebSessionSendMessageKind_Ack")
    extern public static var WebSessionSendMessageKind_Ack(default, never):Int;
}

/**
 * WebSessionReceiveMessageKind
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebSessionReceiveMessageKind")
extern class WebSessionReceiveMessageKind {
    /**
     * BrowserEngine Content
     */
    @:native("WebSessionReceiveMessageKind_BrowserEngineContent")
    extern public static var WebSessionReceiveMessageKind_BrowserEngineContent(default, never):Int;

    /**
     * Ack BrowserEngine
     */
    @:native("WebSessionReceiveMessageKind_AckBrowserEngine")
    extern public static var WebSessionReceiveMessageKind_AckBrowserEngine(default, never):Int;

    /**
     * Ack SystemMessage
     */
    @:native("WebSessionReceiveMessageKind_AckSystemMessage")
    extern public static var WebSessionReceiveMessageKind_AckSystemMessage(default, never):Int;
}

/**
 * TLV storage, starts with WebArgHeader followed by WebArgTLV entries.
 *
 * @see switchLib.applets.WebArgHeader
 * @see switchLib.applets.WebArgTLV
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebCommonTLVStorage")
@:structAccess
extern class WebCommonTLVStorage {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * WebCommonReturnValue structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebCommonReturnValue")
@:structAccess
extern class WebCommonReturnValue {
    /**
     * exitReason
     */
    @:native("exitReason")
    extern public var exitReason:WebExitReason;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * lastUrlSize
     */
    @:native("lastUrlSize")
    extern public var lastUrlSize:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * WebArgHeader structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebArgHeader")
@:structAccess
extern class WebArgHeader {
    /**
     * total_entries
     */
    @:native("total_entries")
    extern public var total_entries:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:UInt16;

    /**
     * shimKind
     */
    @:native("shimKind")
    extern public var shimKind:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebArgTLV")
@:structAccess
extern class WebArgTLV {
    /**
     * type
     */
    @:native("type")
    extern public var type:UInt16;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * WebBootFooterButtonEntry structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebBootFooterButtonEntry")
@:structAccess
extern class WebBootFooterButtonEntry {
    /**
     * + @oaram[in] id Player controller, must be <8.
     */
    @:native("id")
    extern public var id:WebFooterButtonId;

    /**
     * visible
     */
    @:native("visible")
    extern public var visible:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x5")
    extern public var unk_x5:UInt16;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x7")
    extern public var unk_x7:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SessionMessageHeader
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebSessionMessageHeader")
@:structAccess
extern class WebSessionMessageHeader {
    /**
     * Message Kind (WebSessionSendMessageKind / WebSessionReceiveMessageKind)
     *
     * @see switchLib.applets.WebSessionSendMessageKind
     * @see switchLib.applets.WebSessionReceiveMessageKind
     */
    @:native("kind")
    extern public var kind:UInt32;

    /**
     * Data size following the header.
     */
    @:native("size")
    extern public var size:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Types for WebArgTLV, input storage.
 *
 * @see switchLib.applets.WebArgTLV
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebArgType")
extern class WebArgType {
    /**
     * [1.0.0+] String, size 0xC00. Initial URL.
     */
    @:native("WebArgType_Url")
    extern public static var WebArgType_Url(default, never):Int;

    /**
     * [1.0.0+] String, size 0x400.
     */
    @:native("WebArgType_CallbackUrl")
    extern public static var WebArgType_CallbackUrl(default, never):Int;

    /**
     * [1.0.0+] String, size 0x400.
     */
    @:native("WebArgType_CallbackableUrl")
    extern public static var WebArgType_CallbackableUrl(default, never):Int;

    /**
     * [1.0.0+] Offline-applet, u64 ApplicationId
     */
    @:native("WebArgType_ApplicationId")
    extern public static var WebArgType_ApplicationId(default, never):Int;

    /**
     * [1.0.0+] Offline-applet, string with size 0xC00.
     */
    @:native("WebArgType_DocumentPath")
    extern public static var WebArgType_DocumentPath(default, never):Int;

    /**
     * [1.0.0+] Offline-applet, u32 enum \WebDocumentKind.
     */
    @:native("WebArgType_DocumentKind")
    extern public static var WebArgType_DocumentKind(default, never):Int;

    /**
     * [1.0.0+] Offline-applet, u64 SystemDataId
     */
    @:native("WebArgType_SystemDataId")
    extern public static var WebArgType_SystemDataId(default, never):Int;

    /**
     * [1.0.0+] u32 enum \WebShareStartPage
     */
    @:native("WebArgType_ShareStartPage")
    extern public static var WebArgType_ShareStartPage(default, never):Int;

    /**
     * [1.0.0+] String, size 0x1000.
     */
    @:native("WebArgType_Whitelist")
    extern public static var WebArgType_Whitelist(default, never):Int;

    /**
     * [1.0.0+] u8 bool
     */
    @:native("WebArgType_NewsFlag")
    extern public static var WebArgType_NewsFlag(default, never):Int;

    /**
     * [1.0.0+] u8
     */
    @:native("WebArgType_UnknownC")
    extern public static var WebArgType_UnknownC(default, never):Int;

    /**
     * [1.0.0+] u8
     */
    @:native("WebArgType_UnknownD")
    extern public static var WebArgType_UnknownD(default, never):Int;

    /**
     * [1.0.0+] AccountUid, controls which user-specific savedata to mount.
     *
     * @see switchLib.services.AccountUid
     */
    @:native("WebArgType_Uid")
    extern public static var WebArgType_Uid(default, never):Int;

    /**
     * [1.0.0+] Share-applet caps AlbumEntry, entry 0.
     */
    @:native("WebArgType_AlbumEntry0")
    extern public static var WebArgType_AlbumEntry0(default, never):Int;

    /**
     * [1.0.0+] u8 bool
     */
    @:native("WebArgType_ScreenShot")
    extern public static var WebArgType_ScreenShot(default, never):Int;

    /**
     * [1.0.0+] u8 bool
     */
    @:native("WebArgType_EcClientCert")
    extern public static var WebArgType_EcClientCert(default, never):Int;

    /**
     * [1.0.0+] u8
     */
    @:native("WebArgType_Unknown12")
    extern public static var WebArgType_Unknown12(default, never):Int;

    /**
     * [1.0.0+] u8 bool
     */
    @:native("WebArgType_PlayReport")
    extern public static var WebArgType_PlayReport(default, never):Int;

    /**
     * [1.0.0+] u8
     */
    @:native("WebArgType_Unknown14")
    extern public static var WebArgType_Unknown14(default, never):Int;

    /**
     * [1.0.0+] u8
     */
    @:native("WebArgType_Unknown15")
    extern public static var WebArgType_Unknown15(default, never):Int;

    /**
     * [1.0.0+] u32 enum WebBootDisplayKind
     *
     * @see switchLib.applets.WebBootDisplayKind
     */
    @:native("WebArgType_BootDisplayKind")
    extern public static var WebArgType_BootDisplayKind(default, never):Int;

    /**
     * [1.0.0+] u32 enum WebBackgroundKind
     *
     * @see switchLib.applets.WebBackgroundKind
     */
    @:native("WebArgType_BackgroundKind")
    extern public static var WebArgType_BackgroundKind(default, never):Int;

    /**
     * [1.0.0+] u8 bool
     */
    @:native("WebArgType_Footer")
    extern public static var WebArgType_Footer(default, never):Int;

    /**
     * [1.0.0+] u8 bool
     */
    @:native("WebArgType_Pointer")
    extern public static var WebArgType_Pointer(default, never):Int;

    /**
     * [1.0.0+] u32 enum WebLeftStickMode
     *
     * @see switchLib.applets.WebLeftStickMode
     */
    @:native("WebArgType_LeftStickMode")
    extern public static var WebArgType_LeftStickMode(default, never):Int;

    /**
     * [1.0.0+] s32 KeyRepeatFrame, first param
     */
    @:native("WebArgType_KeyRepeatFrame0")
    extern public static var WebArgType_KeyRepeatFrame0(default, never):Int;

    /**
     * [1.0.0+] s32 KeyRepeatFrame, second param
     */
    @:native("WebArgType_KeyRepeatFrame1")
    extern public static var WebArgType_KeyRepeatFrame1(default, never):Int;

    /**
     * [1.0.0+] u8 bool. With News on [3.0.0+] this is set after BootAsMediaPlayer with the value
     * inverted.
     */
    @:native("WebArgType_BootAsMediaPlayerInverted")
    extern public static var WebArgType_BootAsMediaPlayerInverted(default, never):Int;

    /**
     * [1.0.0+] u8 bool, DisplayUrlKind (value = (input_enumval==0x1)).
     */
    @:native("WebArgType_DisplayUrlKind")
    extern public static var WebArgType_DisplayUrlKind(default, never):Int;

    /**
     * [2.0.0+] u8 bool
     */
    @:native("WebArgType_BootAsMediaPlayer")
    extern public static var WebArgType_BootAsMediaPlayer(default, never):Int;

    /**
     * [2.0.0+] u8 bool
     */
    @:native("WebArgType_ShopJump")
    extern public static var WebArgType_ShopJump(default, never):Int;

    /**
     * [2.0.0-5.1.0] u8 bool
     */
    @:native("WebArgType_MediaPlayerUserGestureRestriction")
    extern public static var WebArgType_MediaPlayerUserGestureRestriction(default, never):Int;

    /**
     * [6.0.0+] u8 bool
     */
    @:native("WebArgType_MediaAutoPlay")
    extern public static var WebArgType_MediaAutoPlay(default, never):Int;

    /**
     * [2.0.0+] String, size 0x100.
     */
    @:native("WebArgType_LobbyParameter")
    extern public static var WebArgType_LobbyParameter(default, never):Int;

    /**
     * [3.0.0+] Share-applet caps ApplicationAlbumEntry
     */
    @:native("WebArgType_ApplicationAlbumEntry")
    extern public static var WebArgType_ApplicationAlbumEntry(default, never):Int;

    /**
     * [3.0.0+] u8 bool
     */
    @:native("WebArgType_JsExtension")
    extern public static var WebArgType_JsExtension(default, never):Int;

    /**
     * [4.0.0+] String, size 0x100. Share-applet AdditionalCommentText.
     */
    @:native("WebArgType_AdditionalCommentText")
    extern public static var WebArgType_AdditionalCommentText(default, never):Int;

    /**
     * [4.0.0+] u8 bool
     */
    @:native("WebArgType_TouchEnabledOnContents")
    extern public static var WebArgType_TouchEnabledOnContents(default, never):Int;

    /**
     * [4.0.0+] String, size 0x80.
     */
    @:native("WebArgType_UserAgentAdditionalString")
    extern public static var WebArgType_UserAgentAdditionalString(default, never):Int;

    /**
     * [4.0.0+] Share-applet 0x10-byte u8 array, AdditionalMediaData. Entry 0. If the user-input
     * size is less than 0x10, the remaining data used for the TLV is cleared.
     */
    @:native("WebArgType_AdditionalMediaData0")
    extern public static var WebArgType_AdditionalMediaData0(default, never):Int;

    /**
     * [4.0.0+] u8 bool
     */
    @:native("WebArgType_MediaPlayerAutoClose")
    extern public static var WebArgType_MediaPlayerAutoClose(default, never):Int;

    /**
     * [4.0.0+] u8 bool
     */
    @:native("WebArgType_PageCache")
    extern public static var WebArgType_PageCache(default, never):Int;

    /**
     * [4.0.0+] u8 bool
     */
    @:native("WebArgType_WebAudio")
    extern public static var WebArgType_WebAudio(default, never):Int;

    /**
     * [5.0.0+] u8
     */
    @:native("WebArgType_2F")
    extern public static var WebArgType_2F(default, never):Int;

    /**
     * [5.0.0+] u8 bool Indicates that the built-in whitelist for YouTubeVideo should be used.
     */
    @:native("WebArgType_YouTubeVideoFlag")
    extern public static var WebArgType_YouTubeVideoFlag(default, never):Int;

    /**
     * [5.0.0+] u32 enum WebFooterFixedKind
     *
     * @see switchLib.applets.WebFooterFixedKind
     */
    @:native("WebArgType_FooterFixedKind")
    extern public static var WebArgType_FooterFixedKind(default, never):Int;

    /**
     * [5.0.0+] u8 bool
     */
    @:native("WebArgType_PageFade")
    extern public static var WebArgType_PageFade(default, never):Int;

    /**
     * [5.0.0+] Share-applet 0x20-byte s8 array, MediaCreatorApplicationRatingAge.
     */
    @:native("WebArgType_MediaCreatorApplicationRatingAge")
    extern public static var WebArgType_MediaCreatorApplicationRatingAge(default, never):Int;

    /**
     * [5.0.0+] u8 bool
     */
    @:native("WebArgType_BootLoadingIcon")
    extern public static var WebArgType_BootLoadingIcon(default, never):Int;

    /**
     * [5.0.0+] u8 bool
     */
    @:native("WebArgType_PageScrollIndicator")
    extern public static var WebArgType_PageScrollIndicator(default, never):Int;

    /**
     * [6.0.0+] u8 bool
     */
    @:native("WebArgType_MediaPlayerSpeedControl")
    extern public static var WebArgType_MediaPlayerSpeedControl(default, never):Int;

    /**
     * [6.0.0+] Share-applet caps AlbumEntry, entry 1.
     */
    @:native("WebArgType_AlbumEntry1")
    extern public static var WebArgType_AlbumEntry1(default, never):Int;

    /**
     * [6.0.0+] Share-applet caps AlbumEntry, entry 2.
     */
    @:native("WebArgType_AlbumEntry2")
    extern public static var WebArgType_AlbumEntry2(default, never):Int;

    /**
     * [6.0.0+] Share-applet caps AlbumEntry, entry 3.
     */
    @:native("WebArgType_AlbumEntry3")
    extern public static var WebArgType_AlbumEntry3(default, never):Int;

    /**
     * [6.0.0+] Share-applet 0x10-byte u8 array, AdditionalMediaData. Entry 1.
     */
    @:native("WebArgType_AdditionalMediaData1")
    extern public static var WebArgType_AdditionalMediaData1(default, never):Int;

    /**
     * [6.0.0+] Share-applet 0x10-byte u8 array, AdditionalMediaData. Entry 2.
     */
    @:native("WebArgType_AdditionalMediaData2")
    extern public static var WebArgType_AdditionalMediaData2(default, never):Int;

    /**
     * [6.0.0+] Share-applet 0x10-byte u8 array, AdditionalMediaData. Entry 3.
     */
    @:native("WebArgType_AdditionalMediaData3")
    extern public static var WebArgType_AdditionalMediaData3(default, never):Int;

    /**
     * [6.0.0+] Array of WebBootFooterButtonEntry with 0x10 entries.
     *
     * @see switchLib.applets.WebBootFooterButtonEntry
     */
    @:native("WebArgType_BootFooterButton")
    extern public static var WebArgType_BootFooterButton(default, never):Int;

    /**
     * [6.0.0+] float
     */
    @:native("WebArgType_OverrideWebAudioVolume")
    extern public static var WebArgType_OverrideWebAudioVolume(default, never):Int;

    /**
     * [6.0.0+] float
     */
    @:native("WebArgType_OverrideMediaAudioVolume")
    extern public static var WebArgType_OverrideMediaAudioVolume(default, never):Int;

    /**
     * [7.0.0+] u32 enum WebSessionBootMode
     *
     * @see switchLib.applets.WebSessionBootMode
     */
    @:native("WebArgType_SessionBootMode")
    extern public static var WebArgType_SessionBootMode(default, never):Int;

    /**
     * [7.0.0+] u8 bool, enables using WebSession when set.
     */
    @:native("WebArgType_SessionFlag")
    extern public static var WebArgType_SessionFlag(default, never):Int;

    /**
     * [8.0.0+] u8 bool
     */
    @:native("WebArgType_MediaPlayerUi")
    extern public static var WebArgType_MediaPlayerUi(default, never):Int;

    /**
     * [11.0.0+] u8 bool
     */
    @:native("WebArgType_TransferMemory")
    extern public static var WebArgType_TransferMemory(default, never):Int;
}

/**
 * Types for WebArgTLV, output storage.
 *
 * @see switchLib.applets.WebArgTLV
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebReplyType")
extern class WebReplyType {
    /**
     * [3.0.0+] u32 ExitReason
     */
    @:native("WebReplyType_ExitReason")
    extern public static var WebReplyType_ExitReason(default, never):Int;

    /**
     * [3.0.0+] string
     */
    @:native("WebReplyType_LastUrl")
    extern public static var WebReplyType_LastUrl(default, never):Int;

    /**
     * [3.0.0+] u64
     */
    @:native("WebReplyType_LastUrlSize")
    extern public static var WebReplyType_LastUrlSize(default, never):Int;

    /**
     * [3.0.0+] u32 SharePostResult
     */
    @:native("WebReplyType_SharePostResult")
    extern public static var WebReplyType_SharePostResult(default, never):Int;

    /**
     * [3.0.0+] string
     */
    @:native("WebReplyType_PostServiceName")
    extern public static var WebReplyType_PostServiceName(default, never):Int;

    /**
     * [3.0.0+] u64
     */
    @:native("WebReplyType_PostServiceNameSize")
    extern public static var WebReplyType_PostServiceNameSize(default, never):Int;

    /**
     * [3.0.0+] string
     */
    @:native("WebReplyType_PostId")
    extern public static var WebReplyType_PostId(default, never):Int;

    /**
     * [3.0.0+] u64
     */
    @:native("WebReplyType_PostIdSize")
    extern public static var WebReplyType_PostIdSize(default, never):Int;

    /**
     * [8.0.0+] u8 bool
     */
    @:native("WebReplyType_MediaPlayerAutoClosedByCompletion")
    extern public static var WebReplyType_MediaPlayerAutoClosedByCompletion(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebCommonConfig")

/**
 * Struct for the WebWifi applet input storage.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebWifiPageArg")
@:structAccess
extern class WebWifiPageArg {
    /**
     * Official sw sets this to 0 with appletStorageWrite, separately from the rest of the config
     * struct.
     */
    @:native("unk_x0") extern public var unk_x0:UInt32;
    @:native("conntest_url") extern public var conntest_url:RawPointer<Char>;
    @:native("initial_url") extern public var initial_url:RawPointer<Char>;
    @:native("rev") extern public var rev:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * StorageHandleQueue
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebSessionStorageHandleQueue")
@:structAccess
extern class WebSessionStorageHandleQueue {
    @:native("read_pos") extern public var read_pos:Int32;
    @:native("write_pos") extern public var write_pos:Int32;
    @:native("max_storages") extern public var max_storages:Int32;
    @:native("is_full") extern public var is_full:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Config struct for web applets, non-WebWifi.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebCommonConfig")
@:structAccess
extern class WebCommonConfig {
    /**
     * TLV storage.
     */
    @:native("arg")
    extern public var arg:WebCommonTLVStorage;

    /**
     * AppletId
     */
    @:native("appletid")
    extern public var appletid:AppletId;

    /**
     * CommonArgs applet version.
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * AppletHolder
     */
    @:native("holder")
    extern public var holder:AppletHolder;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Common container struct for applets' reply data, from the output storage.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebCommonReply")
extern class WebCommonReply {
    @:haxe.warning("-WExternWithExpr")
    public function new () {
    }
}

/**
 * Web structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
extern class Web {
    /**
     * Creates the config for WifiWebAuthApplet. This is the captive portal applet.
     *
     * @param config WebWifiConfig object.
     * @param conntest_url URL used for the connection-test requests. When empty/NULL the applet
     * will test the connection with nifm and throw an error on failure.
     * @param initial_url Initial URL navigated to by the applet.
     * @param uuid NIFM Network UUID, for nifm cmd SetNetworkProfileId. Value 0 can be used. Only
     * used by the applet when conntest_url is set.
     * @param rev Input value for nifm cmd SetRequirementByRevision. Value 0 can be used. Only used
     * by the applet when conntest_url is set.
     */
    @:native("webWifiCreate")
    extern public static function webWifiCreate(config:Pointer<WebWifiConfig>, conntest_url:ConstCharStar, initial_url:ConstCharStar, uuid:Uuid, rev:UInt32):Void;

    /**
     * Launches WifiWebAuthApplet with the specified config and waits for it to exit.
     *
     * @param config WebWifiConfig object.
     * @param out Optional output applet reply data, can be NULL.
     *
     * @return ResultType
     */
    @:native("webWifiShow")
    extern public static function webWifiShow(config:Pointer<WebWifiConfig>, out:Pointer<WebWifiReturnValue>):ResultType;

    /**
     * Creates the config for WebApplet. This applet uses an URL whitelist loaded from the
     * user-process host Application, which is only loaded when running under an Application.
     *
     * Sets ::WebArgType_UnknownD, and ::WebArgType_Unknown12 on pre-3.0.0, to value 1.
     *
     * @param config WebCommonConfig object.
     * @param url Initial URL navigated to by the applet.
     *
     * @return ResultType
     */
    @:native("webPageCreate")
    extern public static function webPageCreate(config:Pointer<WebCommonConfig>, url:ConstCharStar):ResultType;

    /**
     * Creates the config for WebApplet. This is based on webPageCreate, for News. Hence other
     * functions referencing webPageCreate also apply to this.
     *
     * The domain from the input URL is automatically whitelisted, in addition to any already loaded
     * whitelist.
     *
     * Sets ::WebArgType_UnknownD to value 1, and sets ::WebArgType_NewsFlag to true. Also uses
     * webConfigSetEcClientCert and webConfigSetShopJump with flag=true.
     *
     * @param config WebCommonConfig object.
     * @param url Initial URL navigated to by the applet.
     *
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webConfigSetEcClientCert
     * @see switchLib.applets.Web.webConfigSetShopJump
     *
     * @return ResultType
     */
    @:native("webNewsCreate")
    extern public static function webNewsCreate(config:Pointer<WebCommonConfig>, url:ConstCharStar):ResultType;

    /**
     * Creates the config for WebApplet. This is based on webPageCreate, for YouTubeVideo. Hence
     * other functions referencing webPageCreate also apply to this. This uses a whitelist which
     * essentially only allows youtube embed/ URLs (without mounting content from the host
     * Application).
     *
     * This is only available on [5.0.0+].
     *
     * Sets ::WebArgType_UnknownD to value 1, and sets ::WebArgType_YouTubeVideoFlag to true. Also
     * uses webConfigSetBootAsMediaPlayer with flag=true.
     *
     * @param config WebCommonConfig object.
     * @param url Initial URL navigated to by the applet.
     *
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webConfigSetBootAsMediaPlayer
     *
     * @return ResultType
     */
    @:native("webYouTubeVideoCreate")
    extern public static function webYouTubeVideoCreate(config:Pointer<WebCommonConfig>, url:ConstCharStar):ResultType;

    /**
     * Creates the config for Offline-applet. This applet uses data loaded from content.
     *
     * Uses webConfigSetLeftStickMode with ::WebLeftStickMode_Cursor and sets
     * ::WebArgType_BootAsMediaPlayerInverted to false. Uses webConfigSetPointer with flag = docKind
     * == ::WebDocumentKind_OfflineHtmlPage.
     *
     * For docKind ::WebDocumentKind_ApplicationLegalInformation / ::WebDocumentKind_SystemDataPage,
     * uses webConfigSetFooter with flag=true and webConfigSetBackgroundKind with
     * ::WebBackgroundKind_Default.
     *
     * For docKind ::WebDocumentKind_SystemDataPage, uses webConfigSetBootDisplayKind with
     * ::WebBootDisplayKind_White.
     *
     * Sets ::WebArgType_Unknown14/::WebArgType_Unknown15 to value 1. With docKind
     * ::WebDocumentKind_ApplicationLegalInformation, uses webConfigSetBootDisplayKind with
     * ::WebBootDisplayKind_White.
     *
     * Sets ::WebArgType_UnknownC to value 1.
     *
     * With docKind ::WebDocumentKind_ApplicationLegalInformation, uses webConfigSetEcClientCert
     * with flag=true.
     *
     * With docKind ::WebDocumentKind_OfflineHtmlPage on pre-3.0.0, sets ::WebArgType_Unknown12 to
     * value 1.
     *
     * Lastly, sets the TLVs as needed for the input params.
     *
     * @param config WebCommonConfig object.
     * @param docKind WebDocumentKind
     * @param id Id to load the content from. With docKind = ::WebDocumentKind_OfflineHtmlPage, id=0
     * should be used to specify the user-process application (non-zero is ignored with this
     * docKind).
     * @param docPath Initial document path in RomFS, without the leading '/'. For
     * ::WebDocumentKind_OfflineHtmlPage, this is relative to "html-document/" in RomFS. For the
     * other docKind values, this is relative to "/" in RomFS. This path must contain ".htdocs/".
     *
     * @see switchLib.applets.Web.webConfigSetLeftStickMode
     * @see switchLib.applets.Web.webConfigSetPointer
     * @see switchLib.applets.Web.webConfigSetFooter
     * @see switchLib.applets.Web.webConfigSetBackgroundKind
     * @see switchLib.applets.Web.webConfigSetBootDisplayKind
     * @see switchLib.applets.Web.webConfigSetEcClientCert
     * @see switchLib.applets.WebDocumentKind
     *
     * @return ResultType
     */
    @:native("webOfflineCreate")
    extern public static function webOfflineCreate(config:Pointer<WebCommonConfig>, docKind:WebDocumentKind, id:UInt64, docPath:ConstCharStar):ResultType;

    /**
     * Creates the config for ShareApplet. This applet is for social media posting/settings.
     *
     * If a non-zero uid isn't set with webConfigSetUid prior to using webConfigShow, the applet
     * will launch the profile-selector applet to select an account.
     *
     * An error will be displayed if neither webConfigSetAlbumEntry, nor
     * webConfigSetApplicationAlbumEntry, nor webConfigAddAlbumEntryAndMediaData are used prior to
     * using webConfigShow, with ::WebShareStartPage_Default.
     *
     * Uses webConfigSetLeftStickMode with ::WebLeftStickMode_Cursor, webConfigSetUid with uid=0,
     * webConfigSetDisplayUrlKind with kind=true, and sets
     * ::WebArgType_Unknown14/::WebArgType_Unknown15 to value 1. Uses webConfigSetBootDisplayKind
     * with ::WebBootDisplayKind_Unknown3.
     *
     * @param config WebCommonConfig object.
     * @param page WebShareStartPage
     *
     * @see switchLib.applets.Web.webConfigSetUid
     * @see switchLib.applets.Web.webConfigShow
     * @see switchLib.applets.Web.webConfigSetAlbumEntry
     * @see switchLib.applets.Web.webConfigSetApplicationAlbumEntry
     * @see switchLib.applets.Web.webConfigAddAlbumEntryAndMediaData
     * @see switchLib.applets.Web.webConfigSetLeftStickMode
     * @see switchLib.applets.Web.webConfigSetDisplayUrlKind
     * @see switchLib.applets.Web.webConfigSetBootDisplayKind
     * @see switchLib.applets.WebShareStartPage
     *
     * @return ResultType
     */
    @:native("webShareCreate")
    extern public static function webShareCreate(config:Pointer<WebCommonConfig>, page:WebShareStartPage):ResultType;

    /**
     * Creates the config for LobbyApplet. This applet is for "Nintendo Switch Online Lounge".
     *
     * Only available on [2.0.0+].
     *
     * If a non-zero uid isn't set with webConfigSetUid prior to using webConfigShow, the applet
     * will launch the profile-selector applet to select an account.
     *
     * Uses webConfigSetLeftStickMode with ::WebLeftStickMode_Cursor, webConfigSetPointer with
     * flag=false on [3.0.0+], webConfigSetUid with uid=0, and sets
     * ::WebArgType_Unknown14/::WebArgType_Unknown15 to value 1. Uses webConfigSetBootDisplayKind
     * with ::WebBootDisplayKind_Unknown4, webConfigSetBackgroundKind with
     * ::WebBackgroundKind_Unknown2, and sets ::WebArgType_BootAsMediaPlayerInverted to false.
     *
     * @param config WebCommonConfig object.
     *
     * @see switchLib.applets.Web.webConfigSetUid
     * @see switchLib.applets.Web.webConfigShow
     * @see switchLib.applets.Web.webConfigSetLeftStickMode
     * @see switchLib.applets.Web.webConfigSetPointer
     * @see switchLib.applets.Web.webConfigSetBootDisplayKind
     * @see switchLib.applets.Web.webConfigSetBackgroundKind
     *
     * @return ResultType
     */
    @:native("webLobbyCreate")
    extern public static function webLobbyCreate(config:Pointer<WebCommonConfig>):ResultType;

    /**
     * Sets the CallbackUrl. See also webReplyGetLastUrl.
     *
     * With Offline-applet for LastUrl handling, it compares the domain with "localhost" instead.
     *
     * Only available with config created by webPageCreate or with Share-applet.
     *
     * @param config WebCommonConfig object.
     * @param url URL
     *
     * @see switchLib.applets.Web.webReplyGetLastUrl
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetCallbackUrl")
    extern public static function webConfigSetCallbackUrl(config:Pointer<WebCommonConfig>, url:ConstCharStar):ResultType;

    /**
     * Sets the CallbackableUrl.
     *
     * Only available with config created by webPageCreate.
     *
     * @param config WebCommonConfig object.
     * @param url URL
     *
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetCallbackableUrl")
    extern public static function webConfigSetCallbackableUrl(config:Pointer<WebCommonConfig>, url:ConstCharStar):ResultType;

    /**
     * Sets the whitelist.
     *
     * Only available with config created by webPageCreate.
     *
     * If the whitelist isn't formatted properly, the applet will exit briefly after the applet is
     * launched.
     *
     * @param config WebCommonConfig object.
     * @param whitelist Whitelist string, each line is a regex for each whitelisted URL.
     *
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetWhitelist")
    extern public static function webConfigSetWhitelist(config:Pointer<WebCommonConfig>, whitelist:ConstCharStar):ResultType;

    /**
     * Sets the account uid. Controls which user-specific savedata to mount.
     *
     * Only available with config created by webPageCreate, webLobbyCreate, or with Share-applet.
     *
     * Used automatically by webShareCreate and webLobbyCreate with uid=0.
     *
     * @param config WebCommonConfig object.
     * @param uid AccountUid
     *
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webLobbyCreate
     * @see switchLib.applets.Web.webShareCreate
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("webConfigSetUid")
    extern public static function webConfigSetUid(config:Pointer<WebCommonConfig>, uid:AccountUid):ResultType;

    /**
     * Sets the Share CapsAlbumEntry.
     *
     * Only available with config created by webShareCreate.
     *
     * @param config WebCommonConfig object.
     * @param entry CapsAlbumEntry
     *
     * @see switchLib.applets.Web.webShareCreate
     * @see switchLib.services.CapsAlbumEntry
     *
     * @return ResultType
     */
    @:native("webConfigSetAlbumEntry")
    extern public static function webConfigSetAlbumEntry(config:Pointer<WebCommonConfig>, entry:ConstPointer<CapsAlbumEntry>):ResultType;

    /**
     * Sets the ScreenShot flag, which controls whether screen-shot capture is allowed.
     *
     * Only available with config created by webPageCreate.
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetScreenShot")
    extern public static function webConfigSetScreenShot(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the EcClientCert flag.
     *
     * Only available with config created by webOfflineCreate or webPageCreate.
     *
     * Used automatically by webOfflineCreate, depending on the docKind.
     *
     * Used automatically by webNewsCreate with flag=true.
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webNewsCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetEcClientCert")
    extern public static function webConfigSetEcClientCert(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets whether PlayReport is enabled.
     *
     * Only available with config created by webOfflineCreate.
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetPlayReport")
    extern public static function webConfigSetPlayReport(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the BootDisplayKind.
     *
     * Only available with config created by webOfflineCreate, webShareCreate, webPageCreate, or
     * webLobbyCreate..
     *
     * Used automatically by webOfflineCreate, depending on the docKind.
     *
     * Used automatically by webShareCreate with kind=::WebBootDisplayKind_Unknown3.
     *
     * Used automatically by webLobbyCreate with kind=::WebBootDisplayKind_Unknown4.
     *
     * @param config WebCommonConfig object.
     * @param kind WebBootDisplayKind
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webShareCreate
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webLobbyCreate
     * @see switchLib.applets.WebBootDisplayKind
     *
     * @return ResultType
     */
    @:native("webConfigSetBootDisplayKind")
    extern public static function webConfigSetBootDisplayKind(config:Pointer<WebCommonConfig>, kind:WebBootDisplayKind):ResultType;

    /**
     * Sets the BackgroundKind.
     *
     * Only available with config created by webOfflineCreate, webPageCreate, or webLobbyCreate.
     *
     * Used automatically by webOfflineCreate, depending on the docKind.
     *
     * Used automatically by webLobbyCreate with kind=2.
     *
     * @param config WebCommonConfig object.
     * @param kind WebBackgroundKind
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webLobbyCreate
     * @see switchLib.applets.WebBackgroundKind
     *
     * @return ResultType
     */
    @:native("webConfigSetBackgroundKind")
    extern public static function webConfigSetBackgroundKind(config:Pointer<WebCommonConfig>, kind:WebBackgroundKind):ResultType;

    /**
     * Sets the whether the UI footer is enabled.
     *
     * Only available with config created by webOfflineCreate or webPageCreate.
     *
     * Used automatically by webOfflineCreate, depending on the docKind.
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetFooter")
    extern public static function webConfigSetFooter(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the whether the Pointer is enabled. See also WebLeftStickMode.
     *
     * Only available with config created by webOfflineCreate, webPageCreate, or webLobbyCreate.
     *
     * Used automatically by webOfflineCreate.
     *
     * Used automatically by webLobbyCreate with flag=false on [3.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.WebLeftStickMode
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webLobbyCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetPointer")
    extern public static function webConfigSetPointer(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the LeftStickMode.
     *
     * Only available with config created by webOfflineCreate, webShareCreate, webPageCreate, or
     * webLobbyCreate.
     *
     * Used automatically by webOfflineCreate, webShareCreate, and webLobbyCreate with
     * ::WebLeftStickMode_Cursor.
     *
     * @param config WebCommonConfig object.
     * @param mode Mode, different enums for Web and Offline.
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webShareCreate
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webLobbyCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetLeftStickMode")
    extern public static function webConfigSetLeftStickMode(config:Pointer<WebCommonConfig>, mode:WebLeftStickMode):ResultType;

    /**
     * Sets the KeyRepeatFrame.
     *
     * Only available with config created by webOfflineCreate.
     *
     * @param config WebCommonConfig object.
     * @param inval0 First input param.
     * @param inval1 Second input param.
     *
     * @see switchLib.applets.Web.webOfflineCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetKeyRepeatFrame")
    extern public static function webConfigSetKeyRepeatFrame(config:Pointer<WebCommonConfig>, inval0:Int32, inval1:Int32):ResultType;

    /**
     * Sets the DisplayUrlKind.
     *
     * Only available with config created by webShareCreate or webPageCreate.
     *
     * Used automatically by webShareCreate with kind=true.
     *
     * @param config WebCommonConfig object.
     * @param kind Kind
     *
     * @see switchLib.applets.Web.webShareCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetDisplayUrlKind")
    extern public static function webConfigSetDisplayUrlKind(config:Pointer<WebCommonConfig>, kind:Bool):ResultType;

    /**
     * Sets the BootAsMediaPlayer flag.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [2.0.0+].
     *
     * With config created by webNewsCreate on [3.0.0+], this also sets
     * ::WebArgType_BootAsMediaPlayerInverted to !flag.
     *
     * @param config WebCommonConfig object.
     * @param flag Flag. true = BootAsMediaPlayer, false = BootAsWebPage.
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webNewsCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetBootAsMediaPlayer")
    extern public static function webConfigSetBootAsMediaPlayer(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the ShopJump flag.
     *
     * Only available with config created by webPageCreate on [2.0.0+].
     *
     * Used automatically by webNewsCreate with flag=true.
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webNewsCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetShopJump")
    extern public static function webConfigSetShopJump(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the MediaPlayerUserGestureRestriction flag.
     *
     * Only available with config created by webPageCreate on [2.0.0-5.1.0].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetMediaPlayerUserGestureRestriction")
    extern public static function webConfigSetMediaPlayerUserGestureRestriction(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets whether MediaAutoPlay is enabled.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [6.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetMediaAutoPlay")
    extern public static function webConfigSetMediaAutoPlay(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the LobbyParameter.
     *
     * Only available with config created by webLobbyCreate.
     *
     * @param config WebCommonConfig object.
     * @param str String
     *
     * @see switchLib.applets.Web.webLobbyCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetLobbyParameter")
    extern public static function webConfigSetLobbyParameter(config:Pointer<WebCommonConfig>, str:ConstCharStar):ResultType;

    /**
     * Sets the Share CapsApplicationAlbumEntry.
     *
     * Only available with config created by webShareCreate on [3.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param entry CapsApplicationAlbumEntry, see also capssu.h.
     *
     * @see switchLib.applets.Web.webShareCreate
     * @see switchLib.services.CapsApplicationAlbumEntry
     *
     * @return ResultType
     */
    @:native("webConfigSetApplicationAlbumEntry")
    extern public static function webConfigSetApplicationAlbumEntry(config:Pointer<WebCommonConfig>, entry:Pointer<CapsApplicationAlbumEntry>):ResultType;

    /**
     * Sets whether JsExtension is enabled.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [3.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetJsExtension")
    extern public static function webConfigSetJsExtension(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the Share AdditionalCommentText.
     *
     * Only available with config created by webShareCreate on [4.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param str String
     *
     * @see switchLib.applets.Web.webShareCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetAdditionalCommentText")
    extern public static function webConfigSetAdditionalCommentText(config:Pointer<WebCommonConfig>, str:ConstCharStar):ResultType;

    /**
     * Sets the TouchEnabledOnContents flag.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [4.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetTouchEnabledOnContents")
    extern public static function webConfigSetTouchEnabledOnContents(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the UserAgentAdditionalString. " " followed by this string are appended to the normal
     * User-Agent string.
     *
     * Only available with config created by webPageCreate on [4.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param str String
     *
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetUserAgentAdditionalString")
    extern public static function webConfigSetUserAgentAdditionalString(config:Pointer<WebCommonConfig>, str:ConstCharStar):ResultType;

    /**
     * Sets the Share AdditionalMediaData.
     *
     * Only available with config created by webShareCreate on [4.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param data Input data
     * @param size Size of the input data, max size is 0x10.
     *
     * @see switchLib.applets.Web.webShareCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetAdditionalMediaData")
    extern public static function webConfigSetAdditionalMediaData(config:Pointer<WebCommonConfig>, data:ConstPointer<UInt8>, size:SizeT):ResultType;

    /**
     * Sets the MediaPlayerAutoClose flag.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [4.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetMediaPlayerAutoClose")
    extern public static function webConfigSetMediaPlayerAutoClose(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets whether PageCache is enabled.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [4.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetPageCache")
    extern public static function webConfigSetPageCache(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets whether WebAudio is enabled.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [4.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetWebAudio")
    extern public static function webConfigSetWebAudio(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the FooterFixedKind.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [5.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param kind WebFooterFixedKind
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.WebFooterFixedKind
     *
     * @return ResultType
     */
    @:native("webConfigSetFooterFixedKind")
    extern public static function webConfigSetFooterFixedKind(config:Pointer<WebCommonConfig>, kind:WebFooterFixedKind):ResultType;

    /**
     * Sets the PageFade flag.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [5.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetPageFade")
    extern public static function webConfigSetPageFade(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the Share MediaCreatorApplicationRatingAge.
     *
     * Only available with config created by webShareCreate on [5.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param data 0x20-byte input data
     *
     * @see switchLib.applets.Web.webShareCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetMediaCreatorApplicationRatingAge")
    extern public static function webConfigSetMediaCreatorApplicationRatingAge(config:Pointer<WebCommonConfig>, data:ConstPointer<Int8>):ResultType;

    /**
     * Sets the BootLoadingIcon flag.
     *
     * Only available with config created by webOfflineCreate on [5.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetBootLoadingIcon")
    extern public static function webConfigSetBootLoadingIcon(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets the PageScrollIndicator flag.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [5.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetPageScrollIndicator")
    extern public static function webConfigSetPageScrollIndicator(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets whether MediaPlayerSpeedControl is enabled.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [6.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetMediaPlayerSpeedControl")
    extern public static function webConfigSetMediaPlayerSpeedControl(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Adds a pair of Share CapsAlbumEntry + optionally AdditionalMediaData. This can be used up to
     * 4 times, for setting multiple pairs.
     *
     * Only available with config created by webShareCreate on [6.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param entry CapsAlbumEntry
     * @param data Input data for AdditionalMediaData. Optional, can be NULL.
     * @param size Size of the input data, max size is 0x10. Optional, can be 0.
     *
     * @see switchLib.applets.Web.webShareCreate
     * @see switchLib.services.CapsAlbumEntry
     *
     * @return ResultType
     */
    @:native("webConfigAddAlbumEntryAndMediaData")
    extern public static function webConfigAddAlbumEntryAndMediaData(config:Pointer<WebCommonConfig>, entry:ConstPointer<CapsAlbumEntry>, data:ConstPointer<UInt8>, size:SizeT):ResultType;

    /**
     * Sets whether the specified BootFooterButton is visible.
     *
     * Only available with config created by webOfflineCreate on [6.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param button WebFooterButtonId
     * @param visible Visible flag.
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.WebFooterButtonId
     *
     * @return ResultType
     */
    @:native("webConfigSetBootFooterButtonVisible")
    extern public static function webConfigSetBootFooterButtonVisible(config:Pointer<WebCommonConfig>, button:WebFooterButtonId, visible:Bool):ResultType;

    /**
     * Sets OverrideWebAudioVolume.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [6.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param value Value
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetOverrideWebAudioVolume")
    extern public static function webConfigSetOverrideWebAudioVolume(config:Pointer<WebCommonConfig>, value:Float):ResultType;

    /**
     * Sets OverrideMediaAudioVolume.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [6.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param value Value
     *
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetOverrideMediaAudioVolume")
    extern public static function webConfigSetOverrideMediaAudioVolume(config:Pointer<WebCommonConfig>, value:Float):ResultType;

    /**
     * Sets WebSessionBootMode.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [7.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param mode WebSessionBootMode
     *
     * @see switchLib.applets.WebSessionBootMode
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetBootMode")
    extern public static function webConfigSetBootMode(config:Pointer<WebCommonConfig>, mode:WebSessionBootMode):ResultType;

    /**
     * Sets whether MediaPlayerUi is enabled.
     *
     * Only available with config created by webOfflineCreate on [8.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webOfflineCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetMediaPlayerUi")
    extern public static function webConfigSetMediaPlayerUi(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Sets whether TransferMemory is enabled.
     *
     * Only available with config created by webPageCreate on [11.0.0+].
     *
     * @param config WebCommonConfig object.
     * @param flag Flag
     *
     * @see switchLib.applets.Web.webPageCreate
     *
     * @return ResultType
     */
    @:native("webConfigSetTransferMemory")
    extern public static function webConfigSetTransferMemory(config:Pointer<WebCommonConfig>, flag:Bool):ResultType;

    /**
     * Launches the {web applet} with the specified config and waits for it to exit.
     *
     * @param config WebCommonConfig object.
     * @param out Optional output applet reply data, can be NULL.
     *
     * @return ResultType
     */
    @:native("webConfigShow")
    extern public static function webConfigShow(config:Pointer<WebCommonConfig>, out:Pointer<WebCommonReply>):ResultType;

    /**
     * Request the applet to exit after webConfigShow was used, while the applet is still running.
     * This is for use from another thread.
     *
     * @param config WebCommonConfig object.
     *
     * @see switchLib.applets.Web.webConfigShow
     *
     * @return ResultType
     */
    @:native("webConfigRequestExit")
    extern public static function webConfigRequestExit(config:Pointer<WebCommonConfig>):ResultType;

    /**
     * Gets the ExitReason from the specified reply.
     *
     * @param reply WebCommonReply object.
     * @param exitReason Output WebExitReason
     *
     * @see switchLib.applets.WebExitReason
     *
     * @return ResultType
     */
    @:native("webReplyGetExitReason")
    extern public static function webReplyGetExitReason(reply:Pointer<WebCommonReply>, exitReason:Pointer<WebExitReason>):ResultType;

    /**
     * Gets the LastUrl from the specified reply. When the applet loads a page where the beginning
     * of the URL matches the URL from webConfigSetCallbackUrl, the applet will exit and set LastUrl
     * to that URL (exit doesn't occur when webConfigSetCallbackableUrl was used).
     *
     * This is only available with ::WebExitReason_LastUrl (string is empty otherwise).
     *
     * If you want to allocate a string buffer on heap, you can call this with
     * outstr=NULL/outstr_maxsize=0 to get the out_size, then call it again with the allocated
     * buffer.
     *
     * @param reply WebCommonReply object.
     * @param outstr Output string buffer. If NULL, the string is not loaded.
     * @param outstr_maxsize Size of the buffer, including NUL-terminator. If outstr is set, this
     * size must be >1. The size used for the actual string-copy is this size-1, to make sure the
     * output is NUL-terminated (the entire buffer is cleared first).
     * @param out_size Output string length including NUL-terminator, for the original input string
     * in the reply loaded from a separate size field.
     *
     * @see switchLib.applets.Web.webConfigSetCallbackUrl
     * @see switchLib.applets.Web.webConfigSetCallbackableUrl
     *
     * @return ResultType
     */
    @:native("webReplyGetLastUrl")
    extern public static function webReplyGetLastUrl(reply:Pointer<WebCommonReply>, outstr:Pointer<Char>, outstr_maxsize:SizeT, out_size:Pointer<SizeT>):ResultType;

    /**
     * Gets the SharePostResult from the specified reply.
     *
     * Only available with reply data from ShareApplet on [3.0.0+].
     *
     * @param reply WebCommonReply object.
     * @param sharePostResult Output sharePostResult
     *
     * @return ResultType
     */
    @:native("webReplyGetSharePostResult")
    extern public static function webReplyGetSharePostResult(reply:Pointer<WebCommonReply>, sharePostResult:Pointer<UInt32>):ResultType;

    /**
     * Gets the PostServiceName from the specified reply.
     *
     * Only available with reply data from ShareApplet on [3.0.0+].
     *
     * If you want to allocate a string buffer on heap, you can call this with
     * outstr=NULL/outstr_maxsize=0 to get the out_size, then call it again with the allocated
     * buffer.
     *
     * @param reply WebCommonReply object.
     * @param outstr Output string buffer. If NULL, the string is not loaded.
     * @param outstr_maxsize Size of the buffer, including NUL-terminator. If outstr is set, this
     * size must be >1. The size used for the actual string-copy is this size-1, to make sure the
     * output is NUL-terminated (the entire buffer is cleared first).
     * @param out_size Output string length including NUL-terminator, for the original input string
     * in the reply loaded from a separate size field.
     *
     * @return ResultType
     */
    @:native("webReplyGetPostServiceName")
    extern public static function webReplyGetPostServiceName(reply:Pointer<WebCommonReply>, outstr:Pointer<Char>, outstr_maxsize:SizeT, out_size:Pointer<SizeT>):ResultType;

    /**
     * Gets the PostId from the specified reply.
     *
     * Only available with reply data from ShareApplet on [3.0.0+].
     *
     * If you want to allocate a string buffer on heap, you can call this with
     * outstr=NULL/outstr_maxsize=0 to get the out_size, then call it again with the allocated
     * buffer.
     *
     * @param reply WebCommonReply object.
     * @param outstr Output string buffer. If NULL, the string is not loaded.
     * @param outstr_maxsize Size of the buffer, including NUL-terminator. If outstr is set, this
     * size must be >1. The size used for the actual string-copy is this size-1, to make sure the
     * output is NUL-terminated (the entire buffer is cleared first).
     * @param out_size Output string length including NUL-terminator, for the original input string
     * in the reply loaded from a separate size field.
     *
     * @return ResultType
     */
    @:native("webReplyGetPostId")
    extern public static function webReplyGetPostId(reply:Pointer<WebCommonReply>, outstr:Pointer<Char>, outstr_maxsize:SizeT, out_size:Pointer<SizeT>):ResultType;

    /**
     * Gets the MediaPlayerAutoClosedByCompletion flag from the specified reply.
     *
     * Only available with reply data from Web on [8.0.0+].
     *
     * @param reply WebCommonReply object.
     * @param flag Output flag
     *
     * @return ResultType
     */
    @:native("webReplyGetMediaPlayerAutoClosedByCompletion")
    extern public static function webReplyGetMediaPlayerAutoClosedByCompletion(reply:Pointer<WebCommonReply>, flag:Pointer<Bool>):ResultType;

    /**
     * Creates a WebSession object.
     *
     * @param s WebSession
     * @param config WebCommonConfig object.
     *
     * @see switchLib.applets.WebSession
     */
    @:native("webSessionCreate")
    extern public static function webSessionCreate(s:Pointer<WebSession>, config:Pointer<WebCommonConfig>):Void;

    /**
     * Closes a WebSession object.
     *
     * @param s WebSession
     *
     * @see switchLib.applets.WebSession
     */
    @:native("webSessionClose")
    extern public static function webSessionClose(s:Pointer<WebSession>):Void;

    /**
     * Launches the applet for WebSession.
     *
     * Only available with config created by webOfflineCreate or webPageCreate, on [7.0.0+].
     *
     * Do not use webConfigShow when using WebSession.
     *
     * @param s WebSession
     * @param out_event Output Event with autoclear=false, from appletHolderGetExitEvent. Optional,
     * can be NULL.
     *
     * @see switchLib.applets.WebSession
     * @see switchLib.applets.Web.webOfflineCreate
     * @see switchLib.applets.Web.webPageCreate
     * @see switchLib.applets.Web.webConfigShow
     * @see appletHolderGetExitEvent (switch/services/applet.h)
     *
     * @return ResultType
     */
    @:native("webSessionStart")
    extern public static function webSessionStart(s:Pointer<WebSession>, out_event:Pointer<Pointer<Event>>):ResultType;

    /**
     * Waits for the applet to exit.
     *
     * This must be used before webSessionClose, when webSessionStart was used successfully.
     *
     * @param s WebSession
     * @param out Optional output applet reply data, can be NULL.
     *
     * @see switchLib.applets.Web.webSessionClose
     * @see switchLib.applets.Web.webSessionStart
     * @see switchLib.applets.WebSession
     *
     * @return ResultType
     */
    @:native("webSessionWaitForExit")
    extern public static function webSessionWaitForExit(s:Pointer<WebSession>, out:Pointer<WebCommonReply>):ResultType;

    /**
     * Request the applet to exit.
     *
     * Use this instead of webConfigRequestExit, when using WebSession.
     *
     * @param s WebSession
     *
     * @see switchLib.applets.Web.webConfigRequestExit
     * @see switchLib.applets.WebSession
     *
     * @return ResultType
     */
    @:native("webSessionRequestExit")
    extern public static function webSessionRequestExit(s:Pointer<WebSession>):ResultType;

    /**
     * Request the applet to Appear, this is only needed with
     * ::WebSessionBootMode_AllForegroundInitiallyHidden.
     *
     * This should not be used before webSessionStart.
     *
     * @param s WebSession
     * @param flag Whether the message was sent successfully.
     *
     * @see switchLib.applets.Web.webSessionStart
     * @see switchLib.applets.WebSession
     *
     * @return ResultType
     */
    @:native("webSessionAppear")
    extern public static function webSessionAppear(s:Pointer<WebSession>, flag:Pointer<Bool>):ResultType;

    /**
     * TrySendContentMessage
     *
     * This should not be used before webSessionStart.
     *
     * The JS-side for this is only available when JsExtension is enabled via
     * webConfigSetJsExtension.
     *
     * The JS-side may ignore this if it's sent too soon after the applet launches.
     *
     * @param s WebSession
     * @param content Input content NUL-terminated string.
     * @param size Size of content.
     * @param flag Whether the message was sent successfully.
     *
     * @see switchLib.applets.Web.webSessionStart
     * @see switchLib.applets.Web.webConfigSetJsExtension
     * @see switchLib.applets.WebSession
     *
     * @return ResultType
     */
    @:native("webSessionTrySendContentMessage")
    extern public static function webSessionTrySendContentMessage(s:Pointer<WebSession>, content:ConstCharStar, size:UInt32, flag:Pointer<Bool>):ResultType;

    /**
     * TryReceiveContentMessage
     *
     * This should not be used before webSessionStart.
     *
     * The JS-side for this is only available when JsExtension is enabled via
     * webConfigSetJsExtension.
     *
     * @param s WebSession
     * @param content Output content string, always NUL-terminated.
     * @param size Max size of content.
     * @param out_size Original content size, prior to being clamped to the specified size param.
     * @param flag Whether the message was received successfully.
     *
     * @see switchLib.applets.Web.webSessionStart
     * @see switchLib.applets.Web.webConfigSetJsExtension
     * @see switchLib.applets.WebSession
     *
     * @return ResultType
     */
    @:native("webSessionTryReceiveContentMessage")
    extern public static function webSessionTryReceiveContentMessage(s:Pointer<WebSession>, content:Pointer<Char>, size:UInt64, out_size:Pointer<UInt64>, flag:Pointer<Bool>):ResultType;
}

/**
 * Kind values for webConfigSetBackgroundKind. Controls the background color while displaying the
 * loading screen during applet boot. Only used when WebBootDisplayKind is
 * ::WebBootDisplayKind_Default. If the applet was not launched by an Application, the applet will
 * only use WebBackgroundKind_Default.
 *
 * @see switchLib.applets.Web.webConfigSetBackgroundKind
 * @see switchLib.applets.WebBootDisplayKind
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebBackgroundKind")
@:structAccess
extern class WebBackgroundKind {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Kind values for webConfigSetBootDisplayKind. Controls the background color while displaying the
 * loading screen during applet boot. Also controls the BackgroundKind when value is non-zero.
 *
 * @see switchLib.applets.Web.webConfigSetBootDisplayKind
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebBootDisplayKind")
@:structAccess
extern class WebBootDisplayKind {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This controls the kind of content to mount with Offline-applet.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebDocumentKind")
@:structAccess
extern class WebDocumentKind {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ExitReason
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebExitReason")
@:structAccess
extern class WebExitReason {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Button values for webConfigSetBootFooterButtonVisible.
 *
 * @see switchLib.applets.Web.webConfigSetBootFooterButtonVisible
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebFooterButtonId")
@:structAccess
extern class WebFooterButtonId {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Kind values for webConfigSetFooterFixedKind. Controls UI footer display behaviour.
 *
 * @see switchLib.applets.Web.webConfigSetFooterFixedKind
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebFooterFixedKind")
@:structAccess
extern class WebFooterFixedKind {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Mode values for webConfigSetLeftStickMode. Controls the initial mode, this can be toggled by the
 * user via the pressing the left-stick button. If the Pointer flag is set to false
 * (webConfigSetPointer), only ::WebLeftStickMode_Cursor will be used and mode toggle by the user is
 * disabled (input value ignored).
 *
 * @see switchLib.applets.Web.webConfigSetLeftStickMode
 * @see switchLib.applets.Web.webConfigSetPointer
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebLeftStickMode")
@:structAccess
extern class WebLeftStickMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * WebSession
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebSession")
@:structAccess
extern class WebSession {
    /**
     * mutex
     */
    @:native("mutex")
    extern public var mutex:Mutex;
    @:native("count")
    extern public var count:UInt32;

    /**
     * cur_size
     */
    @:native("cur_size")
    extern public var cur_size:UInt32;

    /**
     * storage_queue
     */
    @:native("storage_queue")
    extern public var storage_queue:WebSessionStorageHandleQueue;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * WebSessionBootMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebSessionBootMode")
@:structAccess
extern class WebSessionBootMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * This controls the initial page for ShareApplet, used by webShareCreate.
 *
 * @see switchLib.applets.Web.webShareCreate
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebShareStartPage")
@:structAccess
extern class WebShareStartPage {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Config for WebWifi.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebWifiConfig")
@:structAccess
extern class WebWifiConfig {
    /**
     * Arg data.
     */
    @:native("arg")
    extern public var arg:WebWifiPageArg;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Struct for the WebWifi applet output storage.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("WebWifiReturnValue")
@:structAccess
extern class WebWifiReturnValue {
    /**
     * Unknown.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Result
     */
    @:native("res")
    extern public var res:Result;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
