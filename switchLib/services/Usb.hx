// usb.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Imported from libusb, with some adjustments.
 */

/**
 * @author SciresM, yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("usb_control_setup")
@:structAccess
extern class UsbControlSetup {
    /**
     * bmRequestType
     */
    @:native("bmRequestType")
    extern public var bmRequestType:UInt8;

    /**
     * bRequest
     */
    @:native("bRequest")
    extern public var bRequest:UInt8;

    /**
     * wValue
     */
    @:native("wValue")
    extern public var wValue:UInt16;

    /**
     * wIndex
     */
    @:native("wIndex")
    extern public var wIndex:UInt16;

    /**
     * wLength
     */
    @:native("wLength")
    extern public var wLength:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbEndpointDescriptor structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("usb_endpoint_descriptor")
@:structAccess
extern class UsbEndpointDescriptor {
    /**
     * bLength
     */
    @:native("bLength")
    extern public var bLength:UInt8;

    /**
     * bDescriptorType
     */
    @:native("bDescriptorType")
    extern public var bDescriptorType:UInt8;

    /**
     * bEndpointAddress
     */
    @:native("bEndpointAddress")
    extern public var bEndpointAddress:UInt8;

    /**
     * bmAttributes
     */
    @:native("bmAttributes")
    extern public var bmAttributes:UInt8;

    /**
     * wMaxPacketSize
     */
    @:native("wMaxPacketSize")
    extern public var wMaxPacketSize:UInt16;
    @:native("bInterval")
    extern public var bInterval:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Imported from libusb, with some adjustments.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("usb_interface_descriptor")
@:structAccess
extern class UsbInterfaceDescriptor {
    /**
     * bLength
     */
    @:native("bLength")
    extern public var bLength:UInt8;

    /**
     * Must match USB_DT_INTERFACE.
     */
    @:native("bDescriptorType")
    extern public var bDescriptorType:UInt8;

    /**
     * See also USBDS_DEFAULT_InterfaceNumber.
     */
    @:native("bInterfaceNumber")
    extern public var bInterfaceNumber:UInt8;

    /**
     * Must match 0.
     */
    @:native("bAlternateSetting")
    extern public var bAlternateSetting:UInt8;

    /**
     * bNumEndpoints
     */
    @:native("bNumEndpoints")
    extern public var bNumEndpoints:UInt8;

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

    /**
     * Ignored.
     */
    @:native("iInterface")
    extern public var iInterface:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Imported from libusb, with some adjustments.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("usb_device_descriptor")
@:structAccess
extern class UsbDeviceDescriptor {
    /**
     * bLength
     */
    @:native("bLength")
    extern public var bLength:UInt8;

    /**
     * Must match USB_DT_Device.
     */
    @:native("bDescriptorType")
    extern public var bDescriptorType:UInt8;

    /**
     * bcdUSB
     */
    @:native("bcdUSB")
    extern public var bcdUSB:UInt16;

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
     * bMaxPacketSize0
     */
    @:native("bMaxPacketSize0")
    extern public var bMaxPacketSize0:UInt8;

    /**
     * idVendor
     */
    @:native("idVendor")
    extern public var idVendor:UInt16;

    /**
     * idProduct
     */
    @:native("idProduct")
    extern public var idProduct:UInt16;

    /**
     * bcdDevice
     */
    @:native("bcdDevice")
    extern public var bcdDevice:UInt16;

    /**
     * iManufacturer
     */
    @:native("iManufacturer")
    extern public var iManufacturer:UInt8;
    @:native("iProduct")
    extern public var iProduct:UInt8;

    /**
     * iSerialNumber
     */
    @:native("iSerialNumber")
    extern public var iSerialNumber:UInt8;

    /**
     * bNumConfigurations
     */
    @:native("bNumConfigurations")
    extern public var bNumConfigurations:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbConfigDescriptor structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("usb_config_descriptor")
@:structAccess
extern class UsbConfigDescriptor {
    /**
     * bLength
     */
    @:native("bLength")
    extern public var bLength:UInt8;

    /**
     * bDescriptorType
     */
    @:native("bDescriptorType")
    extern public var bDescriptorType:UInt8;

    /**
     * wTotalLength
     */
    @:native("wTotalLength")
    extern public var wTotalLength:UInt16;

    /**
     * bNumInterfaces
     */
    @:native("bNumInterfaces")
    extern public var bNumInterfaces:UInt8;

    /**
     * bConfigurationValue
     */
    @:native("bConfigurationValue")
    extern public var bConfigurationValue:UInt8;

    /**
     * iConfiguration
     */
    @:native("iConfiguration")
    extern public var iConfiguration:UInt8;

    /**
     * bmAttributes
     */
    @:native("bmAttributes")
    extern public var bmAttributes:UInt8;

    /**
     * MaxPower
     */
    @:native("MaxPower")
    extern public var MaxPower:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Imported from libusb, with some adjustments.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("usb_ss_endpoint_companion_descriptor")
@:structAccess
extern class UsbSsEndpointCompanionDescriptor {
    /**
     * bLength
     */
    @:native("bLength")
    extern public var bLength:UInt8;

    /**
     * Must match USB_DT_SS_ENDPOINT_COMPANION.
     */
    @:native("bDescriptorType")
    extern public var bDescriptorType:UInt8;
    @:native("bMaxBurst")
    extern public var bMaxBurst:UInt8;

    /**
     * bmAttributes
     */
    @:native("bmAttributes")
    extern public var bmAttributes:UInt8;

    /**
     * wBytesPerInterval
     */
    @:native("wBytesPerInterval")
    extern public var wBytesPerInterval:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Imported from libusb, with some adjustments.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("usb_string_descriptor")
@:structAccess
extern class UsbStringDescriptor {
    @:native("bLength")
    extern public var bLength:UInt8;

    /**
     * Must match USB_DT_STRING.
     */
    @:native("bDescriptorType")
    extern public var bDescriptorType:UInt8;

    /**
     * wData
     */
    @:native("wData")
    extern public var wData:RawPointer<UInt16>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Imported from libusb, with some adjustments.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("usb_interface_association_descriptor")
@:structAccess
extern class UsbInterfaceAssociationDescriptor {
    /**
     * bLength
     */
    @:native("bLength")
    extern public var bLength:UInt8;

    /**
     * Must match USB_DT_INTERFACE_ASSOCIATION.
     */
    @:native("bDescriptorType")
    extern public var bDescriptorType:UInt8;

    /**
     * bFirstInterface
     */
    @:native("bFirstInterface")
    extern public var bFirstInterface:UInt8;

    /**
     * bInterfaceCount
     */
    @:native("bInterfaceCount")
    extern public var bInterfaceCount:UInt8;

    /**
     * bFunctionClass
     */
    @:native("bFunctionClass")
    extern public var bFunctionClass:UInt8;

    /**
     * bFunctionSubClass
     */
    @:native("bFunctionSubClass")
    extern public var bFunctionSubClass:UInt8;

    /**
     * bFunctionProtocol
     */
    @:native("bFunctionProtocol")
    extern public var bFunctionProtocol:UInt8;

    /**
     * iFunction
     */
    @:native("iFunction")
    extern public var iFunction:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * UsbHidDescriptor structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("usb_hid_descriptor")
@:structAccess
extern class UsbHidDescriptor {
    /**
     * bLength
     */
    @:native("bLength")
    extern public var bLength:UInt8;

    /**
     * bDescriptorType
     */
    @:native("bDescriptorType")
    extern public var bDescriptorType:UInt8;

    /**
     * bcdHID
     */
    @:native("bcdHID")
    extern public var bcdHID:UInt16;

    /**
     * bCountryCode
     */
    @:native("bCountryCode")
    extern public var bCountryCode:UInt8;

    /**
     * bNumDescriptors
     */
    @:native("bNumDescriptors")
    extern public var bNumDescriptors:UInt8;

    /**
     * bClassDescriptorType
     */
    @:native("bClassDescriptorType")
    extern public var bClassDescriptorType:UInt8;

    /**
     * wClassDescriptorLength
     */
    @:native("wClassDescriptorLength")
    extern public var wClassDescriptorLength:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UsbState")

/**
 * USB Device States, per USB 2.0 spec
 */
extern class UsbState {
    /**
     * Device is not attached to USB.
     */
    @:native("UsbState_Detached")
    extern public static var UsbState_Detached(default, never):Int;

    /**
     * Device is attached, but is not powered.
     */
    @:native("UsbState_Attached")
    extern public static var UsbState_Attached(default, never):Int;

    /**
     * Device is attached and powered, but has not been reset.
     */
    @:native("UsbState_Powered")
    extern public static var UsbState_Powered(default, never):Int;

    /**
     * Device is attached, powered, and has been reset, but does not have an address.
     */
    @:native("UsbState_Default")
    extern public static var UsbState_Default(default, never):Int;

    /**
     * Device is attached, powered, has been reset, has an address, but is not configured.
     */
    @:native("UsbState_Address")
    extern public static var UsbState_Address(default, never):Int;

    /**
     * Device is attached, powered, has been reset, has an address, configured, and may be used.
     */
    @:native("UsbState_Configured")
    extern public static var UsbState_Configured(default, never):Int;

    /**
     * Device is attached and powered, but has not seen bus activity for 3ms. Device is suspended
     * and cannot be used.
     */
    @:native("UsbState_Suspended")
    extern public static var UsbState_Suspended(default, never):Int;
}
