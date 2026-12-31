// usb_comms.h

package switchLib.runtime.devices;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author yellows8
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbCommsInterfaceInfo")
@:structAccess
extern class UsbCommsInterfaceInfo {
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
 * UsbComms structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbComms")
extern class UsbComms {
    /**
     * Initializes usbComms with the default number of interfaces (1)
     *
     * @return ResultType
     */
@:native("usbCommsInitialize")
    extern public static function usbCommsInitialize():ResultType;

    /**
     * Initializes usbComms with a specific number of interfaces.
     *
     * @param num_interfaces
     * @param infos
     * @param idVendor
     * @param idProduct
     *
     * @return ResultType
     */
@:native("usbCommsInitializeEx")
    extern public static function usbCommsInitializeEx(num_interfaces:UInt32, infos:ConstPointer<UsbCommsInterfaceInfo>, idVendor:UInt16, idProduct:UInt16):ResultType;

    /**
     * Exits usbComms.
     */
@:native("usbCommsExit")
    extern public static function usbCommsExit():Void;

    /**
     * Sets whether to throw a fatal error in usbComms{Read/Write}* on failure, or just return the
     * transferred size. By default (false) the latter is used.
     *
     * @param flag
     */
@:native("usbCommsSetErrorHandling")
    extern public static function usbCommsSetErrorHandling(flag:Bool):Void;

    /**
     * Read data with the default interface.
     *
     * @param buffer
     * @param size
     *
     * @return SizeT
     */
@:native("usbCommsRead")
    extern public static function usbCommsRead(buffer:CppVoid, size:SizeT):SizeT;

    /**
     * Write data with the default interface.
     *
     * @param buffer
     * @param size
     *
     * @return SizeT
     */
@:native("usbCommsWrite")
    extern public static function usbCommsWrite(buffer:ConstPointer<CppVoid>, size:SizeT):SizeT;

    /**
     * Same as usbCommsRead except with the specified interface.
     *
     * @param buffer
     * @param size
     * @param interface_
     *
     * @return SizeT
     */
@:native("usbCommsReadEx")
    extern public static function usbCommsReadEx(buffer:CppVoid, size:SizeT, interface_:UInt32):SizeT;

    /**
     * Same as usbCommsWrite except with the specified interface.
     *
     * @param buffer
     * @param size
     * @param interface_
     *
     * @return SizeT
     */
@:native("usbCommsWriteEx")
    extern public static function usbCommsWriteEx(buffer:ConstPointer<CppVoid>, size:SizeT, interface_:UInt32):SizeT;

    /**
     * Start an asynchronous read. The completion event will be signaled when the read completes.
     * The buffer must be page-aligned and no larger than one page.
     *
     * @param buffer
     * @param size
     * @param urbId
     * @param interface_
     *
     * @return ResultType
     */
@:native("usbCommsReadAsync")
    extern public static function usbCommsReadAsync(buffer:Pointer<Void>, size:SizeT, urbId:Pointer<UInt32>, interface_:UInt32):ResultType;

    /**
     * Complete an asynchronous read, clearing the completion event, and return the amount of data
     * which was read.
     *
     * @param urbId
     * @param transferredSize
     * @param interface_
     *
     * @return ResultType
     */
@:native("usbCommsGetReadResult")
    extern public static function usbCommsGetReadResult(urbId:UInt32, transferredSize:Pointer<UInt32>, interface_:UInt32):ResultType;

    /**
     * Start an asynchronous write. The completion event will be signaled when the write completes.
     * The buffer must be page-aligned and no larger than one page.
     *
     * @param buffer
     * @param size
     * @param urbId
     * @param interface_
     *
     * @return ResultType
     */
@:native("usbCommsWriteAsync")
    extern public static function usbCommsWriteAsync(buffer:Pointer<Void>, size:SizeT, urbId:Pointer<UInt32>, interface_:UInt32):ResultType;

    /**
     * Complete an asynchronous write, clearing the completion event, and return the amount of data
     * which was written.
     *
     * @param urbId
     * @param transferredSize
     * @param interface_
     *
     * @return ResultType
     */
@:native("usbCommsGetWriteResult")
    extern public static function usbCommsGetWriteResult(urbId:UInt32, transferredSize:Pointer<UInt32>, interface_:UInt32):ResultType;
}
