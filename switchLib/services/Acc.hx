// acc.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * AccountServiceType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AccountServiceType")
extern class AccountServiceType {
    /**
     * Initializes acc:u0.
     */
    @:native("AccountServiceType_Application")
    extern public static var AccountServiceType_Application(default, never):Int;

    /**
     * Initializes acc:u1.
     */
    @:native("AccountServiceType_System")
    extern public static var AccountServiceType_System(default, never):Int;

    /**
     * Initializes acc:su.
     */
    @:native("AccountServiceType_Administrator")
    extern public static var AccountServiceType_Administrator(default, never):Int;
}

/**
 * Profile
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AccountProfile")
@:structAccess
extern class AccountProfile {
    /**
     * IProfile
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Account UserId.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AccountUid")
@:structAccess
extern class AccountUid {
    /**
     * UserId. All-zero is invalid / Uid not set. See also accountUidIsValid.
     *
     * @see accountUidIsValid (switch/services/acc.h)
     */
    @:native("uid")
    extern public var uid:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UserData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AccountUserData")
@:structAccess
extern class AccountUserData {
    /**
     * Unknown.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Icon ID. 0 = Mii, the rest are character icon IDs.
     */
    @:native("iconID")
    extern public var iconID:UInt32;

    /**
     * Profile icon background color ID
     */
    @:native("iconBackgroundColorID")
    extern public var iconBackgroundColorID:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ProfileBase
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AccountProfileBase")
@:structAccess
extern class AccountProfileBase {
    /**
     * AccountUid
     *
     * @see switchLib.services.AccountUid
     */
    @:native("uid")
    extern public var uid:AccountUid;

    /**
     * POSIX UTC timestamp, for the last account edit.
     */
    @:native("lastEditTimestamp")
    extern public var lastEditTimestamp:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NetworkServiceAccountId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AccountNetworkServiceAccountId")
@:structAccess
extern class AccountNetworkServiceAccountId {
    /**
     * Id.
     */
    @:native("id")
    extern public var id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Acc {
    /**
     * Exit account.
     */
    @:native("accountExit")
    extern public static function accountExit():Void;

    /**
     * Get the userId for the last opened user.
     *
     * @param uid
     *
     * @return ResultType
     */
    @:native("accountGetLastOpenedUser")
    extern public static function accountGetLastOpenedUser(uid:Pointer<AccountUid>):ResultType;

    /**
     * Gets the userId which was selected by the profile-selector applet (if any), prior to
     * launching the currently running Application.
     * This gets the cached PreselectedUser loaded during accountInitialize, when PreselectedUser is
     * available.
     *
     * @param uid
     *
     * @return ResultType
     */
    @:native("accountGetPreselectedUser")
    extern public static function accountGetPreselectedUser(uid:Pointer<AccountUid>):ResultType;

    /**
     * Get an AccountProfile for the specified userId.
     *
     * @param out
     * @param uid
     *
     * @return ResultType
     */
    @:native("accountGetProfile")
    extern public static function accountGetProfile(out:Pointer<AccountProfile>, uid:AccountUid):ResultType;

    /**
     * Gets the Service object for the actual account service session.
     *
     * @return Pointer<Service>
     */
    @:native("accountGetServiceSession")
    extern public static function accountGetServiceSession():Pointer<Service>;

    /**
     * Get the total number of user profiles.
     *
     * @param user_count
     *
     * @return ResultType
     */
    @:native("accountGetUserCount")
    extern public static function accountGetUserCount(user_count:Pointer<Int32>):ResultType;

    /**
     * Initialize account.
     *
     * @param service_type
     *
     * @return ResultType
     */
    @:native("accountInitialize")
    extern public static function accountInitialize(service_type:Int):ResultType;

    /**
     * IsUserRegistrationRequestPermitted
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("accountIsUserRegistrationRequestPermitted")
    extern public static function accountIsUserRegistrationRequestPermitted(out:Pointer<Bool>):ResultType;

    /**
     * Get a list of all userIds. The returned list will never be larger than ACC_USER_LIST_SIZE.
     *
     * @param uids Pointer to array of userIds.
     * @param max_uids Maximum number of userIds to return.
     * @param actual_total The actual total number of userIds found.
     *
     * @return ResultType
     */
    @:native("accountListAllUsers")
    extern public static function accountListAllUsers(uids:Pointer<AccountUid>, max_uids:Int32, actual_total:Pointer<Int32>):ResultType;

    /**
     * Close the AccountProfile.
     *
     * @param profile
     */
    @:native("accountProfileClose")
    extern public static function accountProfileClose(profile:Pointer<AccountProfile>):Void;

    /**
     * Get AccountUserData and AccountProfileBase for the specified profile, userdata is optional
     * (can be NULL).
     *
     * @param profile
     * @param userdata
     * @param profilebase
     *
     * @see switchLib.services.AccountUserData
     * @see switchLib.services.AccountProfileBase
     *
     * @return ResultType
     */
    @:native("accountProfileGet")
    extern public static function accountProfileGet(profile:Pointer<AccountProfile>, userdata:Pointer<AccountUserData>, profilebase:Pointer<AccountProfileBase>):ResultType;

    /**
     * Get the icon image size.
     *
     * @param profile
     * @param image_size
     *
     * @return ResultType
     */
    @:native("accountProfileGetImageSize")
    extern public static function accountProfileGetImageSize(profile:Pointer<AccountProfile>, image_size:Pointer<UInt32>):ResultType;

    /**
     * Load the JPEG profile icon, valid for both Miis and character icons. The output image_size is
     * the same as the one from accountProfileGetImageSize.
     *
     * @param profile
     * @param buf
     * @param len
     * @param image_size
     *
     * @see switchLib.services.Acc.accountProfileGetImageSize
     *
     * @return ResultType
     */
    @:native("accountProfileLoadImage")
    extern public static function accountProfileLoadImage(profile:Pointer<AccountProfile>, buf:CppVoid, len:SizeT, image_size:Pointer<UInt32>):ResultType;

    /**
     * TrySelectUserWithoutInteraction
     *
     * @param uid
     * @param is_network_service_account_required
     *
     * @return ResultType
     */
    @:native("accountTrySelectUserWithoutInteraction")
    extern public static function accountTrySelectUserWithoutInteraction(uid:Pointer<AccountUid>, is_network_service_account_required:Bool):ResultType;
}
