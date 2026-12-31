// psel.h

package switchLib.applets;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Acc;

/**
 * playerSelect UI modes.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PselUiMode")
extern class PselUiMode {
    /**
     * UserSelector
     */
    @:native("PselUiMode_UserSelector")
    extern public static var PselUiMode_UserSelector(default, never):Int;

    /**
     * UserCreator
     */
    @:native("PselUiMode_UserCreator")
    extern public static var PselUiMode_UserCreator(default, never):Int;

    /**
     * EnsureNetworkServiceAccountAvailable
     */
    @:native("PselUiMode_EnsureNetworkServiceAccountAvailable")
    extern public static var PselUiMode_EnsureNetworkServiceAccountAvailable(default, never):Int;

    /**
     * UserIconEditor
     */
    @:native("PselUiMode_UserIconEditor")
    extern public static var PselUiMode_UserIconEditor(default, never):Int;

    /**
     * UserNicknameEditor
     */
    @:native("PselUiMode_UserNicknameEditor")
    extern public static var PselUiMode_UserNicknameEditor(default, never):Int;

    /**
     * UserCreatorForStarter
     */
    @:native("PselUiMode_UserCreatorForStarter")
    extern public static var PselUiMode_UserCreatorForStarter(default, never):Int;

    /**
     * NintendoAccountAuthorizationRequestContext
     */
    @:native("PselUiMode_NintendoAccountAuthorizationRequestContext")
    extern public static var PselUiMode_NintendoAccountAuthorizationRequestContext(default, never):Int;

    /**
     * IntroduceExternalNetworkServiceAccount
     */
    @:native("PselUiMode_IntroduceExternalNetworkServiceAccount")
    extern public static var PselUiMode_IntroduceExternalNetworkServiceAccount(default, never):Int;

    /**
     * [6.0.0+] IntroduceExternalNetworkServiceAccountForRegistration
     */
    @:native("PselUiMode_IntroduceExternalNetworkServiceAccountForRegistration")
    extern public static var PselUiMode_IntroduceExternalNetworkServiceAccountForRegistration(default, never):Int;

    /**
     * [6.0.0+] NintendoAccountNnidLinker
     */
    @:native("PselUiMode_NintendoAccountNnidLinker")
    extern public static var PselUiMode_NintendoAccountNnidLinker(default, never):Int;

    /**
     * [6.0.0+] LicenseRequirementsForNetworkService
     */
    @:native("PselUiMode_LicenseRequirementsForNetworkService")
    extern public static var PselUiMode_LicenseRequirementsForNetworkService(default, never):Int;

    /**
     * [7.0.0+] LicenseRequirementsForNetworkServiceWithUserContextImpl
     */
    @:native("PselUiMode_LicenseRequirementsForNetworkServiceWithUserContextImpl")
    extern public static var PselUiMode_LicenseRequirementsForNetworkServiceWithUserContextImpl(default, never):Int;

    /**
     * [7.0.0+] UserCreatorForImmediateNaLoginTest
     */
    @:native("PselUiMode_UserCreatorForImmediateNaLoginTest")
    extern public static var PselUiMode_UserCreatorForImmediateNaLoginTest(default, never):Int;

    /**
     * [13.0.0+] UserQualificationPromoter
     */
    @:native("PselUiMode_UserQualificationPromoter")
    extern public static var PselUiMode_UserQualificationPromoter(default, never):Int;
}

/**
 * UI message text to display with ::PselUiMode_UserSelector. Invalid values are handled as
 * ::PselUserSelectionPurpose_General.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PselUserSelectionPurpose")
extern class PselUserSelectionPurpose {
    /**
     * "Select a user."
     */
    @:native("PselUserSelectionPurpose_General")
    extern public static var PselUserSelectionPurpose_General(default, never):Int;

    /**
     * [2.0.0+] "Who will receive the points?"
     */
    @:native("PselUserSelectionPurpose_GameCardRegistration")
    extern public static var PselUserSelectionPurpose_GameCardRegistration(default, never):Int;

    /**
     * [2.0.0+] "Who is using Nintendo eShop?"
     */
    @:native("PselUserSelectionPurpose_EShopLaunch")
    extern public static var PselUserSelectionPurpose_EShopLaunch(default, never):Int;

    /**
     * [2.0.0+] "Who is making this purchase?"
     */
    @:native("PselUserSelectionPurpose_EShopItemShow")
    extern public static var PselUserSelectionPurpose_EShopItemShow(default, never):Int;

    /**
     * [2.0.0+] "Who is posting?"
     */
    @:native("PselUserSelectionPurpose_PicturePost")
    extern public static var PselUserSelectionPurpose_PicturePost(default, never):Int;

    /**
     * [2.0.0+] "Select a user to link to a Nintendo Account."
     */
    @:native("PselUserSelectionPurpose_NintendoAccountLinkage")
    extern public static var PselUserSelectionPurpose_NintendoAccountLinkage(default, never):Int;

    /**
     * [2.0.0+] "Change settings for which user?"
     */
    @:native("PselUserSelectionPurpose_SettingsUpdate")
    extern public static var PselUserSelectionPurpose_SettingsUpdate(default, never):Int;

    /**
     * [2.0.0+] "Format data for which user?"
     */
    @:native("PselUserSelectionPurpose_SaveDataDeletion")
    extern public static var PselUserSelectionPurpose_SaveDataDeletion(default, never):Int;

    /**
     * [4.0.0+] "Which user will be transferred to another console?"
     */
    @:native("PselUserSelectionPurpose_UserMigration")
    extern public static var PselUserSelectionPurpose_UserMigration(default, never):Int;

    /**
     * [8.0.0+] "Send save data for which user?"
     */
    @:native("PselUserSelectionPurpose_SaveDataTransfer")
    extern public static var PselUserSelectionPurpose_SaveDataTransfer(default, never):Int;
}

/**
 * NintendoAccountStartupDialogType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PselNintendoAccountStartupDialogType")
extern class PselNintendoAccountStartupDialogType {
    /**
     * LoginAndCreate
     */
    @:native("PselNintendoAccountStartupDialogType_LoginAndCreate")
    extern public static var PselNintendoAccountStartupDialogType_LoginAndCreate(default, never):Int;

    /**
     * Login
     */
    @:native("PselNintendoAccountStartupDialogType_Login")
    extern public static var PselNintendoAccountStartupDialogType_Login(default, never):Int;

    /**
     * Create
     */
    @:native("PselNintendoAccountStartupDialogType_Create")
    extern public static var PselNintendoAccountStartupDialogType_Create(default, never):Int;
}

/**
 * Base UI settings for playerSelect.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PselUiSettingsV1")
@:structAccess
extern class PselUiSettingsV1 {
    /**
     * PselUiMode
     *
     * @see switchLib.applets.PselUiMode
     */
    @:native("mode")
    extern public var mode:UInt32;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * List of AccountUid. TODO: This is only correct for ::PselUiMode_UserSelector, for other modes
     * this is a single uid, followed by mode-specific data (if any).
     *
     * @see switchLib.services.AccountUid
     */
    @:native("invalid_uid_list")
    extern public var invalid_uid_list:RawPointer<AccountUid>;

    /**
     * ApplicationId with pselShowUserSelectorForLauncher.
     *
     * @see switchLib.applets.Psel.pselShowUserSelectorForLauncher
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * PselUserSelectionSettings::is_network_service_account_required.
     */
    @:native("is_network_service_account_required")
    extern public var is_network_service_account_required:UInt8;

    /**
     * PselUserSelectionSettings::is_skip_enabled
     */
    @:native("is_skip_enabled")
    extern public var is_skip_enabled:UInt8;

    /**
     * Set to value 1 by pselShowUserSelectorForSystem / pselShowUserSelectorForLauncher.
     *
     * @see switchLib.applets.Psel.pselShowUserSelectorForSystem
     * @see switchLib.applets.Psel.pselShowUserSelectorForLauncher
     */
    @:native("unk_x92")
    extern public var unk_x92:UInt8;

    /**
     * isPermitted. With ::PselUiMode_UserSelector: enables the option to create a new user. Set to
     * the output from accountIsUserRegistrationRequestPermitted with pselShowUserSelector*. When
     * not set, a dialog will be displayed when the user attempts to create an user.
     *
     * @see switchLib.services.Acc.accountIsUserRegistrationRequestPermitted
     */
    @:native("is_permitted")
    extern public var is_permitted:UInt8;

    /**
     * PselUserSelectionSettings::show_skip_button
     */
    @:native("show_skip_button")
    extern public var show_skip_button:UInt8;

    /**
     * PselUserSelectionSettings::additional_select
     */
    @:native("additional_select")
    extern public var additional_select:UInt8;

    /**
     * [2.0.0+] Set to PselUserSelectionSettingsForSystemService::enable_user_creation_button.
     * pselShowUserSelectorForLauncher / pselShowUserSelector sets this to value 1.
     *
     * @see switchLib.applets.Psel.pselShowUserSelectorForLauncher
     * @see switchLib.applets.Psel.pselShowUserSelector
     */
    @:native("unk_x96")
    extern public var unk_x96:UInt8;

    /**
     * [6.0.0+] Set to PselUserSelectionSettings::is_unqualified_user_selectable ^ 1.
     */
    @:native("unk_x97")
    extern public var unk_x97:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UI settings for versions starting with 0x10000.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PselUiSettings")
@:structAccess
extern class PselUiSettings {
    /**
     * PselUiSettingsV1
     *
     * @see switchLib.applets.PselUiSettingsV1
     */
    @:native("settings")
    extern public var settings:PselUiSettingsV1;

    /**
     * [2.0.0+] Set to PselUserSelectionSettingsForSystemService::purpose.
     */
    @:native("unk_x98")
    extern public var unk_x98:UInt32;

    /**
     * Unknown.
     */
    @:native("unk_x9c")
    extern public var unk_x9c:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UserSelectionSettings
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PselUserSelectionSettings")
@:structAccess
extern class PselUserSelectionSettings {
    /**
     * invalidUidList.
     */
    @:native("invalid_uid_list")
    extern public var invalid_uid_list:RawPointer<AccountUid>;

    /**
     * isSkipEnabled. When set, the first user in invalid_uid_list must not be set, and
     * additional_select must be 0. When enabled accountTrySelectUserWithoutInteraction will be used
     * to select the user, in this case the applet will only be launched if
     * accountTrySelectUserWithoutInteraction doesn't return an user.
     *
     * @see switchLib.services.Acc.accountTrySelectUserWithoutInteraction
     */
    @:native("is_skip_enabled")
    extern public var is_skip_enabled:UInt8;

    /**
     * isNetworkServiceAccountRequired. Whether the user needs to be linked to a Nintendo account.
     */
    @:native("is_network_service_account_required")
    extern public var is_network_service_account_required:UInt8;

    /**
     * showSkipButton. Enables the option to skip user selection with a button.
     */
    @:native("show_skip_button")
    extern public var show_skip_button:UInt8;

    /**
     * additionalSelect.
     */
    @:native("additional_select")
    extern public var additional_select:UInt8;

    /**
     * [6.0.0+] isUnqualifiedUserSelectable
     */
    @:native("is_unqualified_user_selectable")
    extern public var is_unqualified_user_selectable:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * [2.0.0+] UserSelectionSettingsForSystemService
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PselUserSelectionSettingsForSystemService")
@:structAccess
extern class PselUserSelectionSettingsForSystemService {
    /**
     * PselUserSelectionPurpose
     *
     * @see switchLib.applets.PselUserSelectionPurpose
     */
    @:native("purpose")
    extern public var purpose:UInt32;

    /**
     * Enables the user-creation button when set. Whether user-creation when pressing the button is
     * actually allowed is controlled by PselUiSettingsV1::is_permitted.
     */
    @:native("enable_user_creation_button")
    extern public var enable_user_creation_button:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Return data sent after execution.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PselUiReturnArg")
@:structAccess
extern class PselUiReturnArg {
    /**
     * Result.
     */
    @:native("res")
    extern public var res:ResultType;

    /**
     * Selected AccountUid.
     *
     * @see switchLib.services.AccountUid
     */
    @:native("user_id")
    extern public var user_id:AccountUid;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author XorTroll, yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Psel {
    /**
     * Creates a new UI config for the playerSelect applet with the specified mode.
     *
     * @param ui PseluiSettings struct.
     * @param mode playerSelect UI mode.
     *
     * @return ResultType
     */
    @:native("pselUiCreate")
    extern public static function pselUiCreate(ui:Pointer<PselUiSettings>, mode:Int):ResultType;

    /**
     * Adds an user to the user list of the applet.
     *
     * The users will be treated as invalid users for user selection mode, and as the input user for
     * other modes.
     *
     * @param ui PselUiSettings struct.
     * @param user_id user ID.
     */
    @:native("pselUiAddUser")
    extern public static function pselUiAddUser(ui:Pointer<PselUiSettings>, user_id:AccountUid):Void;

    /**
     * Shows the applet with the specified UI settings.
     *
     * If user skips (see pselUiSetSkipEnabled) this will return successfully but the output ID will
     * be 0.
     *
     * @param ui PselUiSettings struct.
     * @param out_user Selected user ID.
     *
     * @see pselUiSetSkipEnabled (switch/applets/psel.h)
     *
     * @return ResultType
     */
    @:native("pselUiShow")
    extern public static function pselUiShow(ui:Pointer<PselUiSettings>, out_user:Pointer<AccountUid>):ResultType;

    /**
     * This is the System version of pselShowUserSelector.
     *
     * This uses accountIsUserRegistrationRequestPermitted, hence accountInitialize must be used
     * prior to this. See also the docs for PselUserSelectionSettings::is_skip_enabled.
     *
     * @param out_user Returned selected user ID.
     * @param settings PselUserSelectionSettings
     * @param settings_system [2.0.0+] PselUserSelectionSettingsForSystemService, ignored on prior
     * versions.
     *
     * @see switchLib.applets.Psel.pselShowUserSelector
     * @see switchLib.services.Acc.accountIsUserRegistrationRequestPermitted
     * @see switchLib.services.Acc.accountInitialize
     * @see switchLib.applets.PselUserSelectionSettings
     * @see switchLib.applets.PselUserSelectionSettingsForSystemService
     *
     * @return ResultType
     */
    @:native("pselShowUserSelectorForSystem")
    extern public static function pselShowUserSelectorForSystem(out_user:Pointer<AccountUid>, settings:ConstPointer<PselUserSelectionSettings>, settings_system:ConstPointer<PselUserSelectionSettingsForSystemService>):ResultType;

    /**
     * This is the Launcher version of pselShowUserSelector.
     *
     * This uses accountIsUserRegistrationRequestPermitted, hence accountInitialize must be used
     * prior to this. See also the docs for PselUserSelectionSettings::is_skip_enabled.
     *
     * @param out_user Returned selected user ID.
     * @param settings PselUserSelectionSettings
     * @param application_id ApplicationId
     *
     * @see switchLib.applets.Psel.pselShowUserSelector
     * @see switchLib.services.Acc.accountIsUserRegistrationRequestPermitted
     * @see switchLib.services.Acc.accountInitialize
     * @see switchLib.applets.PselUserSelectionSettings
     *
     * @return ResultType
     */
    @:native("pselShowUserSelectorForLauncher")
    extern public static function pselShowUserSelectorForLauncher(out_user:Pointer<AccountUid>, settings:ConstPointer<PselUserSelectionSettings>, application_id:UInt64):ResultType;

    /**
     * Shows the applet to select a user.
     *
     * This uses accountIsUserRegistrationRequestPermitted, hence accountInitialize must be used
     * prior to this. See also the docs for PselUserSelectionSettings::is_skip_enabled.
     *
     * @param out_user Returned selected user ID.
     * @param settings PselUserSelectionSettings
     *
     * @see switchLib.services.Acc.accountIsUserRegistrationRequestPermitted
     * @see switchLib.services.Acc.accountInitialize
     * @see switchLib.applets.PselUserSelectionSettings
     *
     * @return ResultType
     */
    @:native("pselShowUserSelector")
    extern public static function pselShowUserSelector(out_user:Pointer<AccountUid>, settings:ConstPointer<PselUserSelectionSettings>):ResultType;

    /**
     * Shows the applet to create a user.
     *
     * This uses accountIsUserRegistrationRequestPermitted, hence accountInitialize must be used
     * prior to this. If the output flag is 0, an error will be thrown.
     *
     * @see switchLib.services.Acc.accountIsUserRegistrationRequestPermitted
     * @see switchLib.services.Acc.accountInitialize
     *
     * @return ResultType
     */
    @:native("pselShowUserCreator")
    extern public static function pselShowUserCreator():ResultType;

    /**
     * Shows the applet to change a user's icon.
     *
     * @param user Input user ID.
     *
     * @return ResultType
     */
    @:native("pselShowUserIconEditor")
    extern public static function pselShowUserIconEditor(user:AccountUid):ResultType;

    /**
     * Shows the applet to change a user's nickname.
     *
     * @param user Input user ID.
     *
     * @return ResultType
     */
    @:native("pselShowUserNicknameEditor")
    extern public static function pselShowUserNicknameEditor(user:AccountUid):ResultType;

    /**
     * Shows the applet to create a user. Used by the starter applet during system setup.
     *
     * @return ResultType
     */
    @:native("pselShowUserCreatorForStarter")
    extern public static function pselShowUserCreatorForStarter():ResultType;

    /**
     * Shows the applet for Nintendo Account Nnid linking.
     *
     * Only available on [6.0.0+].
     *
     * @param user Input user ID.
     *
     * @return ResultType
     */
    @:native("pselShowNintendoAccountNnidLinker")
    extern public static function pselShowNintendoAccountNnidLinker(user:AccountUid):ResultType;

    /**
     * Shows the applet for UserQualificationPromoter.
     *
     * Only available on [13.0.0+].
     *
     * @param user Input user ID.
     *
     * @return ResultType
     */
    @:native("pselShowUserQualificationPromoter")
    extern public static function pselShowUserQualificationPromoter(user:AccountUid):ResultType;
}
