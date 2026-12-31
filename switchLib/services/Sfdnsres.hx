// sfdnsres.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author TuxSH
 * @author fincs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:include("hx_libnx_c_compat.h")
@:native("Nx")
extern class Sfdnsres {
    /**
     * @param cancel_handle
     * @param use_nsd
     * @param name
     * @param h_errno_
     * @param errno_
     * @param out_buffer
     * @param out_buffer_size
     * @param out_serialized_size
     *
     * @return ResultType
     */
    @:native("sfdnsresGetHostByNameRequest")
    extern public static function sfdnsresGetHostByNameRequest(cancel_handle:UInt32, use_nsd:Bool, name:ConstCharStar, h_errno_:Pointer<UInt32>, errno_:Pointer<UInt32>, out_buffer:Pointer<Void>, out_buffer_size:SizeT, out_serialized_size:Pointer<UInt32>):ResultType;

    /**
     * @param in_addr
     * @param in_addr_len
     * @param type
     * @param cancel_handle
     * @param h_errno_
     * @param errno_
     * @param out_buffer
     * @param out_buffer_size
     * @param out_serialized_size
     *
     * @return ResultType
     */
    @:native("sfdnsresGetHostByAddrRequest")
    extern public static function sfdnsresGetHostByAddrRequest(in_addr:ConstPointer<CppVoid>, in_addr_len:SizeT, type:UInt32, cancel_handle:UInt32, h_errno_:Pointer<UInt32>, errno_:Pointer<UInt32>, out_buffer:Pointer<Void>, out_buffer_size:SizeT, out_serialized_size:Pointer<UInt32>):ResultType;

    /**
     * @param err
     * @param out_str
     * @param out_str_size
     *
     * @return ResultType
     */
    @:native("sfdnsresGetHostStringErrorRequest")
    extern public static function sfdnsresGetHostStringErrorRequest(err:UInt32, out_str:Pointer<Char>, out_str_size:SizeT):ResultType;

    /**
     * @param err
     * @param out_str
     * @param out_str_size
     *
     * @return ResultType
     */
    @:native("sfdnsresGetGaiStringErrorRequest")
    extern public static function sfdnsresGetGaiStringErrorRequest(err:UInt32, out_str:Pointer<Char>, out_str_size:SizeT):ResultType;

    /**
     * @param cancel_handle
     * @param use_nsd
     * @param node
     * @param service
     * @param in_hints
     * @param in_hints_size
     * @param out_buffer
     * @param out_buffer_size
     * @param errno_
     * @param ret
     * @param out_serialized_size
     *
     * @return ResultType
     */
    @:native("sfdnsresGetAddrInfoRequest")
    extern public static function sfdnsresGetAddrInfoRequest(cancel_handle:UInt32, use_nsd:Bool, node:ConstCharStar, service:ConstCharStar, in_hints:ConstPointer<CppVoid>, in_hints_size:SizeT, out_buffer:Pointer<Void>, out_buffer_size:SizeT, errno_:Pointer<UInt32>, ret:Pointer<Int32>, out_serialized_size:Pointer<UInt32>):ResultType;

    /**
     * @param flags
     * @param in_sa
     * @param in_sa_size
     * @param out_host
     * @param out_host_size
     * @param out_serv
     * @param out_serv_len
     * @param cancel_handle
     * @param errno_
     * @param ret
     *
     * @return ResultType
     */
    @:native("sfdnsresGetNameInfoRequest")
    extern public static function sfdnsresGetNameInfoRequest(flags:UInt32, in_sa:ConstPointer<CppVoid>, in_sa_size:SizeT, out_host:Pointer<Char>, out_host_size:SizeT, out_serv:Pointer<Char>, out_serv_len:SizeT, cancel_handle:UInt32, errno_:Pointer<UInt32>, ret:Pointer<Int32>):ResultType;

    /**
     * @param out_handle
     *
     * @return ResultType
     */
    @:native("sfdnsresGetCancelHandleRequest")
    extern public static function sfdnsresGetCancelHandleRequest(out_handle:Pointer<UInt32>):ResultType;

    /**
     * @param handle
     *
     * @return ResultType
     */
    @:native("sfdnsresCancelRequest")
    extern public static function sfdnsresCancelRequest(handle:UInt32):ResultType;
}
