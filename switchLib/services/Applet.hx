// applet.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Acc;
import switchLib.sf.Service;
import switchLib.kernel.Event;
import switchLib.kernel.Tmem;
import switchLib.services.Pm;
import switchLib.services.Apm;
import switchLib.services.Set;
import switchLib.services.Caps;
import switchLib.Types;
import switchLib.services.Pdm;
import switchLib.Nacp;
import switchLib.services.Ncm;

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Applet {
    /**
     * Initialize applet, called automatically during app startup.
     *
     * @return ResultType
     */
    @:native("appletInitialize")
    extern public static function appletInitialize():ResultType;

    /**
     * Exit applet, called automatically during app exit.
     */
    @:native("appletExit")
    extern public static function appletExit():Void;

    /**
     * Gets the Service object for the actual "appletOE"/"appletAE" service session.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_Proxy")
    extern public static function appletGetServiceSession_Proxy():Pointer<Service>;

    /**
     * Gets the Service object for IAppletCommonFunctions. Only initialized with
     * AppletType_SystemApplet, AppletType_LibraryApplet, or AppletType_OverlayApplet, on [7.0.0+].
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_AppletCommonFunctions")
    extern public static function appletGetServiceSession_AppletCommonFunctions():Pointer<Service>;

    /**
     * Gets the Service object for I*Functions, specific to each AppletType (IApplicationFunctions
     * for AppletType_*Application). Not initialized with AppletType_LibraryApplet pre-15.0.0. On
     * [15.0.0+] with AppletType_LibraryApplet this returns the object for IHomeMenuFunctions.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_Functions")
    extern public static function appletGetServiceSession_Functions():Pointer<Service>;

    /**
     * Gets the Service object for IGlobalStateController. Only initialized with
     * AppletType_SystemApplet, or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_GlobalStateController")
    extern public static function appletGetServiceSession_GlobalStateController():Pointer<Service>;

    /**
     * Gets the Service object for IApplicationCreator. Only initialized with
     * AppletType_SystemApplet.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_ApplicationCreator")
    extern public static function appletGetServiceSession_ApplicationCreator():Pointer<Service>;

    /**
     * Gets the Service object for ILibraryAppletSelfAccessor. Only initialized with
     * AppletType_LibraryApplet.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_LibraryAppletSelfAccessor")
    extern public static function appletGetServiceSession_LibraryAppletSelfAccessor():Pointer<Service>;

    /**
     * Gets the Service object for IProcessWindingController. Only initialized with
     * AppletType_LibraryApplet.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_ProcessWindingController")
    extern public static function appletGetServiceSession_ProcessWindingController():Pointer<Service>;

    /**
     * Gets the Service object for ILibraryAppletCreator.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_LibraryAppletCreator")
    extern public static function appletGetServiceSession_LibraryAppletCreator():Pointer<Service>;

    /**
     * Gets the Service object for ICommonStateGetter.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_CommonStateGetter")
    extern public static function appletGetServiceSession_CommonStateGetter():Pointer<Service>;

    /**
     * Gets the Service object for ISelfController.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_SelfController")
    extern public static function appletGetServiceSession_SelfController():Pointer<Service>;

    /**
     * Gets the Service object for IWindowController.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_WindowController")
    extern public static function appletGetServiceSession_WindowController():Pointer<Service>;

    /**
     * Gets the Service object for IAudioController.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_AudioController")
    extern public static function appletGetServiceSession_AudioController():Pointer<Service>;

    /**
     * Gets the Service object for IDisplayController.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_DisplayController")
    extern public static function appletGetServiceSession_DisplayController():Pointer<Service>;

    /**
     * Gets the Service object for IDebugFunctions.
     *
     * @return Pointer<Service>
     */
    @:native("appletGetServiceSession_DebugFunctions")
    extern public static function appletGetServiceSession_DebugFunctions():Pointer<Service>;

    /**
     * Get the cached AppletResourceUserId.
     *
     * @return UInt64
     */
    @:native("appletGetAppletResourceUserId")
    extern public static function appletGetAppletResourceUserId():UInt64;

    /**
     * Get the AppletType.
     *
     * @see switchLib.services.AppletType
     *
     * @return Int
     */
    @:native("appletGetAppletType")
    extern public static function appletGetAppletType():Int;

    /**
     * Sets the state field for AppletThemeColorType.
     *
     * @param theme
     *
     * @see switchLib.services.AppletThemeColorType
     */
    @:native("appletSetThemeColorType")
    extern public static function appletSetThemeColorType(theme:AppletThemeColorType):Void;

    /**
     * Gets the state field for AppletThemeColorType. Used internally by libappletArgsCreate.
     *
     * @see switchLib.services.AppletThemeColorType
     * @see switchLib.applets.LibApplet.libappletArgsCreate
     *
     * @return AppletThemeColorType
     */
    @:native("appletGetThemeColorType")
    extern public static function appletGetThemeColorType():AppletThemeColorType;

    /**
     * Gets the CradleStatus.
     *
     * @param status Output Dock status.
     *
     * @return ResultType
     */
    @:native("appletGetCradleStatus")
    extern public static function appletGetCradleStatus(status:Pointer<UInt8>):ResultType;

    /**
     * Gets the BootMode which originated from pmbmGetBootMode.
     *
     * @param mode PmBootMode
     *
     * @see switchLib.services.Pm.pmbmGetBootMode
     * @see switchLib.services.PmBootMode
     *
     * @return ResultType
     */
    @:native("appletGetBootMode")
    extern public static function appletGetBootMode(mode:Pointer<PmBootMode>):ResultType;

    /**
     * Request to AcquireSleepLock.
     *
     * On success, this then uses cmd GetAcquiredSleepLockEvent and waits on that event.
     *
     * @return ResultType
     */
    @:native("appletRequestToAcquireSleepLock")
    extern public static function appletRequestToAcquireSleepLock():ResultType;

    /**
     * Release the SleepLock.
     *
     * @return ResultType
     */
    @:native("appletReleaseSleepLock")
    extern public static function appletReleaseSleepLock():ResultType;

    /**
     * Release the SleepLock transiently.
     *
     * On success, this then uses cmd GetAcquiredSleepLockEvent and waits on that event.
     *
     * @return ResultType
     */
    @:native("appletReleaseSleepLockTransiently")
    extern public static function appletReleaseSleepLockTransiently():ResultType;

    /**
     * GetWakeupCount
     *
     * Only available with [11.0.0+].
     *
     * @param out Output value.
     *
     * @return ResultType
     */
    @:native("appletGetWakeupCount")
    extern public static function appletGetWakeupCount(out:Pointer<UInt64>):ResultType;

    /**
     * Pushes a storage to the general channel. Used for sending requests to SystemApplet.
     *
     * This is not usable under an Application, however it is usable under a LibraryApplet.
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletPushToGeneralChannel")
    extern public static function appletPushToGeneralChannel(s:Pointer<AppletStorage>):ResultType;

    /**
     * Gets a AppletLockAccessor for HomeButtonReader.
     *
     * Similar to using appletGetReaderLockAccessorEx with inval=0.
     *
     * @param a LockAccessor object.
     *
     * @see switchLib.services.AppletLockAccessor
     * @see switchLib.services.Applet.appletGetReaderLockAccessorEx
     *
     * @return ResultType
     */
    @:native("appletGetHomeButtonReaderLockAccessor")
    extern public static function appletGetHomeButtonReaderLockAccessor(a:Pointer<AppletLockAccessor>):ResultType;

    /**
     * Gets a Reader AppletLockAccessor.
     *
     * Only available with [2.0.0+].
     *
     * @param a LockAccessor object.
     * @param inval Input value, must be 0-3. 0 = HomeButton.
     *
     * @see switchLib.services.AppletLockAccessor
     *
     * @return ResultType
     */
    @:native("appletGetReaderLockAccessorEx")
    extern public static function appletGetReaderLockAccessorEx(a:Pointer<AppletLockAccessor>, inval:UInt32):ResultType;

    /**
     * Gets a Writer AppletLockAccessor.
     *
     * Only available with [7.0.0+]. On older sysvers, this is only available with
     * AppletType_SystemApplet on [2.0.0+].
     *
     * @param a LockAccessor object.
     * @param inval Input value, must be 0-3. 0 = HomeButton.
     *
     * @see switchLib.services.AppletLockAccessor
     *
     * @return ResultType
     */
    @:native("appletGetWriterLockAccessorEx")
    extern public static function appletGetWriterLockAccessorEx(a:Pointer<AppletLockAccessor>, inval:UInt32):ResultType;

    /**
     * Gets the Dock firmware version.
     *
     * Only available with [2.0.0+].
     *
     * @param out0 First output value.
     * @param out1 Second output value.
     * @param out2 Third output value.
     * @param out3 Fourth output value.
     *
     * @return ResultType
     */
    @:native("appletGetCradleFwVersion")
    extern public static function appletGetCradleFwVersion(out0:Pointer<UInt32>, out1:Pointer<UInt32>, out2:Pointer<UInt32>, out3:Pointer<UInt32>):ResultType;

    /**
     * Gets whether VrMode is enabled.
     *
     * Only available with [3.0.0+].
     *
     * @param out Output flag
     *
     * @return ResultType
     */
    @:native("appletIsVrModeEnabled")
    extern public static function appletIsVrModeEnabled(out:Pointer<Bool>):ResultType;

    /**
     * Sets whether VrMode is enabled.
     *
     * This is only fully usable system-side with [6.0.0+].
     *
     * For checking Parental Controls, see pctlIsStereoVisionPermitted.
     *
     * On pre-7.0.0 this uses cmd SetVrModeEnabled internally, while on [7.0.0+] this uses cmds
     * BeginVrModeEx/EndVrModeEx.
     *
     * @param flag Flag
     *
     * @see switchLib.services.Pctl.pctlIsStereoVisionPermitted
     *
     * @return ResultType
     */
    @:native("appletSetVrModeEnabled")
    extern public static function appletSetVrModeEnabled(flag:Bool):ResultType;

    /**
     * Sets whether the LCD screen backlight is turned off.
     *
     * Only available with [4.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletSetLcdBacklightOffEnabled")
    extern public static function appletSetLcdBacklightOffEnabled(flag:Bool):ResultType;

    /**
     * Gets the ControllerFirmwareUpdateSection flag.
     *
     * Only available with [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletIsInControllerFirmwareUpdateSection")
    extern public static function appletIsInControllerFirmwareUpdateSection(out:Pointer<Bool>):ResultType;

    /**
     * SetVrPositionForDebug
     *
     * The cached value loaded from setsysGetDebugModeFlag must be 1, otherwise an error is
     * returned.
     *
     * Only available with [11.0.0+].
     *
     * @param x X, must not be negative. x+width must be <=1280.
     * @param y Y, must not be negative. y+height must be <=720.
     * @param width Width, must be 1-1280.
     * @param height Height, must be 1-720.
     *
     * @see switchLib.services.Set.setsysGetDebugModeFlag
     *
     * @return ResultType
     */
    @:native("appletSetVrPositionForDebug")
    extern public static function appletSetVrPositionForDebug(x:Int32, y:Int32, width:Int32, height:Int32):ResultType;

    /**
     * Gets the DefaultDisplayResolution.
     *
     * Only available with [3.0.0+].
     *
     * @param width Output width.
     * @param height Output height.
     *
     * @return ResultType
     */
    @:native("appletGetDefaultDisplayResolution")
    extern public static function appletGetDefaultDisplayResolution(width:Pointer<Int32>, height:Pointer<Int32>):ResultType;

    /**
     * Gets an Event which is signaled when the output from appletGetDefaultDisplayResolution
     * changes.
     *
     * Only available with [3.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @see switchLib.services.Applet.appletGetDefaultDisplayResolution
     *
     * @return ResultType
     */
    @:native("appletGetDefaultDisplayResolutionChangeEvent")
    extern public static function appletGetDefaultDisplayResolutionChangeEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Gets the HdcpAuthenticationState.
     *
     * Only available with [4.0.0+].
     *
     * @param state Output state.
     *
     * @return ResultType
     */
    @:native("appletGetHdcpAuthenticationState")
    extern public static function appletGetHdcpAuthenticationState(state:Pointer<Int32>):ResultType;

    /**
     * Gets an Event which is signaled when the output from appletGetHdcpAuthenticationState
     * changes.
     *
     * Only available with [4.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @see switchLib.services.Applet.appletGetHdcpAuthenticationState
     *
     * @return ResultType
     */
    @:native("appletGetHdcpAuthenticationStateChangeEvent")
    extern public static function appletGetHdcpAuthenticationStateChangeEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Sets the AppletTvPowerStateMatchingMode.
     *
     * Only available with [5.0.0+].
     *
     * @param mode AppletTvPowerStateMatchingMode
     *
     * @see switchLib.services.AppletTvPowerStateMatchingMode
     *
     * @return ResultType
     */
    @:native("appletSetTvPowerStateMatchingMode")
    extern public static function appletSetTvPowerStateMatchingMode(mode:AppletTvPowerStateMatchingMode):ResultType;

    /**
     * Gets the ApplicationId for the specified ContentActionName string.
     *
     * Only available when the current applet is an AppletType_SystemApplication on [5.1.0+].
     *
     * @param application_id ApplicationId.
     * @param name ContentActionName string.
     *
     * @return ResultType
     */
    @:native("appletGetApplicationIdByContentActionName")
    extern public static function appletGetApplicationIdByContentActionName(application_id:Pointer<UInt64>, name:ConstCharStar):ResultType;

    /**
     * Sets the ApmCpuBoostMode.
     *
     * Only available with [7.0.0+] (not fully usable system-side with 6.x).
     *
     * @param mode ApmCpuBoostMode.
     *
     * @see switchLib.services.ApmCpuBoostMode
     *
     * @return ResultType
     */
    @:native("appletSetCpuBoostMode")
    extern public static function appletSetCpuBoostMode(mode:Int):ResultType;

    /**
     * CancelCpuBoostMode
     *
     * Only available with [10.0.0+].
     *
     * @return ResultType
     */
    @:native("appletCancelCpuBoostMode")
    extern public static function appletCancelCpuBoostMode():ResultType;

    /**
     * GetBuiltInDisplayType
     *
     * Only available with [11.0.0+].
     *
     * @param out Output value.
     *
     * @return ResultType
     */
    @:native("appletGetBuiltInDisplayType")
    extern public static function appletGetBuiltInDisplayType(out:Pointer<Int32>):ResultType;

    /**
     * Perform SystemButtonPressing with the specified AppletSystemButtonType. Internally this cmd
     * checks a state field, verifies that the type is allowed, then runs the same func as
     * appletPerformSystemButtonPressing internally.
     *
     * Only available with [6.0.0+].
     *
     * @param type AppletSystemButtonType
     *
     * @see switchLib.services.AppletSystemButtonType
     * @see switchLib.services.Applet.appletPerformSystemButtonPressing
     *
     * @return ResultType
     */
    @:native("appletPerformSystemButtonPressingIfInFocus")
    extern public static function appletPerformSystemButtonPressingIfInFocus(type:AppletSystemButtonType):ResultType;

    /**
     * Sets whether PerformanceConfigurationChangedNotification is enabled.
     *
     * Only available with [7.0.0+].
     *
     * @param flag Whether to enable the notification.
     *
     * @return ResultType
     */
    @:native("appletSetPerformanceConfigurationChangedNotification")
    extern public static function appletSetPerformanceConfigurationChangedNotification(flag:Bool):ResultType;

    /**
     * Gets the current PerformanceConfiguration.
     *
     * Only available with [7.0.0+].
     *
     * @param PerformanceConfiguration Output PerformanceConfiguration.
     *
     * @return ResultType
     */
    @:native("appletGetCurrentPerformanceConfiguration")
    extern public static function appletGetCurrentPerformanceConfiguration(PerformanceConfiguration:Pointer<UInt32>):ResultType;

    /**
     * Gets the OperationModeSystemInfo.
     *
     * Only available with [7.0.0+].
     *
     * @param info Output info.
     *
     * @return ResultType
     */
    @:native("appletGetOperationModeSystemInfo")
    extern public static function appletGetOperationModeSystemInfo(info:Pointer<UInt32>):ResultType;

    /**
     * This uses setsysGetPlatformRegion internally.
     *
     * Only available with [9.0.0+].
     *
     * @param out SetSysPlatformRegion
     *
     * @see switchLib.services.Set.setsysGetPlatformRegion
     * @see switchLib.services.SetSysPlatformRegion
     *
     * @return ResultType
     */
    @:native("appletGetSettingsPlatformRegion")
    extern public static function appletGetSettingsPlatformRegion(out:Pointer<SetSysPlatformRegion>):ResultType;

    /**
     * ActivateMigrationService
     *
     * Only available with [10.0.0+].
     *
     * @return ResultType
     */
    @:native("appletActivateMigrationService")
    extern public static function appletActivateMigrationService():ResultType;

    /**
     * DeactivateMigrationService
     *
     * Only available with [10.0.0+].
     *
     * @return ResultType
     */
    @:native("appletDeactivateMigrationService")
    extern public static function appletDeactivateMigrationService():ResultType;

    /**
     * DisableSleepTillShutdown
     *
     * Only available with [11.0.0+].
     *
     * @return ResultType
     */
    @:native("appletDisableSleepTillShutdown")
    extern public static function appletDisableSleepTillShutdown():ResultType;

    /**
     * SuppressDisablingSleepTemporarily
     *
     * Only available with [11.0.0+].
     *
     * @param val Nanoseconds value.
     *
     * @return ResultType
     */
    @:native("appletSuppressDisablingSleepTemporarily")
    extern public static function appletSuppressDisablingSleepTemporarily(val:UInt64):ResultType;

    /**
     * SetRequestExitToLibraryAppletAtExecuteNextProgramEnabled
     *
     * Only available with [11.0.0+].
     *
     * @return ResultType
     */
    @:native("appletSetRequestExitToLibraryAppletAtExecuteNextProgramEnabled")
    extern public static function appletSetRequestExitToLibraryAppletAtExecuteNextProgramEnabled():ResultType;

    /**
     * Delay exiting until appletUnlockExit is called, with a 15 second timeout once exit is
     * requested.
     *
     * When exit is requested appletMainLoop will return false, hence any main-loop using
     * appletMainLoop will exit. This allows the app to handle cleanup post-main-loop instead of
     * being force-terminated.
     *
     * If the above timeout occurs after exit was requested where appletUnlockExit was not called,
     * the process will be forced-terminated.
     *
     * appletUnlockExit must be used before main() returns.
     *
     * @see switchLib.services.Applet.appletUnlockExit
     * @see switchLib.services.Applet.appletMainLoop
     *
     * @return ResultType
     */
    @:native("appletLockExit")
    extern public static function appletLockExit():ResultType;

    /**
     * Unlocks exiting, see appletLockExit.
     *
     * @see switchLib.services.Applet.appletLockExit
     *
     * @return ResultType
     */
    @:native("appletUnlockExit")
    extern public static function appletUnlockExit():ResultType;

    /**
     * Enter FatalSection.
     *
     * @return ResultType
     */
    @:native("appletEnterFatalSection")
    extern public static function appletEnterFatalSection():ResultType;

    /**
     * Leave FatalSection.
     *
     * @return ResultType
     */
    @:native("appletLeaveFatalSection")
    extern public static function appletLeaveFatalSection():ResultType;

    /**
     * Controls whether screenshot-capture is allowed.
     *
     * @param permission AppletScreenShotPermission
     *
     * @see switchLib.services.AppletScreenShotPermission
     *
     * @return ResultType
     */
    @:native("appletSetScreenShotPermission")
    extern public static function appletSetScreenShotPermission(permission:AppletScreenShotPermission):ResultType;

    /**
     * Sets whether ::AppletMessage_Resume is enabled.
     *
     * @param flag Whether to enable the notification.
     *
     * @return ResultType
     */
    @:native("appletSetRestartMessageEnabled")
    extern public static function appletSetRestartMessageEnabled(flag:Bool):ResultType;

    /**
     * Sets the AppletIdentityInfo for screenshots.
     *
     * @param info AppletIdentityInfo
     *
     * @see switchLib.services.AppletIdentityInfo
     *
     * @return ResultType
     */
    @:native("appletSetScreenShotAppletIdentityInfo")
    extern public static function appletSetScreenShotAppletIdentityInfo(info:Pointer<AppletIdentityInfo>):ResultType;

    /**
     * Sets ControllerFirmwareUpdateSection.
     *
     * Only available with [3.0.0+].
     *
     * This throws error 0x40280 when the internal state flag already matches the input value.
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletSetControllerFirmwareUpdateSection")
    extern public static function appletSetControllerFirmwareUpdateSection(flag:Bool):ResultType;

    /**
     * Sets whether ::AppletMessage_CaptureButtonShortPressed is enabled.
     *
     * Only available with [3.0.0+].
     *
     * When enabled with a non-Overlay applet, Overlay applet will not be notified of capture button
     * short-presses for screenshots.
     *
     * @param flag Whether to enable the notification.
     *
     * @return ResultType
     */
    @:native("appletSetRequiresCaptureButtonShortPressedMessage")
    extern public static function appletSetRequiresCaptureButtonShortPressedMessage(flag:Bool):ResultType;

    /**
     * Sets the Album screenshot ImageOrientation.
     *
     * Only available with [3.0.0+].
     *
     * @param orientation AlbumImageOrientation
     *
     * @see switchLib.services.AlbumImageOrientation
     *
     * @return ResultType
     */
    @:native("appletSetAlbumImageOrientation")
    extern public static function appletSetAlbumImageOrientation(orientation:Int):ResultType;

    /**
     * Sets the DesirableKeyboardLayout.
     *
     * Only available with [4.0.0+].
     *
     * @param layout Input SetKeyboardLayout.
     *
     * @see switchLib.services.SetKeyboardLayout
     *
     * @return ResultType
     */
    @:native("appletSetDesirableKeyboardLayout")
    extern public static function appletSetDesirableKeyboardLayout(layout:Int):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("appletCreateManagedDisplayLayer")
    extern public static function appletCreateManagedDisplayLayer(out:Pointer<UInt64>):ResultType;

    /**
     * Checks whether SystemBufferSharing is enabled, throwing an error otherwise.
     *
     * Only available with [4.0.0+]. Not usable with AppletType_*Application.
     *
     * @return ResultType
     */
    @:native("appletIsSystemBufferSharingEnabled")
    extern public static function appletIsSystemBufferSharingEnabled():ResultType;

    /**
     * CreateManagedDisplaySeparableLayer
     *
     * Only available with [10.0.0+].
     *
     * @param display_layer Output display_layer.
     * @param recording_layer Output recording_layer.
     *
     * @return ResultType
     */
    @:native("appletCreateManagedDisplaySeparableLayer")
    extern public static function appletCreateManagedDisplaySeparableLayer(display_layer:Pointer<UInt64>, recording_layer:Pointer<UInt64>):ResultType;

    /**
     * SetManagedDisplayLayerSeparationMode
     *
     * Only available with [10.0.0+].
     *
     * @param mode Mode. Must be 0-1.
     *
     * @return ResultType
     */
    @:native("appletSetManagedDisplayLayerSeparationMode")
    extern public static function appletSetManagedDisplayLayerSeparationMode(mode:UInt32):ResultType;

    /**
     * Approve the display requested by ::AppletMessage_RequestToDisplay, see also
     * appletSetHandlesRequestToDisplay.
     *
     * @see switchLib.services.Applet.appletSetHandlesRequestToDisplay
     *
     * @return ResultType
     */
    @:native("appletApproveToDisplay")
    extern public static function appletApproveToDisplay():ResultType;

    /**
     * OverrideAutoSleepTimeAndDimmingTime
     *
     * @param inval0 Unknown input value.
     * @param inval1 Unknown input value.
     * @param inval2 Unknown input value.
     * @param inval3 Unknown input value.
     *
     * @return ResultType
     */
    @:native("appletOverrideAutoSleepTimeAndDimmingTime")
    extern public static function appletOverrideAutoSleepTimeAndDimmingTime(inval0:Int32, inval1:Int32, inval2:Int32, inval3:Int32):ResultType;

    /**
     * Sets the IdleTimeDetectionExtension.
     *
     * @param ext AppletIdleTimeDetectionExtension Must be 0-2: 0 = disabled, 1 = Extended, and 2 =
     * ExtendedUnsafe.
     *
     * @see switchLib.services.AppletIdleTimeDetectionExtension
     *
     * @return ResultType
     */
    @:native("appletSetIdleTimeDetectionExtension")
    extern public static function appletSetIdleTimeDetectionExtension(ext:AppletIdleTimeDetectionExtension):ResultType;

    /**
     * Gets the value set by appletSetIdleTimeDetectionExtension.
     *
     * @param ext AppletIdleTimeDetectionExtension
     *
     * @see switchLib.services.Applet.appletSetIdleTimeDetectionExtension
     * @see switchLib.services.AppletIdleTimeDetectionExtension
     *
     * @return ResultType
     */
    @:native("appletGetIdleTimeDetectionExtension")
    extern public static function appletGetIdleTimeDetectionExtension(ext:Pointer<AppletIdleTimeDetectionExtension>):ResultType;

    /**
     * Sets the InputDetectionSourceSet.
     *
     * @param val Input value.
     *
     * @return ResultType
     */
    @:native("appletSetInputDetectionSourceSet")
    extern public static function appletSetInputDetectionSourceSet(val:UInt32):ResultType;

    /**
     * Reports that the user is active, for idle detection (screen dimming / auto-sleep). This is
     * equivalent to when the user uses HID input.
     *
     * Only available with [2.0.0+].
     *
     * @return ResultType
     */
    @:native("appletReportUserIsActive")
    extern public static function appletReportUserIsActive():ResultType;

    /**
     * Gets the current Illuminance from the light sensor.
     *
     * Only available with [3.0.0+].
     *
     * @param fLux Output fLux
     *
     * @return ResultType
     */
    @:native("appletGetCurrentIlluminance")
    extern public static function appletGetCurrentIlluminance(fLux:Pointer<Float>):ResultType;

    /**
     * Gets whether Illuminance is available.
     *
     * Only available with [3.0.0+].
     *
     * @param out Output flag
     *
     * @return ResultType
     */
    @:native("appletIsIlluminanceAvailable")
    extern public static function appletIsIlluminanceAvailable(out:Pointer<Bool>):ResultType;

    /**
     * Sets AutoSleepDisabled.
     *
     * Only available with [5.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletSetAutoSleepDisabled")
    extern public static function appletSetAutoSleepDisabled(flag:Bool):ResultType;

    /**
     * Gets AutoSleepDisabled.
     *
     * Only available with [5.0.0+].
     *
     * @param out Output flag
     *
     * @return ResultType
     */
    @:native("appletIsAutoSleepDisabled")
    extern public static function appletIsAutoSleepDisabled(out:Pointer<Bool>):ResultType;

    /**
     * Gets the current Illuminance from the light sensor. Same as appletGetCurrentIlluminance
     * except for the additional param.
     *
     * Only available with [5.0.0+].
     *
     * @param bOverLimit Output bOverLimit
     * @param fLux Output fLux
     *
     * @see switchLib.services.Applet.appletGetCurrentIlluminance
     *
     * @return ResultType
     */
    @:native("appletGetCurrentIlluminanceEx")
    extern public static function appletGetCurrentIlluminanceEx(bOverLimit:Pointer<Bool>, fLux:Pointer<Float>):ResultType;

    /**
     * Sets the AppletInputDetectionPolicy.
     *
     * Only available with [9.0.0+].
     *
     * @param policy AppletInputDetectionPolicy
     *
     * @see switchLib.services.AppletInputDetectionPolicy
     *
     * @return ResultType
     */
    @:native("appletSetInputDetectionPolicy")
    extern public static function appletSetInputDetectionPolicy(policy:AppletInputDetectionPolicy):ResultType;

    /**
     * Sets the WirelessPriorityMode.
     *
     * Only available with [4.0.0+].
     *
     * @param mode AppletWirelessPriorityMode
     *
     * @see switchLib.services.AppletWirelessPriorityMode
     *
     * @return ResultType
     */
    @:native("appletSetWirelessPriorityMode")
    extern public static function appletSetWirelessPriorityMode(mode:AppletWirelessPriorityMode):ResultType;

    /**
     * Gets the total time in nanoseconds that the current process was actively running (not
     * suspended), relative to when appletInitialize was last used.
     *
     * Only available with [6.0.0+].
     *
     * @param activeTime Output nanoseconds value.
     *
     * @see switchLib.services.Applet.appletInitialize
     *
     * @return ResultType
     */
    @:native("appletGetProgramTotalActiveTime")
    extern public static function appletGetProgramTotalActiveTime(activeTime:Pointer<UInt64>):ResultType;

    /**
     * Sets whether ::AppletMessage_AlbumScreenShotTaken is enabled.
     *
     * Only available with [7.0.0+].
     *
     * @param flag Whether to enable the notification.
     *
     * @return ResultType
     */
    @:native("appletSetAlbumImageTakenNotificationEnabled")
    extern public static function appletSetAlbumImageTakenNotificationEnabled(flag:Bool):ResultType;

    /**
     * Sets the Application AlbumUserData.
     *
     * Only available with [8.0.0+].
     *
     * @param buffer Buffer containing arbitrary UserData.
     * @param size Buffer size, must be <=0x400.
     *
     * @return ResultType
     */
    @:native("appletSetApplicationAlbumUserData")
    extern public static function appletSetApplicationAlbumUserData(buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * SaveCurrentScreenshot
     *
     * Only available with [11.0.0+].
     *
     * @param option AlbumReportOption
     *
     * @see switchLib.services.AlbumReportOption
     *
     * @return ResultType
     */
    @:native("appletSaveCurrentScreenshot")
    extern public static function appletSaveCurrentScreenshot(option:Int):ResultType;

    /**
     * Gets the AppletResourceUserId of the CallerApplet.
     *
     * Only available with [6.0.0+].
     *
     * @param out AppletResourceUserId
     *
     * @return ResultType
     */
    @:native("appletGetAppletResourceUserIdOfCallerApplet")
    extern public static function appletGetAppletResourceUserIdOfCallerApplet(out:Pointer<UInt64>):ResultType;

    /**
     * Sets the current applet WindowVisibility.
     *
     * Only available with [7.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletSetAppletWindowVisibility")
    extern public static function appletSetAppletWindowVisibility(flag:Bool):ResultType;

    /**
     * Sets the AppletGpuTimeSlice.
     *
     * Only available with [7.0.0+].
     *
     * @param val Input value, must not be negative.
     *
     * @return ResultType
     */
    @:native("appletSetAppletGpuTimeSlice")
    extern public static function appletSetAppletGpuTimeSlice(val:Int64):ResultType;

    /**
     * Sets the ExpectedMasterVolume for MainApplet and LibraryApplet.
     *
     * Used by some official apps before/after launching LibraryApplets. Prior to changing the
     * volume, the official app uses appletGetExpectedMasterVolume, with the output being used to
     * restore the volume after LibraryApplet handling.
     *
     * @param mainAppletVolume MainApplet ExpectedMasterVolume.
     * @param libraryAppletVolume LibraryApplet ExpectedMasterVolume.
     *
     * @see switchLib.services.Applet.appletGetExpectedMasterVolume
     *
     * @return ResultType
     */
    @:native("appletSetExpectedMasterVolume")
    extern public static function appletSetExpectedMasterVolume(mainAppletVolume:Float, libraryAppletVolume:Float):ResultType;

    /**
     * Gets the ExpectedMasterVolume for MainApplet and LibraryApplet.
     *
     * See also appletSetExpectedMasterVolume.
     *
     * @param mainAppletVolume MainApplet ExpectedMasterVolume. Optional, can be NULL. Used with cmd
     * GetMainAppletExpectedMasterVolume when not NULL.
     * @param libraryAppletVolume LibraryApplet ExpectedMasterVolume. Optional, can be NULL. Used
     * with cmd GetLibraryAppletExpectedMasterVolume when not NULL.
     *
     * @see switchLib.services.Applet.appletSetExpectedMasterVolume
     *
     * @return ResultType
     */
    @:native("appletGetExpectedMasterVolume")
    extern public static function appletGetExpectedMasterVolume(mainAppletVolume:Pointer<Float>, libraryAppletVolume:Pointer<Float>):ResultType;

    /**
     * Change the MainApplet MasterVolume.
     *
     * @param volume MainApplet MasterVolume.
     * @param unk Unknown.
     *
     * @return ResultType
     */
    @:native("appletChangeMainAppletMasterVolume")
    extern public static function appletChangeMainAppletMasterVolume(volume:Float, unk:UInt64):ResultType;

    /**
     * Sets the TransparentVolumeRate.
     *
     * @param val Input value.
     *
     * @return ResultType
     */
    @:native("appletSetTransparentVolumeRate")
    extern public static function appletSetTransparentVolumeRate(val:Float):ResultType;

    /**
     * Update the LastForeground CaptureImage.
     *
     * @return ResultType
     */
    @:native("appletUpdateLastForegroundCaptureImage")
    extern public static function appletUpdateLastForegroundCaptureImage():ResultType;

    /**
     * Update the CallerApplet CaptureImage.
     *
     * @return ResultType
     */
    @:native("appletUpdateCallerAppletCaptureImage")
    extern public static function appletUpdateCallerAppletCaptureImage():ResultType;

    /**
     * Gets the LastForeground CaptureImage.
     *
     * @param buffer Output buffer containing the 1280x720 RGBA8 image.
     * @param size Buffer size, must match 0x384000.
     * @param flag Output flag.
     *
     * @return ResultType
     */
    @:native("appletGetLastForegroundCaptureImageEx")
    extern public static function appletGetLastForegroundCaptureImageEx(buffer:Pointer<Void>, size:SizeT, flag:Pointer<Bool>):ResultType;

    /**
     * Gets the LastApplication CaptureImage.
     *
     * @param buffer Output buffer containing the 1280x720 RGBA8 image.
     * @param size Buffer size, must match 0x384000.
     * @param flag Output flag.
     *
     * @return ResultType
     */
    @:native("appletGetLastApplicationCaptureImageEx")
    extern public static function appletGetLastApplicationCaptureImageEx(buffer:Pointer<Void>, size:SizeT, flag:Pointer<Bool>):ResultType;

    /**
     * Gets the CallerApplet CaptureImage.
     *
     * @param buffer Output buffer containing the 1280x720 RGBA8 image.
     * @param size Buffer size, must match 0x384000.
     * @param flag Output flag.
     *
     * @return ResultType
     */
    @:native("appletGetCallerAppletCaptureImageEx")
    extern public static function appletGetCallerAppletCaptureImageEx(buffer:Pointer<Void>, size:SizeT, flag:Pointer<Bool>):ResultType;

    /**
     * Takes a screenshot of the current applet Layer into the specified CaptureSharedBuffer.
     *
     * Only available with [2.0.0+].
     *
     * @param flag Flag.
     * @param captureBuf AppletCaptureSharedBuffer
     *
     * @see switchLib.services.AppletCaptureSharedBuffer
     *
     * @return ResultType
     */
    @:native("appletTakeScreenShotOfOwnLayer")
    extern public static function appletTakeScreenShotOfOwnLayer(flag:Bool, captureBuf:AppletCaptureSharedBuffer):ResultType;

    /**
     * Copies image data from a CaptureSharedBuffer to another CaptureSharedBuffer.
     *
     * Only available with [5.0.0+].
     *
     * @param dstCaptureBuf Destination AppletCaptureSharedBuffer.
     * @param srcCaptureBuf Source AppletCaptureSharedBuffer.
     *
     * @see switchLib.services.AppletCaptureSharedBuffer
     *
     * @return ResultType
     */
    @:native("appletCopyBetweenCaptureBuffers")
    extern public static function appletCopyBetweenCaptureBuffers(dstCaptureBuf:AppletCaptureSharedBuffer, srcCaptureBuf:AppletCaptureSharedBuffer):ResultType;

    /**
     * Clear the input CaptureSharedBuffer with the specified color.
     *
     * Only available with [3.0.0+].
     *
     * @param flag Flag.
     * @param captureBuf AppletCaptureSharedBuffer
     * @param color RGBA8 color.
     *
     * @see switchLib.services.AppletCaptureSharedBuffer
     *
     * @return ResultType
     */
    @:native("appletClearCaptureBuffer")
    extern public static function appletClearCaptureBuffer(flag:Bool, captureBuf:AppletCaptureSharedBuffer, color:UInt32):ResultType;

    /**
     * Clear the AppletTransitionBuffer with the specified color.
     *
     * Only available with [3.0.0+].
     *
     * @param color RGBA8 color.
     *
     * @return ResultType
     */
    @:native("appletClearAppletTransitionBuffer")
    extern public static function appletClearAppletTransitionBuffer(color:UInt32):ResultType;

    /**
     * Acquire the LastApplication CaptureSharedBuffer.
     *
     * Only available with [4.0.0+].
     *
     * @param flag Output flag.
     * @param id Output ID.
     *
     * @return ResultType
     */
    @:native("appletAcquireLastApplicationCaptureSharedBuffer")
    extern public static function appletAcquireLastApplicationCaptureSharedBuffer(flag:Pointer<Bool>, id:Pointer<Int32>):ResultType;

    /**
     * Release the LastApplication CaptureSharedBuffer.
     *
     * Only available with [4.0.0+].
     *
     * @return ResultType
     */
    @:native("appletReleaseLastApplicationCaptureSharedBuffer")
    extern public static function appletReleaseLastApplicationCaptureSharedBuffer():ResultType;

    /**
     * Acquire the LastForeground CaptureSharedBuffer.
     *
     * Only available with [4.0.0+].
     *
     * @param flag Output flag.
     * @param id Output ID.
     *
     * @return ResultType
     */
    @:native("appletAcquireLastForegroundCaptureSharedBuffer")
    extern public static function appletAcquireLastForegroundCaptureSharedBuffer(flag:Pointer<Bool>, id:Pointer<Int32>):ResultType;

    /**
     * Release the LastForeground CaptureSharedBuffer.
     *
     * Only available with [4.0.0+].
     *
     * @return ResultType
     */
    @:native("appletReleaseLastForegroundCaptureSharedBuffer")
    extern public static function appletReleaseLastForegroundCaptureSharedBuffer():ResultType;

    /**
     * Acquire the CallerApplet CaptureSharedBuffer.
     *
     * Only available with [4.0.0+].
     *
     * @param flag Output flag.
     * @param id Output ID.
     *
     * @return ResultType
     */
    @:native("appletAcquireCallerAppletCaptureSharedBuffer")
    extern public static function appletAcquireCallerAppletCaptureSharedBuffer(flag:Pointer<Bool>, id:Pointer<Int32>):ResultType;

    /**
     * Release the CallerApplet CaptureSharedBuffer.
     *
     * Only available with [4.0.0+].
     *
     * @return ResultType
     */
    @:native("appletReleaseCallerAppletCaptureSharedBuffer")
    extern public static function appletReleaseCallerAppletCaptureSharedBuffer():ResultType;

    /**
     * Takes a screenshot of the current applet Layer into the specified CaptureSharedBuffer. Same
     * as appletTakeScreenShotOfOwnLayer except for the additional immediately param.
     *
     * Only available with [6.0.0+].
     *
     * @param flag0 Flag0.
     * @param immediately Whether the screenshot should be taken immediately.
     * @param captureBuf AppletCaptureSharedBuffer
     *
     * @see switchLib.services.Applet.appletTakeScreenShotOfOwnLayer
     * @see switchLib.services.AppletCaptureSharedBuffer
     *
     * @return ResultType
     */
    @:native("appletTakeScreenShotOfOwnLayerEx")
    extern public static function appletTakeScreenShotOfOwnLayerEx(flag0:Bool, immediately:Bool, captureBuf:AppletCaptureSharedBuffer):ResultType;

    /**
     * Pushes a storage to the ContextStack. Normally this should only be used when
     * AppletInfo::caller_flag is true.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletPushContext")
    extern public static function appletPushContext(s:Pointer<AppletStorage>):ResultType;

    /**
     * Pops a storage from the ContextStack. Normally this should only be used when
     * AppletInfo::caller_flag is true.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * @param s Storage object.
     *
     * @return ResultType
     */
    @:native("appletPopContext")
    extern public static function appletPopContext(s:Pointer<AppletStorage>):ResultType;

    /**
     * Closes a LockAccessor.
     *
     * @param a LockAccessor object.
     */
    @:native("appletLockAccessorClose")
    extern public static function appletLockAccessorClose(a:Pointer<AppletLockAccessor>):Void;

    /**
     * TryLock a LockAccessor.
     *
     * @param a LockAccessor object.
     * @param flag Whether locking was successful, when false this indicates that this func should
     * be called again.
     *
     * @return ResultType
     */
    @:native("appletLockAccessorTryLock")
    extern public static function appletLockAccessorTryLock(a:Pointer<AppletLockAccessor>, flag:Pointer<Bool>):ResultType;

    /**
     * Lock a LockAccessor.
     *
     * Similar to appletLockAccessorTryLock, except this uses timeout UINT64_MAX with the eventWait
     * call, and this uses TryLock repeatedly until the output flag value is true.
     *
     * @param a LockAccessor object.
     *
     * @see switchLib.services.Applet.appletLockAccessorTryLock
     *
     * @return ResultType
     */
    @:native("appletLockAccessorLock")
    extern public static function appletLockAccessorLock(a:Pointer<AppletLockAccessor>):ResultType;

    /**
     * Unlock a LockAccessor.
     *
     * @param a LockAccessor object.
     *
     * @return ResultType
     */
    @:native("appletLockAccessorUnlock")
    extern public static function appletLockAccessorUnlock(a:Pointer<AppletLockAccessor>):ResultType;

    /**
     * Creates a LibraryApplet.
     *
     * @param h AppletHolder object.
     * @param id See AppletId.
     * @param mode See LibAppletMode.
     *
     * @see switchLib.services.AppletId
     * @see switchLib.services.LibAppletMode
     *
     * @return ResultType
     */
    @:native("appletCreateLibraryApplet")
    extern public static function appletCreateLibraryApplet(h:Pointer<AppletHolder>, id:AppletId, mode:LibAppletMode):ResultType;

    /**
     * Creates a LibraryApplet. This is for when a LibraryApplet creates itself.
     *
     * Identical to appletCreateLibraryApplet except this sets the creating_self flag to true.
     *
     * @param h AppletHolder object.
     * @param id See AppletId.
     * @param mode See LibAppletMode.
     *
     * @see switchLib.services.Applet.appletCreateLibraryApplet
     * @see switchLib.services.AppletId
     * @see switchLib.services.LibAppletMode
     *
     * @return ResultType
     */
    @:native("appletCreateLibraryAppletSelf")
    extern public static function appletCreateLibraryAppletSelf(h:Pointer<AppletHolder>, id:AppletId, mode:LibAppletMode):ResultType;

    /**
     * TerminateAllLibraryApplets which were created by the current applet.
     *
     * Normally LibraryApplet cleanup should be handled via AppletHolder.
     *
     * @see switchLib.services.AppletHolder
     *
     * @return ResultType
     */
    @:native("appletTerminateAllLibraryApplets")
    extern public static function appletTerminateAllLibraryApplets():ResultType;

    /**
     * AreAnyLibraryAppletsLeft which were created by the current applet.
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletAreAnyLibraryAppletsLeft")
    extern public static function appletAreAnyLibraryAppletsLeft(out:Pointer<Bool>):ResultType;

    /**
     * Closes an AppletHolder object.
     *
     * @param h
     */
    @:native("appletHolderClose")
    extern public static function appletHolderClose(h:Pointer<AppletHolder>):Void;

    /**
     * Returns whether the AppletHolder object was initialized.
     *
     * @param h
     *
     * @return Bool
     */
    @:native("appletHolderActive")
    extern public static function appletHolderActive(h:Pointer<AppletHolder>):Bool;

    /**
     * Starts the LibraryApplet.
     *
     * @param h AppletHolder object.
     *
     * @return ResultType
     */
    @:native("appletHolderStart")
    extern public static function appletHolderStart(h:Pointer<AppletHolder>):ResultType;

    /**
     * Jumps to the LibraryApplet, with the current-LibraryApplet being terminated. This will enter
     * an infinite-sleep-loop on success.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * @param h AppletHolder object.
     *
     * @return ResultType
     */
    @:native("appletHolderJump")
    extern public static function appletHolderJump(h:Pointer<AppletHolder>):ResultType;

    /**
     * Requests the LibraryApplet to exit. The command is only used if appletHolderCheckFinished
     * returns false.
     *
     * @param h AppletHolder object.
     *
     * @see switchLib.services.Applet.appletHolderCheckFinished
     *
     * @return ResultType
     */
    @:native("appletHolderRequestExit")
    extern public static function appletHolderRequestExit(h:Pointer<AppletHolder>):ResultType;

    /**
     * Terminate the LibraryApplet.
     *
     * @param h AppletHolder object.
     *
     * @return ResultType
     */
    @:native("appletHolderTerminate")
    extern public static function appletHolderTerminate(h:Pointer<AppletHolder>):ResultType;

    /**
     * Uses cmds GetAppletStateChangedEvent and RequestExit, then waits for the LibraryApplet to
     * exit with the specified timeout. If a timeout occurs, the Terminate cmd is used.
     *
     * @param h AppletHolder object.
     * @param timeout Timeout in nanoseconds. UINT64_MAX for no timeout.
     *
     * @return ResultType
     */
    @:native("appletHolderRequestExitOrTerminate")
    extern public static function appletHolderRequestExitOrTerminate(h:Pointer<AppletHolder>, timeout:UInt64):ResultType;

    /**
     * Waits for the LibraryApplet to exit.
     *
     * @param h AppletHolder object.
     */
    @:native("appletHolderJoin")
    extern public static function appletHolderJoin(h:Pointer<AppletHolder>):Void;

    /**
     * Waits on the LibraryApplet StateChangedEvent with timeout=0, and returns whether it was
     * successful.
     *
     * @param h AppletHolder object.
     *
     * @return Bool
     */
    @:native("appletHolderCheckFinished")
    extern public static function appletHolderCheckFinished(h:Pointer<AppletHolder>):Bool;

    /**
     * Gets the LibAppletExitReason set by appletHolderJoin.
     *
     * @param h AppletHolder object.
     *
     * @see switchLib.services.LibAppletExitReason
     * @see switchLib.services.Applet.appletHolderJoin
     *
     * @return Int
     */
    @:native("appletHolderGetExitReason")
    extern public static function appletHolderGetExitReason(h:Pointer<AppletHolder>):Int;

    /**
     * Sets OutOfFocusApplicationSuspendingEnabled.
     *
     * Only available with AppletType_*Application.
     *
     * @param h AppletHolder object.
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletHolderSetOutOfFocusApplicationSuspendingEnabled")
    extern public static function appletHolderSetOutOfFocusApplicationSuspendingEnabled(h:Pointer<AppletHolder>, flag:Bool):ResultType;

    /**
     * PresetLibraryAppletGpuTimeSliceZero
     *
     * Only available with [10.0.0+].
     *
     * @param h AppletHolder object.
     *
     * @return ResultType
     */
    @:native("appletHolderPresetLibraryAppletGpuTimeSliceZero")
    extern public static function appletHolderPresetLibraryAppletGpuTimeSliceZero(h:Pointer<AppletHolder>):ResultType;

    /**
     * Gets the PopInteractiveOutDataEvent.
     *
     * @param h AppletHolder object.
     * @param out_event Output Event.
     *
     * @return ResultType
     */
    @:native("appletHolderGetPopInteractiveOutDataEvent")
    extern public static function appletHolderGetPopInteractiveOutDataEvent(h:Pointer<AppletHolder>, out_event:Pointer<Pointer<Event>>):ResultType;

    /**
     * Waits for the PopInteractiveOutDataEvent and StateChangedEvent.
     *
     * @param h AppletHolder object.
     *
     * @see switchLib.services.Applet.appletHolderPopInteractiveOutData
     *
     * @return Bool false for error / when StateChangedEvent was signaled, and true when
     * PopInteractiveOutDataEvent was signaled. The latter is signaled when a new storage is
     * available with appletHolderPopInteractiveOutData where previously no storage was available
     * (this willl not clear the event), this event is automatically cleared by the system once the
     * last storage is popped.
     */
    @:native("appletHolderWaitInteractiveOut")
    extern public static function appletHolderWaitInteractiveOut(h:Pointer<AppletHolder>):Bool;

    /**
     * Pushes a storage for LibraryApplet input.
     *
     * This uses appletStorageClose automatically.
     *
     * @param h AppletHolder object.
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletHolderPushInData")
    extern public static function appletHolderPushInData(h:Pointer<AppletHolder>, s:Pointer<AppletStorage>):ResultType;

    /**
     * Pops a storage from LibraryApplet output.
     *
     * @param h AppletHolder object.
     * @param s Storage object.
     *
     * @return ResultType
     */
    @:native("appletHolderPopOutData")
    extern public static function appletHolderPopOutData(h:Pointer<AppletHolder>, s:Pointer<AppletStorage>):ResultType;

    /**
     * Pushes a storage for LibraryApplet Extra storage input.
     *
     * This uses appletStorageClose automatically.
     *
     * @param h AppletHolder object.
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletHolderPushExtraStorage")
    extern public static function appletHolderPushExtraStorage(h:Pointer<AppletHolder>, s:Pointer<AppletStorage>):ResultType;

    /**
     * Pushes a storage for LibraryApplet Interactive input.
     *
     * This uses appletStorageClose automatically.
     *
     * @param h AppletHolder object.
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletHolderPushInteractiveInData")
    extern public static function appletHolderPushInteractiveInData(h:Pointer<AppletHolder>, s:Pointer<AppletStorage>):ResultType;

    /**
     * Pops a storage from LibraryApplet Interactive output.
     *
     * @param h AppletHolder object.
     * @param s Storage object.
     *
     * @return ResultType
     */
    @:native("appletHolderPopInteractiveOutData")
    extern public static function appletHolderPopInteractiveOutData(h:Pointer<AppletHolder>, s:Pointer<AppletStorage>):ResultType;

    /**
     * Gets the LibAppletInfo for the specified LibraryApplet.
     *
     * @param h AppletHolder object.
     * @param info LibAppletInfo
     *
     * @see switchLib.services.LibAppletInfo
     *
     * @return ResultType
     */
    @:native("appletHolderGetLibraryAppletInfo")
    extern public static function appletHolderGetLibraryAppletInfo(h:Pointer<AppletHolder>, info:Pointer<LibAppletInfo>):ResultType;

    /**
     * Creates a storage.
     *
     * @param s Storage object.
     * @param size Size of storage.
     *
     * @return ResultType
     */
    @:native("appletCreateStorage")
    extern public static function appletCreateStorage(s:Pointer<AppletStorage>, size:Int64):ResultType;

    /**
     * Creates a TransferMemory storage.
     *
     * @param s Storage object.
     * @param buffer TransferMemory buffer, will be automatically allocated if NULL.
     * @param size Size of storage.
     * @param writable Controls whether writing to the storage is allowed with appletStorageWrite.
     *
     * @see switchLib.services.Applet.appletStorageWrite
     *
     * @return ResultType
     */
    @:native("appletCreateTransferMemoryStorage")
    extern public static function appletCreateTransferMemoryStorage(s:Pointer<AppletStorage>, buffer:Pointer<Void>, size:Int64, writable:Bool):ResultType;

    /**
     * Closes the storage object. TransferMemory closing is seperate, see appletStorageCloseTmem.
     * Other applet functions which push an input storage will automatically call this.
     *
     * @param s
     *
     * @see switchLib.services.Applet.appletStorageCloseTmem
     */
    @:native("appletStorageClose")
    extern public static function appletStorageClose(s:Pointer<AppletStorage>):Void;

    /**
     * Closes the TransferMemory in the storage object. For TransferMemory storage created by the
     * current process, this must be called after the LibraryApplet finishes using it (if sent to
     * one).
     *
     * @param s
     */
    @:native("appletStorageCloseTmem")
    extern public static function appletStorageCloseTmem(s:Pointer<AppletStorage>):Void;

    /**
     * Gets the size of the storage. This is not usable with HandleStorage, use
     * appletStorageGetHandle or appletStorageMap instead for that.
     *
     * @param s
     * @param size
     *
     * @see switchLib.services.Applet.appletStorageGetHandle
     * @see switchLib.services.Applet.appletStorageMap
     *
     * @return ResultType
     */
    @:native("appletStorageGetSize")
    extern public static function appletStorageGetSize(s:Pointer<AppletStorage>, size:Pointer<Int64>):ResultType;

    /**
     * Writes to a storage. offset(+size) must be within the actual storage size.
     *
     * This is not usable with HandleStorage.
     *
     * @param s Storage object.
     * @param offset Offset in storage.
     * @param buffer Input data.
     * @param size Data size.
     *
     * @return ResultType
     */
    @:native("appletStorageWrite")
    extern public static function appletStorageWrite(s:Pointer<AppletStorage>, offset:Int64, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Reads from a storage. offset(+size) must be within the actual storage size.
     *
     * This is not usable with HandleStorage.
     *
     * @param s Storage object.
     * @param offset Offset in storage.
     * @param buffer Input data.
     * @param size Data size.
     *
     * @return ResultType
     */
    @:native("appletStorageRead")
    extern public static function appletStorageRead(s:Pointer<AppletStorage>, offset:Int64, buffer:Pointer<Void>, size:SizeT):ResultType;

    /**
     * Maps TransferMemory for a HandleStorage. Wrapper for appletCreateHandleStorage.
     *
     * The TransferMemory can be unmapped with appletStorageCloseTmem.
     *
     * Do not use this if the AppletStorage already contains initialized TransferMemory state.
     *
     * @param s Storage object.
     * @param addr Output mapped address (optional).
     * @param size Output size (optional).
     *
     * @see switchLib.services.Applet.appletCreateHandleStorage
     * @see switchLib.services.Applet.appletStorageCloseTmem
     *
     * @return ResultType
     */
    @:native("appletStorageMap")
    extern public static function appletStorageMap(s:Pointer<AppletStorage>, addr:Pointer<Pointer<Void>>, size:Pointer<SizeT>):ResultType;

    /**
     * Pops a LaunchParameter AppletStorage, the storage will be removed from sysmodule state during
     * this.
     *
     * Only available with AppletType_*Application.
     *
     * See also acc.h accountGetPreselectedUser (wrapper for appletPopLaunchParameter etc).
     *
     * @param s Output storage.
     * @param kind See AppletLaunchParameterKind.
     *
     * @see switchLib.services.AppletLaunchParameterKind
     * @see switchLib.services.Acc.accountGetPreselectedUser
     *
     * @return ResultType
     */
    @:native("appletPopLaunchParameter")
    extern public static function appletPopLaunchParameter(s:Pointer<AppletStorage>, kind:AppletLaunchParameterKind):ResultType;

    /**
     * Requests to launch the specified application.
     *
     * Only available with AppletType_*Application, or AppletType_LibraryApplet on [5.0.0+].
     *
     * @param application_id ApplicationId. Value 0 can be used to relaunch the current application.
     * @param s Optional AppletStorage object, can be NULL. This is automatically closed. When NULL
     * on pre-4.0.0 (or with AppletType_LibraryApplet), this will internally create a tmp storage
     * with size 0 for use with the cmd. This is the storage available to the launched application
     * via appletPopLaunchParameter with ::AppletLaunchParameterKind_UserChannel.
     *
     * @see switchLib.services.Applet.appletPopLaunchParameter
     *
     * @return ResultType
     */
    @:native("appletRequestLaunchApplication")
    extern public static function appletRequestLaunchApplication(application_id:UInt64, s:Pointer<AppletStorage>):ResultType;

    /**
     * Requests to launch the specified application, for kiosk systems.
     *
     * Only available with AppletType_*Application on [3.0.0+].
     *
     * Identical to appletRequestLaunchApplication, except this allows the user to specify the
     * attribute fields instead of the defaults being used.
     *
     * @param application_id ApplicationId
     * @param s Optional AppletStorage object, can be NULL. This is automatically closed. When NULL
     * on pre-4.0.0, this will internally create a tmp storage with size 0 for use with the cmd.
     * This is the storage available to the launched application via appletPopLaunchParameter with
     * ::AppletLaunchParameterKind_UserChannel.
     * @param attr Kiosk application attributes.
     *
     * @see switchLib.services.Applet.appletRequestLaunchApplication
     * @see switchLib.services.Applet.appletPopLaunchParameter
     *
     * @return ResultType
     */
    @:native("appletRequestLaunchApplicationForQuest")
    extern public static function appletRequestLaunchApplicationForQuest(application_id:UInt64, s:Pointer<AppletStorage>, attr:ConstPointer<AppletApplicationAttributeForQuest>):ResultType;

    /**
     * Gets the DesiredLanguage for the current host application control.nacp.
     *
     * Only available with AppletType_*Application.
     *
     * @param LanguageCode Output LanguageCode, see set.h.
     *
     * @return ResultType
     */
    @:native("appletGetDesiredLanguage")
    extern public static function appletGetDesiredLanguage(LanguageCode:Pointer<UInt64>):ResultType;

    /**
     * Gets the DisplayVersion for the current host application control.nacp.
     *
     * Only available with AppletType_*Application.
     *
     * @param displayVersion Output DisplayVersion string, must be at least 0x10-bytes. This is
     * always NUL-terminated.
     *
     * @return ResultType
     */
    @:native("appletGetDisplayVersion")
    extern public static function appletGetDisplayVersion(displayVersion:Pointer<Char>):ResultType;

    /**
     * Blocks the usage of the home button, for short (Home Menu) and long (Overlay) presses.
     *
     * Only available with AppletType_*Application.
     *
     * @param val Unknown. Official sw only uses hard-coded value 0 for this.
     *
     * @return ResultType
     */
    @:native("appletBeginBlockingHomeButtonShortAndLongPressed")
    extern public static function appletBeginBlockingHomeButtonShortAndLongPressed(val:Int64):ResultType;

    /**
     * Ends the blocking started by appletBeginBlockingHomeButtonShortAndLongPressed.
     *
     * Only available with AppletType_*Application.
     *
     * @see switchLib.services.Applet.appletBeginBlockingHomeButtonShortAndLongPressed
     *
     * @return ResultType
     */
    @:native("appletEndBlockingHomeButtonShortAndLongPressed")
    extern public static function appletEndBlockingHomeButtonShortAndLongPressed():ResultType;

    /**
     * Blocks the usage of the home button, for short presses (Home Menu).
     *
     * Only available with AppletType_*Application.
     *
     * @param val Unknown nanoseconds. Value 0 can be used.
     *
     * @return ResultType
     */
    @:native("appletBeginBlockingHomeButton")
    extern public static function appletBeginBlockingHomeButton(val:Int64):ResultType;

    /**
     * Ends the blocking started by appletBeginBlockingHomeButton.
     *
     * Only available with AppletType_*Application.
     *
     * @see switchLib.services.Applet.appletBeginBlockingHomeButton
     *
     * @return ResultType
     */
    @:native("appletEndBlockingHomeButton")
    extern public static function appletEndBlockingHomeButton():ResultType;

    /**
     * Notify that the app is now running, for the Application logo screen. This throws a
     * fatal-error on failure.
     *
     * This will just return when applet-type isn't AppletType_Application, or when this was already
     * used previously. Used automatically by appletInitialize when __nx_applet_auto_notifyrunning
     * is set to true (the default value).
     *
     * @param out
     *
     * @see switchLib.services.Applet.appletInitialize
     */
    @:native("appletNotifyRunning")
    extern public static function appletNotifyRunning(out:Pointer<Bool>):Void;

    /**
     * Gets the PseudoDeviceId. This is derived from the output of a ns command, and from data in
     * the host application control.nacp.
     *
     * Only available with AppletType_*Application on [2.0.0+].
     *
     * @param out Output PseudoDeviceId.
     *
     * @return ResultType
     */
    @:native("appletGetPseudoDeviceId")
    extern public static function appletGetPseudoDeviceId(out:Pointer<Uuid>):ResultType;

    /**
     * Set media playback state.
     * If state is set to true, screen dimming and auto sleep is disabled.
     * For *Application, this uses cmd SetMediaPlaybackStateForApplication, otherwise cmd
     * SetMediaPlaybackState is used.
     *
     * @param state
     *
     * @return ResultType
     */
    @:native("appletSetMediaPlaybackState")
    extern public static function appletSetMediaPlaybackState(state:Bool):ResultType;

    /**
     * Gets whether video recording is supported.
     * See also appletInitializeGamePlayRecording.
     *
     * @param flag
     *
     * @see switchLib.services.Applet.appletInitializeGamePlayRecording
     *
     * @return ResultType
     */
    @:native("appletIsGamePlayRecordingSupported")
    extern public static function appletIsGamePlayRecordingSupported(flag:Pointer<Bool>):ResultType;

    /**
     * Disable/enable video recording. Only available after appletInitializeGamePlayRecording was
     * used.
     * See also appletInitializeGamePlayRecording.
     *
     * @param state
     *
     * @see switchLib.services.Applet.appletInitializeGamePlayRecording
     *
     * @return ResultType
     */
    @:native("appletSetGamePlayRecordingState")
    extern public static function appletSetGamePlayRecordingState(state:Bool):ResultType;

    /**
     * Initializes video recording. This allocates a 0x6000000-byte buffer for the TransferMemory,
     * cleanup is handled automatically during app exit in appletExit.
     * Only available with AppletType_Application on [3.0.0+], hence errors from this can be
     * ignored.
     * Video recording is only fully available system-side with [4.0.0+].
     * Only usable when running under an application which supports video recording. Using this is
     * only needed when the host application control.nacp has VideoCaptureMode set to Enabled, with
     * Automatic appletInitializeGamePlayRecording is not needed.
     *
     * @see switchLib.services.Applet.appletExit
     *
     * @return ResultType
     */
    @:native("appletInitializeGamePlayRecording")
    extern public static function appletInitializeGamePlayRecording():ResultType;

    /**
     * Requests to save the video recording, as if the Capture-button was held.
     *
     * Only available with AppletType_*Application on [4.0.0+].
     *
     * @return ResultType
     */
    @:native("appletRequestFlushGamePlayingMovieForDebug")
    extern public static function appletRequestFlushGamePlayingMovieForDebug():ResultType;

    /**
     * Requests a system shutdown. This will enter an infinite-sleep-loop on success.
     *
     * Only available with AppletType_*Application on [3.0.0+].
     *
     * @return ResultType
     */
    @:native("appletRequestToShutdown")
    extern public static function appletRequestToShutdown():ResultType;

    /**
     * Requests a system reboot. This will enter an infinite-sleep-loop on success.
     *
     * Only available with AppletType_*Application on [3.0.0+].
     *
     * @return ResultType
     */
    @:native("appletRequestToReboot")
    extern public static function appletRequestToReboot():ResultType;

    /**
     * RequestToSleep
     *
     * Only available with AppletType_*Application on [10.0.0+].
     *
     * @return ResultType
     */
    @:native("appletRequestToSleep")
    extern public static function appletRequestToSleep():ResultType;

    /**
     * Exit the application and return to the kiosk demo menu. This terminates the current process.
     * This will enter an infinite-sleep-loop on success.
     *
     * Only available with AppletType_*Application on [4.0.0+], on kiosk systems (QuestFlag set).
     *
     * @return ResultType
     */
    @:native("appletExitAndRequestToShowThanksMessage")
    extern public static function appletExitAndRequestToShowThanksMessage():ResultType;

    /**
     * Initializes the ApplicationCopyrightFrameBuffer, with dimensions 1280x720 + the tmem for it.
     * This is used as an overlay for screenshots.
     *
     * Only available with AppletType_*Application on [5.0.0+].
     *
     * Cleanup for this is handled automatically during app exit in appletExit.
     *
     * @see switchLib.services.Applet.appletExit
     *
     * @return ResultType
     */
    @:native("appletInitializeApplicationCopyrightFrameBuffer")
    extern public static function appletInitializeApplicationCopyrightFrameBuffer():ResultType;

    /**
     * Sets the RGBA8 image for use with appletInitializeApplicationCopyrightFrameBuffer. Overrides
     * the current image, if this was already used previously.
     *
     * Only available with AppletType_*Application on [5.0.0+].
     *
     * The specified coordinates and width/height must be within the bounds of the framebuffer setup
     * by appletInitializeApplicationCopyrightFrameBuffer.
     *
     * @param buffer Input image buffer.
     * @param size Input image buffer size.
     * @param x X coordinate. Must not be negative.
     * @param y Y coordinate. Must not be negative.
     * @param width Image width. Must be >=1.
     * @param height Image height. Must be >=1.
     * @param mode AppletWindowOriginMode
     *
     * @see switchLib.services.Applet.appletInitializeApplicationCopyrightFrameBuffer
     * @see switchLib.services.AppletWindowOriginMode
     *
     * @return ResultType
     */
    @:native("appletSetApplicationCopyrightImage")
    extern public static function appletSetApplicationCopyrightImage(buffer:ConstPointer<CppVoid>, size:SizeT, x:Int32, y:Int32, width:Int32, height:Int32, mode:AppletWindowOriginMode):ResultType;

    /**
     * Sets the visibility for the image set by appletSetApplicationCopyrightImage, in screenshots.
     *
     * Only available with AppletType_*Application on [5.0.0+].
     *
     * @param visible Whether the image is visible. The default is true.
     *
     * @see switchLib.services.Applet.appletSetApplicationCopyrightImage
     *
     * @return ResultType
     */
    @:native("appletSetApplicationCopyrightVisibility")
    extern public static function appletSetApplicationCopyrightVisibility(visible:Bool):ResultType;

    /**
     * Gets ApplicationPlayStatistics.
     *
     * Only available with AppletType_*Application on [5.0.0+].
     *
     * The input ApplicationIds must be allowed via control.nacp with the current host application.
     * The minimum allowed ApplicationId is the ApplicationId for the current application.
     *
     * @param stats Output PdmApplicationPlayStatistics array.
     * @param application_ids Input ApplicationIds array.
     * @param count Total entries in the input/output arrays.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.PdmApplicationPlayStatistics
     *
     * @return ResultType
     */
    @:native("appletQueryApplicationPlayStatistics")
    extern public static function appletQueryApplicationPlayStatistics(stats:Pointer<PdmApplicationPlayStatistics>, application_ids:ConstPointer<UInt64>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Same as appletQueryApplicationPlayStatistics except this gets playstats specific to the input
     * userId.
     *
     * Only available with AppletType_*Application on [6.0.0+].
     *
     * @param uid AccountUid
     * @param stats Output PdmApplicationPlayStatistics array.
     * @param application_ids Input ApplicationIds array.
     * @param count Total entries in the input/output arrays.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.Applet.appletQueryApplicationPlayStatistics
     * @see switchLib.services.AccountUid
     * @see switchLib.services.PdmApplicationPlayStatistics
     *
     * @return ResultType
     */
    @:native("appletQueryApplicationPlayStatisticsByUid")
    extern public static function appletQueryApplicationPlayStatisticsByUid(uid:AccountUid, stats:Pointer<PdmApplicationPlayStatistics>, application_ids:ConstPointer<UInt64>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Launches Application {current_ApplicationId}+programIndex. This will enter an
     * infinite-sleep-loop on success.
     *
     * Only available with AppletType_*Application on [5.0.0+].
     *
     * Creates the storage if needed. Uses cmd ClearUserChannel. Uses cmd UnpopToUserChannel when
     * the storage was created. Lastly cmd ExecuteProgramCmd is used.
     *
     * @param programIndex ProgramIndex, must be 0x0-0xFF. 0 is the same as the current application.
     * ProgramIndex values where the application is not installed should not be used.
     * @param buffer Optional buffer containing the storage data which will be used for
     * ::AppletLaunchParameterKind_UserChannel with the launched Application, can be NULL.
     * @param size Size of the above buffer, 0 to not use the storage. Must be <=0x1000.
     *
     * @return ResultType
     */
    @:native("appletExecuteProgram")
    extern public static function appletExecuteProgram(programIndex:Int32, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Launches the specified ApplicationId.
     *
     * Only available with AppletType_*Application on [5.0.0+], with DebugMode enabled.
     *
     * Creates the storage if needed. Uses cmd ClearUserChannel. Uses cmd UnpopToUserChannel when
     * the storage was created. Lastly cmd ExecuteProgramCmd is used.
     *
     * @param application_id ApplicationId.
     * @param buffer Optional buffer containing the storage data which will be used for
     * ::AppletLaunchParameterKind_UserChannel with the launched Application, can be NULL.
     * @param size Size of the above buffer, 0 to not use the storage. Must be <=0x1000.
     *
     * @return ResultType
     */
    @:native("appletJumpToSubApplicationProgramForDevelopment")
    extern public static function appletJumpToSubApplicationProgramForDevelopment(application_id:UInt64, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Relaunches the current Application.
     *
     * Only available with AppletType_*Application on [5.0.0+].
     *
     * Creates the storage if needed. Uses cmd ClearUserChannel. Uses cmd UnpopToUserChannel when
     * the storage was created. Lastly cmd ExecuteProgramCmd is used.
     *
     * @param buffer Optional buffer containing the storage data which will be used for
     * ::AppletLaunchParameterKind_UserChannel with the launched Application, can be NULL.
     * @param size Size of the above buffer, 0 to not use the storage. Must be <=0x1000.
     *
     * @return ResultType
     */
    @:native("appletRestartProgram")
    extern public static function appletRestartProgram(buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Gets the ProgramIndex of the program which launched this program.
     *
     * Only available with AppletType_*Application on [5.0.0+].
     *
     * @param programIndex ProgramIndex, -1 when there was no previous program.
     *
     * @return ResultType
     */
    @:native("appletGetPreviousProgramIndex")
    extern public static function appletGetPreviousProgramIndex(programIndex:Pointer<Int32>):ResultType;

    /**
     * SetDelayTimeToAbortOnGpuError
     *
     * Only available with AppletType_*Application on [11.0.0+].
     *
     * @param val Input nanoseconds value.
     *
     * @return ResultType
     */
    @:native("appletSetDelayTimeToAbortOnGpuError")
    extern public static function appletSetDelayTimeToAbortOnGpuError(val:UInt64):ResultType;

    /**
     * Gets an Event which is signaled when a new storage is available with
     * appletTryPopFromFriendInvitationStorageChannel where previously no storage was available,
     * this event is automatically cleared by the system once the last storage is popped.
     *
     * This is used by friendsGetFriendInvitationNotificationEvent.
     *
     * Only available with AppletType_*Application on [9.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.Applet.appletTryPopFromFriendInvitationStorageChannel
     * @see friendsGetFriendInvitationNotificationEvent (switch/services/friends.h)
     *
     * @return ResultType
     */
    @:native("appletGetFriendInvitationStorageChannelEvent")
    extern public static function appletGetFriendInvitationStorageChannelEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Pops a storage from the FriendInvitation StorageChannel.
     *
     * This is used by friendsTryPopFriendInvitationNotificationInfo.
     *
     * Only available with AppletType_*Application on [9.0.0+].
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Friends.friendsTryPopFriendInvitationNotificationInfo
     *
     * @return ResultType
     */
    @:native("appletTryPopFromFriendInvitationStorageChannel")
    extern public static function appletTryPopFromFriendInvitationStorageChannel(s:Pointer<AppletStorage>):ResultType;

    /**
     * Gets an Event which is signaled when a new storage is available with
     * appletTryPopFromNotificationStorageChannel where previously no storage was available, this
     * event is automatically cleared by the system once the last storage is popped.
     *
     * This is used by notifGetNotificationSystemEvent.
     *
     * Only available with AppletType_*Application on [9.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.Applet.appletTryPopFromNotificationStorageChannel
     * @see notifGetNotificationSystemEvent (switch/services/notif.h)
     *
     * @return ResultType
     */
    @:native("appletGetNotificationStorageChannelEvent")
    extern public static function appletGetNotificationStorageChannelEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Pops a storage from the Notification StorageChannel.
     *
     * This is used by notifTryPopNotifiedApplicationParameter.
     *
     * Only available with AppletType_*Application on [9.0.0+].
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Notif.notifTryPopNotifiedApplicationParameter
     *
     * @return ResultType
     */
    @:native("appletTryPopFromNotificationStorageChannel")
    extern public static function appletTryPopFromNotificationStorageChannel(s:Pointer<AppletStorage>):ResultType;

    /**
     * GetHealthWarningDisappearedSystemEvent
     *
     * Only available with AppletType_*Application on [9.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @return ResultType
     */
    @:native("appletGetHealthWarningDisappearedSystemEvent")
    extern public static function appletGetHealthWarningDisappearedSystemEvent(out_event:Pointer<Event>):ResultType;

    /**
     * SetHdcpAuthenticationActivated
     *
     * Only available with AppletType_*Application on [9.0.0+].
     *
     * @param flag Whether HdcpAuthentication is activated.
     *
     * @return ResultType
     */
    @:native("appletSetHdcpAuthenticationActivated")
    extern public static function appletSetHdcpAuthenticationActivated(flag:Bool):ResultType;

    /**
     * GetLastApplicationExitReason
     *
     * Only available with AppletType_*Application on [11.0.0+].
     *
     * @param out Output value.
     *
     * @return ResultType
     */
    @:native("appletGetLastApplicationExitReason")
    extern public static function appletGetLastApplicationExitReason(out:Pointer<Int32>):ResultType;

    /**
     * CreateMovieMaker. Do not use this directly, use grcCreateMovieMaker instead.
     *
     * Only available with AppletType_*Application on [5.0.0+].
     *
     * @param srv_out Output Service for applet IMovieMaker.
     * @param tmem TransferMemory
     *
     * @see switchLib.services.Grc.grcCreateMovieMaker
     *
     * @return ResultType
     */
    @:native("appletCreateMovieMaker")
    extern public static function appletCreateMovieMaker(srv_out:Pointer<Service>, tmem:Pointer<TransferMemory>):ResultType;

    /**
     * Launches the jit-sysmodule when it was not previously launched by this cmd. Returns 0 when it
     * was previously launched.
     *
     * Only available with AppletType_*Application on [5.0.0+].
     *
     * Requires the jit-sysmodule to actually be installed.
     *
     * @return ResultType
     */
    @:native("appletPrepareForJit")
    extern public static function appletPrepareForJit():ResultType;

    /**
     * RequestToGetForeground
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with AppletType_LibraryApplet.
     *
     * @return ResultType
     */
    @:native("appletRequestToGetForeground")
    extern public static function appletRequestToGetForeground():ResultType;

    /**
     * LockForeground
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with AppletType_LibraryApplet.
     *
     * @return ResultType
     */
    @:native("appletLockForeground")
    extern public static function appletLockForeground():ResultType;

    /**
     * UnlockForeground
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with AppletType_LibraryApplet.
     *
     * @return ResultType
     */
    @:native("appletUnlockForeground")
    extern public static function appletUnlockForeground():ResultType;

    /**
     * Pops a storage from the general channel.
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with AppletType_LibraryApplet.
     *
     * @param s Storage object.
     *
     * @return ResultType
     */
    @:native("appletPopFromGeneralChannel")
    extern public static function appletPopFromGeneralChannel(s:Pointer<AppletStorage>):ResultType;

    /**
     * Gets an Event which is signaled when a new storage is available with
     * appletPopFromGeneralChannel where previously no storage was available, this event is
     * automatically cleared by the system once the last storage is popped.
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with AppletType_LibraryApplet.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.Applet.appletPopFromGeneralChannel
     *
     * @return ResultType
     */
    @:native("appletGetPopFromGeneralChannelEvent")
    extern public static function appletGetPopFromGeneralChannelEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Gets a AppletLockAccessor for HomeButtonWriter.
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with AppletType_LibraryApplet.
     *
     * Similar to using appletGetWriterLockAccessorEx with inval=0.
     *
     * @param a LockAccessor object.
     *
     * @see switchLib.services.AppletLockAccessor
     * @see switchLib.services.Applet.appletGetWriterLockAccessorEx
     *
     * @return ResultType
     */
    @:native("appletGetHomeButtonWriterLockAccessor")
    extern public static function appletGetHomeButtonWriterLockAccessor(a:Pointer<AppletLockAccessor>):ResultType;

    /**
     * IsSleepEnabled
     *
     * Only available with AppletType_SystemApplet on [11.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet.
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletIsSleepEnabled")
    extern public static function appletIsSleepEnabled(out:Pointer<Bool>):ResultType;

    /**
     * PopRequestLaunchApplicationForDebug
     *
     * Only available with AppletType_SystemApplet on [6.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet.
     *
     * @param uids Output array of AccountUid.
     * @param count Size of the uids array in entries, must be at least the size stored in state.
     * @param application_id Output ApplicationId.
     * @param total_out Total output userID entries.
     *
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("appletPopRequestLaunchApplicationForDebug")
    extern public static function appletPopRequestLaunchApplicationForDebug(uids:Pointer<AccountUid>, count:Int32, application_id:Pointer<UInt64>, total_out:Pointer<Int32>):ResultType;

    /**
     * IsForceTerminateApplicationDisabledForDebug
     *
     * Only available with AppletType_SystemApplet on [9.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet.
     *
     * @param out Output flag. 0 when DebugMode is not enabled, otherwise this is loaded from a
     * system-setting.
     *
     * @return ResultType
     */
    @:native("appletIsForceTerminateApplicationDisabledForDebug")
    extern public static function appletIsForceTerminateApplicationDisabledForDebug(out:Pointer<Bool>):ResultType;

    /**
     * Launches DevMenu and the dev Overlay-applet. This will enter an infinite-sleep-loop on
     * success.
     *
     * Only available with AppletType_SystemApplet on [8.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet.
     *
     * This verifies that DebugMode is enabled, then uses a ns cmd. That cmd then loads the
     * system-settings for these two ProgramIds (which normally only exist on devunits), and
     * verifies that these programs are installed + launches them.
     *
     * @return ResultType
     */
    @:native("appletLaunchDevMenu")
    extern public static function appletLaunchDevMenu():ResultType;

    /**
     * SetLastApplicationExitReason
     *
     * Only available with AppletType_SystemApplet on [11.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet.
     *
     * @param reason Reason
     *
     * @return ResultType
     */
    @:native("appletSetLastApplicationExitReason")
    extern public static function appletSetLastApplicationExitReason(reason:Int32):ResultType;

    /**
     * Start the sequence for entering sleep-mode.
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @param flag Flag, official sw uses hard-coded value = true.
     *
     * @return ResultType
     */
    @:native("appletStartSleepSequence")
    extern public static function appletStartSleepSequence(flag:Bool):ResultType;

    /**
     * Start the system-shutdown sequence.
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @return ResultType
     */
    @:native("appletStartShutdownSequence")
    extern public static function appletStartShutdownSequence():ResultType;

    /**
     * Start the system-reboot sequence.
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @return ResultType
     */
    @:native("appletStartRebootSequence")
    extern public static function appletStartRebootSequence():ResultType;

    /**
     * IsAutoPowerDownRequested. Uses an idle:sys cmd internally.
     *
     * Only available with AppletType_SystemApplet on [7.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletIsAutoPowerDownRequested")
    extern public static function appletIsAutoPowerDownRequested(out:Pointer<Bool>):ResultType;

    /**
     * LoadAndApplyIdlePolicySettings. Uses an idle:sys cmd internally.
     *
     * Only available with AppletType_SystemApplet, or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @return ResultType
     */
    @:native("appletLoadAndApplyIdlePolicySettings")
    extern public static function appletLoadAndApplyIdlePolicySettings():ResultType;

    /**
     * NotifyCecSettingsChanged. Uses an omm cmd internally.
     *
     * Only available with AppletType_SystemApplet on [2.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @return ResultType
     */
    @:native("appletNotifyCecSettingsChanged")
    extern public static function appletNotifyCecSettingsChanged():ResultType;

    /**
     * Sets the DefaultHomeButtonLongPressTime.
     *
     * Only available with AppletType_SystemApplet on [3.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @param val Input value.
     *
     * @return ResultType
     */
    @:native("appletSetDefaultHomeButtonLongPressTime")
    extern public static function appletSetDefaultHomeButtonLongPressTime(val:Int64):ResultType;

    /**
     * UpdateDefaultDisplayResolution. Uses an omm cmd internally.
     *
     * Only available with AppletType_SystemApplet on [3.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @return ResultType
     */
    @:native("appletUpdateDefaultDisplayResolution")
    extern public static function appletUpdateDefaultDisplayResolution():ResultType;

    /**
     * ShouldSleepOnBoot. Uses an omm cmd internally.
     *
     * Only available with AppletType_SystemApplet on [3.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletShouldSleepOnBoot")
    extern public static function appletShouldSleepOnBoot(out:Pointer<Bool>):ResultType;

    /**
     * Gets an Event which is signaled for HdcpAuthenticationFailed.
     *
     * Only available with AppletType_SystemApplet on [4.0.0+], or on [15.0.0+] with
     * AppletType_LibraryApplet/AppletType_OverlayApplet.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @return ResultType
     */
    @:native("appletGetHdcpAuthenticationFailedEvent")
    extern public static function appletGetHdcpAuthenticationFailedEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Creates an Application.
     *
     * Only available with AppletType_SystemApplet.
     *
     * @param a AppletApplication
     * @param application_id ApplicationId.
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletCreateApplication")
    extern public static function appletCreateApplication(a:Pointer<AppletApplication>, application_id:UInt64):ResultType;

    /**
     * Pops a AppletApplication for a requested Application launch.
     *
     * Only available with AppletType_SystemApplet.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletPopLaunchRequestedApplication")
    extern public static function appletPopLaunchRequestedApplication(a:Pointer<AppletApplication>):ResultType;

    /**
     * Creates a SystemApplication.
     *
     * Only available with AppletType_SystemApplet.
     *
     * @param a AppletApplication
     * @param system_application_id SystemApplicationId.
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletCreateSystemApplication")
    extern public static function appletCreateSystemApplication(a:Pointer<AppletApplication>, system_application_id:UInt64):ResultType;

    /**
     * PopFloatingApplicationForDevelopment.
     *
     * Only available with AppletType_SystemApplet. Should not be used if no FloatingApplication is
     * available.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletPopFloatingApplicationForDevelopment")
    extern public static function appletPopFloatingApplicationForDevelopment(a:Pointer<AppletApplication>):ResultType;

    /**
     * Close an AppletApplication.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     */
    @:native("appletApplicationClose")
    extern public static function appletApplicationClose(a:Pointer<AppletApplication>):Void;

    /**
     * Returns whether the AppletApplication object was initialized.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return Bool
     */
    @:native("appletApplicationActive")
    extern public static function appletApplicationActive(a:Pointer<AppletApplication>):Bool;

    /**
     * Starts the Application.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationStart")
    extern public static function appletApplicationStart(a:Pointer<AppletApplication>):ResultType;

    /**
     * Requests the Application to exit.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationRequestExit")
    extern public static function appletApplicationRequestExit(a:Pointer<AppletApplication>):ResultType;

    /**
     * Terminate the Application.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationTerminate")
    extern public static function appletApplicationTerminate(a:Pointer<AppletApplication>):ResultType;

    /**
     * Waits for the Application to exit.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     */
    @:native("appletApplicationJoin")
    extern public static function appletApplicationJoin(a:Pointer<AppletApplication>):Void;

    /**
     * Waits on the Application StateChangedEvent with timeout=0, and returns whether it was
     * successful.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return Bool
     */
    @:native("appletApplicationCheckFinished")
    extern public static function appletApplicationCheckFinished(a:Pointer<AppletApplication>):Bool;

    /**
     * Gets the AppletApplicationExitReason set by appletApplicationJoin.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplicationExitReason
     * @see switchLib.services.Applet.appletApplicationJoin
     * @see switchLib.services.AppletApplication
     *
     * @return Int
     */
    @:native("appletApplicationGetExitReason")
    extern public static function appletApplicationGetExitReason(a:Pointer<AppletApplication>):Int;

    /**
     * RequestForApplicationToGetForeground.
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationRequestForApplicationToGetForeground")
    extern public static function appletApplicationRequestForApplicationToGetForeground(a:Pointer<AppletApplication>):ResultType;

    /**
     * TerminateAllLibraryApplets which were created by the Application.
     *
     * @param a
     *
     * @return ResultType
     */
    @:native("appletApplicationTerminateAllLibraryApplets")
    extern public static function appletApplicationTerminateAllLibraryApplets(a:Pointer<AppletApplication>):ResultType;

    /**
     * AreAnyLibraryAppletsLeft which were created by the Application.
     *
     * @param a AppletApplication
     * @param out Output flag.
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationAreAnyLibraryAppletsLeft")
    extern public static function appletApplicationAreAnyLibraryAppletsLeft(a:Pointer<AppletApplication>, out:Pointer<Bool>):ResultType;

    /**
     * Calls the same func as appletHolderRequestExitOrTerminate with the output IAppletAccessor
     * from the GetCurrentLibraryApplet cmd.
     *
     * @param a AppletApplication
     * @param timeout Timeout in nanoseconds. UINT64_MAX for no timeout.
     *
     * @see switchLib.services.Applet.appletHolderRequestExitOrTerminate
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationRequestExitLibraryAppletOrTerminate")
    extern public static function appletApplicationRequestExitLibraryAppletOrTerminate(a:Pointer<AppletApplication>, timeout:UInt64):ResultType;

    /**
     * Gets the ApplicationId for the Application.
     *
     * @param a AppletApplication
     * @param application_id Output ApplicationId.
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationGetApplicationId")
    extern public static function appletApplicationGetApplicationId(a:Pointer<AppletApplication>, application_id:Pointer<UInt64>):ResultType;

    /**
     * Pushes a LaunchParameter AppletStorage to the Application.
     *
     * This uses appletStorageClose automatically.
     *
     * @param a AppletApplication
     * @param kind AppletLaunchParameterKind
     * @param s Input storage.
     *
     * @see switchLib.services.Applet.appletStorageClose
     * @see switchLib.services.AppletApplication
     * @see switchLib.services.AppletLaunchParameterKind
     *
     * @return ResultType
     */
    @:native("appletApplicationPushLaunchParameter")
    extern public static function appletApplicationPushLaunchParameter(a:Pointer<AppletApplication>, kind:AppletLaunchParameterKind, s:Pointer<AppletStorage>):ResultType;

    /**
     * Gets the NacpStruct for the Application.
     *
     * Not usable when the AppletApplication is for an AppletType_SystemApplication.
     *
     * @param a AppletApplication
     * @param nacp NacpStruct
     *
     * @see switchLib.NacpStruct
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationGetApplicationControlProperty")
    extern public static function appletApplicationGetApplicationControlProperty(a:Pointer<AppletApplication>, nacp:Pointer<NacpStruct>):ResultType;

    /**
     * Gets the AppletApplicationLaunchProperty for the Application.
     *
     * Only available on [2.0.0+]. Not usable when the AppletApplication is for an
     * AppletType_SystemApplication.
     *
     * @param a AppletApplication
     * @param out AppletApplicationLaunchProperty
     *
     * @see switchLib.services.AppletApplicationLaunchProperty
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationGetApplicationLaunchProperty")
    extern public static function appletApplicationGetApplicationLaunchProperty(a:Pointer<AppletApplication>, out:Pointer<AppletApplicationLaunchProperty>):ResultType;

    /**
     * Gets the AppletApplicationLaunchRequestInfo for the Application.
     *
     * Only available on [6.0.0+].
     *
     * @param a AppletApplication
     * @param out AppletApplicationLaunchRequestInfo
     *
     * @see switchLib.services.AppletApplicationLaunchRequestInfo
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationGetApplicationLaunchRequestInfo")
    extern public static function appletApplicationGetApplicationLaunchRequestInfo(a:Pointer<AppletApplication>, out:Pointer<AppletApplicationLaunchRequestInfo>):ResultType;

    /**
     * SetUsers for the Application.
     *
     * Only available on [6.0.0+].
     *
     * @param a AppletApplication
     * @param uids Input array of AccountUid.
     * @param count Size of the uids array in entries, must be <=ACC_USER_LIST_SIZE.
     * @param flag When this flag is true, this just clears the users_available state flag to 0 and
     * returns.
     *
     * @see switchLib.services.AppletApplication
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("appletApplicationSetUsers")
    extern public static function appletApplicationSetUsers(a:Pointer<AppletApplication>, uids:ConstPointer<AccountUid>, count:Int32, flag:Bool):ResultType;

    /**
     * CheckRightsEnvironmentAvailable.
     *
     * Only available on [6.0.0+].
     *
     * @param a AppletApplication
     * @param out Output flag.
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationCheckRightsEnvironmentAvailable")
    extern public static function appletApplicationCheckRightsEnvironmentAvailable(a:Pointer<AppletApplication>, out:Pointer<Bool>):ResultType;

    /**
     * Gets an array of userIds for the Application DesirableUids.
     *
     * Only available on [6.0.0+].
     *
     * qlaunch only uses 1 userId with this.
     *
     * @param a AppletApplication
     * @param uids Output array of AccountUid.
     * @param count Size of the uids array in entries, must be at least the size stored in state.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.AppletApplication
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("appletApplicationGetDesirableUids")
    extern public static function appletApplicationGetDesirableUids(a:Pointer<AppletApplication>, uids:Pointer<AccountUid>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * ReportApplicationExitTimeout.
     *
     * Only available on [6.0.0+].
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationReportApplicationExitTimeout")
    extern public static function appletApplicationReportApplicationExitTimeout(a:Pointer<AppletApplication>):ResultType;

    /**
     * Sets the AppletApplicationAttribute for the Application.
     *
     * Only available on [8.0.0+].
     *
     * @param a AppletApplication
     * @param attr AppletApplicationAttribute
     *
     * @see switchLib.services.AppletApplicationAttribute
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationSetApplicationAttribute")
    extern public static function appletApplicationSetApplicationAttribute(a:Pointer<AppletApplication>, attr:ConstPointer<AppletApplicationAttribute>):ResultType;

    /**
     * Gets whether the savedata specified by the input ApplicationId is accessible.
     *
     * Only available on [8.0.0+].
     *
     * @param a AppletApplication
     * @param application_id ApplicationId for the savedata.
     * @param out Output flag.
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationHasSaveDataAccessPermission")
    extern public static function appletApplicationHasSaveDataAccessPermission(a:Pointer<AppletApplication>, application_id:UInt64, out:Pointer<Bool>):ResultType;

    /**
     * Creates a storage using the specified input then pushes it to the FriendInvitation
     * StorageChannel.
     *
     * The system will clear the StorageChannel before pushing the storage.
     *
     * Only available on [9.0.0+].
     *
     * @param a AppletApplication
     * @param uid AccountUid
     * @param buffer Input buffer.
     * @param size Input buffer size.
     *
     * @see switchLib.services.AppletApplication
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("appletApplicationPushToFriendInvitationStorageChannel")
    extern public static function appletApplicationPushToFriendInvitationStorageChannel(a:Pointer<AppletApplication>, uid:AccountUid, buffer:ConstPointer<CppVoid>, size:UInt64):ResultType;

    /**
     * Creates a storage using the specified input then pushes it to the Notification
     * StorageChannel.
     *
     * The system will clear the StorageChannel before pushing the storage.
     *
     * Only available on [9.0.0+].
     *
     * @param a AppletApplication
     * @param buffer Input buffer.
     * @param size Input buffer size.
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationPushToNotificationStorageChannel")
    extern public static function appletApplicationPushToNotificationStorageChannel(a:Pointer<AppletApplication>, buffer:ConstPointer<CppVoid>, size:UInt64):ResultType;

    /**
     * RequestApplicationSoftReset
     *
     * Only available on [10.0.0+].
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationRequestApplicationSoftReset")
    extern public static function appletApplicationRequestApplicationSoftReset(a:Pointer<AppletApplication>):ResultType;

    /**
     * RestartApplicationTimer
     *
     * Only available on [10.0.0+].
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationRestartApplicationTimer")
    extern public static function appletApplicationRestartApplicationTimer(a:Pointer<AppletApplication>):ResultType;

    /**
     * Pops a storage from current-LibraryApplet input.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * @param s Storage object.
     *
     * @return ResultType
     */
    @:native("appletPopInData")
    extern public static function appletPopInData(s:Pointer<AppletStorage>):ResultType;

    /**
     * Pushes a storage for current-LibraryApplet output.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletPushOutData")
    extern public static function appletPushOutData(s:Pointer<AppletStorage>):ResultType;

    /**
     * Pops a storage from current-LibraryApplet Interactive input.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * @param s Storage object.
     *
     * @return ResultType
     */
    @:native("appletPopInteractiveInData")
    extern public static function appletPopInteractiveInData(s:Pointer<AppletStorage>):ResultType;

    /**
     * Pushes a storage for current-LibraryApplet Interactive output.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletPushInteractiveOutData")
    extern public static function appletPushInteractiveOutData(s:Pointer<AppletStorage>):ResultType;

    /**
     * Gets an Event which is signaled when a new storage is available with appletPopInData where
     * previously no storage was available, this event is automatically cleared by the system once
     * the last storage is popped.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.Applet.appletPopInData
     *
     * @return ResultType
     */
    @:native("appletGetPopInDataEvent")
    extern public static function appletGetPopInDataEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Gets an Event which is signaled when a new storage is available with
     * appletPopInteractiveInData where previously no storage was available, this event is
     * automatically cleared by the system once the last storage is popped.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.Applet.appletPopInteractiveInData
     *
     * @return ResultType
     */
    @:native("appletGetPopInteractiveInDataEvent")
    extern public static function appletGetPopInteractiveInDataEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Gets the LibAppletInfo for the current LibraryApplet.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * @param info LibAppletInfo
     *
     * @see switchLib.services.LibAppletInfo
     *
     * @return ResultType
     */
    @:native("appletGetLibraryAppletInfo")
    extern public static function appletGetLibraryAppletInfo(info:Pointer<LibAppletInfo>):ResultType;

    /**
     * Gets the AppletIdentityInfo for the MainApplet.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * @param info AppletIdentityInfo
     *
     * @see switchLib.services.AppletIdentityInfo
     *
     * @return ResultType
     */
    @:native("appletGetMainAppletIdentityInfo")
    extern public static function appletGetMainAppletIdentityInfo(info:Pointer<AppletIdentityInfo>):ResultType;

    /**
     * CanUseApplicationCore
     *
     * Only available with AppletType_LibraryApplet.
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletCanUseApplicationCore")
    extern public static function appletCanUseApplicationCore(out:Pointer<Bool>):ResultType;

    /**
     * Gets the AppletIdentityInfo for the CallerApplet.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * @param info AppletIdentityInfo
     *
     * @see switchLib.services.AppletIdentityInfo
     *
     * @return ResultType
     */
    @:native("appletGetCallerAppletIdentityInfo")
    extern public static function appletGetCallerAppletIdentityInfo(info:Pointer<AppletIdentityInfo>):ResultType;

    /**
     * Gets the NacpStruct for the MainApplet.
     *
     * Only available with AppletType_LibraryApplet on [2.0.0+].
     *
     * @param nacp NacpStruct
     *
     * @see switchLib.NacpStruct
     *
     * @return ResultType
     */
    @:native("appletGetMainAppletApplicationControlProperty")
    extern public static function appletGetMainAppletApplicationControlProperty(nacp:Pointer<NacpStruct>):ResultType;

    /**
     * Gets the NcmStorageId for the MainApplet.
     *
     * Only available with AppletType_LibraryApplet on [2.0.0+].
     *
     * @param storageId NcmStorageId
     *
     * @see switchLib.services.NcmStorageId
     *
     * @return ResultType
     */
    @:native("appletGetMainAppletStorageId")
    extern public static function appletGetMainAppletStorageId(storageId:Pointer<NcmStorageId>):ResultType;

    /**
     * Gets an array of AppletIdentityInfo for the CallerStack.
     *
     * Only available with AppletType_LibraryApplet on [3.0.0+].
     *
     * @param stack Output array of AppletIdentityInfo.
     * @param count Size of the stack array.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.AppletIdentityInfo
     *
     * @return ResultType
     */
    @:native("appletGetCallerAppletIdentityInfoStack")
    extern public static function appletGetCallerAppletIdentityInfoStack(stack:Pointer<AppletIdentityInfo>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Gets the AppletIdentityInfo for the NextReturnDestinationApplet.
     *
     * Only available with AppletType_LibraryApplet on [4.0.0+].
     *
     * @param info AppletIdentityInfo
     *
     * @see switchLib.services.AppletIdentityInfo
     *
     * @return ResultType
     */
    @:native("appletGetNextReturnDestinationAppletIdentityInfo")
    extern public static function appletGetNextReturnDestinationAppletIdentityInfo(info:Pointer<AppletIdentityInfo>):ResultType;

    /**
     * Gets the DesirableKeyboardLayout previously set by appletSetDesirableKeyboardLayout. An error
     * is returned when it's not set.
     *
     * Only available with AppletType_LibraryApplet on [4.0.0+].
     *
     * @param layout Output SetKeyboardLayout.
     *
     * @see switchLib.services.Applet.appletSetDesirableKeyboardLayout
     * @see switchLib.services.SetKeyboardLayout
     *
     * @return ResultType
     */
    @:native("appletGetDesirableKeyboardLayout")
    extern public static function appletGetDesirableKeyboardLayout(layout:Pointer<SetKeyboardLayout>):ResultType;

    /**
     * Pops a storage from current-LibraryApplet Extra input.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * @param s Storage object.
     *
     * @return ResultType
     */
    @:native("appletPopExtraStorage")
    extern public static function appletPopExtraStorage(s:Pointer<AppletStorage>):ResultType;

    /**
     * Gets an Event which is signaled when a new storage is available with appletPopExtraStorage
     * where previously no storage was available, this event is automatically cleared by the system
     * once the last storage is popped.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.Applet.appletPopExtraStorage
     *
     * @return ResultType
     */
    @:native("appletGetPopExtraStorageEvent")
    extern public static function appletGetPopExtraStorageEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Unpop a storage for current-LibraryApplet input.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletUnpopInData")
    extern public static function appletUnpopInData(s:Pointer<AppletStorage>):ResultType;

    /**
     * Unpop a storage for current-LibraryApplet Extra input.
     *
     * Only available with AppletType_LibraryApplet.
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletUnpopExtraStorage")
    extern public static function appletUnpopExtraStorage(s:Pointer<AppletStorage>):ResultType;

    /**
     * Gets the DesiredLanguage for the MainApplet.
     *
     * Only available with AppletType_LibraryApplet on [4.0.0+].
     *
     * @param LanguageCode Output LanguageCode, see set.h.
     *
     * @return ResultType
     */
    @:native("appletGetMainAppletApplicationDesiredLanguage")
    extern public static function appletGetMainAppletApplicationDesiredLanguage(LanguageCode:Pointer<UInt64>):ResultType;

    /**
     * Gets the ApplicationId for the currently running Application.
     *
     * Only available with AppletType_LibraryApplet on [8.0.0+].
     *
     * @param application_id Output ApplicationId, 0 when no Application is running.
     *
     * @return ResultType
     */
    @:native("appletGetCurrentApplicationId")
    extern public static function appletGetCurrentApplicationId(application_id:Pointer<UInt64>):ResultType;

    /**
     * Exits the current applet. Same as appletHolderRequestExit except this is for the current
     * applet.
     *
     * Only available with AppletType_LibraryApplet on [6.0.0+].
     *
     * @see switchLib.services.Applet.appletHolderRequestExit
     *
     * @return ResultType
     */
    @:native("appletRequestExitToSelf")
    extern public static function appletRequestExitToSelf():ResultType;

    /**
     * CreateGameMovieTrimmer. Do not use this directly, use grcTrimGameMovie instead.
     *
     * Only available with AppletType_LibraryApplet on [4.0.0+].
     *
     * See also appletReserveResourceForMovieOperation and appletUnreserveResourceForMovieOperation.
     *
     * @param srv_out Output Service for grc IGameMovieTrimmer.
     * @param tmem TransferMemory
     *
     * @see switchLib.services.Grc.grcTrimGameMovie
     * @see switchLib.services.Applet.appletReserveResourceForMovieOperation
     * @see switchLib.services.Applet.appletUnreserveResourceForMovieOperation
     *
     * @return ResultType
     */
    @:native("appletCreateGameMovieTrimmer")
    extern public static function appletCreateGameMovieTrimmer(srv_out:Pointer<Service>, tmem:Pointer<TransferMemory>):ResultType;

    /**
     * ReserveResourceForMovieOperation. Must be used at some point prior to
     * appletCreateGameMovieTrimmer.
     *
     * Only available with AppletType_LibraryApplet on [5.0.0+].
     *
     * @see switchLib.services.Applet.appletCreateGameMovieTrimmer
     *
     * @return ResultType
     */
    @:native("appletReserveResourceForMovieOperation")
    extern public static function appletReserveResourceForMovieOperation():ResultType;

    /**
     * UnreserveResourceForMovieOperation. Must be used at some point after all finished with
     * GameMovieTrimmer usage (appletCreateGameMovieTrimmer).
     *
     * Only available with AppletType_LibraryApplet on [5.0.0+].
     *
     * @see switchLib.services.Applet.appletCreateGameMovieTrimmer
     *
     * @return ResultType
     */
    @:native("appletUnreserveResourceForMovieOperation")
    extern public static function appletUnreserveResourceForMovieOperation():ResultType;

    /**
     * Gets an array of userIds for the MainApplet AvailableUsers.
     *
     * Only available with AppletType_LibraryApplet on [6.0.0+].
     *
     * @param uids Output array of AccountUid.
     * @param count Size of the uids array in entries, must be at least ACC_USER_LIST_SIZE.
     * @param flag When true, this indicates that no users are available.
     * @param total_out Total output entries. This is -1 when flag is true.
     *
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("appletGetMainAppletAvailableUsers")
    extern public static function appletGetMainAppletAvailableUsers(uids:Pointer<AccountUid>, count:Int32, flag:Pointer<Bool>, total_out:Pointer<Int32>):ResultType;

    /**
     * SetApplicationMemoryReservation
     *
     * Only available with AppletType_LibraryApplet on [10.0.0+].
     *
     * An Application must be currently running.
     *
     * @param val Input value.
     *
     * @return ResultType
     */
    @:native("appletSetApplicationMemoryReservation")
    extern public static function appletSetApplicationMemoryReservation(val:UInt64):ResultType;

    /**
     * ShouldSetGpuTimeSliceManually
     *
     * Only available with AppletType_LibraryApplet on [10.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletShouldSetGpuTimeSliceManually")
    extern public static function appletShouldSetGpuTimeSliceManually(out:Pointer<Bool>):ResultType;

    /**
     * Stops forwarding the input to the foreground app.
     *
     * Only available with AppletType_OverlayApplet.
     *
     * You have to call this to receive inputs through the hid service when running as the overlay
     * applet.
     *
     * @return ResultType
     */
    @:native("appletBeginToWatchShortHomeButtonMessage")
    extern public static function appletBeginToWatchShortHomeButtonMessage():ResultType;

    /**
     * Forwards input to the foreground app.
     *
     * Only available with AppletType_OverlayApplet.
     *
     * After calling this the overlay applet won't receive any input until
     * appletBeginToWatchShortHomeButtonMessage is called again.
     *
     * @see switchLib.services.Applet.appletBeginToWatchShortHomeButtonMessage
     *
     * @return ResultType
     */
    @:native("appletEndToWatchShortHomeButtonMessage")
    extern public static function appletEndToWatchShortHomeButtonMessage():ResultType;

    /**
     * Gets the ApplicationId for displaying the logo screen during application launch.
     *
     * Only available with AppletType_OverlayApplet.
     *
     * @param application_id Output ApplicationId, 0 when no application is running.
     *
     * @return ResultType
     */
    @:native("appletGetApplicationIdForLogo")
    extern public static function appletGetApplicationIdForLogo(application_id:Pointer<UInt64>):ResultType;

    /**
     * Sets the GpuTimeSliceBoost.
     *
     * Only available with AppletType_OverlayApplet.
     *
     * @param val Input value.
     *
     * @return ResultType
     */
    @:native("appletSetGpuTimeSliceBoost")
    extern public static function appletSetGpuTimeSliceBoost(val:UInt64):ResultType;

    /**
     * Sets AutoSleepTimeAndDimmingTimeEnabled.
     *
     * Only available with AppletType_OverlayApplet on [2.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletSetAutoSleepTimeAndDimmingTimeEnabled")
    extern public static function appletSetAutoSleepTimeAndDimmingTimeEnabled(flag:Bool):ResultType;

    /**
     * TerminateApplicationAndSetReason
     *
     * Only available with AppletType_OverlayApplet on [2.0.0+].
     *
     * @param reason Result reason.
     *
     * @return ResultType
     */
    @:native("appletTerminateApplicationAndSetReason")
    extern public static function appletTerminateApplicationAndSetReason(reason:Result):ResultType;

    /**
     * Sets ScreenShotPermissionGlobally.
     *
     * Only available with AppletType_OverlayApplet on [3.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletSetScreenShotPermissionGlobally")
    extern public static function appletSetScreenShotPermissionGlobally(flag:Bool):ResultType;

    /**
     * Start the system-shutdown sequence. This will enter an infinite-sleep-loop on success.
     *
     * Only available with AppletType_OverlayApplet on [6.0.0+].
     *
     * @return ResultType
     */
    @:native("appletStartShutdownSequenceForOverlay")
    extern public static function appletStartShutdownSequenceForOverlay():ResultType;

    /**
     * Start the system-reboot sequence. This will enter an infinite-sleep-loop on success.
     *
     * Only available with AppletType_OverlayApplet on [6.0.0+].
     *
     * @return ResultType
     */
    @:native("appletStartRebootSequenceForOverlay")
    extern public static function appletStartRebootSequenceForOverlay():ResultType;

    /**
     * SetHealthWarningShowingState
     *
     * Only available with AppletType_OverlayApplet on [9.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletSetHealthWarningShowingState")
    extern public static function appletSetHealthWarningShowingState(flag:Bool):ResultType;

    /**
     * IsHealthWarningRequired
     *
     * Only available with AppletType_OverlayApplet on [10.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletIsHealthWarningRequired")
    extern public static function appletIsHealthWarningRequired(out:Pointer<Bool>):ResultType;

    /**
     * Enables HID input for the OverlayApplet, without disabling input for the foreground applet.
     * Generally appletBeginToWatchShortHomeButtonMessage / appletEndToWatchShortHomeButtonMessage
     * should be used instead.
     *
     * Only available with AppletType_OverlayApplet on [5.0.0+].
     *
     * @see switchLib.services.Applet.appletBeginToWatchShortHomeButtonMessage
     *
     * @return ResultType
     */
    @:native("appletBeginToObserveHidInputForDevelop")
    extern public static function appletBeginToObserveHidInputForDevelop():ResultType;

    /**
     * Reads the ThemeStorage for the current applet.
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [7.0.0+].
     *
     * offset(+size) must be <=0x400.
     *
     * @param buffer Output buffer data.
     * @param size Size to read.
     * @param offset Offset within the ThemeStorage.
     * @param transfer_size Actual read size.
     *
     * @return ResultType
     */
    @:native("appletReadThemeStorage")
    extern public static function appletReadThemeStorage(buffer:Pointer<Void>, size:SizeT, offset:UInt64, transfer_size:Pointer<UInt64>):ResultType;

    /**
     * Writes the ThemeStorage for the current applet.
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [7.0.0+].
     *
     * offset(+size) must be <=0x400.
     *
     * @param buffer Input buffer data.
     * @param size Size to write.
     * @param offset Offset within the ThemeStorage.
     *
     * @return ResultType
     */
    @:native("appletWriteThemeStorage")
    extern public static function appletWriteThemeStorage(buffer:ConstPointer<CppVoid>, size:SizeT, offset:UInt64):ResultType;

    /**
     * This is similar to appletPushToAppletBoundChannelForDebug (no DebugMode check), except the
     * used channel is loaded from elsewhere and must be in the range 31-32.
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [9.0.0+].
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletPushToAppletBoundChannelForDebug
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletPushToAppletBoundChannel")
    extern public static function appletPushToAppletBoundChannel(s:Pointer<AppletStorage>):ResultType;

    /**
     * This is similar to appletTryPopFromAppletBoundChannelForDebug (no DebugMode check), except
     * the used channel is loaded from elsewhere and must be in the range 31-32.
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [9.0.0+].
     *
     * @param s Storage object.
     *
     * @see switchLib.services.Applet.appletTryPopFromAppletBoundChannelForDebug
     *
     * @return ResultType
     */
    @:native("appletTryPopFromAppletBoundChannel")
    extern public static function appletTryPopFromAppletBoundChannel(s:Pointer<AppletStorage>):ResultType;

    /**
     * Gets the DisplayLogicalResolution.
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [8.0.0+].
     *
     * @param width Output width.
     * @param height Output height.
     *
     * @return ResultType
     */
    @:native("appletGetDisplayLogicalResolution")
    extern public static function appletGetDisplayLogicalResolution(width:Pointer<Int32>, height:Pointer<Int32>):ResultType;

    /**
     * Sets the DisplayMagnification. This is essentially layer image crop, for everything
     * non-Overlay.
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [8.0.0+].
     *
     * x and width are multiplied with the same width value returned by
     * appletGetDisplayLogicalResolution, so these should be in the range 0.0f-1.0f. Likewise for y
     * and height, except these are multipled with the height value.
     *
     * @param x X position.
     * @param y Y position.
     * @param width Width.
     * @param height Height.
     *
     * @see switchLib.services.Applet.appletGetDisplayLogicalResolution
     *
     * @return ResultType
     */
    @:native("appletSetDisplayMagnification")
    extern public static function appletSetDisplayMagnification(x:Float, y:Float, width:Float, height:Float):ResultType;

    /**
     * Sets whether HomeButtonDoubleClick is enabled.
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [8.0.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletSetHomeButtonDoubleClickEnabled")
    extern public static function appletSetHomeButtonDoubleClickEnabled(flag:Bool):ResultType;

    /**
     * Gets whether HomeButtonDoubleClick is enabled.
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [8.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletGetHomeButtonDoubleClickEnabled")
    extern public static function appletGetHomeButtonDoubleClickEnabled(out:Pointer<Bool>):ResultType;

    /**
     * IsHomeButtonShortPressedBlocked
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [10.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletIsHomeButtonShortPressedBlocked")
    extern public static function appletIsHomeButtonShortPressedBlocked(out:Pointer<Bool>):ResultType;

    /**
     * IsVrModeCurtainRequired
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [11.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("appletIsVrModeCurtainRequired")
    extern public static function appletIsVrModeCurtainRequired(out:Pointer<Bool>):ResultType;

    /**
     * SetCpuBoostRequestPriority
     *
     * Only available with AppletType_SystemApplet, AppletType_LibraryApplet, or
     * AppletType_OverlayApplet, on [11.0.0+].
     *
     * @param priority Priority
     *
     * @return ResultType
     */
    @:native("appletSetCpuBoostRequestPriority")
    extern public static function appletSetCpuBoostRequestPriority(priority:Int32):ResultType;

    /**
     * Open an AppletApplication for the currently running Application.
     *
     * Should not be used when no Application is running.
     *
     * Only available on [1.0.0-9.2.0].
     *
     * @param a AppletApplication
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletOpenMainApplication")
    extern public static function appletOpenMainApplication(a:Pointer<AppletApplication>):ResultType;

    /**
     * Perform SystemButtonPressing with the specified AppletSystemButtonType.
     *
     * @param type AppletSystemButtonType
     *
     * @see switchLib.services.AppletSystemButtonType
     *
     * @return ResultType
     */
    @:native("appletPerformSystemButtonPressing")
    extern public static function appletPerformSystemButtonPressing(type:AppletSystemButtonType):ResultType;

    /**
     * InvalidateTransitionLayer.
     *
     * @return ResultType
     */
    @:native("appletInvalidateTransitionLayer")
    extern public static function appletInvalidateTransitionLayer():ResultType;

    /**
     * Requests to launch the specified Application, with the specified users.
     *
     * Only available on [6.0.0+].
     *
     * @param application_id ApplicationId.
     * @param uids Input array of AccountUid.
     * @param total_uids Total input uids, must be <=ACC_USER_LIST_SIZE.
     * @param flag Whether to use the specified buffer to create a storage which will be pushed for
     * ::AppletLaunchParameterKind_UserChannel.
     * @param buffer Buffer containing the above storage data.
     * @param size Size of the storage buffer.
     *
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("appletRequestLaunchApplicationWithUserAndArgumentForDebug")
    extern public static function appletRequestLaunchApplicationWithUserAndArgumentForDebug(application_id:UInt64, uids:ConstPointer<AccountUid>, total_uids:Int32, flag:Bool, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * Gets the AppletResourceUsageInfo.
     *
     * Only available on [6.0.0+].
     *
     * @param info AppletResourceUsageInfo
     *
     * @see switchLib.services.AppletResourceUsageInfo
     *
     * @return ResultType
     */
    @:native("appletGetAppletResourceUsageInfo")
    extern public static function appletGetAppletResourceUsageInfo(info:Pointer<AppletResourceUsageInfo>):ResultType;

    /**
     * The channel must match the value already stored in state when the state value is non-zero,
     * otherwise an error is returned. When the state value is 0, the channel is written into state.
     * Then the input storage is pushed to the StorageChannel.
     *
     * Only available on [9.0.0+]. DebugMode must be enabled.
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     * @param channel Channel.
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletPushToAppletBoundChannelForDebug")
    extern public static function appletPushToAppletBoundChannelForDebug(s:Pointer<AppletStorage>, channel:Int32):ResultType;

    /**
     * The channel must not be 0 and must match the value previously saved by
     * appletPushToAppletBoundChannelForDebug, otherwise errors are returned. Then the output
     * storage is popped from the StorageChannel.
     *
     * Only available on [9.0.0+]. DebugMode must be enabled.
     *
     * @param s Storage object.
     * @param channel Channel.
     *
     * @see switchLib.services.Applet.appletPushToAppletBoundChannelForDebug
     *
     * @return ResultType
     */
    @:native("appletTryPopFromAppletBoundChannelForDebug")
    extern public static function appletTryPopFromAppletBoundChannelForDebug(s:Pointer<AppletStorage>, channel:Int32):ResultType;

    /**
     * Clears a StorageChannel, pushes the input storage there, and writes the ApplicationId into
     * state.
     *
     * Only available on [9.0.0+].
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     * @param application_id ApplicationId
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletAlarmSettingNotificationEnableAppEventReserve")
    extern public static function appletAlarmSettingNotificationEnableAppEventReserve(s:Pointer<AppletStorage>, application_id:UInt64):ResultType;

    /**
     * Clears the StorageChannel/saved-ApplicationId used by
     * appletAlarmSettingNotificationEnableAppEventReserve.
     *
     * Only available on [9.0.0+].
     *
     * @see switchLib.services.Applet.appletAlarmSettingNotificationEnableAppEventReserve
     *
     * @return ResultType
     */
    @:native("appletAlarmSettingNotificationDisableAppEventReserve")
    extern public static function appletAlarmSettingNotificationDisableAppEventReserve():ResultType;

    /**
     * Same as appletApplicationPushToNotificationStorageChannel except this uses the
     * MainApplication.
     *
     * Only available on [9.0.0+].
     *
     * @param buffer Input buffer.
     * @param size Input buffer size.
     *
     * @see switchLib.services.Applet.appletApplicationPushToNotificationStorageChannel
     *
     * @return ResultType
     */
    @:native("appletAlarmSettingNotificationPushAppEventNotify")
    extern public static function appletAlarmSettingNotificationPushAppEventNotify(buffer:ConstPointer<CppVoid>, size:UInt64):ResultType;

    /**
     * Clears a StorageChannel, pushes the input storage there, and writes the ApplicationId into
     * state.
     *
     * Only available on [9.0.0+].
     *
     * This uses appletStorageClose automatically.
     *
     * @param s Storage object.
     * @param application_id ApplicationId
     *
     * @see switchLib.services.Applet.appletStorageClose
     *
     * @return ResultType
     */
    @:native("appletFriendInvitationSetApplicationParameter")
    extern public static function appletFriendInvitationSetApplicationParameter(s:Pointer<AppletStorage>, application_id:UInt64):ResultType;

    /**
     * Clears the StorageChannel/saved-ApplicationId used by
     * appletFriendInvitationSetApplicationParameter.
     *
     * Only available on [9.0.0+].
     *
     * @see switchLib.services.Applet.appletFriendInvitationSetApplicationParameter
     *
     * @return ResultType
     */
    @:native("appletFriendInvitationClearApplicationParameter")
    extern public static function appletFriendInvitationClearApplicationParameter():ResultType;

    /**
     * Same as appletApplicationPushToFriendInvitationStorageChannel except this uses the
     * MainApplication.
     *
     * Only available on [9.0.0+].
     *
     * @param uid AccountUid
     * @param buffer Input buffer.
     * @param size Input buffer size.
     *
     * @see switchLib.services.Applet.appletApplicationPushToFriendInvitationStorageChannel
     * @see switchLib.services.AccountUid
     *
     * @return ResultType
     */
    @:native("appletFriendInvitationPushApplicationParameter")
    extern public static function appletFriendInvitationPushApplicationParameter(uid:AccountUid, buffer:ConstPointer<CppVoid>, size:UInt64):ResultType;

    /**
     * Creates a GeneralStorage with the specified Id and size.
     *
     * Only available on [18.0.0+].
     *
     * @param id Id value, high-byte must be 0.
     * @param size Storage size.
     *
     * @return ResultType
     */
    @:native("appletCreateGeneralStorageForDebug")
    extern public static function appletCreateGeneralStorageForDebug(id:UInt64, size:UInt64):ResultType;

    /**
     * Reads data from the buffer previously allocated by appletCreateGeneralStorageForDebug.
     *
     * Only available on [18.0.0+].
     *
     * @param buffer Output buffer.
     * @param size Output buffer size.
     * @param id Id value which was previously used with appletCreateGeneralStorageForDebug,
     * high-byte must be 0.
     * @param offset Offset in the storage.
     * @param out_size Output size.
     *
     * @see switchLib.services.Applet.appletCreateGeneralStorageForDebug
     *
     * @return ResultType
     */
    @:native("appletReadGeneralStorageForDebug")
    extern public static function appletReadGeneralStorageForDebug(buffer:Pointer<Void>, size:SizeT, id:UInt64, offset:UInt64, out_size:Pointer<UInt64>):ResultType;

    /**
     * Writes data to the buffer previously allocated by appletCreateGeneralStorageForDebug.
     *
     * Only available on [18.0.0+].
     *
     * @param buffer Input buffer.
     * @param size Input buffer size.
     * @param id Id value which was previously used with appletCreateGeneralStorageForDebug,
     * high-byte must be 0.
     * @param offset Offset in the storage.
     *
     * @see switchLib.services.Applet.appletCreateGeneralStorageForDebug
     *
     * @return ResultType
     */
    @:native("appletWriteGeneralStorageForDebug")
    extern public static function appletWriteGeneralStorageForDebug(buffer:ConstPointer<CppVoid>, size:SizeT, id:UInt64, offset:UInt64):ResultType;

    /**
     * SetTerminateResult
     *
     * Only available with AppletType_*Application. Or with AppletType_SystemApplet,
     * AppletType_LibraryApplet, or AppletType_OverlayApplet, on [9.0.0+].
     *
     * @param res Result
     *
     * @return ResultType
     */
    @:native("appletSetTerminateResult")
    extern public static function appletSetTerminateResult(res:Result):ResultType;

    /**
     * Gets the LaunchStorageInfo.
     *
     * Only available with AppletType_*Application on [2.0.0+], or with AppletType_LibraryApplet on
     * [9.0.0+].
     *
     * @param app_storageId Same as AppletApplicationLaunchProperty::app_storageId.
     * @param update_storageId Same as AppletApplicationLaunchProperty::update_storageId.
     *
     * @return ResultType
     */
    @:native("appletGetLaunchStorageInfoForDebug")
    extern public static function appletGetLaunchStorageInfoForDebug(app_storageId:Pointer<NcmStorageId>, update_storageId:Pointer<NcmStorageId>):ResultType;

    /**
     * Gets an Event which is signaled for GpuErrorDetected.
     *
     * Only available with AppletType_*Application on [8.0.0+], or with AppletType_LibraryApplet on
     * [9.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * Official sw waits on this Event from a seperate thread, triggering an abort when it's
     * signaled.
     *
     * @param out_event Output Event with autoclear=false.
     *
     * @return ResultType
     */
    @:native("appletGetGpuErrorDetectedSystemEvent")
    extern public static function appletGetGpuErrorDetectedSystemEvent(out_event:Pointer<Event>):ResultType;

    /**
     * Sets HandlingHomeButtonShortPressedEnabled.
     *
     * Only available with AppletType_OverlayApplet on [8.0.0+]. Or with
     * non-AppletType_OverlayApplet on [9.1.0+].
     *
     * @param flag Flag
     *
     * @return ResultType
     */
    @:native("appletSetHandlingHomeButtonShortPressedEnabled")
    extern public static function appletSetHandlingHomeButtonShortPressedEnabled(flag:Bool):ResultType;

    /**
     * Gets a notification message, see AppletMessage.
     *
     * @param msg
     *
     * @see switchLib.services.AppletMessage
     *
     * @return ResultType
     */
    @:native("appletGetMessage")
    extern public static function appletGetMessage(msg:Pointer<UInt32>):ResultType;

    /**
     * Processes the current applet status using the specified msg.
     *
     * @param msg Notification message, normally from appletGetMessage.
     *
     * @see switchLib.services.Applet.appletGetMessage
     *
     * @return Bool Whether the application should continue running.
     */
    @:native("appletProcessMessage")
    extern public static function appletProcessMessage(msg:UInt32):Bool;

    /**
     * Processes the current applet status. Generally used within a main loop.
     *
     * Uses appletGetMessage and appletProcessMessage internally.
     *
     * @see switchLib.services.Applet.appletGetMessage
     * @see switchLib.services.Applet.appletProcessMessage
     *
     * @return Bool Whether the application should continue running.
     */
    @:native("appletMainLoop")
    extern public static function appletMainLoop():Bool;

    /**
     * Sets up an applet status hook.
     *
     * @param cookie Hook cookie to use.
     * @param callback Function to call when applet's status changes.
     * @param param User-defined parameter to pass to the callback.
     */
    @:native("appletHook")
    extern public static function appletHook(cookie:Pointer<AppletHookCookie>, callback:AppletHookFn, param:Pointer<Void>):Void;

    /**
     * Removes an applet status hook.
     *
     * @param cookie Hook cookie to remove.
     */
    @:native("appletUnhook")
    extern public static function appletUnhook(cookie:Pointer<AppletHookCookie>):Void;

    /**
     * These return state which is updated by appletMainLoop() when notifications are received.
     *
     * @return Int
     */
    @:native("appletGetOperationMode")
    extern public static function appletGetOperationMode():Int;

    /**
     * @return Int
     */
    @:native("appletGetPerformanceMode")
    extern public static function appletGetPerformanceMode():Int;

    /**
     * @return Int
     */
    @:native("appletGetFocusState")
    extern public static function appletGetFocusState():Int;

    /**
     * Sets the current AppletFocusHandlingMode.
     *
     * Should only be called with AppletType_Application.
     *
     * @param mode
     *
     * @see switchLib.services.AppletFocusHandlingMode
     *
     * @return ResultType
     */
    @:native("appletSetFocusHandlingMode")
    extern public static function appletSetFocusHandlingMode(mode:AppletFocusHandlingMode):ResultType;

    /**
     * GetNsRightsEnvironmentHandle.
     *
     * Only available on [6.0.0+].
     *
     * @param a AppletApplication
     * @param handle Output NsRightsEnvironmentHandle.
     *
     * @see switchLib.services.AppletApplication
     *
     * @return ResultType
     */
    @:native("appletApplicationGetNsRightsEnvironmentHandle")
    extern public static function appletApplicationGetNsRightsEnvironmentHandle(a:Pointer<AppletApplication>, handle:Pointer<UInt64>):ResultType;

    /**
     * Creates a HandleStorage.
     *
     * Only available on [2.0.0+].
     *
     * @param s Storage object.
     * @param inval Arbitrary input value.
     * @param handle Arbitrary input handle.
     *
     * @return ResultType
     */
    @:native("appletCreateHandleStorage")
    extern public static function appletCreateHandleStorage(s:Pointer<AppletStorage>, inval:Int64, handle:UInt32):ResultType;

    /**
     * Creates a HandleStorage using TransferMemory. Wrapper for appletCreateHandleStorage.
     *
     * @param s Storage object.
     * @param buffer TransferMemory buffer, will be automatically allocated if NULL.
     * @param size Size of storage.
     *
     * @see switchLib.services.Applet.appletCreateHandleStorage
     *
     * @return ResultType
     */
    @:native("appletCreateHandleStorageTmem")
    extern public static function appletCreateHandleStorageTmem(s:Pointer<AppletStorage>, buffer:CppVoid, size:Int64):ResultType;

    /**
     * Gets the IndirectLayerProducerHandle.
     *
     * Only available with AppletType_LibraryApplet on [2.0.0+].
     *
     * @param out Output IndirectLayerProducerHandle.
     *
     * @return ResultType
     */
    @:native("appletGetIndirectLayerProducerHandle")
    extern public static function appletGetIndirectLayerProducerHandle(out:Pointer<UInt64>):ResultType;

    /**
     * Same as appletGetSystemSharedLayerHandle except this just gets the SharedBufferHandle.
     *
     * Only available with [5.0.0+]. Not usable with AppletType_*Application.
     *
     * @param SharedBufferHandle Output System SharedBufferHandle.
     *
     * @see switchLib.services.Applet.appletGetSystemSharedLayerHandle
     *
     * @return ResultType
     */
    @:native("appletGetSystemSharedBufferHandle")
    extern public static function appletGetSystemSharedBufferHandle(SharedBufferHandle:Pointer<UInt64>):ResultType;

    /**
     * Gets the System SharedBufferHandle and SharedLayerHandle.
     *
     * Only available with [4.0.0+]. Not usable with AppletType_*Application.
     *
     * @param SharedBufferHandle Output System SharedBufferHandle.
     * @param SharedLayerHandle Output System SharedLayerHandle.
     *
     * @return ResultType
     */
    @:native("appletGetSystemSharedLayerHandle")
    extern public static function appletGetSystemSharedLayerHandle(SharedBufferHandle:Pointer<UInt64>, SharedLayerHandle:Pointer<UInt64>):ResultType;

    /**
     * Close an AppletGpuErrorHandler.
     *
     * @param g AppletGpuErrorHandler
     *
     * @see switchLib.services.AppletGpuErrorHandler
     */
    @:native("appletGpuErrorHandlerClose")
    extern public static function appletGpuErrorHandlerClose(g:Pointer<AppletGpuErrorHandler>):Void;

    /**
     * FinishManualGpuErrorHandling
     *
     * @param g AppletGpuErrorHandler
     *
     * @see switchLib.services.AppletGpuErrorHandler
     *
     * @return ResultType
     */
    @:native("appletGpuErrorHandlerFinishManualGpuErrorHandling")
    extern public static function appletGpuErrorHandlerFinishManualGpuErrorHandling(g:Pointer<AppletGpuErrorHandler>):ResultType;

    /**
     * GetManualGpuErrorDetectionSystemEvent
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param g AppletGpuErrorHandler
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.AppletGpuErrorHandler
     *
     * @return ResultType
     */
    @:native("appletGpuErrorHandlerGetManualGpuErrorDetectionSystemEvent")
    extern public static function appletGpuErrorHandlerGetManualGpuErrorDetectionSystemEvent(g:Pointer<AppletGpuErrorHandler>, out_event:Pointer<Event>):ResultType;

    /**
     * GetManualGpuErrorInfo
     *
     * @param g AppletGpuErrorHandler
     * @param buffer Output buffer.
     * @param size Output buffer size, must be >= the output size from
     * appletGpuErrorHandlerGetManualGpuErrorInfoSize.
     * @param out Output value.
     *
     * @see switchLib.services.AppletGpuErrorHandler
     * @see switchLib.services.Applet.appletGpuErrorHandlerGetManualGpuErrorInfoSize
     *
     * @return ResultType
     */
    @:native("appletGpuErrorHandlerGetManualGpuErrorInfo")
    extern public static function appletGpuErrorHandlerGetManualGpuErrorInfo(g:Pointer<AppletGpuErrorHandler>, buffer:CppVoid, size:SizeT, out:Pointer<UInt64>):ResultType;

    /**
     * Gets the size of the info available with appletGpuErrorHandlerGetManualGpuErrorInfo.
     *
     * @param g AppletGpuErrorHandler
     * @param out Output size.
     *
     * @see switchLib.services.Applet.appletGpuErrorHandlerGetManualGpuErrorInfo
     * @see switchLib.services.AppletGpuErrorHandler
     *
     * @return ResultType
     */
    @:native("appletGpuErrorHandlerGetManualGpuErrorInfoSize")
    extern public static function appletGpuErrorHandlerGetManualGpuErrorInfoSize(g:Pointer<AppletGpuErrorHandler>, out:Pointer<UInt64>):ResultType;

    /**
     * Gets the IndirectLayerConsumerHandle loaded during appletCreateLibraryApplet, on [2.0.0+].
     *
     * Only available when LibAppletMode is ::LibAppletMode_BackgroundIndirect.
     *
     * @param h AppletHolder object.
     * @param out Output IndirectLayerConsumerHandle.
     *
     * @see switchLib.services.Applet.appletCreateLibraryApplet
     * @see switchLib.services.LibAppletMode
     *
     * @return ResultType
     */
    @:native("appletHolderGetIndirectLayerConsumerHandle")
    extern public static function appletHolderGetIndirectLayerConsumerHandle(h:Pointer<AppletHolder>, out:Pointer<UInt64>):ResultType;

    /**
     * Opens an AppletGpuErrorHandler.
     *
     * The cached value loaded from setsysGetDebugModeFlag must be 1, otherwise an error is
     * returned.
     *
     * Only available with [11.0.0+].
     *
     * @param g AppletGpuErrorHandler
     *
     * @see switchLib.services.AppletGpuErrorHandler
     * @see switchLib.services.Set.setsysGetDebugModeFlag
     *
     * @return ResultType
     */
    @:native("appletOpenMyGpuErrorHandler")
    extern public static function appletOpenMyGpuErrorHandler(g:Pointer<AppletGpuErrorHandler>):ResultType;

    /**
     * Sets whether ::AppletMessage_RequestToDisplay is enabled.
     *
     * Sets an internal state flag. When the input flag is 0, this will in additional run the same
     * code as appletApproveToDisplay.
     *
     * @param flag Flag
     *
     * @see switchLib.services.Applet.appletApproveToDisplay
     *
     * @return ResultType
     */
    @:native("appletSetHandlesRequestToDisplay")
    extern public static function appletSetHandlesRequestToDisplay(flag:Bool):ResultType;

    /**
     * Gets data for a HandleStorage originally from appletCreateHandleStorage input.
     *
     * Only available on [2.0.0+].
     *
     * @param s Storage object.
     * @param out Output value.
     * @param handle Output handle.
     *
     * @see switchLib.services.Applet.appletCreateHandleStorage
     *
     * @return ResultType
     */
    @:native("appletStorageGetHandle")
    extern public static function appletStorageGetHandle(s:Pointer<AppletStorage>, out:Pointer<Int64>, handle:Pointer<UInt32>):ResultType;
}

/**
 * OperationMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletOperationMode")
extern enum abstract AppletOperationMode(Int) from Int to Int {
    /**
     * Handheld
     */
    @:native("AppletOperationMode_Handheld")
    var AppletOperationMode_Handheld;

    /**
     * Console (Docked / TV-mode)
     */
    @:native("AppletOperationMode_Console")
    var AppletOperationMode_Console;
}

/**
 * applet hook types.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletHookType")
extern class AppletHookType {
    /**
     * ::AppletMessage_FocusStateChanged
     */
    @:native("AppletHookType_OnFocusState")
    extern public static var AppletHookType_OnFocusState(default, never):Int;

    /**
     * ::AppletMessage_OperationModeChanged
     */
    @:native("AppletHookType_OnOperationMode")
    extern public static var AppletHookType_OnOperationMode(default, never):Int;

    /**
     * ::AppletMessage_PerformanceModeChanged
     */
    @:native("AppletHookType_OnPerformanceMode")
    extern public static var AppletHookType_OnPerformanceMode(default, never):Int;

    /**
     * ::AppletMessage_ExitRequested
     */
    @:native("AppletHookType_OnExitRequest")
    extern public static var AppletHookType_OnExitRequest(default, never):Int;

    /**
     * ::AppletMessage_Resume
     */
    @:native("AppletHookType_OnResume")
    extern public static var AppletHookType_OnResume(default, never):Int;

    /**
     * ::AppletMessage_CaptureButtonShortPressed
     */
    @:native("AppletHookType_OnCaptureButtonShortPressed")
    extern public static var AppletHookType_OnCaptureButtonShortPressed(default, never):Int;

    /**
     * ::AppletMessage_AlbumScreenShotTaken
     */
    @:native("AppletHookType_OnAlbumScreenShotTaken")
    extern public static var AppletHookType_OnAlbumScreenShotTaken(default, never):Int;

    /**
     * ::AppletMessage_RequestToDisplay
     */
    @:native("AppletHookType_RequestToDisplay")
    extern public static var AppletHookType_RequestToDisplay(default, never):Int;

    /**
     * Number of applet hook types.
     */
    @:native("AppletHookType_Max")
    extern public static var AppletHookType_Max(default, never):Int;
}

/**
 * AppletMessage, for appletGetMessage. See also AppletHookType.
 *
 * @see switchLib.services.Applet.appletGetMessage
 * @see switchLib.services.AppletHookType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletMessage")
extern class AppletMessage {
    /**
     * Exit request.
     */
    @:native("AppletMessage_ExitRequest")
    extern public static var AppletMessage_ExitRequest(default, never):Int;

    /**
     * FocusState changed.
     */
    @:native("AppletMessage_FocusStateChanged")
    extern public static var AppletMessage_FocusStateChanged(default, never):Int;

    /**
     * Current applet execution was resumed.
     */
    @:native("AppletMessage_Resume")
    extern public static var AppletMessage_Resume(default, never):Int;

    /**
     * OperationMode changed.
     */
    @:native("AppletMessage_OperationModeChanged")
    extern public static var AppletMessage_OperationModeChanged(default, never):Int;

    /**
     * PerformanceMode changed.
     */
    @:native("AppletMessage_PerformanceModeChanged")
    extern public static var AppletMessage_PerformanceModeChanged(default, never):Int;

    /**
     * Display requested, see appletApproveToDisplay.
     *
     * @see switchLib.services.Applet.appletApproveToDisplay
     */
    @:native("AppletMessage_RequestToDisplay")
    extern public static var AppletMessage_RequestToDisplay(default, never):Int;

    /**
     * Capture button was short-pressed.
     */
    @:native("AppletMessage_CaptureButtonShortPressed")
    extern public static var AppletMessage_CaptureButtonShortPressed(default, never):Int;

    /**
     * Screenshot was taken.
     */
    @:native("AppletMessage_AlbumScreenShotTaken")
    extern public static var AppletMessage_AlbumScreenShotTaken(default, never):Int;

    /**
     * AlbumRecordingSaved
     */
    @:native("AppletMessage_AlbumRecordingSaved")
    extern public static var AppletMessage_AlbumRecordingSaved(default, never):Int;
}

/**
 * FocusState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletFocusState")
extern enum abstract AppletFocusState(Int) from Int to Int {
    /**
     * Applet is focused.
     */
    @:native("AppletFocusState_InFocus")
    var AppletFocusState_InFocus;

    /**
     * Out of focus - LibraryApplet open.
     */
    @:native("AppletFocusState_OutOfFocus")
    var AppletFocusState_OutOfFocus;

    /**
     * Out of focus - HOME menu open / console is sleeping.
     */
    @:native("AppletFocusState_Background")
    var AppletFocusState_Background;
}

/**
 * ProgramSpecifyKind for the ExecuteProgram cmd. Controls the type of the u64 passed to the
 * ExecuteProgram cmd.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletProgramSpecifyKind")
extern class AppletProgramSpecifyKind {
    /**
     * u8 ProgramIndex.
     */
    @:native("AppletProgramSpecifyKind_ExecuteProgram")
    extern public static var AppletProgramSpecifyKind_ExecuteProgram(default, never):Int;

    /**
     * u64 application_id. Only available when DebugMode is enabled.
     */
    @:native("AppletProgramSpecifyKind_JumpToSubApplicationProgramForDevelopment")
    extern public static var AppletProgramSpecifyKind_JumpToSubApplicationProgramForDevelopment(default, never):Int;

    /**
     * u64 = value 0.
     */
    @:native("AppletProgramSpecifyKind_RestartProgram")
    extern public static var AppletProgramSpecifyKind_RestartProgram(default, never):Int;
}

/**
 * GpuErrorHandler
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletGpuErrorHandler")
@:structAccess
extern class AppletGpuErrorHandler {
    /**
     * IGpuErrorHandler
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Used by appletInitialize with __nx_applet_AppletAttribute for cmd OpenLibraryAppletProxy
 * (AppletType_LibraryApplet), on [3.0.0+]. The default for this struct is all-zero.
 *
 * @see switchLib.services.Applet.appletInitialize
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletAttribute")
@:structAccess
extern class AppletAttribute {
    /**
     * Flag. When non-zero, two state fields are set to 1.
     */
    @:native("flag")
    extern public var flag:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AppletProcessLaunchReason, from GetLaunchReason.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletProcessLaunchReason")
@:structAccess
extern class AppletProcessLaunchReason {
    /**
     * When non-zero, indicates that OpenCallingLibraryApplet should be used.
     */
    @:native("flag")
    extern public var flag:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Cached info for the current LibraryApplet, from appletGetAppletInfo.
 *
 * @see appletGetAppletInfo (switch/services/applet.h)
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletInfo")
@:structAccess
extern class AppletInfo {
    /**
     * Output from appletGetLibraryAppletInfo.
     *
     * @see switchLib.services.Applet.appletGetLibraryAppletInfo
     */
    @:native("info")
    extern public var info:LibAppletInfo;

    /**
     * Loaded from AppletProcessLaunchReason::flag, indicates that the below AppletHolder is
     * initialized.
     */
    @:native("caller_flag")
    extern public var caller_flag:Bool;

    /**
     * AppletHolder for the CallingLibraryApplet, automatically closed by appletExit when needed.
     *
     * @see switchLib.services.AppletHolder
     * @see switchLib.services.Applet.appletExit
     */
    @:native("caller")
    extern public var caller:AppletHolder;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LibAppletExitReason")

/**
 * LibraryAppletExitReason
 */
extern class LibAppletExitReason {
    /**
     * LibAppletExitReason Normal
     */
    @:native("LibAppletExitReason_Normal")
    extern public static var LibAppletExitReason_Normal(default, never):Int;

    /**
     * LibAppletExitReason Canceled
     */
    @:native("LibAppletExitReason_Canceled")
    extern public static var LibAppletExitReason_Canceled(default, never):Int;

    /**
     * LibAppletExitReason Abnormal
     */
    @:native("LibAppletExitReason_Abnormal")
    extern public static var LibAppletExitReason_Abnormal(default, never):Int;

    /**
     * LibAppletExitReason Unexpected
     */
    @:native("LibAppletExitReason_Unexpected")
    extern public static var LibAppletExitReason_Unexpected(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletApplicationExitReason")

/**
 * AppletApplicationExitReason
 */
extern class AppletApplicationExitReason {
    /**
     * AppletApplicationExitReason Normal
     */
    @:native("AppletApplicationExitReason_Normal")
    extern public static var AppletApplicationExitReason_Normal(default, never):Int;

    /**
     * AppletApplicationExitReason Unknown1
     */
    @:native("AppletApplicationExitReason_Unknown1")
    extern public static var AppletApplicationExitReason_Unknown1(default, never):Int;

    /**
     * AppletApplicationExitReason Unknown2
     */
    @:native("AppletApplicationExitReason_Unknown2")
    extern public static var AppletApplicationExitReason_Unknown2(default, never):Int;

    /**
     * AppletApplicationExitReason Unknown3
     */
    @:native("AppletApplicationExitReason_Unknown3")
    extern public static var AppletApplicationExitReason_Unknown3(default, never):Int;

    /**
     * AppletApplicationExitReason Unknown4
     */
    @:native("AppletApplicationExitReason_Unknown4")
    extern public static var AppletApplicationExitReason_Unknown4(default, never):Int;

    /**
     * AppletApplicationExitReason Unknown5
     */
    @:native("AppletApplicationExitReason_Unknown5")
    extern public static var AppletApplicationExitReason_Unknown5(default, never):Int;
    @:native("AppletApplicationExitReason_Unexpected")
    extern public static var AppletApplicationExitReason_Unexpected(default, never):Int;
}

/**
 * AppletType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletType")
extern enum abstract AppletType(Int) from Int to Int {
    @:native("AppletType_None")
    var AppletType_None;
    @:native("AppletType_Default")
    var AppletType_Default;
    @:native("AppletType_Application")
    var AppletType_Application;
    @:native("AppletType_SystemApplet")
    var AppletType_SystemApplet;
    @:native("AppletType_LibraryApplet")
    var AppletType_LibraryApplet;
    @:native("AppletType_OverlayApplet")
    var AppletType_OverlayApplet;
    @:native("AppletType_SystemApplication")
    var AppletType_SystemApplication;
}

/**
 * IApplicationAccessor container.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletApplication")
@:structAccess
extern class AppletApplication {
    /**
     * IApplicationAccessor
     */
    @:native("s")
    extern public var s:Service;

    /**
     * Output from GetAppletStateChangedEvent, autoclear=false.
     */
    @:native("StateChangedEvent")
    extern public var StateChangedEvent:Event;

    /**
     * Set by appletApplicationJoin using the output from cmd GetResult, see
     * AppletApplicationExitReason.
     *
     * @see switchLib.services.Applet.appletApplicationJoin
     * @see switchLib.services.AppletApplicationExitReason
     */
    @:native("exitreason")
    extern public var exitreason:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationAttribute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletApplicationAttribute")
@:structAccess
extern class AppletApplicationAttribute {
    /**
     * Default is 0 for non-Quest. Only used when non-zero: unknown value in seconds.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Default is 0 for non-Quest. Only used when non-zero: unknown value in seconds.
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt32;

    /**
     * Audio volume. Must be in the range of 0.0f-1.0f. The default is 1.0f.
     */
    @:native("volume")
    extern public var volume:Float;

    /**
     * Unused. Default is 0.
     */
    @:native("unused")
    extern public var unused:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Attributes for launching applications for Quest.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletApplicationAttributeForQuest")
@:structAccess
extern class AppletApplicationAttributeForQuest {
    /**
     * See AppletApplicationAttribute::unk_x0.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * See AppletApplicationAttribute::unk_x4.
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt32;

    /**
     * [7.0.0+] See AppletApplicationAttribute::volume.
     */
    @:native("volume")
    extern public var volume:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationLaunchProperty
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletApplicationLaunchProperty")
@:structAccess
extern class AppletApplicationLaunchProperty {
    /**
     * ApplicationId.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Application version.
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * NcmStorageId for the Application.
     *
     * @see switchLib.services.NcmStorageId
     */
    @:native("app_storageId")
    extern public var app_storageId:UInt8;

    /**
     * NcmStorageId for the Application update.
     *
     * @see switchLib.services.NcmStorageId
     */
    @:native("update_storageId")
    extern public var update_storageId:UInt8;

    /**
     * Unknown.
     */
    @:native("unk_xa")
    extern public var unk_xa:UInt8;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationLaunchRequestInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletApplicationLaunchRequestInfo")
@:structAccess
extern class AppletApplicationLaunchRequestInfo {
    /**
     * Unknown. The default is 0x0 with appletCreateSystemApplication, 0x3 with
     * appletCreateApplication.
     *
     * @see switchLib.services.Applet.appletCreateSystemApplication
     * @see switchLib.services.Applet.appletCreateApplication
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Unknown. The default is 0x0 with appletCreateSystemApplication, 0x3 with
     * appletCreateApplication.
     *
     * @see switchLib.services.Applet.appletCreateSystemApplication
     * @see switchLib.services.Applet.appletCreateApplication
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt32;

    /**
     * Unknown. The default is 0x0.
     */
    @:native("unk_x8")
    extern public var unk_x8:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * CaptureSharedBuffer for the IDisplayController commands.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletCaptureSharedBuffer")
@:structAccess
extern class AppletCaptureSharedBuffer {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * FocusHandlingMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletFocusHandlingMode")
@:structAccess
extern class AppletFocusHandlingMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LibraryApplet state.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletHolder")
@:structAccess
extern class AppletHolder {
    /**
     * ILibraryAppletAccessor
     */
    @:native("s")
    extern public var s:Service;

    /**
     * Output from GetAppletStateChangedEvent, autoclear=false.
     */
    @:native("StateChangedEvent")
    extern public var StateChangedEvent:Event;

    /**
     * Output from GetPopInteractiveOutDataEvent, autoclear=false.
     */
    @:native("PopInteractiveOutDataEvent")
    extern public var PopInteractiveOutDataEvent:Event;

    /**
     * See ref LibAppletMode.
     *
     * @see switchLib.services.LibAppletMode
     */
    @:native("mode")
    extern public var mode:LibAppletMode;

    /**
     * Output from GetIndirectLayerConsumerHandle on [2.0.0+].
     */
    @:native("layer_handle")
    extern public var layer_handle:UInt64;

    /**
     * When set, indicates that the LibraryApplet is creating itself.
     */
    @:native("creating_self")
    extern public var creating_self:Bool;

    /**
     * Set by appletHolderJoin using the output from cmd GetResult, see LibAppletExitReason.
     *
     * @see switchLib.services.Applet.appletHolderJoin
     * @see switchLib.services.LibAppletExitReason
     */
    @:native("exitreason")
    extern public var exitreason:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AppletHookCookie structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletHookCookie")
@:structAccess
extern class AppletHookCookie {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AppletId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletId")
@:structAccess
extern class AppletId {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IdentityInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletIdentityInfo")
@:structAccess
extern class AppletIdentityInfo {
    /**
     * AppletId
     *
     * @see switchLib.services.AppletId
     */
    @:native("appletId")
    extern public var appletId:AppletId;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * ApplicationId, only set with appletId == ::AppletId_application.
     */
    @:native("application_id")
    extern public var application_id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Extension values for appletSetIdleTimeDetectionExtension / appletGetIdleTimeDetectionExtension,
 * for extending user inactivity detection.
 *
 * @see switchLib.services.Applet.appletSetIdleTimeDetectionExtension
 * @see switchLib.services.Applet.appletGetIdleTimeDetectionExtension
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletIdleTimeDetectionExtension")
@:structAccess
extern class AppletIdleTimeDetectionExtension {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Input policy values for appletSetInputDetectionPolicy.
 *
 * @see switchLib.services.Applet.appletSetInputDetectionPolicy
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletInputDetectionPolicy")
@:structAccess
extern class AppletInputDetectionPolicy {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LaunchParameterKind
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletLaunchParameterKind")
@:structAccess
extern class AppletLaunchParameterKind {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LockAccessor
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletLockAccessor")
@:structAccess
extern class AppletLockAccessor {
    /**
     * ILockAccessor
     */
    @:native("s")
    extern public var s:Service;

    /**
     * Event from the GetEvent cmd, with autoclear=false.
     */
    @:native("event")
    extern public var event:Event;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AppletResourceUsageInfo, from appletGetAppletResourceUsageInfo.
 *
 * @see switchLib.services.Applet.appletGetAppletResourceUsageInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletResourceUsageInfo")
@:structAccess
extern class AppletResourceUsageInfo {
    /**
     * Unknown counter.
     */
    @:native("counter0")
    extern public var counter0:UInt32;

    /**
     * Unknown counter.
     */
    @:native("counter1")
    extern public var counter1:UInt32;

    /**
     * Output from ns cmd GetRightsEnvironmentCountForDebug.
     */
    @:native("counter2")
    extern public var counter2:UInt32;

    /**
     * Always zero.
     */
    @:native("unused")
    extern public var unused:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Permission values for appletSetScreenShotPermission.
 *
 * @see switchLib.services.Applet.appletSetScreenShotPermission
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletScreenShotPermission")
@:structAccess
extern class AppletScreenShotPermission {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * applet IStorage
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletStorage")
@:structAccess
extern class AppletStorage {
    /**
     * IStorage
     */
    @:native("s")
    extern public var s:Service;

    /**
     * TransferMemory
     */
    @:native("tmem")
    extern public var tmem:TransferMemory;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Type values for appletPerformSystemButtonPressingIfInFocus.
 *
 * @see switchLib.services.Applet.appletPerformSystemButtonPressingIfInFocus
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletSystemButtonType")
@:structAccess
extern class AppletSystemButtonType {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ThemeColorType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletThemeColorType")
@:structAccess
extern class AppletThemeColorType {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Mode values for appletSetTvPowerStateMatchingMode.
 *
 * @see switchLib.services.Applet.appletSetTvPowerStateMatchingMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletTvPowerStateMatchingMode")
@:structAccess
extern class AppletTvPowerStateMatchingMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * WindowOriginMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletWindowOriginMode")
@:structAccess
extern class AppletWindowOriginMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Input mode values for appletSetWirelessPriorityMode.
 *
 * @see switchLib.services.Applet.appletSetWirelessPriorityMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletWirelessPriorityMode")
@:structAccess
extern class AppletWirelessPriorityMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LibraryAppletInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LibAppletInfo")
@:structAccess
extern class LibAppletInfo {
    /**
     * AppletId
     *
     * @see switchLib.services.AppletId
     */
    @:native("appletId")
    extern public var appletId:AppletId;

    /**
     * LibAppletMode
     *
     * @see switchLib.services.LibAppletMode
     */
    @:native("mode")
    extern public var mode:LibAppletMode;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LibraryAppletMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LibAppletMode")
@:structAccess
extern class LibAppletMode {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * applet hook function.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AppletHookFn")
@:structAccess
extern class AppletHookFn {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
