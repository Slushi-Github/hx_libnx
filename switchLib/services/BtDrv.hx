// btdrv.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Data for btdrvGetEventInfo. The data stored here depends on the BtdrvEventType.
 *
 * @see switchLib.services.Btm.btdrvGetEventInfo
 * @see switchLib.services.BtdrvEventType
 */

/**
 * @author yellows8, ndeadly
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvEventInfo")
@:structAccess
extern class BtdrvEventInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Data for btdrvGetHidEventInfo. The data stored here depends on the BtdrvHidEventType.
 *
 * @see switchLib.services.Btm.btdrvGetHidEventInfo
 * @see switchLib.services.BtdrvHidEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvHidEventInfo")
@:structAccess
extern class BtdrvHidEventInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Data for btdrvGetHidReportEventInfo. The data stored here depends on the BtdrvHidEventType.
 *
 * @see switchLib.services.Btm.btdrvGetHidReportEventInfo
 * @see switchLib.services.BtdrvHidEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvHidReportEventInfo")
@:structAccess
extern class BtdrvHidReportEventInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * The raw sharedmem data for HidReportEventInfo.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvHidReportEventInfoBufferData")
@:structAccess
extern class BtdrvHidReportEventInfoBufferData {
    /**
     * data
     */
    @:native("data")
    extern public var data:BtdrvHidReportEventInfo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Data for btdrvGetAudioEventInfo. The data stored here depends on the BtdrvAudioEventType.
 *
 * @see switchLib.services.Btm.btdrvGetAudioEventInfo
 * @see switchLib.services.BtdrvAudioEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAudioEventInfo")
@:structAccess
extern class BtdrvAudioEventInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Data for btdrvGetBleManagedEventInfo and btdrvGetLeHidEventInfo. The data stored here depends on
 * the BtdrvBleEventType.
 *
 * @see switchLib.services.Btm.btdrvGetBleManagedEventInfo
 * @see switchLib.services.Btm.btdrvGetLeHidEventInfo
 * @see switchLib.services.BtdrvBleEventType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleEventInfo")
@:structAccess
extern class BtdrvBleEventInfo {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * CircularBuffer
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvCircularBuffer")
@:structAccess
extern class BtdrvCircularBuffer {
    /**
     * This might result in the kernel freeing the object.
     */
    @:native("handle")
    extern public var handle:UInt32;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:SizeT;

    /**
     * map_addr
     */
    @:native("map_addr")
    extern public var map_addr:Pointer<CppVoid>;

    /**
     * readable_size
     */
    @:native("readable_size")
    extern public var readable_size:UInt32;

    /**
     * unreadable_size
     */
    @:native("unreadable_size")
    extern public var unreadable_size:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtdrvAddress structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAddress")
@:structAccess
extern class BtdrvAddress {
    /**
     * address
     */
    @:native("address")
    extern public var address:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtdrvBleAdvertisePacketParameter structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleAdvertisePacketParameter")
@:structAccess
extern class BtdrvBleAdvertisePacketParameter {
    /**
     * company_id
     */
    @:native("company_id")
    extern public var company_id:UInt16;

    /**
     * pattern_data
     */
    @:native("pattern_data")
    extern public var pattern_data:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtdrvBleClientGattOperationInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleClientGattOperationInfo")
@:structAccess
extern class BtdrvBleClientGattOperationInfo {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x4")
    extern public var unk_x4:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x8")
    extern public var unk_x8:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("pad2")
    extern public var pad2:RawPointer<UInt8>;

    /**
     * uuid0
     */
    @:native("uuid0")
    extern public var uuid0:BtdrvGattAttributeUuid;

    /**
     * uuid1
     */
    @:native("uuid1")
    extern public var uuid1:BtdrvGattAttributeUuid;

    /**
     * uuid2
     */
    @:native("uuid2")
    extern public var uuid2:BtdrvGattAttributeUuid;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt64;

    /**
     * data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtdrvBleConnectionInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleConnectionInfo")
@:structAccess
extern class BtdrvBleConnectionInfo {
    /**
     * connection_handle
     */
    @:native("connection_handle")
    extern public var connection_handle:UInt32;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * Padding / reserved space.
     */
    @:native("pad")
    extern public var pad:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtdrvBleScanResult structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvBleScanResult")
@:structAccess
extern class BtdrvBleScanResult {
    /**
     * Padding / reserved space.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt8;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("addr")
    extern public var addr:BtdrvAddress;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x7")
    extern public var unk_x7:RawPointer<UInt8>;

    /**
     * count
     */
    @:native("count")
    extern public var count:Int32;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x144")
    extern public var unk_x144:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * BtdrvGattAttributeUuid structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattAttributeUuid")
@:structAccess
extern class BtdrvGattAttributeUuid {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * uuid
     */
    @:native("uuid")
    extern public var uuid:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
