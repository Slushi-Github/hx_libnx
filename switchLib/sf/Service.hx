// service.h

package switchLib.sf;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Parameters for dispatching a raw IPC (HIPC/CMIF) request through a Service.
 *
 * @author fincs
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SfDispatchParams")
@:structAccess
extern class SfDispatchParams {
    /**
     * Target IPC session handle.
     */
    @:native("target_session")
    extern public var target_session:UInt32;

    /**
     * IPC context.
     */
    @:native("context")
    extern public var context:UInt32;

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
     * Number of input objects.
     */
    @:native("in_num_objects")
    extern public var in_num_objects:UInt32;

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
    extern public var out_objects:Pointer<Service>;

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
 * Service object structure
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Service")
@:structAccess
extern class Service {
    /**
     * IPC session handle.
     */
    @:native("session")
    extern public var session:UInt32;

    /**
     * Non-zero if this object owns the session handle.
     */
    @:native("own_handle")
    extern public var own_handle:UInt32;

    /**
     * Domain object ID (0 if this object is not a domain/domain subservice).
     */
    @:native("object_id")
    extern public var object_id:UInt32;

    /**
     * Pointer buffer size reported by the service.
     */
    @:native("pointer_buffer_size")
    extern public var pointer_buffer_size:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Buffer attribute flags used in IPC requests.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SfBufferAttr")
extern class SfBufferAttr {
    /**
     * Buffer is an input buffer.
     */
    @:native("SfBufferAttr_In")
    extern public static var SfBufferAttr_In(default, never):Int;

    /**
     * Buffer is an output buffer.
     */
    @:native("SfBufferAttr_Out")
    extern public static var SfBufferAttr_Out(default, never):Int;

    /**
     * Buffer is transferred as a mapped alias (MapAlias).
     */
    @:native("SfBufferAttr_HipcMapAlias")
    extern public static var SfBufferAttr_HipcMapAlias(default, never):Int;

    /**
     * Buffer is transferred as a pointer (Pointer).
     */
    @:native("SfBufferAttr_HipcPointer")
    extern public static var SfBufferAttr_HipcPointer(default, never):Int;

    /**
     * Buffer has a fixed size.
     */
    @:native("SfBufferAttr_FixedSize")
    extern public static var SfBufferAttr_FixedSize(default, never):Int;

    /**
     * Buffer transfer mode is selected automatically.
     */
    @:native("SfBufferAttr_HipcAutoSelect")
    extern public static var SfBufferAttr_HipcAutoSelect(default, never):Int;

    /**
     * Allows the buffer to be mapped as non-secure memory.
     */
    @:native("SfBufferAttr_HipcMapTransferAllowsNonSecure")
    extern public static var SfBufferAttr_HipcMapTransferAllowsNonSecure(default, never):Int;

    /**
     * Allows the buffer to be mapped as non-device memory.
     */
    @:native("SfBufferAttr_HipcMapTransferAllowsNonDevice")
    extern public static var SfBufferAttr_HipcMapTransferAllowsNonDevice(default, never):Int;
}

/**
 * Buffer attribute bitmasks for up to 8 IPC buffers.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SfBufferAttrs")
@:structAccess
extern class SfBufferAttrs {
    /**
     * Buffer attributes for buffer 0.
     */
    @:native("attr0") extern public var attr0:UInt32;

    /**
     * Buffer attributes for buffer 1.
     */
    @:native("attr1") extern public var attr1:UInt32;

    /**
     * Buffer attributes for buffer 2.
     */
    @:native("attr2") extern public var attr2:UInt32;

    /**
     * Buffer attributes for buffer 3.
     */
    @:native("attr3") extern public var attr3:UInt32;

    /**
     * Buffer attributes for buffer 4.
     */
    @:native("attr4") extern public var attr4:UInt32;

    /**
     * Buffer attributes for buffer 5.
     */
    @:native("attr5") extern public var attr5:UInt32;

    /**
     * Buffer attributes for buffer 6.
     */
    @:native("attr6") extern public var attr6:UInt32;

    /**
     * Buffer attributes for buffer 7.
     */
    @:native("attr7") extern public var attr7:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IPC buffer descriptor (pointer and size).
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SfBuffer")
@:structAccess
extern class SfBuffer {
    /**
     * Pointer to the buffer data.
     */
    @:native("ptr") extern public var ptr:ConstPointer<CppVoid>;

    /**
     * Size of the buffer in bytes.
     */
    @:native("size") extern public var size:SizeT;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Attribute for an output handle in an IPC request.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SfOutHandleAttr")
extern class SfOutHandleAttr {
    /**
     * No output handle.
     */
    @:native("SfOutHandleAttr_None")
    extern public static var SfOutHandleAttr_None(default, never):Int;

    /**
     * Output handle is copied (Copy).
     */
    @:native("SfOutHandleAttr_HipcCopy")
    extern public static var SfOutHandleAttr_HipcCopy(default, never):Int;

    /**
     * Output handle is moved (Move).
     */
    @:native("SfOutHandleAttr_HipcMove")
    extern public static var SfOutHandleAttr_HipcMove(default, never):Int;
}

/**
 * Output handle attributes for up to 8 output handles.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SfOutHandleAttrs")
@:structAccess
extern class SfOutHandleAttrs {
    /**
     * Output handle attribute for handle 0.
     */
    @:native("attr0") extern public var attr0:Int;

    /**
     * Output handle attribute for handle 1.
     */
    @:native("attr1") extern public var attr1:Int;

    /**
     * Output handle attribute for handle 2.
     */
    @:native("attr2") extern public var attr2:Int;

    /**
     * Output handle attribute for handle 3.
     */
    @:native("attr3") extern public var attr3:Int;

    /**
     * Output handle attribute for handle 4.
     */
    @:native("attr4") extern public var attr4:Int;

    /**
     * Output handle attribute for handle 5.
     */
    @:native("attr5") extern public var attr5:Int;

    /**
     * Output handle attribute for handle 6.
     */
    @:native("attr6") extern public var attr6:Int;

    /**
     * Output handle attribute for handle 7.
     */
    @:native("attr7") extern public var attr7:Int;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
