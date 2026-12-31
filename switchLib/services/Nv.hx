// nv.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * NvServiceType, for __nx_nv_service_type.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NvServiceType")
extern class NvServiceType {
    /**
     * This is the default. Automatically select the type using appletGetAppletType.
     *
     * @see switchLib.services.Applet.appletGetAppletType
     */
    @:native("NvServiceType_Auto")
    extern public static var NvServiceType_Auto(default, never):Int;

    /**
     * Initializes nvdrv.
     */
    @:native("NvServiceType_Application")
    extern public static var NvServiceType_Application(default, never):Int;

    /**
     * Initializes nvdrv:a.
     */
    @:native("NvServiceType_Applet")
    extern public static var NvServiceType_Applet(default, never):Int;

    /**
     * Initializes nvdrv:s.
     */
    @:native("NvServiceType_System")
    extern public static var NvServiceType_System(default, never):Int;

    /**
     * Initializes nvdrv:t.
     */
    @:native("NvServiceType_Factory")
    extern public static var NvServiceType_Factory(default, never):Int;
}

/**
 * NvEventId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NvEventId")
extern class NvEventId {
    /**
     * NvEventId Gpu SmException BptIntReport
     */
    @:native("NvEventId_Gpu_SmException_BptIntReport")
    extern public static var NvEventId_Gpu_SmException_BptIntReport(default, never):Int;

    /**
     * NvEventId Gpu SmException BptPauseReport
     */
    @:native("NvEventId_Gpu_SmException_BptPauseReport")
    extern public static var NvEventId_Gpu_SmException_BptPauseReport(default, never):Int;

    /**
     * NvEventId Gpu ErrorNotifier
     */
    @:native("NvEventId_Gpu_ErrorNotifier")
    extern public static var NvEventId_Gpu_ErrorNotifier(default, never):Int;

    /**
     * NvEventId CtrlGpu ErrorEventHandle
     */
    @:native("NvEventId_CtrlGpu_ErrorEventHandle")
    extern public static var NvEventId_CtrlGpu_ErrorEventHandle(default, never):Int;

    /**
     * NvEventId CtrlGpu Unknown
     */
    @:native("NvEventId_CtrlGpu_Unknown")
    extern public static var NvEventId_CtrlGpu_Unknown(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Nv {
    /**
     * Initialize nvdrv*.
     *
     * @return ResultType
     */
    @:native("nvInitialize")
    extern public static function nvInitialize():ResultType;

    /**
     * Exit nvdrv*.
     */
    @:native("nvExit")
    extern public static function nvExit():Void;

    /**
     * Gets the Service object for the actual nvdrv* service session.
     *
     * @return Pointer<Service>
     */
    @:native("nvGetServiceSession")
    extern public static function nvGetServiceSession():Pointer<Service>;

    /**
     * @param fd
     * @param devicepath
     *
     * @return ResultType
     */
    @:native("nvOpen")
    extern public static function nvOpen(fd:Pointer<UInt32>, devicepath:ConstCharStar):ResultType;

    /**
     * @param fd
     * @param request
     * @param argp
     *
     * @return ResultType
     */
    @:native("nvIoctl")
    extern public static function nvIoctl(fd:UInt32, request:UInt32, argp:CppVoid):ResultType;

    /**
     * @param fd
     * @param request
     * @param argp
     * @param inbuf
     * @param inbuf_size
     *
     * @return ResultType
     */
    @:native("nvIoctl2")
    extern public static function nvIoctl2(fd:UInt32, request:UInt32, argp:CppVoid, inbuf:ConstPointer<CppVoid>, inbuf_size:SizeT):ResultType;

    /**
     * @param fd
     * @param request
     * @param argp
     * @param outbuf
     * @param outbuf_size
     *
     * @return ResultType
     */
    @:native("nvIoctl3")
    extern public static function nvIoctl3(fd:UInt32, request:UInt32, argp:CppVoid, outbuf:CppVoid, outbuf_size:SizeT):ResultType;

    /**
     * @param fd
     *
     * @return ResultType
     */
    @:native("nvClose")
    extern public static function nvClose(fd:UInt32):ResultType;

    /**
     * @param fd
     * @param event_id
     * @param event_out
     *
     * @return ResultType
     */
    @:native("nvQueryEvent")
    extern public static function nvQueryEvent(fd:UInt32, event_id:UInt32, event_out:Pointer<Event>):ResultType;

    /**
     * @param rc
     *
     * @return ResultType
     */
    @:native("nvConvertError")
    extern public static function nvConvertError(rc:Int):ResultType;
}
