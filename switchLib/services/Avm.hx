// avm.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * @author Behemoth
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Avm {
    /**
     * @return ResultType
     */
    @:native("avmInitialize")
    extern public static function avmInitialize():ResultType;
    @:native("avmExit")
    extern public static function avmExit():Void;

    /**
     * @param id_1
     * @param id_2
     * @param version
     *
     * @return ResultType
     */
    @:native("avmGetHighestAvailableVersion")
    extern public static function avmGetHighestAvailableVersion(id_1:UInt64, id_2:UInt64, version:Pointer<UInt32>):ResultType;

    /**
     * @param id_1
     * @param id_2
     * @param version
     *
     * @return ResultType
     */
    @:native("avmGetHighestRequiredVersion")
    extern public static function avmGetHighestRequiredVersion(id_1:UInt64, id_2:UInt64, version:Pointer<UInt32>):ResultType;

    /**
     * @param application_id
     * @param entry
     *
     * @return ResultType
     */
    @:native("avmGetVersionListEntry")
    extern public static function avmGetVersionListEntry(application_id:UInt64, entry:Pointer<AvmVersionListEntry>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("avmGetVersionListImporter")
    extern public static function avmGetVersionListImporter(out:Pointer<AvmVersionListImporter>):ResultType;

    /**
     * @param application_id
     * @param version
     *
     * @return ResultType
     */
    @:native("avmGetLaunchRequiredVersion")
    extern public static function avmGetLaunchRequiredVersion(application_id:UInt64, version:Pointer<UInt32>):ResultType;

    /**
     * @param application_id
     * @param version
     *
     * @return ResultType
     */
    @:native("avmUpgradeLaunchRequiredVersion")
    extern public static function avmUpgradeLaunchRequiredVersion(application_id:UInt64, version:UInt32):ResultType;

    /**
     * @param application_id
     * @param version
     *
     * @return ResultType
     */
    @:native("avmPushLaunchVersion")
    extern public static function avmPushLaunchVersion(application_id:UInt64, version:UInt32):ResultType;

    /**
     * @param buffer
     * @param count
     * @param out
     *
     * @return ResultType
     */
    @:native("avmListVersionList")
    extern public static function avmListVersionList(buffer:Pointer<AvmVersionListEntry>, count:SizeT, out:Pointer<UInt32>):ResultType;

    /**
     * @param buffer
     * @param count
     * @param out
     *
     * @return ResultType
     */
    @:native("avmListRequiredVersion")
    extern public static function avmListRequiredVersion(buffer:Pointer<AvmRequiredVersionEntry>, count:SizeT, out:Pointer<UInt32>):ResultType;

    /**
     * @param srv
     */
    @:native("avmVersionListImporterClose")
    extern public static function avmVersionListImporterClose(srv:Pointer<AvmVersionListImporter>):Void;

    /**
     * @param srv
     * @param timestamp
     *
     * @return ResultType
     */
    @:native("avmVersionListImporterSetTimestamp")
    extern public static function avmVersionListImporterSetTimestamp(srv:Pointer<AvmVersionListImporter>, timestamp:UInt64):ResultType;

    /**
     * @param srv
     * @param entries
     * @param count
     *
     * @return ResultType
     */
    @:native("avmVersionListImporterSetData")
    extern public static function avmVersionListImporterSetData(srv:Pointer<AvmVersionListImporter>, entries:ConstPointer<AvmVersionListEntry>, count:UInt32):ResultType;

    /**
     * @param srv
     *
     * @return ResultType
     */
    @:native("avmVersionListImporterFlush")
    extern public static function avmVersionListImporterFlush(srv:Pointer<AvmVersionListImporter>):ResultType;
}

/**
 * AvmRequiredVersionEntry structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AvmRequiredVersionEntry")
@:structAccess
extern class AvmRequiredVersionEntry {
    /**
     * application_id
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * version
     */
    @:native("version")
    extern public var version:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AvmVersionListEntry structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AvmVersionListEntry")
@:structAccess
extern class AvmVersionListEntry {
    /**
     * application_id
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * version
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * required
     */
    @:native("required")
    extern public var required:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AvmVersionListImporter structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AvmVersionListImporter")
@:structAccess
extern class AvmVersionListImporter {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
