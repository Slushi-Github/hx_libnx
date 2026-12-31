// sm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * @author plutoo
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Sm {
    /**
     * Initializes SM.
     *
     * This function is already called in the default application startup code (before main() is
     * called).
     *
     * @return ResultType
     */
    @:native("smInitialize")
    extern public static function smInitialize():ResultType;

    /**
     * Uninitializes SM.
     *
     * This function is already handled in the default application exit code (after main() returns).
     */
    @:native("smExit")
    extern public static function smExit():Void;

    /**
     * Requests a service from SM, allowing overrides.
     *
     * @param service_out Service structure which will be filled in.
     * @param name Name of the service to request.
     *
     * @return ResultType
     */
    @:native("smGetServiceWrapper")
    extern public static function smGetServiceWrapper(service_out:Pointer<Service>, name:SmServiceName):ResultType;

    /**
     * Requests a service from SM, as an IPC session handle directly
     *
     * @param handle_out Variable containing IPC session handle.
     * @param name Name of the service to request.
     *
     * @return ResultType
     */
    @:native("smGetServiceOriginal")
    extern public static function smGetServiceOriginal(handle_out:Pointer<UInt32>, name:SmServiceName):ResultType;

    /**
     * Retrieves an overriden service in the homebrew environment.
     *
     * @param name Name of the service to request.
     *
     * @return UInt32 IPC session handle.
     */
    @:native("smGetServiceOverride")
    extern public static function smGetServiceOverride(name:SmServiceName):UInt32;

    /**
     * Creates and registers a new service within SM.
     *
     * @param handle_out Variable containing IPC port handle.
     * @param name Name of the service.
     * @param is_light "Is light"
     * @param max_sessions Maximum number of concurrent sessions that the service will accept.
     *
     * @return ResultType
     */
    @:native("smRegisterService")
    extern public static function smRegisterService(handle_out:Pointer<UInt32>, name:SmServiceName, is_light:Bool, max_sessions:Int32):ResultType;

    /**
     * Same as smRegisterService, but always using cmif serialization.
     *
     * @param handle_out
     * @param name
     * @param is_light
     * @param max_sessions
     *
     * @see switchLib.services.Sm.smRegisterService
     *
     * @return ResultType
     */
    @:native("smRegisterServiceCmif")
    extern public static function smRegisterServiceCmif(handle_out:Pointer<UInt32>, name:SmServiceName, is_light:Bool, max_sessions:Int32):ResultType;

    /**
     * Same as smRegisterService, but always using tipc serialization.
     *
     * @param handle_out
     * @param name
     * @param is_light
     * @param max_sessions
     *
     * @see switchLib.services.Sm.smRegisterService
     *
     * @return ResultType
     */
    @:native("smRegisterServiceTipc")
    extern public static function smRegisterServiceTipc(handle_out:Pointer<UInt32>, name:SmServiceName, is_light:Bool, max_sessions:Int32):ResultType;

    /**
     * Unregisters a previously registered service in SM.
     *
     * @param name Name of the service.
     *
     * @return ResultType
     */
    @:native("smUnregisterService")
    extern public static function smUnregisterService(name:SmServiceName):ResultType;

    /**
     * Same as smUnregisterService, but always using cmif serialization.
     *
     * @param name
     *
     * @see switchLib.services.Sm.smUnregisterService
     *
     * @return ResultType
     */
    @:native("smUnregisterServiceCmif")
    extern public static function smUnregisterServiceCmif(name:SmServiceName):ResultType;

    /**
     * Same as smUnregisterService, but always using tipc serialization.
     *
     * @param name
     *
     * @see switchLib.services.Sm.smUnregisterService
     *
     * @return ResultType
     */
    @:native("smUnregisterServiceTipc")
    extern public static function smUnregisterServiceTipc(name:SmServiceName):ResultType;

    /**
     * Detaches the current SM session.
     *
     * After this function is called, the rest of the SM API cannot be used.
     *
     * Only available on [11.0.0-11.0.1], or Atmosphère.
     *
     * @return ResultType
     */
    @:native("smDetachClient")
    extern public static function smDetachClient():ResultType;

    /**
     * Same as smDetachClient, but always using cmif serialization.
     *
     * @see switchLib.services.Sm.smDetachClient
     *
     * @return ResultType
     */
    @:native("smDetachClientCmif")
    extern public static function smDetachClientCmif():ResultType;

    /**
     * Same as smDetachClient, but always using tipc serialization.
     *
     * @see switchLib.services.Sm.smDetachClient
     *
     * @return ResultType
     */
    @:native("smDetachClientTipc")
    extern public static function smDetachClientTipc():ResultType;

    /**
     * Overrides a service with a custom IPC service handle.
     *
     * @param name Name of the service.
     * @param handle IPC session handle.
     */
    @:native("smAddOverrideHandle")
    extern public static function smAddOverrideHandle(name:SmServiceName, handle:UInt32):Void;
}

/**
 * Structure representing a service name (null terminated, remaining characters set to zero).
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SmServiceName")
@:structAccess
extern class SmServiceName {
    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
