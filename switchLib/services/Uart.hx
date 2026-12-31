// uart.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * UartPort
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UartPort")
extern class UartPort {
    /**
     * Bluetooth
     */
    @:native("UartPort_Bluetooth")
    extern public static var UartPort_Bluetooth(default, never):Int;

    /**
     * Joy-Con(R)
     */
    @:native("UartPort_JoyConR")
    extern public static var UartPort_JoyConR(default, never):Int;

    /**
     * Joy-Con(L)
     */
    @:native("UartPort_JoyConL")
    extern public static var UartPort_JoyConL(default, never):Int;

    /**
     * MCU
     */
    @:native("UartPort_MCU")
    extern public static var UartPort_MCU(default, never):Int;
}

/**
 * UartPortForDev
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UartPortForDev")
extern class UartPortForDev {
    /**
     * Joy-Con(R)
     */
    @:native("UartPortForDev_JoyConR")
    extern public static var UartPortForDev_JoyConR(default, never):Int;

    /**
     * Joy-Con(L)
     */
    @:native("UartPortForDev_JoyConL")
    extern public static var UartPortForDev_JoyConL(default, never):Int;

    /**
     * Bluetooth
     */
    @:native("UartPortForDev_Bluetooth")
    extern public static var UartPortForDev_Bluetooth(default, never):Int;
}

/**
 * FlowControlMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UartFlowControlMode")
extern class UartFlowControlMode {
    /**
     * None
     */
    @:native("UartFlowControlMode_None")
    extern public static var UartFlowControlMode_None(default, never):Int;

    /**
     * Hardware
     */
    @:native("UartFlowControlMode_Hardware")
    extern public static var UartFlowControlMode_Hardware(default, never):Int;
}

/**
 * PortEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UartPortEventType")
extern class UartPortEventType {
    /**
     * SendBufferEmpty
     */
    @:native("UartPortEventType_SendBufferEmpty")
    extern public static var UartPortEventType_SendBufferEmpty(default, never):Int;

    /**
     * SendBufferReady
     */
    @:native("UartPortEventType_SendBufferReady")
    extern public static var UartPortEventType_SendBufferReady(default, never):Int;

    /**
     * ReceiveBufferReady
     */
    @:native("UartPortEventType_ReceiveBufferReady")
    extern public static var UartPortEventType_ReceiveBufferReady(default, never):Int;

    /**
     * ReceiveEnd
     */
    @:native("UartPortEventType_ReceiveEnd")
    extern public static var UartPortEventType_ReceiveEnd(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Uart {
    /**
     * Initialize uart.
     *
     * @return ResultType
     */
    @:native("uartInitialize")
    extern public static function uartInitialize():ResultType;

    /**
     * Exit uart.
     */
    @:native("uartExit")
    extern public static function uartExit():Void;

    /**
     * Gets the Service object for the actual uart service session.
     *
     * @return Pointer<Service>
     */
    @:native("uartGetServiceSession")
    extern public static function uartGetServiceSession():Pointer<Service>;

    /**
     * HasPort
     *
     * Only available on [1.0.0-16.1.0].
     *
     * @param port UartPort
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPort
     *
     * @return ResultType
     */
    @:native("uartHasPort")
    extern public static function uartHasPort(port:Int, out:Pointer<Bool>):ResultType;

    /**
     * HasPortForDev
     *
     * Only available on [1.0.0-16.1.0].
     *
     * @param port UartPortForDev
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPortForDev
     *
     * @return ResultType
     */
    @:native("uartHasPortForDev")
    extern public static function uartHasPortForDev(port:Int, out:Pointer<Bool>):ResultType;

    /**
     * IsSupportedBaudRate
     *
     * Only available on [1.0.0-16.1.0].
     *
     * @param port UartPort
     * @param baud_rate BaudRate
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPort
     *
     * @return ResultType
     */
    @:native("uartIsSupportedBaudRate")
    extern public static function uartIsSupportedBaudRate(port:Int, baud_rate:UInt32, out:Pointer<Bool>):ResultType;

    /**
     * IsSupportedBaudRateForDev
     *
     * Only available on [1.0.0-16.1.0].
     *
     * @param port UartPortForDev
     * @param baud_rate BaudRate
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPortForDev
     *
     * @return ResultType
     */
    @:native("uartIsSupportedBaudRateForDev")
    extern public static function uartIsSupportedBaudRateForDev(port:Int, baud_rate:UInt32, out:Pointer<Bool>):ResultType;

    /**
     * IsSupportedFlowControlMode
     *
     * Only available on [1.0.0-16.1.0].
     *
     * @param port UartPort
     * @param flow_control_mode UartFlowControlMode
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPort
     * @see switchLib.services.UartFlowControlMode
     *
     * @return ResultType
     */
    @:native("uartIsSupportedFlowControlMode")
    extern public static function uartIsSupportedFlowControlMode(port:Int, flow_control_mode:Int, out:Pointer<Bool>):ResultType;

    /**
     * IsSupportedFlowControlModeForDev
     *
     * Only available on [1.0.0-16.1.0].
     *
     * @param port UartPortForDev
     * @param flow_control_mode UartFlowControlMode
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPortForDev
     * @see switchLib.services.UartFlowControlMode
     *
     * @return ResultType
     */
    @:native("uartIsSupportedFlowControlModeForDev")
    extern public static function uartIsSupportedFlowControlModeForDev(port:Int, flow_control_mode:Int, out:Pointer<Bool>):ResultType;

    /**
     * Creates an UartPortSession.
     *
     * Use uartPortSessionOpenPort or uartPortSessionOpenPortForDev before using any other cmds.
     *
     * @param s UartPortSession
     *
     * @see switchLib.services.UartPortSession
     * @see switchLib.services.Uart.uartPortSessionOpenPort
     * @see switchLib.services.Uart.uartPortSessionOpenPortForDev
     *
     * @return ResultType
     */
    @:native("uartCreatePortSession")
    extern public static function uartCreatePortSession(s:Pointer<UartPortSession>):ResultType;

    /**
     * IsSupportedPortEvent
     *
     * Only available on [1.0.0-16.1.0].
     *
     * @param port UartPort
     * @param port_event_type UartPortEventType
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPort
     * @see switchLib.services.UartPortEventType
     *
     * @return ResultType
     */
    @:native("uartIsSupportedPortEvent")
    extern public static function uartIsSupportedPortEvent(port:Int, port_event_type:Int, out:Pointer<Bool>):ResultType;

    /**
     * IsSupportedPortEventForDev
     *
     * Only available on [1.0.0-16.1.0].
     *
     * @param port UartPortForDev
     * @param port_event_type UartPortEventType
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPortForDev
     * @see switchLib.services.UartPortEventType
     *
     * @return ResultType
     */
    @:native("uartIsSupportedPortEventForDev")
    extern public static function uartIsSupportedPortEventForDev(port:Int, port_event_type:Int, out:Pointer<Bool>):ResultType;

    /**
     * IsSupportedDeviceVariation
     *
     * Only available on [7.0.0-16.1.0].
     *
     * @param port UartPort
     * @param device_variation DeviceVariation
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPort
     *
     * @return ResultType
     */
    @:native("uartIsSupportedDeviceVariation")
    extern public static function uartIsSupportedDeviceVariation(port:Int, device_variation:UInt32, out:Pointer<Bool>):ResultType;

    /**
     * IsSupportedDeviceVariationForDev
     *
     * Only available on [7.0.0-16.1.0].
     *
     * @param port UartPortForDev
     * @param device_variation DeviceVariation
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPortForDev
     *
     * @return ResultType
     */
    @:native("uartIsSupportedDeviceVariationForDev")
    extern public static function uartIsSupportedDeviceVariationForDev(port:Int, device_variation:UInt32, out:Pointer<Bool>):ResultType;

    /**
     * Close an UartPortSession.
     *
     * @param s UartPortSession
     *
     * @see switchLib.services.UartPortSession
     */
    @:native("uartPortSessionClose")
    extern public static function uartPortSessionClose(s:Pointer<UartPortSession>):Void;

    /**
     * OpenPort
     *
     * This is not usable when the specified UartPort is already being used.
     *
     * @param s UartPortSession
     * @param out Output success flag.
     * @param port UartPort
     * @param baud_rate BaudRate
     * @param flow_control_mode UartFlowControlMode
     * @param device_variation [7.0.0+] DeviceVariation
     * @param is_invert_tx [6.0.0+] IsInvertTx
     * @param is_invert_rx [6.0.0+] IsInvertRx
     * @param is_invert_rts [6.0.0+] IsInvertRts
     * @param is_invert_cts [6.0.0+] IsInvertCts
     * @param send_buffer Send buffer, must be 0x1000-byte aligned.
     * @param send_buffer_length Send buffer size, must be 0x1000-byte aligned.
     * @param receive_buffer Receive buffer, must be 0x1000-byte aligned.
     * @param receive_buffer_length Receive buffer size, must be 0x1000-byte aligned.
     *
     * @see switchLib.services.UartPort
     * @see switchLib.services.UartPortSession
     * @see switchLib.services.UartFlowControlMode
     *
     * @return ResultType
     */
    @:native("uartPortSessionOpenPort")
    extern public static function uartPortSessionOpenPort(s:Pointer<UartPortSession>, out:Pointer<Bool>, port:Int, baud_rate:UInt32, flow_control_mode:Int, device_variation:UInt32, is_invert_tx:Bool, is_invert_rx:Bool, is_invert_rts:Bool, is_invert_cts:Bool, send_buffer:CppVoid, send_buffer_length:UInt64, receive_buffer:CppVoid, receive_buffer_length:UInt64):ResultType;

    /**
     * OpenPortForDev
     *
     * See the notes for uartPortSessionOpenPort.
     *
     * @param s UartPortSession
     * @param out Output success flag.
     * @param port UartPortForDev
     * @param baud_rate BaudRate
     * @param flow_control_mode UartFlowControlMode
     * @param device_variation [7.0.0+] DeviceVariation
     * @param is_invert_tx [6.0.0+] IsInvertTx
     * @param is_invert_rx [6.0.0+] IsInvertRx
     * @param is_invert_rts [6.0.0+] IsInvertRts
     * @param is_invert_cts [6.0.0+] IsInvertCts
     * @param send_buffer Send buffer, must be 0x1000-byte aligned.
     * @param send_buffer_length Send buffer size, must be 0x1000-byte aligned.
     * @param receive_buffer Receive buffer, must be 0x1000-byte aligned.
     * @param receive_buffer_length Receive buffer size, must be 0x1000-byte aligned.
     *
     * @see switchLib.services.Uart.uartPortSessionOpenPort
     * @see switchLib.services.UartPortSession
     * @see switchLib.services.UartPortForDev
     * @see switchLib.services.UartFlowControlMode
     *
     * @return ResultType
     */
    @:native("uartPortSessionOpenPortForDev")
    extern public static function uartPortSessionOpenPortForDev(s:Pointer<UartPortSession>, out:Pointer<Bool>, port:Int, baud_rate:UInt32, flow_control_mode:Int, device_variation:UInt32, is_invert_tx:Bool, is_invert_rx:Bool, is_invert_rts:Bool, is_invert_cts:Bool, send_buffer:CppVoid, send_buffer_length:UInt64, receive_buffer:CppVoid, receive_buffer_length:UInt64):ResultType;

    /**
     * GetWritableLength
     *
     * @param s UartPortSession
     * @param out Output WritableLength.
     *
     * @see switchLib.services.UartPortSession
     *
     * @return ResultType
     */
    @:native("uartPortSessionGetWritableLength")
    extern public static function uartPortSessionGetWritableLength(s:Pointer<UartPortSession>, out:Pointer<UInt64>):ResultType;

    /**
     * Send
     *
     * @param s UartPortSession
     * @param in_data Input data buffer.
     * @param size Input data buffer size.
     * @param out Output size.
     *
     * @see switchLib.services.UartPortSession
     *
     * @return ResultType
     */
    @:native("uartPortSessionSend")
    extern public static function uartPortSessionSend(s:Pointer<UartPortSession>, in_data:ConstPointer<CppVoid>, size:SizeT, out:Pointer<UInt64>):ResultType;

    /**
     * GetReadableLength
     *
     * @param s UartPortSession
     * @param out Output ReadableLength.
     *
     * @see switchLib.services.UartPortSession
     *
     * @return ResultType
     */
    @:native("uartPortSessionGetReadableLength")
    extern public static function uartPortSessionGetReadableLength(s:Pointer<UartPortSession>, out:Pointer<UInt64>):ResultType;

    /**
     * Receive
     *
     * @param s UartPortSession
     * @param out_data Output data buffer.
     * @param size Output data buffer size.
     * @param out Output size.
     *
     * @see switchLib.services.UartPortSession
     *
     * @return ResultType
     */
    @:native("uartPortSessionReceive")
    extern public static function uartPortSessionReceive(s:Pointer<UartPortSession>, out_data:CppVoid, size:SizeT, out:Pointer<UInt64>):ResultType;

    /**
     * BindPortEvent
     *
     * The Event must be closed by the user after using uartPortSessionUnbindPortEvent.
     *
     * @param s UartPortSession
     * @param port_event_type UartPortEventType
     * @param threshold Threshold
     * @param out Output success flag.
     * @param out_event Output Event with autoclear=false.
     *
     * @see switchLib.services.Uart.uartPortSessionUnbindPortEvent
     * @see switchLib.services.UartPortSession
     * @see switchLib.services.UartPortEventType
     *
     * @return ResultType
     */
    @:native("uartPortSessionBindPortEvent")
    extern public static function uartPortSessionBindPortEvent(s:Pointer<UartPortSession>, port_event_type:Int, threshold:Int64, out:Pointer<Bool>, out_event:Pointer<Event>):ResultType;

    /**
     * UnbindPortEvent
     *
     * @param s UartPortSession
     * @param port_event_type UartPortEventType
     * @param out Output success flag.
     *
     * @see switchLib.services.UartPortSession
     * @see switchLib.services.UartPortEventType
     *
     * @return ResultType
     */
    @:native("uartPortSessionUnbindPortEvent")
    extern public static function uartPortSessionUnbindPortEvent(s:Pointer<UartPortSession>, port_event_type:Int, out:Pointer<Bool>):ResultType;
}

/**
 * PortSession
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("UartPortSession")
@:structAccess
extern class UartPortSession {
    /**
     * IPortSession
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
