// usbds.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;
import switchLib.services.Usb;

/**
 * UsbDsReportEntry structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbDsReportEntry")
@:structAccess
extern class UsbDsReportEntry {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbComplexId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbComplexId")
extern class UsbComplexId {
}

/**
 * UsbDeviceSpeed structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbDeviceSpeed")
extern class UsbDeviceSpeed {
    /**
     * UsbDeviceSpeed None
     */
    @:native("UsbDeviceSpeed_None")
    extern public static var UsbDeviceSpeed_None(default, never):Int;

    /**
     * USB 1.0 Low Speed
     */
    @:native("UsbDeviceSpeed_Low")
    extern public static var UsbDeviceSpeed_Low(default, never):Int;

    /**
     * USB 1.1 Full Speed
     */
    @:native("UsbDeviceSpeed_Full")
    extern public static var UsbDeviceSpeed_Full(default, never):Int;

    /**
     * USB 2.0 High Speed
     */
    @:native("UsbDeviceSpeed_High")
    extern public static var UsbDeviceSpeed_High(default, never):Int;

    /**
     * USB 3.0 Super Speed
     */
    @:native("UsbDeviceSpeed_Super")
    extern public static var UsbDeviceSpeed_Super(default, never):Int;
}

/**
 * @author SciresM, yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class UsbDs {
    /**
     * Opens a session with usb:ds.
     *
     * @return ResultType
     */
    @:native("usbDsInitialize")
    extern public static function usbDsInitialize():ResultType;

    /**
     * Closes the usb:ds session. Any interfaces/endpoints which are left open are automatically
     * closed, since otherwise usb-sysmodule won't fully reset usb:ds to defaults.
     */
    @:native("usbDsExit")
    extern public static function usbDsExit():Void;

    /**
     * Gets the Service object for the actual usb:ds service session.
     *
     * @return Pointer<Service>
     */
    @:native("usbDsGetServiceSession")
    extern public static function usbDsGetServiceSession():Pointer<Service>;

    /**
     * Helper func.
     *
     * @param timeout
     *
     * @return ResultType
     */
    @:native("usbDsWaitReady")
    extern public static function usbDsWaitReady(timeout:UInt64):ResultType;

    /**
     * Helper func.
     *
     * @param reportdata
     * @param urbId
     * @param requestedSize
     * @param transferredSize
     *
     * @return ResultType
     */
    @:native("usbDsParseReportData")
    extern public static function usbDsParseReportData(reportdata:Pointer<UsbDsReportData>, urbId:UInt32, requestedSize:Pointer<UInt32>, transferredSize:Pointer<UInt32>):ResultType;

    /**
     * @return Pointer<Event>
     */
    @:native("usbDsGetStateChangeEvent")
    extern public static function usbDsGetStateChangeEvent():Pointer<Event>;

    /**
     * Gets the device state. See UsbState.
     *
     * @param out
     *
     * @see switchLib.services.UsbState
     *
     * @return ResultType
     */
    @:native("usbDsGetState")
    extern public static function usbDsGetState(out:Pointer<UsbState>):ResultType;

    /**
     * Removed in [5.0.0+].
     *
     * @param out
     * @param descriptor
     * @param interface_name
     *
     * @return ResultType
     */
    @:native("usbDsGetDsInterface")
    extern public static function usbDsGetDsInterface(out:Pointer<Pointer<UsbDsInterface>>, descriptor:Pointer<UsbInterfaceDescriptor>, interface_name:ConstCharStar):ResultType;

    /**
     * Removed in [5.0.0+].
     *
     * @param deviceinfo
     *
     * @return ResultType
     */
    @:native("usbDsSetVidPidBcd")
    extern public static function usbDsSetVidPidBcd(deviceinfo:ConstPointer<UsbDsDeviceInfo>):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("usbDsRegisterInterface")
    extern public static function usbDsRegisterInterface(out:Pointer<Pointer<UsbDsInterface>>):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param out
     * @param intf_num
     *
     * @return ResultType
     */
    @:native("usbDsRegisterInterfaceEx")
    extern public static function usbDsRegisterInterfaceEx(out:Pointer<Pointer<UsbDsInterface>>, intf_num:UInt8):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @return ResultType
     */
    @:native("usbDsClearDeviceData")
    extern public static function usbDsClearDeviceData():ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param out_index
     * @param string
     *
     * @return ResultType
     */
    @:native("usbDsAddUsbStringDescriptor")
    extern public static function usbDsAddUsbStringDescriptor(out_index:Pointer<UInt8>, string:ConstCharStar):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param out_index
     * @param lang_ids
     * @param num_langs
     *
     * @return ResultType
     */
    @:native("usbDsAddUsbLanguageStringDescriptor")
    extern public static function usbDsAddUsbLanguageStringDescriptor(out_index:Pointer<UInt8>, lang_ids:ConstPointer<UInt16>, num_langs:UInt16):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param index
     *
     * @return ResultType
     */
    @:native("usbDsDeleteUsbStringDescriptor")
    extern public static function usbDsDeleteUsbStringDescriptor(index:UInt8):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param speed
     * @param descriptor
     *
     * @return ResultType
     */
    @:native("usbDsSetUsbDeviceDescriptor")
    extern public static function usbDsSetUsbDeviceDescriptor(speed:Int, descriptor:Pointer<UsbDeviceDescriptor>):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param bos
     * @param bos_size
     *
     * @return ResultType
     */
    @:native("usbDsSetBinaryObjectStore")
    extern public static function usbDsSetBinaryObjectStore(bos:ConstPointer<CppVoid>, bos_size:SizeT):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @return ResultType
     */
    @:native("usbDsEnable")
    extern public static function usbDsEnable():ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @return ResultType
     */
    @:native("usbDsDisable")
    extern public static function usbDsDisable():ResultType;

    /**
     * Only available on [8.0.0+].
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("usbDsGetSpeed")
    extern public static function usbDsGetSpeed(out:Pointer<UsbDeviceSpeed>):ResultType;

    /**
     * @param interface_
     */
    @:native("usbDsInterface_Close")
    extern public static function usbDsInterface_Close(interface_:Pointer<UsbDsInterface>):Void;

    /**
     * @param interface_
     * @param buffer
     * @param size
     *
     * @return ResultType
     */
    @:native("usbDsInterface_GetSetupPacket")
    extern public static function usbDsInterface_GetSetupPacket(interface_:Pointer<UsbDsInterface>, buffer:CppVoid, size:SizeT):ResultType;

    /**
     * @param interface_
     *
     * @return ResultType
     */
    @:native("usbDsInterface_EnableInterface")
    extern public static function usbDsInterface_EnableInterface(interface_:Pointer<UsbDsInterface>):ResultType;

    /**
     * @param interface_
     *
     * @return ResultType
     */
    @:native("usbDsInterface_DisableInterface")
    extern public static function usbDsInterface_DisableInterface(interface_:Pointer<UsbDsInterface>):ResultType;

    /**
     * @param interface_
     * @param buffer
     * @param size
     * @param urbId
     *
     * @return ResultType
     */
    @:native("usbDsInterface_CtrlInPostBufferAsync")
    extern public static function usbDsInterface_CtrlInPostBufferAsync(interface_:Pointer<UsbDsInterface>, buffer:CppVoid, size:SizeT, urbId:Pointer<UInt32>):ResultType;

    /**
     * @param interface_
     * @param buffer
     * @param size
     * @param urbId
     *
     * @return ResultType
     */
    @:native("usbDsInterface_CtrlOutPostBufferAsync")
    extern public static function usbDsInterface_CtrlOutPostBufferAsync(interface_:Pointer<UsbDsInterface>, buffer:CppVoid, size:SizeT, urbId:Pointer<UInt32>):ResultType;

    /**
     * @param interface_
     * @param out
     *
     * @return ResultType
     */
    @:native("usbDsInterface_GetCtrlInReportData")
    extern public static function usbDsInterface_GetCtrlInReportData(interface_:Pointer<UsbDsInterface>, out:Pointer<UsbDsReportData>):ResultType;

    /**
     * @param interface_
     * @param out
     *
     * @return ResultType
     */
    @:native("usbDsInterface_GetCtrlOutReportData")
    extern public static function usbDsInterface_GetCtrlOutReportData(interface_:Pointer<UsbDsInterface>, out:Pointer<UsbDsReportData>):ResultType;

    /**
     * @param interface_
     *
     * @return ResultType
     */
    @:native("usbDsInterface_StallCtrl")
    extern public static function usbDsInterface_StallCtrl(interface_:Pointer<UsbDsInterface>):ResultType;

    /**
     * Removed in [5.0.0+].
     *
     * @param interface_
     * @param endpoint
     * @param descriptor
     *
     * @return ResultType
     */
    @:native("usbDsInterface_GetDsEndpoint")
    extern public static function usbDsInterface_GetDsEndpoint(interface_:Pointer<UsbDsInterface>, endpoint:Pointer<Pointer<UsbDsEndpoint>>, descriptor:Pointer<UsbEndpointDescriptor>):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param interface_
     * @param endpoint
     * @param endpoint_address
     *
     * @return ResultType
     */
    @:native("usbDsInterface_RegisterEndpoint")
    extern public static function usbDsInterface_RegisterEndpoint(interface_:Pointer<UsbDsInterface>, endpoint:Pointer<Pointer<UsbDsEndpoint>>, endpoint_address:UInt8):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param interface_
     * @param speed
     * @param buffer
     * @param size
     *
     * @return ResultType
     */
    @:native("usbDsInterface_AppendConfigurationData")
    extern public static function usbDsInterface_AppendConfigurationData(interface_:Pointer<UsbDsInterface>, speed:Int, buffer:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * @param endpoint
     */
    @:native("usbDsEndpoint_Close")
    extern public static function usbDsEndpoint_Close(endpoint:Pointer<UsbDsEndpoint>):Void;

    /**
     * @param endpoint
     *
     * @return ResultType
     */
    @:native("usbDsEndpoint_Cancel")
    extern public static function usbDsEndpoint_Cancel(endpoint:Pointer<UsbDsEndpoint>):ResultType;

    /**
     * @param endpoint
     * @param buffer
     * @param size
     * @param urbId
     *
     * @return ResultType
     */
    @:native("usbDsEndpoint_PostBufferAsync")
    extern public static function usbDsEndpoint_PostBufferAsync(endpoint:Pointer<UsbDsEndpoint>, buffer:CppVoid, size:SizeT, urbId:Pointer<UInt32>):ResultType;

    /**
     * @param endpoint
     * @param out
     *
     * @return ResultType
     */
    @:native("usbDsEndpoint_GetReportData")
    extern public static function usbDsEndpoint_GetReportData(endpoint:Pointer<UsbDsEndpoint>, out:Pointer<UsbDsReportData>):ResultType;

    /**
     * @param endpoint
     *
     * @return ResultType
     */
    @:native("usbDsEndpoint_Stall")
    extern public static function usbDsEndpoint_Stall(endpoint:Pointer<UsbDsEndpoint>):ResultType;

    /**
     * @param endpoint
     * @param zlt
     *
     * @return ResultType
     */
    @:native("usbDsEndpoint_SetZlt")
    extern public static function usbDsEndpoint_SetZlt(endpoint:Pointer<UsbDsEndpoint>, zlt:Bool):ResultType;
}

/**
 * UsbDsDeviceInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbDsDeviceInfo")
@:structAccess
extern class UsbDsDeviceInfo {
    /**
     * VID
     */
    @:native("idVendor")
    extern public var idVendor:UInt16;

    /**
     * PID
     */
    @:native("idProduct")
    extern public var idProduct:UInt16;

    /**
     * bcdDevice
     */
    @:native("bcdDevice")
    extern public var bcdDevice:UInt16;

    /**
     * Manufacturer
     */
    @:native("Manufacturer")
    extern public var Manufacturer:RawPointer<Char>;

    /**
     * Product
     */
    @:native("Product")
    extern public var Product:RawPointer<Char>;

    /**
     * SerialNumber
     */
    @:native("SerialNumber")
    extern public var SerialNumber:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbDsEndpoint structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbDsEndpoint")
@:structAccess
extern class UsbDsEndpoint {
    /**
     * initialized
     */
    @:native("initialized")
    extern public var initialized:Bool;

    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;

    /**
     * CompletionEvent
     */
    @:native("CompletionEvent")
    extern public var CompletionEvent:Event;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbDsInterface structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbDsInterface")
@:structAccess
extern class UsbDsInterface {
    /**
     * initialized
     */
    @:native("initialized")
    extern public var initialized:Bool;

    /**
     * interface_index
     */
    @:native("interface_index")
    extern public var interface_index:UInt8;

    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;

    /**
     * SetupEvent
     */
    @:native("SetupEvent")
    extern public var SetupEvent:Event;

    /**
     * CtrlInCompletionEvent
     */
    @:native("CtrlInCompletionEvent")
    extern public var CtrlInCompletionEvent:Event;

    /**
     * CtrlOutCompletionEvent
     */
    @:native("CtrlOutCompletionEvent")
    extern public var CtrlOutCompletionEvent:Event;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbDsReportData structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbDsReportData")
@:structAccess
extern class UsbDsReportData {
    /**
     * report
     */
    @:native("report")
    extern public var report:RawPointer<UsbDsReportEntry>;

    /**
     * report_count
     */
    @:native("report_count")
    extern public var report_count:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
