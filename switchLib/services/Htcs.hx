// htcs.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * HtcsTimeVal structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsTimeVal")
@:structAccess
extern class HtcsTimeVal {
    /**
     * tv_sec
     */
    @:native("tv_sec")
    extern public var tv_sec:Int64;

    /**
     * tv_usec
     */
    @:native("tv_usec")
    extern public var tv_usec:Int64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HtcsFdSet structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsFdSet")
@:structAccess
extern class HtcsFdSet {
    /**
     * fds
     */
    @:native("fds")
    extern public var fds:RawPointer<Int>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsSocketError")

/**
 * HtcsSocketError structure.
 */
extern class HtcsSocketError {
    /**
     * HTCS ENONE
     */
    @:native("HTCS_ENONE")
    extern public static var HTCS_ENONE(default, never):Int;

    /**
     * HTCS EACCES
     */
    @:native("HTCS_EACCES")
    extern public static var HTCS_EACCES(default, never):Int;

    /**
     * HTCS EADDRINUSE
     */
    @:native("HTCS_EADDRINUSE")
    extern public static var HTCS_EADDRINUSE(default, never):Int;

    /**
     * HTCS EADDRNOTAVAIL
     */
    @:native("HTCS_EADDRNOTAVAIL")
    extern public static var HTCS_EADDRNOTAVAIL(default, never):Int;

    /**
     * HTCS EAGAIN
     */
    @:native("HTCS_EAGAIN")
    extern public static var HTCS_EAGAIN(default, never):Int;

    /**
     * HTCS EALREADY
     */
    @:native("HTCS_EALREADY")
    extern public static var HTCS_EALREADY(default, never):Int;

    /**
     * HTCS EBADF
     */
    @:native("HTCS_EBADF")
    extern public static var HTCS_EBADF(default, never):Int;

    /**
     * HTCS EBUSY
     */
    @:native("HTCS_EBUSY")
    extern public static var HTCS_EBUSY(default, never):Int;

    /**
     * HTCS ECONNABORTED
     */
    @:native("HTCS_ECONNABORTED")
    extern public static var HTCS_ECONNABORTED(default, never):Int;

    /**
     * HTCS ECONNREFUSED
     */
    @:native("HTCS_ECONNREFUSED")
    extern public static var HTCS_ECONNREFUSED(default, never):Int;

    /**
     * HTCS ECONNRESET
     */
    @:native("HTCS_ECONNRESET")
    extern public static var HTCS_ECONNRESET(default, never):Int;

    /**
     * HTCS EDESTADDRREQ
     */
    @:native("HTCS_EDESTADDRREQ")
    extern public static var HTCS_EDESTADDRREQ(default, never):Int;

    /**
     * HTCS EFAULT
     */
    @:native("HTCS_EFAULT")
    extern public static var HTCS_EFAULT(default, never):Int;

    /**
     * HTCS EINPROGRESS
     */
    @:native("HTCS_EINPROGRESS")
    extern public static var HTCS_EINPROGRESS(default, never):Int;

    /**
     * HTCS EINTR
     */
    @:native("HTCS_EINTR")
    extern public static var HTCS_EINTR(default, never):Int;

    /**
     * HTCS EINVAL
     */
    @:native("HTCS_EINVAL")
    extern public static var HTCS_EINVAL(default, never):Int;

    /**
     * HTCS EIO
     */
    @:native("HTCS_EIO")
    extern public static var HTCS_EIO(default, never):Int;

    /**
     * HTCS EISCONN
     */
    @:native("HTCS_EISCONN")
    extern public static var HTCS_EISCONN(default, never):Int;

    /**
     * HTCS EMFILE
     */
    @:native("HTCS_EMFILE")
    extern public static var HTCS_EMFILE(default, never):Int;

    /**
     * HTCS EMSGSIZE
     */
    @:native("HTCS_EMSGSIZE")
    extern public static var HTCS_EMSGSIZE(default, never):Int;

    /**
     * HTCS ENETDOWN
     */
    @:native("HTCS_ENETDOWN")
    extern public static var HTCS_ENETDOWN(default, never):Int;

    /**
     * HTCS ENETRESET
     */
    @:native("HTCS_ENETRESET")
    extern public static var HTCS_ENETRESET(default, never):Int;

    /**
     * HTCS ENOBUFS
     */
    @:native("HTCS_ENOBUFS")
    extern public static var HTCS_ENOBUFS(default, never):Int;

    /**
     * HTCS ENOMEM
     */
    @:native("HTCS_ENOMEM")
    extern public static var HTCS_ENOMEM(default, never):Int;

    /**
     * HTCS ENOTCONN
     */
    @:native("HTCS_ENOTCONN")
    extern public static var HTCS_ENOTCONN(default, never):Int;

    /**
     * HTCS ETIMEDOUT
     */
    @:native("HTCS_ETIMEDOUT")
    extern public static var HTCS_ETIMEDOUT(default, never):Int;

    /**
     * HTCS EUNKNOWN
     */
    @:native("HTCS_EUNKNOWN")
    extern public static var HTCS_EUNKNOWN(default, never):Int;

    /**
     * HTCS EWOULDBLOCK
     */
    @:native("HTCS_EWOULDBLOCK")
    extern public static var HTCS_EWOULDBLOCK(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsMessageFlag")

/**
 * HtcsMessageFlag structure.
 */
extern class HtcsMessageFlag {
    /**
     * HTCS MSG PEEK
     */
    @:native("HTCS_MSG_PEEK")
    extern public static var HTCS_MSG_PEEK(default, never):Int;

    /**
     * HTCS MSG WAITALL
     */
    @:native("HTCS_MSG_WAITALL")
    extern public static var HTCS_MSG_WAITALL(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsShutdownType")

/**
 * HtcsShutdownType structure.
 */
extern class HtcsShutdownType {
    /**
     * HTCS SHUT RD
     */
    @:native("HTCS_SHUT_RD")
    extern public static var HTCS_SHUT_RD(default, never):Int;

    /**
     * HTCS SHUT WR
     */
    @:native("HTCS_SHUT_WR")
    extern public static var HTCS_SHUT_WR(default, never):Int;

    /**
     * HTCS SHUT RDWR
     */
    @:native("HTCS_SHUT_RDWR")
    extern public static var HTCS_SHUT_RDWR(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsFcntlOperation")

/**
 * HtcsFcntlOperation structure.
 */
extern class HtcsFcntlOperation {
    /**
     * HTCS F GETFL
     */
    @:native("HTCS_F_GETFL")
    extern public static var HTCS_F_GETFL(default, never):Int;
    @:native("HTCS_F_SETFL")
    extern public static var HTCS_F_SETFL(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsFcntlFlag")

/**
 * HtcsFcntlFlag structure.
 */
extern class HtcsFcntlFlag {
    /**
     * HTCS O NONBLOCK
     */
    @:native("HTCS_O_NONBLOCK")
    extern public static var HTCS_O_NONBLOCK(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsAddressFamily")

/**
 * HtcsAddressFamily structure.
 */
extern class HtcsAddressFamily {
    /**
     * HTCS AF HTCS
     */
    @:native("HTCS_AF_HTCS")
    extern public static var HTCS_AF_HTCS(default, never):Int;
}

/**
 * HtcsPortName structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsPortName")
@:structAccess
extern class HtcsPortName {
    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsAddressFamilyType")
extern typedef HtcsAddressFamilyType = UInt16;

/**
 * HtcsPeerName structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsPeerName")
@:structAccess
extern class HtcsPeerName {
    /**
     * If the application is running as NRO, it mounts the embedded RomFS section inside the NRO. If
     * on the other hand it's an NSO, it behaves identically to \ref romfsMountFromCurrentProcess.
     */
    @:native("name")
    extern public var name:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HtcsSockAddr structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsSockAddr")
@:structAccess
extern class HtcsSockAddr {
    /**
     * family
     */
    @:native("family")
    extern public var family:HtcsAddressFamilyType;

    /**
     * peer_name
     */
    @:native("peer_name")
    extern public var peer_name:HtcsPeerName;

    /**
     * port_name
     */
    @:native("port_name")
    extern public var port_name:HtcsPortName;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HtcsSocket structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("HtcsSocket")
@:structAccess
extern class HtcsSocket {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("Nx")
extern class Htcs {
    /**
     * @param s
     */
    @:native("htcsCloseSocket")
    extern public static function htcsCloseSocket(s:Pointer<HtcsSocket>):Void;

    /**
     * @param out_err
     * @param out
     * @param enable_disconnection_emulation
     *
     * @return ResultType
     */
    @:native("htcsCreateSocket")
    extern public static function htcsCreateSocket(out_err:Pointer<Int32>, out:Pointer<HtcsSocket>, enable_disconnection_emulation:Bool):ResultType;

    /**
     * @param out_err
     * @param out_count
     * @param read
     * @param num_read
     * @param write
     * @param num_write
     * @param except
     * @param num_except
     * @param task_id
     *
     * @return ResultType
     */
    @:native("htcsEndSelect")
    extern public static function htcsEndSelect(out_err:Pointer<Int32>, out_count:Pointer<Int32>, read:Pointer<Int32>, num_read:SizeT, write:Pointer<Int32>, num_write:SizeT, except:Pointer<Int32>, num_except:SizeT, task_id:UInt32):ResultType;

    /**
     * Exit the HTCS service.
     */
    @:native("htcsExit")
    extern public static function htcsExit():Void;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("htcsGetDefaultHostName")
    extern public static function htcsGetDefaultHostName(out:Pointer<HtcsPeerName>):ResultType;

    /**
     * Gets the Service object for the actual HTCS manager service session.
     *
     * @return Pointer<Service>
     */
    @:native("htcsGetManagerServiceSession")
    extern public static function htcsGetManagerServiceSession():Pointer<Service>;

    /**
     * Gets the Service object for the actual HTCS monitor service session.
     *
     * @return Pointer<Service>
     */
    @:native("htcsGetMonitorServiceSession")
    extern public static function htcsGetMonitorServiceSession():Pointer<Service>;

    /**
     * Manager functionality.
     *
     * @param out
     *
     * @return ResultType
     */
    @:native("htcsGetPeerNameAny")
    extern public static function htcsGetPeerNameAny(out:Pointer<HtcsPeerName>):ResultType;

    /**
     * Initialize the HTCS service.
     *
     * @param num_sessions
     *
     * @return ResultType
     */
    @:native("htcsInitialize")
    extern public static function htcsInitialize(num_sessions:UInt32):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_socket
     * @param out_address
     * @param task_id
     *
     * @return ResultType
     */
    @:native("htcsSocketAcceptResults")
    extern public static function htcsSocketAcceptResults(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_socket:Pointer<HtcsSocket>, out_address:Pointer<HtcsSockAddr>, task_id:UInt32):ResultType;

    /**
     * @param s
     * @param out_task_id
     * @param out_event_handle
     *
     * @return ResultType
     */
    @:native("htcsSocketAcceptStart")
    extern public static function htcsSocketAcceptStart(s:Pointer<HtcsSocket>, out_task_id:Pointer<UInt32>, out_event_handle:Pointer<UInt32>):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_res
     * @param address
     *
     * @return ResultType
     */
    @:native("htcsSocketBind")
    extern public static function htcsSocketBind(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_res:Pointer<Int32>, address:ConstPointer<HtcsSockAddr>):ResultType;

    /**
     * Socket functionality.
     *
     * @param s
     * @param out_err
     * @param out_res
     *
     * @return ResultType
     */
    @:native("htcsSocketClose")
    extern public static function htcsSocketClose(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_res:Pointer<Int32>):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_res
     * @param address
     *
     * @return ResultType
     */
    @:native("htcsSocketConnect")
    extern public static function htcsSocketConnect(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_res:Pointer<Int32>, address:ConstPointer<HtcsSockAddr>):ResultType;

    /**
     * @param s
     * @param out_size
     * @param out_wait
     * @param buffer
     * @param buffer_size
     * @param task_id
     *
     * @return ResultType
     */
    @:native("htcsSocketContinueSend")
    extern public static function htcsSocketContinueSend(s:Pointer<HtcsSocket>, out_size:Pointer<Int64>, out_wait:Pointer<Bool>, buffer:ConstPointer<CppVoid>, buffer_size:SizeT, task_id:UInt32):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_size
     * @param buffer
     * @param buffer_size
     * @param task_id
     *
     * @return ResultType
     */
    @:native("htcsSocketEndRecv")
    extern public static function htcsSocketEndRecv(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_size:Pointer<Int64>, buffer:Pointer<Void>, buffer_size:SizeT, task_id:UInt32):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_size
     * @param task_id
     *
     * @return ResultType
     */
    @:native("htcsSocketEndSend")
    extern public static function htcsSocketEndSend(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_size:Pointer<Int64>, task_id:UInt32):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_res
     * @param command
     * @param value
     *
     * @return ResultType
     */
    @:native("htcsSocketFcntl")
    extern public static function htcsSocketFcntl(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_res:Pointer<Int32>, command:Int32, value:Int32):ResultType;

    /**
     * @param s
     * @param out
     *
     * @return ResultType
     */
    @:native("htcsSocketGetPrimitive")
    extern public static function htcsSocketGetPrimitive(s:Pointer<HtcsSocket>, out:Pointer<Int32>):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_res
     * @param backlog_count
     *
     * @return ResultType
     */
    @:native("htcsSocketListen")
    extern public static function htcsSocketListen(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_res:Pointer<Int32>, backlog_count:Int32):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_size
     * @param buffer
     * @param buffer_size
     * @param task_id
     *
     * @return ResultType
     */
    @:native("htcsSocketRecvResults")
    extern public static function htcsSocketRecvResults(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_size:Pointer<Int64>, buffer:Pointer<Void>, buffer_size:SizeT, task_id:UInt32):ResultType;

    /**
     * @param s
     * @param out_task_id
     * @param out_event_handle
     * @param mem_size
     * @param flags
     *
     * @return ResultType
     */
    @:native("htcsSocketRecvStart")
    extern public static function htcsSocketRecvStart(s:Pointer<HtcsSocket>, out_task_id:Pointer<UInt32>, out_event_handle:Pointer<UInt32>, mem_size:Int32, flags:Int32):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_size
     * @param task_id
     *
     * @return ResultType
     */
    @:native("htcsSocketSendResults")
    extern public static function htcsSocketSendResults(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_size:Pointer<Int64>, task_id:UInt32):ResultType;

    /**
     * @param s
     * @param out_task_id
     * @param out_event_handle
     * @param buffer
     * @param buffer_size
     * @param flags
     *
     * @return ResultType
     */
    @:native("htcsSocketSendStart")
    extern public static function htcsSocketSendStart(s:Pointer<HtcsSocket>, out_task_id:Pointer<UInt32>, out_event_handle:Pointer<UInt32>, buffer:ConstPointer<CppVoid>, buffer_size:SizeT, flags:Int32):ResultType;

    /**
     * @param s
     * @param out_err
     * @param out_res
     * @param how
     *
     * @return ResultType
     */
    @:native("htcsSocketShutdown")
    extern public static function htcsSocketShutdown(s:Pointer<HtcsSocket>, out_err:Pointer<Int32>, out_res:Pointer<Int32>, how:Int32):ResultType;

    /**
     * @param s
     * @param out_task_id
     * @param out_event_handle
     * @param size
     * @param flags
     *
     * @return ResultType
     */
    @:native("htcsSocketStartRecv")
    extern public static function htcsSocketStartRecv(s:Pointer<HtcsSocket>, out_task_id:Pointer<UInt32>, out_event_handle:Pointer<UInt32>, size:Int64, flags:Int32):ResultType;

    /**
     * @param s
     * @param out_task_id
     * @param out_event_handle
     * @param out_max_size
     * @param size
     * @param flags
     *
     * @return ResultType
     */
    @:native("htcsSocketStartSend")
    extern public static function htcsSocketStartSend(s:Pointer<HtcsSocket>, out_task_id:Pointer<UInt32>, out_event_handle:Pointer<UInt32>, out_max_size:Pointer<Int64>, size:Int64, flags:Int32):ResultType;

    /**
     * @param out_task_id
     * @param out_event_handle
     * @param read
     * @param num_read
     * @param write
     * @param num_write
     * @param except
     * @param num_except
     * @param tv_sec
     * @param tv_usec
     *
     * @return ResultType
     */
    @:native("htcsStartSelect")
    extern public static function htcsStartSelect(out_task_id:Pointer<UInt32>, out_event_handle:Pointer<UInt32>, read:ConstPointer<Int32>, num_read:SizeT, write:ConstPointer<Int32>, num_write:SizeT, except:ConstPointer<Int32>, num_except:SizeT, tv_sec:Int64, tv_usec:Int64):ResultType;
}
