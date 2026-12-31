// socket.h

package switchLib.runtime.devices;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.kernel.Event;
import switchLib.services.Nifm;

/**
 * Socket structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("sys/socket.h")
@:include("switch.h")
@:native("Nx")
extern class Socket {
    /**
     * Initalize the socket driver using the default configuration.
     *
     * @return ResultType
     */
    @:native("socketInitializeDefault")
    extern public static function socketInitializeDefault():ResultType;

    /**
     * Deinitialize the socket driver.
     */
    @:native("socketExit")
    extern public static function socketExit():Void;

    /**
     * Initalize the socket driver.
     *
     * @param config
     *
     * @return ResultType
     */
    @:native("socketInitialize")
    extern public static function socketInitialize(config:Pointer<SocketInitConfig>):ResultType;

    /**
     * Fetch the last bsd:u/s Switch result code (thread-local).
     *
     * @return ResultType
     */
    @:native("socketGetLastResult")
    extern public static function socketGetLastResult():ResultType;

    /**
     * Wrapper for sslConnectionSetSocketDescriptor. Returns the output sockfd on success and -1 on
     * error. errno==ENOENT indicates that no sockfd was returned, this error must be ignored.
     *
     * @param c
     * @param sockfd
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     *
     * @return Int
     */
    @:native("socketSslConnectionSetSocketDescriptor")
    extern public static function socketSslConnectionSetSocketDescriptor(c:Pointer<SslConnection>, sockfd:Int):Int;

    /**
     * Wrapper for sslConnectionGetSocketDescriptor. Returns the output sockfd on success and -1 on
     * error.
     *
     * @param c
     *
     * @see switchLib.services.Ssl.sslConnectionGetSocketDescriptor
     *
     * @return Int
     */
    @:native("socketSslConnectionGetSocketDescriptor")
    extern public static function socketSslConnectionGetSocketDescriptor(c:Pointer<SslConnection>):Int;

    /**
     * Wrapper for nifmRequestRegisterSocketDescriptor. Returns 0 on success and -1 on error.
     *
     * @param r
     * @param sockfd
     *
     * @see switchLib.services.Nifm.nifmRequestRegisterSocketDescriptor
     *
     * @return Int
     */
    @:native("socketNifmRequestRegisterSocketDescriptor")
    extern public static function socketNifmRequestRegisterSocketDescriptor(r:Pointer<NifmRequest>, sockfd:Int):Int;

    /**
     * Wrapper for nifmRequestUnregisterSocketDescriptor. Returns 0 on success and -1 on error.
     *
     * @param r
     * @param sockfd
     *
     * @see switchLib.services.Nifm.nifmRequestUnregisterSocketDescriptor
     *
     * @return Int
     */
    @:native("socketNifmRequestUnregisterSocketDescriptor")
    extern public static function socketNifmRequestUnregisterSocketDescriptor(r:Pointer<NifmRequest>, sockfd:Int):Int;

    /**
     * Wrapper for sslConnectionSetDtlsSocketDescriptor. Returns the output sockfd on success and -1
     * on error. errno==ENOENT indicates that no sockfd was returned, this error must be ignored.
     *
     * @param c
     * @param sockfd
     * @param addr
     * @param addrlen
     *
     * @see switchLib.services.Ssl.sslConnectionSetDtlsSocketDescriptor
     *
     * @return Int
     */
    @:native("socketSslConnectionSetDtlsSocketDescriptor")
    extern public static function socketSslConnectionSetDtlsSocketDescriptor(c:Pointer<SslConnection>, sockfd:Int, addr:ConstPointer<SockAddr>, addrlen:UInt32):Int;
}

/**
 * SockAddr structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("sockaddr")
extern class SockAddr {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BSD service type used by the socket driver.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BsdServiceType")
extern class BsdServiceType {
    /**
     * Uses bsd:u (default).
     */
    @:native("BsdServiceType_User")
    extern public static var BsdServiceType_User(default, never):Int;

    /**
     * Uses bsd:s.
     */
    @:native("BsdServiceType_System")
    extern public static var BsdServiceType_System(default, never):Int;

    /**
     * Tries to use bsd:s first, and if that fails uses bsd:u (official software behavior).
     */
    @:native("BsdServiceType_Auto")
    extern public static var BsdServiceType_Auto(default, never):Int;
}

/**
 * Configuration structure for socketInitalize
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SocketInitConfig")
@:structAccess
extern class SocketInitConfig {
    /**
     * Size of the TCP transfer (send) buffer (initial or fixed).
     */
    @:native("tcp_tx_buf_size")
    extern public var tcp_tx_buf_size:UInt32;

    /**
     * Size of the TCP receive buffer (initial or fixed).
     */
    @:native("tcp_rx_buf_size")
    extern public var tcp_rx_buf_size:UInt32;

    /**
     * Maximum size of the TCP transfer (send) buffer. If it is 0, the size of the buffer is fixed
     * to its initial value.
     */
    @:native("tcp_tx_buf_max_size")
    extern public var tcp_tx_buf_max_size:UInt32;

    /**
     * Maximum size of the TCP receive buffer. If it is 0, the size of the buffer is fixed to its
     * initial value.
     */
    @:native("tcp_rx_buf_max_size")
    extern public var tcp_rx_buf_max_size:UInt32;

    /**
     * Size of the UDP transfer (send) buffer (typically 0x2400 bytes).
     */
    @:native("udp_tx_buf_size")
    extern public var udp_tx_buf_size:UInt32;

    /**
     * Size of the UDP receive buffer (typically 0xA500 bytes).
     */
    @:native("udp_rx_buf_size")
    extern public var udp_rx_buf_size:UInt32;

    /**
     * Number of buffers for each socket (standard values range from 1 to 8).
     */
    @:native("sb_efficiency")
    extern public var sb_efficiency:UInt32;

    /**
     * Number of BSD service sessions (typically 3).
     */
    @:native("num_bsd_sessions")
    extern public var num_bsd_sessions:UInt32;

    /**
     * BSD service type (typically BsdServiceType_User).
     *
     * @see switchLib.runtime.devices.BsdServiceType.BsdServiceType_User
     */
    @:native("bsd_service_type")
    extern public var bsd_service_type:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SslConnection structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslConnection")
@:structAccess
extern class SslConnection {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NifmRequest structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NifmRequest")
@:structAccess
extern class NifmRequest {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;

    /**
     * event_request_state
     */
    @:native("event_request_state")
    extern public var event_request_state:Event;

    /**
     * event1
     */
    @:native("event1")
    extern public var event1:Event;

    /**
     * request_state
     */
    @:native("request_state")
    extern public var request_state:Int;

    /**
     * res
     */
    @:native("res")
    extern public var res:Result;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
