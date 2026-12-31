// friends.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Acc;
import switchLib.sf.Service;
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FriendsServiceType")

/**
 * @author yellows8
 */
extern class FriendsServiceType {
    /**
     * Initializes friend:u
     */
    @:native("FriendsServiceType_User")
    extern public static var FriendsServiceType_User(default, never):Int;

    /**
     * Initializes friend:v
     */
    @:native("FriendsServiceType_Viewer")
    extern public static var FriendsServiceType_Viewer(default, never):Int;

    /**
     * Initializes friend:m
     */
    @:native("FriendsServiceType_Manager")
    extern public static var FriendsServiceType_Manager(default, never):Int;

    /**
     * Initializes friend:s
     */
    @:native("FriendsServiceType_System")
    extern public static var FriendsServiceType_System(default, never):Int;

    /**
     * Initializes friend:a
     */
    @:native("FriendsServiceType_Administrator")
    extern public static var FriendsServiceType_Administrator(default, never):Int;
}

/**
 * InAppScreenName
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FriendsInAppScreenName")
@:structAccess
extern class FriendsInAppScreenName {
    /**
     * UTF-8 string, NUL-terminated.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;

    /**
     * LanguageCode, see set.h.
     */
    @:native("languageCode")
    extern public var languageCode:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FriendInvitationGameModeDescription
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FriendsFriendInvitationGameModeDescription")
@:structAccess
extern class FriendsFriendInvitationGameModeDescription {
    /**
     * Unknown.
     */
    @:native("unk_x0")
    extern public var unk_x0:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FriendInvitationId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FriendsFriendInvitationId")
@:structAccess
extern class FriendsFriendInvitationId {
    /**
     * Id.
     */
    @:native("id")
    extern public var id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FriendInvitationGroupId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FriendsFriendInvitationGroupId")
@:structAccess
extern class FriendsFriendInvitationGroupId {
    /**
     * Id.
     */
    @:native("id")
    extern public var id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FriendsUserSetting
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FriendsUserSetting")
@:structAccess
extern class FriendsUserSetting {
    /**
     * User ID
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * Presence permission
     */
    @:native("presence_permission")
    extern public var presence_permission:UInt32;

    /**
     * Play log permission
     */
    @:native("play_log_permission")
    extern public var play_log_permission:UInt32;

    /**
     * Unknown
     */
    @:native("friend_request_reception")
    extern public var friend_request_reception:UInt64;

    /**
     * Friend Code
     */
    @:native("friend_code")
    extern public var friend_code:RawPointer<Char>;

    /**
     * Unknown
     */
    @:native("friend_code_next_issuable_time")
    extern public var friend_code_next_issuable_time:UInt64;

    /**
     * Unknown
     */
    @:native("unk_x48")
    extern public var unk_x48:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Friends structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Friends")
extern class Friends {
    /**
     * Initialize friends
     *
     * @param service_type
     *
     * @return ResultType
     */
@:native("friendsInitialize")
    extern public static function friendsInitialize(service_type:Int):ResultType;

    /**
     * Exit friends
     */
@:native("friendsExit")
    extern public static function friendsExit():Void;

    /**
     * Gets the Service object for the friends service session.
     *
     * @return Pointer<Service>
     */
@:native("friendsGetServiceSession")
    extern public static function friendsGetServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for the actual IFriendsService service session.
     *
     * @return Pointer<Service>
     */
@:native("friendsGetServiceSession_IFriendsService")
    extern public static function friendsGetServiceSession_IFriendsService():Pointer<Service>;

    /**
     * Gets the FriendsUserSetting details
     *
     * @param uid User AccountUid.
     * @param user_setting FriendsUserSetting
     *
     * @see switchLib.services.FriendsUserSetting
     * @see User (switch/applets/friends_la.h)
     *
     * @return ResultType
     */
@:native("friendsGetUserSetting")
    extern public static function friendsGetUserSetting(uid:AccountUid, user_setting:Pointer<FriendsUserSetting>):ResultType;

    /**
     * Uses appletTryPopFromFriendInvitationStorageChannel then reads the data from there into the
     * output params.
     *
     * This is a wrapper for appletTryPopFromFriendInvitationStorageChannel, see that for the usage
     * requirements.
     *
     * @param uid AccountUid. Optional, can be NULL.
     * @param buffer Output buffer.
     * @param size Output buffer size.
     * @param out_size Size of the data which was written into the output buffer. Optional, can be
     * NULL.
     *
     * @see switchLib.services.Applet.appletTryPopFromFriendInvitationStorageChannel
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
@:native("friendsTryPopFriendInvitationNotificationInfo")
    extern public static function friendsTryPopFriendInvitationNotificationInfo(uid:Pointer<AccountUid>, buffer:CppVoid, size:UInt64, out_size:Pointer<UInt64>):ResultType;
}
