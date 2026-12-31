// error.h

package switchLib.applets;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Set;

/**
 * Error type for ErrorCommonHeader.type.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorType")
extern class ErrorType {
    /**
     * Normal
     */
    @:native("ErrorType_Normal")
    extern public static var ErrorType_Normal(default, never):Int;

    /**
     * System
     */
    @:native("ErrorType_System")
    extern public static var ErrorType_System(default, never):Int;

    /**
     * Application
     */
    @:native("ErrorType_Application")
    extern public static var ErrorType_Application(default, never):Int;

    /**
     * EULA
     */
    @:native("ErrorType_Eula")
    extern public static var ErrorType_Eula(default, never):Int;

    /**
     * Parental Controls
     */
    @:native("ErrorType_Pctl")
    extern public static var ErrorType_Pctl(default, never):Int;

    /**
     * Record
     */
    @:native("ErrorType_Record")
    extern public static var ErrorType_Record(default, never):Int;

    /**
     * SystemUpdateEula
     */
    @:native("ErrorType_SystemUpdateEula")
    extern public static var ErrorType_SystemUpdateEula(default, never):Int;
}

/**
 * Stores error-codes which are displayed as XXXX-XXXX, low for the former and desc for the latter.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorCode")
@:structAccess
extern class ErrorCode {
    /**
     * The module portion of the error, normally this should be set to module + 2000.
     */
    @:native("low")
    extern public var low:UInt32;

    /**
     * The error description.
     */
    @:native("desc")
    extern public var desc:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Error type for ErrorContext.type
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorContextType")
extern class ErrorContextType {
    /**
     * None
     */
    @:native("ErrorContextType_None")
    extern public static var ErrorContextType_None(default, never):Int;

    /**
     * Http
     */
    @:native("ErrorContextType_Http")
    extern public static var ErrorContextType_Http(default, never):Int;

    /**
     * FileSystem
     */
    @:native("ErrorContextType_FileSystem")
    extern public static var ErrorContextType_FileSystem(default, never):Int;

    /**
     * WebMediaPlayer
     */
    @:native("ErrorContextType_WebMediaPlayer")
    extern public static var ErrorContextType_WebMediaPlayer(default, never):Int;

    /**
     * LocalContentShare
     */
    @:native("ErrorContextType_LocalContentShare")
    extern public static var ErrorContextType_LocalContentShare(default, never):Int;
}

/**
 * Error context.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorContext")
@:structAccess
extern class ErrorContext {
    /**
     * Type, see ErrorContextType.
     *
     * @see switchLib.applets.ErrorContextType
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * Data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;

    /**
     * Result
     */
    @:native("res")
    extern public var res:ResultType;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Common header for the start of the arg storage.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorCommonHeader")
@:structAccess
extern class ErrorCommonHeader {
    /**
     * Type, see ErrorType.
     *
     * @see switchLib.applets.ErrorType
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * When clear, this indicates WithoutJump.
     */
    @:native("jumpFlag")
    extern public var jumpFlag:UInt8;

    /**
     * Unknown
     */
    @:native("unk_x2")
    extern public var unk_x2:RawPointer<UInt8>;

    /**
     * When set with ::ErrorType_Normal, indicates that an additional storage is pushed for
     * ErrorResultBacktrace. [4.0.0+] Otherwise, when set indicates that an additional storage is
     * pushed for ErrorContext.
     *
     * @see switchLib.applets.ErrorResultBacktrace
     * @see switchLib.applets.ErrorContext
     */
    @:native("contextFlag")
    extern public var contextFlag:UInt8;

    /**
     * ErrorCommonArg: When clear, errorCode is used, otherwise the applet generates the error-code
     * from res.
     */
    @:native("resultFlag")
    extern public var resultFlag:UInt8;

    /**
     * Similar to contextFlag except for ErrorCommonArg, indicating ErrorContext is used.
     *
     * @see switchLib.applets.ErrorContext
     */
    @:native("contextFlag2")
    extern public var contextFlag2:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Common error arg data.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorCommonArg")
@:structAccess
extern class ErrorCommonArg {
    /**
     * Common header.
     */
    @:native("hdr")
    extern public var hdr:ErrorCommonHeader;

    /**
     * ErrorCode
     *
     * @see switchLib.applets.ErrorCode
     */
    @:native("errorCode")
    extern public var errorCode:ErrorCode;

    /**
     * Result
     */
    @:native("res")
    extern public var res:ResultType;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Error arg data for certain errors with module PCTL.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorPctlArg")
@:structAccess
extern class ErrorPctlArg {
    /**
     * Common header.
     */
    @:native("hdr")
    extern public var hdr:ErrorCommonHeader;

    /**
     * Result
     */
    @:native("res")
    extern public var res:ResultType;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ResultBacktrace
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorResultBacktrace")
@:structAccess
extern class ErrorResultBacktrace {
    /**
     * Total entries in the backtrace array.
     */
    @:native("count")
    extern public var count:Int32;

    /**
     * Result backtrace.
     */
    @:native("backtrace")
    extern public var backtrace:RawPointer<ResultType>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Error arg data for EULA.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorEulaArg")
@:structAccess
extern class ErrorEulaArg {
    /**
     * Common header.
     */
    @:native("hdr")
    extern public var hdr:ErrorCommonHeader;

    /**
     * SetRegion
     *
     * @see switchLib.services.SetRegion
     */
    @:native("regionCode")
    extern public var regionCode:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Additional input storage data for errorSystemUpdateEulaShow.
 *
 * @see switchLib.applets.Error.errorSystemUpdateEulaShow
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorEulaData")
@:structAccess
extern class ErrorEulaData {
    /**
     * data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Error arg data for Record.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorRecordArg")
@:structAccess
extern class ErrorRecordArg {
    /**
     * Common header.
     */
    @:native("hdr")
    extern public var hdr:ErrorCommonHeader;

    /**
     * ErrorCode
     *
     * @see switchLib.applets.ErrorCode
     */
    @:native("errorCode")
    extern public var errorCode:ErrorCode;

    /**
     * POSIX timestamp.
     */
    @:native("timestamp")
    extern public var timestamp:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SystemErrorArg
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorSystemArg")
@:structAccess
extern class ErrorSystemArg {
    /**
     * Common header.
     */
    @:native("hdr")
    extern public var hdr:ErrorCommonHeader;

    /**
     * ErrorCode
     *
     * @see switchLib.applets.ErrorCode
     */
    @:native("errorCode")
    extern public var errorCode:ErrorCode;

    /**
     * See set.h.
     */
    @:native("languageCode")
    extern public var languageCode:UInt64;

    /**
     * See set.h.
     */
    @:native("languageCode")
    extern public var lenguageCode:UInt64;

    /**
     * UTF-8 Dialog message.
     */
    @:native("dialogMessage")
    extern public var dialogMessage:RawPointer<Char>;

    /**
     * UTF-8 Fullscreen message (displayed when the user clicks on "Details").
     */
    @:native("fullscreenMessage")
    extern public var fullscreenMessage:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Error system config.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorSystemConfig")
@:structAccess
extern class ErrorSystemConfig {
    /**
     * Arg data.
     */
    @:native("arg")
    extern public var arg:ErrorSystemArg;

    /**
     * Optional error context.
     */
    @:native("ctx")
    extern public var ctx:ErrorContext;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ErrorApplicationArg structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorApplicationArg")
@:structAccess
extern class ErrorApplicationArg {
    /**
     * hdr
     */
    @:native("hdr")
    extern public var hdr:ErrorCommonHeader;

    /**
     * errorNumber
     */
    @:native("errorNumber")
    extern public var errorNumber:UInt32;

    /**
     * languageCode
     */
    @:native("languageCode")
    extern public var languageCode:UInt64;

    /**
     * lenguageCode
     */
    @:native("languageCode")
    extern public var lenguageCode:UInt64;

    /**
     * dialogMessage
     */
    @:native("dialogMessage")
    extern public var dialogMessage:RawPointer<Char>;
    @:native("fullscreenMessage")
    extern public var fullscreenMessage:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Error application config.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ErrorApplicationConfig")
@:structAccess
extern class ErrorApplicationConfig {
    /**
     * Arg data.
     */
    @:native("arg")
    extern public var arg:ErrorApplicationArg;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author StuntHacks, yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Error {
    /**
     * Launches the applet for displaying the specified Result.
     *
     * Sets the following fields: jumpFlag and contextFlag2. Uses ::ErrorType_Normal normally.
     *
     * For module=PCTL errors with desc 100-119 this sets uses ::ErrorType_Pctl, in which case the
     * applet will display the following special dialog: "This software is restricted by Parental
     * Controls".
     *
     * If the input Result is 0xC8A2, the applet will display a special dialog regarding the current
     * application requiring a software update, with buttons "Later" and "Restart".
     *
     * [3.0.0+] If the input Result is 0xCAA2, the applet will display a special dialog related to
     * DLC version.
     *
     * This applet creates an error report that is logged in the system, when not handling the above
     * special dialogs. Proceed at your own risk!
     *
     * @param res Result
     * @param jumpFlag Jump flag, normally this is true.
     * @param ctx Optional ErrorContext, can be NULL. Unused when jumpFlag=false. Ignored on
     * pre-4.0.0, since it's only available for [4.0.0+].
     *
     * @see switchLib.applets.ErrorContext
     *
     * @return ResultType
     */
    @:native("errorResultShow")
    extern public static function errorResultShow(res:ResultType, jumpFlag:Bool, ctx:ConstPointer<ErrorContext>):ResultType;

    /**
     * Launches the applet for displaying the specified ErrorCode.
     *
     * Sets the following fields: jumpFlag and contextFlag2. resultFlag=1. Uses ::ErrorType_Normal.
     *
     * This applet creates an error report that is logged in the system. Proceed at your own risk!
     *
     * @param errorCode ErrorCode
     * @param jumpFlag Jump flag, normally this is true.
     * @param ctx Optional ErrorContext, can be NULL. Unused when jumpFlag=false. Ignored on
     * pre-4.0.0, since it's only available for [4.0.0+].
     *
     * @see switchLib.applets.ErrorCode
     * @see switchLib.applets.ErrorContext
     *
     * @return ResultType
     */
    @:native("errorCodeShow")
    extern public static function errorCodeShow(errorCode:ErrorCode, jumpFlag:Bool, ctx:ConstPointer<ErrorContext>):ResultType;

    /**
     * Creates an ErrorResultBacktrace struct.
     *
     * @param backtrace ErrorResultBacktrace struct.
     * @param count Total number of entries.
     * @param entries Input array of Result.
     *
     * @see switchLib.applets.ErrorResultBacktrace
     *
     * @return ResultType
     */
    @:native("errorResultBacktraceCreate")
    extern public static function errorResultBacktraceCreate(backtrace:Pointer<ErrorResultBacktrace>, count:Int32, entries:ConstPointer<ResultType>):ResultType;

    /**
     * Launches the applet for ErrorResultBacktrace.
     *
     * Sets the following fields: jumpFlag=1, contextFlag=1, and uses ::ErrorType_Normal.
     *
     * This applet creates an error report that is logged in the system. Proceed at your own risk!
     *
     * @param res Result
     * @param backtrace ErrorResultBacktrace struct.
     *
     * @see switchLib.applets.ErrorResultBacktrace
     *
     * @return ResultType
     */
    @:native("errorResultBacktraceShow")
    extern public static function errorResultBacktraceShow(res:ResultType, backtrace:ConstPointer<ErrorResultBacktrace>):ResultType;

    /**
     * Launches the applet for displaying the EULA.
     *
     * Sets the following fields: jumpFlag=1, regionCode, and uses ::ErrorType_Eula.
     *
     * @param RegionCode SetRegion
     *
     * @see switchLib.services.SetRegion
     *
     * @return ResultType
     */
    @:native("errorEulaShow")
    extern public static function errorEulaShow(RegionCode:Int):ResultType;

    /**
     * Launches the applet for displaying the system-update EULA.
     *
     * Sets the following fields: jumpFlag=1, regionCode, and uses ::ErrorType_SystemUpdateEula.
     *
     * @param RegionCode SetRegion
     * @param eula EULA data. Address must be 0x1000-byte aligned.
     *
     * @see switchLib.services.SetRegion
     *
     * @return ResultType
     */
    @:native("errorSystemUpdateEulaShow")
    extern public static function errorSystemUpdateEulaShow(RegionCode:Int, eula:ConstPointer<ErrorEulaData>):ResultType;

    /**
     * Launches the applet for displaying an error full-screen, using the specified ErrorCode and
     * timestamp.
     *
     * Sets the following fields: jumpFlag=1, errorCode, timestamp, and uses ::ErrorType_Record.
     *
     * The applet does not log an error report for this. error*RecordShow is used by qlaunch for
     * displaying previously logged error reports.
     *
     * @param errorCode ErrorCode
     * @param timestamp POSIX timestamp.
     *
     * @see switchLib.applets.ErrorCode
     *
     * @return ResultType
     */
    @:native("errorCodeRecordShow")
    extern public static function errorCodeRecordShow(errorCode:ErrorCode, timestamp:UInt64):ResultType;

    /**
     * Launches the applet for displaying an error full-screen, using the specified Result and
     * timestamp.
     *
     * Wrapper for errorCodeRecordShow, see errorCodeRecordShow notes.
     *
     * @param res Result
     * @param timestamp POSIX timestamp.
     *
     * @see switchLib.applets.Error.errorCodeRecordShow
     *
     * @return ResultType
     */
    @:native("errorResultRecordShow")
    extern public static function errorResultRecordShow(res:ResultType, timestamp:UInt64):ResultType;

    /**
     * Creates an ErrorSystemConfig struct.
     *
     * Sets the following fields: {strings}, and uses ::ErrorType_System. The rest are cleared.
     *
     * On pre-5.0.0 this will initialize languageCode by using: setInitialize(),
     * setMakeLanguageCode(SetLanguage_ENUS, ...), and setExit(). This is needed since an empty
     * languageCode wasn't supported until [5.0.0+] (which would also use SetLanguage_ENUS).
     *
     * This applet creates an error report that is logged in the system. Proceed at your own risk!
     *
     * @param c ErrorSystemConfig struct.
     * @param dialog_message UTF-8 dialog message.
     * @param fullscreen_message UTF-8 fullscreen message, displayed when the user clicks on
     * "Details". Optional, can be NULL (which disables displaying Details).
     *
     * @return ResultType
     */
    @:native("errorSystemCreate")
    extern public static function errorSystemCreate(c:Pointer<ErrorSystemConfig>, dialog_message:ConstCharStar, fullscreen_message:ConstCharStar):ResultType;

    /**
     * Launches the applet with the specified config.
     *
     * @param c ErrorSystemConfig struct.
     *
     * @return ResultType
     */
    @:native("errorSystemShow")
    extern public static function errorSystemShow(c:Pointer<ErrorSystemConfig>):ResultType;

    /**
     * Sets the error code.
     *
     * @param c ErrorSystemConfig struct.
     * @param errorCode ErrorCode
     *
     * @see switchLib.applets.ErrorCode
     */
    @:native("errorSystemSetCode")
    extern public static function errorSystemSetCode(c:Pointer<ErrorSystemConfig>, errorCode:ErrorCode):Void;

    /**
     * Sets the error code, using the input Result. Wrapper for errorSystemSetCode.
     *
     * @param c ErrorSystemConfig struct.
     * @param res The Result to set.
     *
     * @see switchLib.applets.Error.errorSystemSetCode
     */
    @:native("errorSystemSetResult")
    extern public static function errorSystemSetResult(c:Pointer<ErrorSystemConfig>, res:ResultType):Void;

    /**
     * Sets the LanguageCode.
     *
     * @param c ErrorSystemConfig struct.
     * @param LanguageCode LanguageCode, see set.h.
     */
    @:native("errorSystemSetLanguageCode")
    extern public static function errorSystemSetLanguageCode(c:Pointer<ErrorSystemConfig>, LanguageCode:UInt64):Void;

    /**
     * Sets the ErrorContext.
     *
     * Only available on [4.0.0+], on older versions this will return without setting the context.
     *
     * @param c ErrorSystemConfig struct.
     * @param ctx ErrorContext, NULL to clear it.
     */
    @:native("errorSystemSetContext")
    extern public static function errorSystemSetContext(c:Pointer<ErrorSystemConfig>, ctx:ConstPointer<ErrorContext>):Void;

    /**
     * Creates an ErrorApplicationConfig struct.
     *
     * Sets the following fields: jumpFlag=1, {strings}, and uses ::ErrorType_Application. The rest
     * are cleared.
     *
     * On pre-5.0.0 this will initialize languageCode by using: setInitialize(),
     * setMakeLanguageCode(SetLanguage_ENUS, ...), and setExit(). This is needed since an empty
     * languageCode wasn't supported until [5.0.0+] (which would also use SetLanguage_ENUS).
     *
     * With [10.0.0+] this must only be used when running under an Application, since otherwise the
     * applet will trigger a fatalerr.
     *
     * This applet creates an error report that is logged in the system. Proceed at your own risk!
     *
     * @param c ErrorApplicationConfig struct.
     * @param dialog_message UTF-8 dialog message.
     * @param fullscreen_message UTF-8 fullscreen message, displayed when the user clicks on
     * "Details". Optional, can be NULL (which disables displaying Details).
     *
     * @return ResultType
     */
    @:native("errorApplicationCreate")
    extern public static function errorApplicationCreate(c:Pointer<ErrorApplicationConfig>, dialog_message:ConstCharStar, fullscreen_message:ConstCharStar):ResultType;

    /**
     * Launches the applet with the specified config.
     *
     * @param c ErrorApplicationConfig struct.
     *
     * @return ResultType
     */
    @:native("errorApplicationShow")
    extern public static function errorApplicationShow(c:Pointer<ErrorApplicationConfig>):ResultType;

    /**
     * Sets the error code number.
     *
     * @param c ErrorApplicationConfig struct.
     * @param errorNumber Error code number. Raw decimal error number which is displayed in the
     * dialog.
     */
    @:native("errorApplicationSetNumber")
    extern public static function errorApplicationSetNumber(c:Pointer<ErrorApplicationConfig>, errorNumber:UInt32):Void;

    /**
     * Sets the LanguageCode.
     *
     * @param c ErrorApplicationConfig struct.
     * @param LanguageCode LanguageCode, see set.h.
     */
    @:native("errorApplicationSetLanguageCode")
    extern public static function errorApplicationSetLanguageCode(c:Pointer<ErrorApplicationConfig>, LanguageCode:UInt64):Void;

    /**
     * Creates an ErrorCode.
     *
     * @param low The module portion of the error, normally this should be set to module + 2000.
     * @param desc The error description.
     *
     * @see switchLib.applets.ErrorCode
     *
     * @return ErrorCode
     */
    @:native("errorCodeCreate")
    extern public static function errorCodeCreate(low:UInt32, desc:UInt32):ErrorCode;

    /**
     * Creates an ErrorCode with the input Result. Wrapper for errorCodeCreate.
     *
     * @param res Input Result.
     *
     * @see switchLib.applets.ErrorCode
     * @see switchLib.applets.Error.errorCodeCreate
     *
     * @return ErrorCode
     */
    @:native("errorCodeCreateResult")
    extern public static function errorCodeCreateResult(res:ResultType):ErrorCode;

    /**
     * Creates an invalid ErrorCode.
     *
     * @see switchLib.applets.ErrorCode
     *
     * @return ErrorCode
     */
    @:native("errorCodeCreateInvalid")
    extern public static function errorCodeCreateInvalid():ErrorCode;

    /**
     * Checks whether the input ErrorCode is valid.
     *
     * @param errorCode ErrorCode
     *
     * @see switchLib.applets.ErrorCode
     *
     * @return Bool
     */
    @:native("errorCodeIsValid")
    extern public static function errorCodeIsValid(errorCode:ErrorCode):Bool;
}
