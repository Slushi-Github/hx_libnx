// bsd.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * @author plutoo
 * @author TuxSH
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("Nx")
extern class Bsd {
    /**
     * Fetch the default configuration for bsdInitialize.
     *
     * @return ConstPointer<BsdInitConfig>
     */
    @:native("bsdGetDefaultInitConfig")
    extern public static function bsdGetDefaultInitConfig():ConstPointer<BsdInitConfig>;

    /**
     * Initialize the BSD service.
     *
     * @param config
     * @param num_sessions
     * @param service_type
     *
     * @return ResultType
     */
    @:native("bsdInitialize")
    extern public static function bsdInitialize(config:ConstPointer<BsdInitConfig>, num_sessions:UInt32, service_type:UInt32):ResultType;

    /**
     * Exit the BSD service.
     */
    @:native("bsdExit")
    extern public static function bsdExit():Void;

    /**
     * Gets the Service object for the actual BSD service session.
     *
     * @return Pointer<Service>
     */
    @:native("bsdGetServiceSession")
    extern public static function bsdGetServiceSession():Pointer<Service>;

    /**
     * Creates a socket.
     *
     * @param domain
     * @param type
     * @param protocol
     *
     * @return Int
     */
    @:native("bsdSocket")
    extern public static function bsdSocket(domain:Int, type:Int, protocol:Int):Int;

    /**
     * Like @ref bsdSocket but the newly created socket is immediately shut down.
     *
     * @param domain
     * @param type
     * @param protocol
     *
     * @return Int
     */
    @:native("bsdSocketExempt")
    extern public static function bsdSocketExempt(domain:Int, type:Int, protocol:Int):Int;

    /**
     * @param pathname
     * @param flags
     *
     * @return Int
     */
    @:native("bsdOpen")
    extern public static function bsdOpen(pathname:ConstCharStar, flags:Int):Int;

    /**
     * @param nfds
     * @param readfds
     * @param writefds
     * @param exceptfds
     * @param timeout
     *
     * @return Int
     */
    @:native("bsdSelect")
    extern public static function bsdSelect(nfds:Int, readfds:Pointer<CppVoid>, writefds:Pointer<CppVoid>, exceptfds:Pointer<CppVoid>, timeout:Pointer<CppVoid>):Int;

    /**
     * @param fds
     * @param nfds
     * @param timeout
     *
     * @return Int
     */
    @:native("bsdPoll")
    extern public static function bsdPoll(fds:Pointer<PollFd>, nfds:UInt32, timeout:Int):Int;

    /**
     * @param name
     * @param namelen
     * @param oldp
     * @param oldlenp
     * @param newp
     * @param newlen
     *
     * @return Int
     */
    @:native("bsdSysctl")
    extern public static function bsdSysctl(name:ConstCharStar, namelen:SizeT, oldp:Pointer<Void>, oldlenp:Pointer<SizeT>, newp:ConstPointer<CppVoid>, newlen:SizeT):Int;

    /**
     * @param sockfd
     * @param buf
     * @param len
     * @param flags
     *
     * @return Int
     */
    @:native("bsdRecv")
    extern public static function bsdRecv(sockfd:Int, buf:Pointer<Void>, len:SizeT, flags:Int):Int;

    /**
     * @param sockfd
     * @param buf
     * @param len
     * @param flags
     * @param src_addr
     * @param addrlen
     *
     * @return Int
     */
    @:native("bsdRecvFrom")
    extern public static function bsdRecvFrom(sockfd:Int, buf:Pointer<Void>, len:SizeT, flags:Int, src_addr:Pointer<CppVoid>, addrlen:Pointer<SizeT>):Int;

    /**
     * @param sockfd
     * @param buf
     * @param len
     * @param flags
     *
     * @return Int
     */
    @:native("bsdSend")
    extern public static function bsdSend(sockfd:Int, buf:ConstPointer<CppVoid>, len:SizeT, flags:Int):Int;

    /**
     * @param sockfd
     * @param buf
     * @param len
     * @param flags
     * @param dest_addr
     * @param addrlen
     *
     * @return Int
     */
    @:native("bsdSendTo")
    extern public static function bsdSendTo(sockfd:Int, buf:ConstPointer<CppVoid>, len:SizeT, flags:Int, dest_addr:ConstPointer<CppVoid>, addrlen:SizeT):Int;

    /**
     * @param sockfd
     * @param addr
     * @param addrlen
     *
     * @return Int
     */
    @:native("bsdAccept")
    extern public static function bsdAccept(sockfd:Int, addr:Pointer<CppVoid>, addrlen:Pointer<SizeT>):Int;

    /**
     * @param sockfd
     * @param addr
     * @param addrlen
     *
     * @return Int
     */
    @:native("bsdBind")
    extern public static function bsdBind(sockfd:Int, addr:ConstPointer<CppVoid>, addrlen:SizeT):Int;

    /**
     * @param sockfd
     * @param addr
     * @param addrlen
     *
     * @return Int
     */
    @:native("bsdConnect")
    extern public static function bsdConnect(sockfd:Int, addr:ConstPointer<CppVoid>, addrlen:SizeT):Int;

    /**
     * @param sockfd
     * @param addr
     * @param addrlen
     *
     * @return Int
     */
    @:native("bsdGetPeerName")
    extern public static function bsdGetPeerName(sockfd:Int, addr:Pointer<CppVoid>, addrlen:Pointer<SizeT>):Int;

    /**
     * @param sockfd
     * @param addr
     * @param addrlen
     *
     * @return Int
     */
    @:native("bsdGetSockName")
    extern public static function bsdGetSockName(sockfd:Int, addr:Pointer<CppVoid>, addrlen:Pointer<SizeT>):Int;

    /**
     * @param sockfd
     * @param level
     * @param optname
     * @param optval
     * @param optlen
     *
     * @return Int
     */
    @:native("bsdGetSockOpt")
    extern public static function bsdGetSockOpt(sockfd:Int, level:Int, optname:Int, optval:Pointer<Void>, optlen:Pointer<SizeT>):Int;

    /**
     * @param sockfd
     * @param backlog
     *
     * @return Int
     */
    @:native("bsdListen")
    extern public static function bsdListen(sockfd:Int, backlog:Int):Int;

    /**
     * Made non-variadic for convenience.
     *
     * @param fd
     * @param request
     * @param data
     *
     * @return Int
     */
    @:native("bsdIoctl")
    extern public static function bsdIoctl(fd:Int, request:Int, data:Pointer<Void>):Int;

    /**
     * Made non-variadic for convenience.
     *
     * @param fd
     * @param cmd
     * @param flags
     *
     * @return Int
     */
    @:native("bsdFcntl")
    extern public static function bsdFcntl(fd:Int, cmd:Int, flags:Int):Int;

    /**
     * @param sockfd
     * @param level
     * @param optname
     * @param optval
     * @param optlen
     *
     * @return Int
     */
    @:native("bsdSetSockOpt")
    extern public static function bsdSetSockOpt(sockfd:Int, level:Int, optname:Int, optval:ConstPointer<CppVoid>, optlen:SizeT):Int;

    /**
     * @param sockfd
     * @param how
     *
     * @return Int
     */
    @:native("bsdShutdown")
    extern public static function bsdShutdown(sockfd:Int, how:Int):Int;

    /**
     * @param how
     *
     * @return Int
     */
    @:native("bsdShutdownAllSockets")
    extern public static function bsdShutdownAllSockets(how:Int):Int;

    /**
     * @param fd
     * @param buf
     * @param count
     *
     * @return Int
     */
    @:native("bsdWrite")
    extern public static function bsdWrite(fd:Int, buf:ConstPointer<CppVoid>, count:SizeT):Int;

    /**
     * @param fd
     * @param buf
     * @param count
     *
     * @return Int
     */
    @:native("bsdRead")
    extern public static function bsdRead(fd:Int, buf:Pointer<Void>, count:SizeT):Int;

    /**
     * @param fd
     *
     * @return Int
     */
    @:native("bsdClose")
    extern public static function bsdClose(fd:Int):Int;

    /**
     * Duplicate a socket (bsd:s).
     *
     * @param sockfd
     *
     * @return Int
     */
    @:native("bsdDuplicateSocket")
    extern public static function bsdDuplicateSocket(sockfd:Int):Int;

    /**
     * @param sockfd
     * @param buf
     * @param size
     * @param vlen
     * @param flags
     * @param timeout
     *
     * @return Int
     */
    @:native("bsdRecvMMsg")
    extern public static function bsdRecvMMsg(sockfd:Int, buf:Pointer<Void>, size:SizeT, vlen:UInt32, flags:Int, timeout:Pointer<Timespec>):Int;

    /**
     * @param sockfd
     * @param buf
     * @param size
     * @param vlen
     * @param flags
     *
     * @return Int
     */
    @:native("bsdSendMMsg")
    extern public static function bsdSendMMsg(sockfd:Int, buf:Pointer<Void>, size:SizeT, vlen:UInt32, flags:Int):Int;
}

/**
 * PollFd structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("pollfd")
@:structAccess
extern class PollFd {
    /**
     * fd
     */
    @:native("fd")
    extern public var fd:Int32;

    /**
     * events
     */
    @:native("events")
    extern public var events:Int16;

    /**
     * revents
     */
    @:native("revents")
    extern public var revents:Int16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Timespec structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("timespec")
extern class Timespec {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Configuration structure for bsdInitalize
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("BsdInitConfig")
@:structAccess
extern class BsdInitConfig {
    /**
     * Observed 1 on [2.0.0+] LibAppletWeb, 2 on [3.0.0+].
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * User-provided buffer to use as backing for transfer memory. If NULL, a buffer will be
     * allocated automatically. Must be large enough and page-aligned.
     */
    @:native("tmem_buffer")
    extern public var tmem_buffer:Pointer<CppVoid>;

    /**
     * Size of the user-provided transfer memory backing buffer. Must be large enough and
     * page-aligned.
     */
    @:native("tmem_buffer_size")
    extern public var tmem_buffer_size:SizeT;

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
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
