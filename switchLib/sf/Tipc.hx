// tipc.h

package switchLib.sf;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * Command types for the Tiny IPC protocol.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TipcCommandType")
extern class TipcCommandType {
    /**
     * Close command (closes the tipc service).
     */
    @:native("TipcCommandType_Close")
    extern public static var TipcCommandType_Close(default, never):Int;
}

/**
 * Parameters for dispatching a request through a tipc Service.
 *
 * @author fincs
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TipcDispatchParams")
@:structAccess
extern class TipcDispatchParams {
    /**
     * Attributes for each input buffer.
     */
    @:native("buffer_attrs")
    extern public var buffer_attrs:SfBufferAttrs;

    /**
     * Whether to send the current process ID with the request.
     */
    @:native("in_send_pid")
    extern public var in_send_pid:Bool;

    /**
     * Number of input handles.
     */
    @:native("in_num_handles")
    extern public var in_num_handles:UInt32;

    /**
     * Number of output objects.
     */
    @:native("out_num_objects")
    extern public var out_num_objects:UInt32;

    /**
     * Array receiving output objects.
     */
    @:native("out_objects")
    extern public var out_objects:Pointer<TipcService>;

    /**
     * Attributes for each output handle.
     */
    @:native("out_handle_attrs")
    extern public var out_handle_attrs:SfOutHandleAttrs;

    /**
     * Array receiving output handles.
     */
    @:native("out_handles")
    extern public var out_handles:Pointer<UInt32>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Wire format header of a tipc request.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TipcRequestFormat")
@:structAccess
extern class TipcRequestFormat {
    /**
     * Request ID.
     */
    @:native("request_id")
    extern public var request_id:UInt32;

    /**
     * Size of the request data.
     */
    @:native("data_size")
    extern public var data_size:UInt32;

    /**
     * Number of input buffers.
     */
    @:native("num_in_buffers")
    extern public var num_in_buffers:UInt32;

    /**
     * Number of output buffers.
     */
    @:native("num_out_buffers")
    extern public var num_out_buffers:UInt32;

    /**
     * Number of in/out (exchange) buffers.
     */
    @:native("num_inout_buffers")
    extern public var num_inout_buffers:UInt32;

    /**
     * Number of handles sent with the request.
     */
    @:native("num_handles")
    extern public var num_handles:UInt32;

    /**
     * Whether the sender process ID is included.
     */
    @:native("send_pid")
    extern public var send_pid:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * tipc Service object structure
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("TipcService")
@:structAccess
extern class TipcService {
    /**
     * IPC session handle.
     */
    @:native("session")
    extern public var session:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
