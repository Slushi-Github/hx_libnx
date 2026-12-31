// usbhs.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;
import switchLib.services.Usb;

/**
 * UsbHsRingHeader structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbHsRingHeader")
@:structAccess
extern class UsbHsRingHeader {
    /**
     * write_index
     */
    @:native("write_index")
    extern public var write_index:UInt64;

    /**
     * read_index
     */
    @:native("read_index")
    extern public var read_index:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbHsInterfaceFilterFlags structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbHsInterfaceFilterFlags")
extern class UsbHsInterfaceFilterFlags {
    /**
     * UsbHsInterfaceFilterFlags idVendor
     */
    @:native("UsbHsInterfaceFilterFlags_idVendor")
    extern public static var UsbHsInterfaceFilterFlags_idVendor(default, never):Int;

    /**
     * UsbHsInterfaceFilterFlags idProduct
     */
    @:native("UsbHsInterfaceFilterFlags_idProduct")
    extern public static var UsbHsInterfaceFilterFlags_idProduct(default, never):Int;

    /**
     * UsbHsInterfaceFilterFlags bcdDevice Min
     */
    @:native("UsbHsInterfaceFilterFlags_bcdDevice_Min")
    extern public static var UsbHsInterfaceFilterFlags_bcdDevice_Min(default, never):Int;

    /**
     * UsbHsInterfaceFilterFlags bcdDevice Max
     */
    @:native("UsbHsInterfaceFilterFlags_bcdDevice_Max")
    extern public static var UsbHsInterfaceFilterFlags_bcdDevice_Max(default, never):Int;

    /**
     * UsbHsInterfaceFilterFlags bDeviceClass
     */
    @:native("UsbHsInterfaceFilterFlags_bDeviceClass")
    extern public static var UsbHsInterfaceFilterFlags_bDeviceClass(default, never):Int;

    /**
     * UsbHsInterfaceFilterFlags bDeviceSubClass
     */
    @:native("UsbHsInterfaceFilterFlags_bDeviceSubClass")
    extern public static var UsbHsInterfaceFilterFlags_bDeviceSubClass(default, never):Int;

    /**
     * UsbHsInterfaceFilterFlags bDeviceProtocol
     */
    @:native("UsbHsInterfaceFilterFlags_bDeviceProtocol")
    extern public static var UsbHsInterfaceFilterFlags_bDeviceProtocol(default, never):Int;

    /**
     * UsbHsInterfaceFilterFlags bInterfaceClass
     */
    @:native("UsbHsInterfaceFilterFlags_bInterfaceClass")
    extern public static var UsbHsInterfaceFilterFlags_bInterfaceClass(default, never):Int;

    /**
     * UsbHsInterfaceFilterFlags bInterfaceSubClass
     */
    @:native("UsbHsInterfaceFilterFlags_bInterfaceSubClass")
    extern public static var UsbHsInterfaceFilterFlags_bInterfaceSubClass(default, never):Int;

    /**
     * UsbHsInterfaceFilterFlags bInterfaceProtocol
     */
    @:native("UsbHsInterfaceFilterFlags_bInterfaceProtocol")
    extern public static var UsbHsInterfaceFilterFlags_bInterfaceProtocol(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class UsbHs {
    /**
     * Initialize usb:hs.
     *
     * @return ResultType
     */
    @:native("usbHsInitialize")
    extern public static function usbHsInitialize():ResultType;

    /**
     * Exit usb:hs.
     */
    @:native("usbHsExit")
    extern public static function usbHsExit():Void;

    /**
     * Gets the Service object for the actual usb:hs service session.
     *
     * @return Pointer<Service>
     */
    @:native("usbHsGetServiceSession")
    extern public static function usbHsGetServiceSession():Pointer<Service>;

    /**
     * Returns the Event loaded during init with autoclear=false.
     * Signaled when a device was removed.
     * When signaled, the user should use usbHsQueryAcquiredInterfaces and cleanup state for all
     * interfaces which are not listed in the output interfaces (none of the IDs match usbHsIfGetID
     * output).
     *
     * @see switchLib.services.UsbHs.usbHsQueryAcquiredInterfaces
     * @see usbHsIfGetID (switch/services/usbhs.h)
     *
     * @return Pointer<Event>
     */
    @:native("usbHsGetInterfaceStateChangeEvent")
    extern public static function usbHsGetInterfaceStateChangeEvent():Pointer<Event>;

    /**
     * Returns an array of all UsbHsInterface. Internally this loads the same interfaces as
     * usbHsQueryAvailableInterfaces, followed by usbHsQueryAcquiredInterfaces. However, ID in
     * UsbHsInterface is set to -1, hence the output from this should not be used with
     * usbHsAcquireUsbIf.
     *
     * @param filter UsbHsInterfaceFilter.
     * @param interfaces Array of output interfaces.
     * @param interfaces_maxsize Max byte-size of the interfaces buffer.
     * @param total_entries Total number of output interfaces.
     *
     * @see switchLib.services.UsbHsInterface
     * @see switchLib.services.UsbHs.usbHsQueryAvailableInterfaces
     * @see switchLib.services.UsbHs.usbHsQueryAcquiredInterfaces
     * @see switchLib.services.UsbHs.usbHsAcquireUsbIf
     * @see switchLib.services.UsbHsInterfaceFilter
     *
     * @return ResultType
     */
    @:native("usbHsQueryAllInterfaces")
    extern public static function usbHsQueryAllInterfaces(filter:ConstPointer<UsbHsInterfaceFilter>, interfaces:Pointer<UsbHsInterface>, interfaces_maxsize:SizeT, total_entries:Pointer<Int32>):ResultType;

    /**
     * Returns an array of UsbHsInterface which are available.
     *
     * @param filter UsbHsInterfaceFilter.
     * @param interfaces Array of output interfaces.
     * @param interfaces_maxsize Max byte-size of the interfaces buffer.
     * @param total_entries Total number of output interfaces.
     *
     * @see switchLib.services.UsbHsInterface
     * @see switchLib.services.UsbHsInterfaceFilter
     *
     * @return ResultType
     */
    @:native("usbHsQueryAvailableInterfaces")
    extern public static function usbHsQueryAvailableInterfaces(filter:ConstPointer<UsbHsInterfaceFilter>, interfaces:Pointer<UsbHsInterface>, interfaces_maxsize:SizeT, total_entries:Pointer<Int32>):ResultType;

    /**
     * Returns an array of UsbHsInterface which were previously acquired.
     *
     * @param interfaces Array of output interfaces.
     * @param interfaces_maxsize Max byte-size of the interfaces buffer.
     * @param total_entries Total number of output interfaces.
     *
     * @see switchLib.services.UsbHsInterface
     *
     * @return ResultType
     */
    @:native("usbHsQueryAcquiredInterfaces")
    extern public static function usbHsQueryAcquiredInterfaces(interfaces:Pointer<UsbHsInterface>, interfaces_maxsize:SizeT, total_entries:Pointer<Int32>):ResultType;

    /**
     * Creates an event which is signaled when an interface is available which passes the filtering
     * checks.
     *
     * @param out_event Event object.
     * @param autoclear Event autoclear.
     * @param index Event index, must be 0..2.
     * @param filter UsbHsInterfaceFilter.
     *
     * @see switchLib.services.UsbHsInterfaceFilter
     *
     * @return ResultType
     */
    @:native("usbHsCreateInterfaceAvailableEvent")
    extern public static function usbHsCreateInterfaceAvailableEvent(out_event:Pointer<Event>, autoclear:Bool, index:UInt8, filter:ConstPointer<UsbHsInterfaceFilter>):ResultType;

    /**
     * Destroys an event setup by usbHsCreateInterfaceAvailableEvent. This *must* be used at some
     * point during cleanup.
     *
     * @param event Event object to close.
     * @param index Event index, must be 0..2.
     *
     * @see switchLib.services.UsbHs.usbHsCreateInterfaceAvailableEvent
     *
     * @return ResultType
     */
    @:native("usbHsDestroyInterfaceAvailableEvent")
    extern public static function usbHsDestroyInterfaceAvailableEvent(event:Pointer<Event>, index:UInt8):ResultType;

    /**
     * Acquires/opens the specified interface. This returns an error if the interface was already
     * acquired by another process.
     *
     * @param s The service object.
     * @param interface_ Interface to use.
     *
     * @return ResultType
     */
    @:native("usbHsAcquireUsbIf")
    extern public static function usbHsAcquireUsbIf(s:Pointer<UsbHsClientIfSession>, interface_:Pointer<UsbHsInterface>):ResultType;

    /**
     * Closes the specified interface session.
     *
     * @param s
     */
    @:native("usbHsIfClose")
    extern public static function usbHsIfClose(s:Pointer<UsbHsClientIfSession>):Void;

    /**
     * Selects an interface.
     *
     * @param s The service object.
     * @param inf The output interface info. If NULL, the output is stored within s instead.
     * @param id ID
     *
     * @return ResultType
     */
    @:native("usbHsIfSetInterface")
    extern public static function usbHsIfSetInterface(s:Pointer<UsbHsClientIfSession>, inf:Pointer<UsbHsInterfaceInfo>, id:UInt8):ResultType;

    /**
     * Gets an interface.
     *
     * @param s The service object.
     * @param inf The output interface info. If NULL, the output is stored within s instead.
     *
     * @return ResultType
     */
    @:native("usbHsIfGetInterface")
    extern public static function usbHsIfGetInterface(s:Pointer<UsbHsClientIfSession>, inf:Pointer<UsbHsInterfaceInfo>):ResultType;

    /**
     * Gets an alternate interface.
     *
     * @param s The service object.
     * @param inf The output interface info. If NULL, the output is stored within s instead.
     * @param id ID
     *
     * @return ResultType
     */
    @:native("usbHsIfGetAlternateInterface")
    extern public static function usbHsIfGetAlternateInterface(s:Pointer<UsbHsClientIfSession>, inf:Pointer<UsbHsInterfaceInfo>, id:UInt8):ResultType;

    /**
     * On [1.0.0] this is stubbed, just returns 0 with out=0.
     *
     * @param s
     * @param out
     *
     * @return ResultType
     */
    @:native("usbHsIfGetCurrentFrame")
    extern public static function usbHsIfGetCurrentFrame(s:Pointer<UsbHsClientIfSession>, out:Pointer<UInt32>):ResultType;

    /**
     * Uses a control transfer, this will block until the transfer finishes. The buffer address and
     * size should be aligned to 0x1000-bytes, where wLength is the original size.
     *
     * @param s
     * @param bmRequestType
     * @param bRequest
     * @param wValue
     * @param wIndex
     * @param wLength
     * @param buffer
     * @param transferredSize
     *
     * @return ResultType
     */
    @:native("usbHsIfCtrlXfer")
    extern public static function usbHsIfCtrlXfer(s:Pointer<UsbHsClientIfSession>, bmRequestType:UInt8, bRequest:UInt8, wValue:UInt16, wIndex:UInt16, wLength:UInt16, buffer:CppVoid, transferredSize:Pointer<UInt32>):ResultType;

    /**
     * Opens an endpoint. maxUrbCount*maxXferSize must be non-zero.
     *
     * @param s The interface object.
     * @param ep The endpoint object.
     * @param maxUrbCount maxUrbCount, must be <0x11.
     * @param maxXferSize Max transfer size for a packet. This can be desc->wMaxPacketSize. Must be
     * <=0xFF0000.
     * @param desc Endpoint descriptor.
     *
     * @return ResultType
     */
    @:native("usbHsIfOpenUsbEp")
    extern public static function usbHsIfOpenUsbEp(s:Pointer<UsbHsClientIfSession>, ep:Pointer<UsbHsClientEpSession>, maxUrbCount:UInt16, maxXferSize:UInt32, desc:Pointer<UsbEndpointDescriptor>):ResultType;

    /**
     * Resets the device: has the same affect as unplugging the device and plugging it back in.
     *
     * @param s
     *
     * @return ResultType
     */
    @:native("usbHsIfResetDevice")
    extern public static function usbHsIfResetDevice(s:Pointer<UsbHsClientIfSession>):ResultType;

    /**
     * Closes the specified endpoint session.
     *
     * @param s
     */
    @:native("usbHsEpClose")
    extern public static function usbHsEpClose(s:Pointer<UsbHsClientEpSession>):Void;

    /**
     * Starts an async data transfer with the specified endpoint. The Event from usbHsEpGetXferEvent
     * can be used to determine when the transfer finished. If you don't need async,
     * usbHsEpPostBuffer can be used instead.
     *
     * Only available on [2.0.0+].
     *
     * @param s The endpoint object.
     * @param buffer Data buffer. The buffer address and size should be aligned to 0x1000-bytes.
     * @param size The actual data size.
     * @param id This is an arbitrary value which will be later returned in UsbHsXferReport. For
     * example a value starting at 0 can be used, then if sending multiple requests at once this
     * value can be incremented each time (with 0 for the first request in this set of requests).
     * @param xferId Output xferId.
     *
     * @see usbHsEpGetXferEvent (switch/services/usbhs.h)
     * @see switchLib.services.UsbHs.usbHsEpPostBuffer
     * @see switchLib.services.UsbHsXferReport
     *
     * @return ResultType
     */
    @:native("usbHsEpPostBufferAsync")
    extern public static function usbHsEpPostBufferAsync(s:Pointer<UsbHsClientEpSession>, buffer:CppVoid, size:UInt32, id:UInt64, xferId:Pointer<UInt32>):ResultType;

    /**
     * Gets an array of UsbHsXferReport for the specified endpoint. This should be used after
     * waiting on the Event from usbHsEpGetXferEvent.
     *
     * Only available on [2.0.0+].
     *
     * @param s The endpoint object.
     * @param reports Output array of UsbHsXferReport.
     * @param max_reports Size of the reports array in entries.
     * @param count Number of entries written to the array.
     *
     * @see switchLib.services.UsbHsXferReport
     * @see usbHsEpGetXferEvent (switch/services/usbhs.h)
     *
     * @return ResultType
     */
    @:native("usbHsEpGetXferReport")
    extern public static function usbHsEpGetXferReport(s:Pointer<UsbHsClientEpSession>, reports:Pointer<UsbHsXferReport>, max_reports:UInt32, count:Pointer<UInt32>):ResultType;

    /**
     * Uses a data transfer with the specified endpoint, this will block until the transfer
     * finishes. This wraps usbHsEpPostBufferAsync and usbHsEpGetXferReport, and also handles the
     * Event (on pre-2.0.0 this handles using the relevant cmds instead). If async is needed, use
     * usbHsEpPostBufferAsync instead.
     *
     * @param s The endpoint object.
     * @param buffer Data buffer. The buffer address and size should be aligned to 0x1000-bytes.
     * @param size The actual data size.
     * @param transferredSize Output transferred size.
     *
     * @see switchLib.services.UsbHs.usbHsEpPostBufferAsync
     * @see switchLib.services.UsbHs.usbHsEpGetXferReport
     *
     * @return ResultType
     */
    @:native("usbHsEpPostBuffer")
    extern public static function usbHsEpPostBuffer(s:Pointer<UsbHsClientEpSession>, buffer:CppVoid, size:UInt32, transferredSize:Pointer<UInt32>):ResultType;

    /**
     * This uses the same functionality internally as usbHsEpPostBufferAsync except the urbs array
     * and unk1/unk2 are specified by the user instead.
     *
     * Only available on [2.0.0+].
     *
     * @param s The endpoint object.
     * @param buffer Data buffer. The buffer address and size should be aligned to 0x1000-bytes.
     * @param urbs Input array of u32s for the size of each urb.
     * @param urbCount Total entries in the urbs array.
     * @param id Same as usbHsEpPostBufferAsync.
     * @param unk1 usbHsEpPostBufferAsync would internally pass value 0 here.
     * @param unk2 usbHsEpPostBufferAsync would internally pass value 0 here.
     * @param xferId Output xferId.
     *
     * @see switchLib.services.UsbHs.usbHsEpPostBufferAsync
     *
     * @return ResultType
     */
    @:native("usbHsEpBatchBufferAsync")
    extern public static function usbHsEpBatchBufferAsync(s:Pointer<UsbHsClientEpSession>, buffer:CppVoid, urbs:Pointer<UInt32>, urbCount:UInt32, id:UInt64, unk1:UInt32, unk2:UInt32, xferId:Pointer<UInt32>):ResultType;

    /**
     * This can be used to map the specified buffer as devicemem, which can then be used with
     * usbHsEpPostBufferAsync / usbHsEpPostBuffer / usbHsEpBatchBufferAsync. If the buffer address
     * passed to those funcs is within this SmmuSpace, the specified buffer must be within the
     * bounds of the SmmuSpace buffer.
     *
     * Only available on [4.0.0+].
     *
     * A buffer from usbHsEpCreateSmmuSpace can't be reused by another endpoint with the
     * aforementioned funcs.
     *
     * This can only be used once per UsbHsClientEpSession object.
     *
     * @param s The endpoint object.
     * @param buffer Buffer address, this must be aligned to 0x1000-bytes.
     * @param size Buffer size, this must be aligned to 0x1000-bytes.
     *
     * @see switchLib.services.UsbHs.usbHsEpPostBufferAsync
     * @see switchLib.services.UsbHs.usbHsEpPostBuffer
     * @see switchLib.services.UsbHs.usbHsEpBatchBufferAsync
     *
     * @return ResultType
     */
    @:native("usbHsEpCreateSmmuSpace")
    extern public static function usbHsEpCreateSmmuSpace(s:Pointer<UsbHsClientEpSession>, buffer:CppVoid, size:UInt32):ResultType;

    /**
     * This creates TransferMemory which is used to read UsbHsXferReport when usbHsEpGetXferReport
     * is used, instead of using the service cmd.
     *
     * Only available on [4.0.0+].
     *
     * @param s
     * @param buffer Buffer, must be 0x1000-byte aligned.
     * @param size Buffer size, usbHsEpGetReportRingSize can be used to calculate this.
     *
     * @see switchLib.services.UsbHsXferReport
     * @see switchLib.services.UsbHs.usbHsEpGetXferReport
     * @see usbHsEpGetReportRingSize (switch/services/usbhs.h)
     *
     * @return ResultType
     */
    @:native("usbHsEpShareReportRing")
    extern public static function usbHsEpShareReportRing(s:Pointer<UsbHsClientEpSession>, buffer:CppVoid, size:SizeT):ResultType;
}

/**
 * UsbHsClientEpSession structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbHsClientEpSession")
@:structAccess
extern class UsbHsClientEpSession {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;

    /**
     * [2.0.0+] Signaled when PostBufferAsync finishes.
     */
    @:native("eventXfer")
    extern public var eventXfer:Event;

    /**
     * maxUrbCount
     */
    @:native("maxUrbCount")
    extern public var maxUrbCount:UInt32;

    /**
     * max_reports
     */
    @:native("max_reports")
    extern public var max_reports:UInt64;

    /**
     * ringbuf
     */
    @:native("ringbuf")
    extern public var ringbuf:Pointer<CppVoid>;

    /**
     * desc
     */
    @:native("desc")
    extern public var desc:CppVoid;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * The interface service object. These Events have autoclear=false.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbHsClientIfSession")
@:structAccess
extern class UsbHsClientIfSession {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;

    /**
     * Unknown.
     */
    @:native("event0")
    extern public var event0:Event;

    /**
     * [2.0.0+] Signaled when CtrlXferAsync finishes.
     */
    @:native("eventCtrlXfer")
    extern public var eventCtrlXfer:Event;

    /**
     * ID
     */
    @:native("ID")
    extern public var ID:Int32;

    /**
     * Initialized with the input interface from usbHsAcquireUsbIf, then overwritten with the cmd
     * output. Pre-3.0.0 this only overwrites the first 0x1B8-bytes (data before pathstr).
     *
     * @see switchLib.services.UsbHs.usbHsAcquireUsbIf
     */
    @:native("inf")
    extern public var inf:UsbHsInterface;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbHsInterface structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbHsInterface")
@:structAccess
extern class UsbHsInterface {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Interface filtering struct. When the associated flag bit is set, the associated descriptor field
 * and struct field are compared, on mismatch the interface is filtered out.
 * [7.0.0+]: The filter struct has to be unique, it can't be used by anything else (including other
 * processes). Hence, Flags has to be non-zero. When initialized with usb:hs:a and VID and/or PID
 * filtering is enabled, the VID/PID will be checked against a blacklist.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbHsInterfaceFilter")
@:structAccess
extern class UsbHsInterfaceFilter {
    /**
     * See UsbHsInterfaceFilterFlags. Setting this to 0 is equivalent to disabling filtering.
     *
     * @see switchLib.services.UsbHsInterfaceFilterFlags
     */
    @:native("Flags")
    extern public var Flags:UInt16;
    @:native("idVendor")
    extern public var idVendor:UInt16;

    /**
     * idProduct
     */
    @:native("idProduct")
    extern public var idProduct:UInt16;

    /**
     * Descriptor value must be >= bcdDevice_Min.
     */
    @:native("bcdDevice_Min")
    extern public var bcdDevice_Min:UInt16;

    /**
     * Descriptor value must be <= bcdDevice_Max.
     */
    @:native("bcdDevice_Max")
    extern public var bcdDevice_Max:UInt16;

    /**
     * bDeviceClass
     */
    @:native("bDeviceClass")
    extern public var bDeviceClass:UInt8;

    /**
     * bDeviceSubClass
     */
    @:native("bDeviceSubClass")
    extern public var bDeviceSubClass:UInt8;

    /**
     * bDeviceProtocol
     */
    @:native("bDeviceProtocol")
    extern public var bDeviceProtocol:UInt8;

    /**
     * bInterfaceClass
     */
    @:native("bInterfaceClass")
    extern public var bInterfaceClass:UInt8;

    /**
     * bInterfaceSubClass
     */
    @:native("bInterfaceSubClass")
    extern public var bInterfaceSubClass:UInt8;

    /**
     * bInterfaceProtocol
     */
    @:native("bInterfaceProtocol")
    extern public var bInterfaceProtocol:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbHsInterfaceInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbHsInterfaceInfo")
@:structAccess
extern class UsbHsInterfaceInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbHsXferReport structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbHsXferReport")
@:structAccess
extern class UsbHsXferReport {
    /**
     * ID
     */
    @:native("ID")
    extern public var ID:Int32;

    /**
     * deviceID_2
     */
    @:native("deviceID_2")
    extern public var deviceID_2:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt32;

    /**
     * interface_desc
     */
    @:native("interface_desc")
    extern public var interface_desc:CppVoid;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x15")
    extern public var pad_x15:RawPointer<UInt8>;

    /**
     * input_endpoint_descs
     */
    @:native("input_endpoint_descs")
    extern public var input_endpoint_descs:RawPointer<CppVoid>;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x85")
    extern public var pad_x85:RawPointer<UInt8>;

    /**
     * output_endpoint_descs
     */
    @:native("output_endpoint_descs")
    extern public var output_endpoint_descs:RawPointer<CppVoid>;

    /**
     * Padding / reserved space.
     */
    @:native("pad_xf5")
    extern public var pad_xf5:RawPointer<UInt8>;

    /**
     * ?
     */
    @:native("input_ss_endpoint_companion_descs")
    extern public var input_ss_endpoint_companion_descs:RawPointer<CppVoid>;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x155")
    extern public var pad_x155:RawPointer<UInt8>;

    /**
     * ?
     */
    @:native("output_ss_endpoint_companion_descs")
    extern public var output_ss_endpoint_companion_descs:RawPointer<CppVoid>;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x1b5")
    extern public var pad_x1b5:RawPointer<UInt8>;

    /**
     * inf
     */
    @:native("inf")
    extern public var inf:UsbHsInterfaceInfo;

    /**
     * pathstr
     */
    @:native("pathstr")
    extern public var pathstr:RawPointer<Char>;

    /**
     * busID
     */
    @:native("busID")
    extern public var busID:UInt32;

    /**
     * deviceID
     */
    @:native("deviceID")
    extern public var deviceID:UInt32;

    /**
     * device_desc
     */
    @:native("device_desc")
    extern public var device_desc:CppVoid;

    /**
     * config_desc
     */
    @:native("config_desc")
    extern public var config_desc:CppVoid;

    /**
     * Padding / reserved space.
     */
    @:native("pad_x21b")
    extern public var pad_x21b:RawPointer<UInt8>;

    /**
     * Unknown u64 timestamp for when the device was inserted?
     */
    @:native("timestamp")
    extern public var timestamp:UInt64;

    /**
     * xferId
     */
    @:native("xferId")
    extern public var xferId:UInt32;

    /**
     * res
     */
    @:native("res")
    extern public var res:Result;

    /**
     * requestedSize
     */
    @:native("requestedSize")
    extern public var requestedSize:UInt32;

    /**
     * transferredSize
     */
    @:native("transferredSize")
    extern public var transferredSize:UInt32;

    /**
     * id from usbHsEpPostBufferAsync.
     *
     * @see switchLib.services.UsbHs.usbHsEpPostBufferAsync
     */
    @:native("id")
    extern public var id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
