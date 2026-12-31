// ncm_types.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Ncm;

/**
 * ContentMetaAttribute
 */

/**
 * @author Adubbz, zhuowei, and yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentMetaAttribute")
extern class NcmContentMetaAttribute {
    /**
     * None
     */
    @:native("NcmContentMetaAttribute_None")
    extern public static var NcmContentMetaAttribute_None(default, never):Int;

    /**
     * IncludesExFatDriver
     */
    @:native("NcmContentMetaAttribute_IncludesExFatDriver")
    extern public static var NcmContentMetaAttribute_IncludesExFatDriver(default, never):Int;

    /**
     * Rebootless
     */
    @:native("NcmContentMetaAttribute_Rebootless")
    extern public static var NcmContentMetaAttribute_Rebootless(default, never):Int;

    /**
     * Compacted
     */
    @:native("NcmContentMetaAttribute_Compacted")
    extern public static var NcmContentMetaAttribute_Compacted(default, never):Int;
}

/**
 * ContentMetaPlatform
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentMetaPlatform")
extern class NcmContentMetaPlatform {
    /**
     * Nx
     */
    @:native("NcmContentMetaPlatform_Nx")
    extern public static var NcmContentMetaPlatform_Nx(default, never):Int;
}

/**
 * PackagedContentInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmPackagedContentInfo")
@:structAccess
extern class NcmPackagedContentInfo {
    /**
     * info
     */
    @:native("info")
    extern public var info:NcmContentInfo;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ContentMetaInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentMetaInfo")
@:structAccess
extern class NcmContentMetaInfo {
    /**
     * Id.
     */
    @:native("id")
    extern public var id:UInt64;

    /**
     * Version.
     */
    @:native("version")
    extern public var version:UInt32;

    /**
     * NcmContentMetaType
     *
     * @see switchLib.services.NcmContentMetaType
     */
    @:native("type")
    extern public var type:UInt8;

    /**
     * NcmContentMetaAttribute
     *
     * @see switchLib.services.NcmContentMetaAttribute
     */
    @:native("attr")
    extern public var attr:UInt8;

    /**
     * Padding.
     */
    @:native("padding")
    extern public var padding:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ContentMetaHeader
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmContentMetaHeader")
@:structAccess
extern class NcmContentMetaHeader {
    /**
     * Size of optional struct that comes after this one.
     */
    @:native("extended_header_size")
    extern public var extended_header_size:UInt16;

    /**
     * Number of NcmContentInfos after the extra bytes.
     */
    @:native("content_count")
    extern public var content_count:UInt16;

    /**
     * Number of NcmContentMetaInfos that come after the NcmContentInfos.
     */
    @:native("content_meta_count")
    extern public var content_meta_count:UInt16;

    /**
     * Usually None (0).
     */
    @:native("attributes")
    extern public var attributes:UInt8;

    /**
     * Usually None (0).
     */
    @:native("storage_id")
    extern public var storage_id:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ApplicationMetaExtendedHeader
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmApplicationMetaExtendedHeader")
@:structAccess
extern class NcmApplicationMetaExtendedHeader {
    /**
     * PatchId of this application's patch.
     */
    @:native("patch_id")
    extern public var patch_id:UInt64;

    /**
     * Firmware version required by this application.
     */
    @:native("required_system_version")
    extern public var required_system_version:UInt32;

    /**
     * [9.0.0+] Owner application version required by this application. Previously padding.
     */
    @:native("required_application_version")
    extern public var required_application_version:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PatchMetaExtendedHeader
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmPatchMetaExtendedHeader")
@:structAccess
extern class NcmPatchMetaExtendedHeader {
    /**
     * ApplicationId of this patch's corresponding application.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Firmware version required by this patch.
     */
    @:native("required_system_version")
    extern public var required_system_version:UInt32;

    /**
     * Size of the extended data following the NcmContentInfos.
     */
    @:native("extended_data_size")
    extern public var extended_data_size:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AddOnContentMetaExtendedHeader [15.0.0+]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmAddOnContentMetaExtendedHeader")
@:structAccess
extern class NcmAddOnContentMetaExtendedHeader {
    /**
     * ApplicationId of this add-on-content's corresponding application.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Version of the application required by this add-on-content.
     */
    @:native("required_application_version")
    extern public var required_application_version:UInt32;

    /**
     * Content accessibilities.
     */
    @:native("content_accessibilities")
    extern public var content_accessibilities:UInt8;

    /**
     * Padding.
     */
    @:native("padding")
    extern public var padding:UInt8;

    /**
     * DataPatchId of this add-on-content's corresponding data patch.
     */
    @:native("data_patch_id")
    extern public var data_patch_id:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LegacyAddOnContentMetaExtendedHeader [1.0.0-14.1.2]
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmLegacyAddOnContentMetaExtendedHeader")
@:structAccess
extern class NcmLegacyAddOnContentMetaExtendedHeader {
    /**
     * ApplicationId of this add-on-content's corresponding application.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Version of the application required by this add-on-content.
     */
    @:native("required_application_version")
    extern public var required_application_version:UInt32;

    /**
     * Padding.
     */
    @:native("padding")
    extern public var padding:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DataPatchMetaExtendedHeader
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmDataPatchMetaExtendedHeader")
@:structAccess
extern class NcmDataPatchMetaExtendedHeader {
    /**
     * DataId of this data patch's corresponding add-on-content.
     */
    @:native("data_id")
    extern public var data_id:UInt64;

    /**
     * ApplicationId of this data patch's add-on-content's corresponding application.
     */
    @:native("application_id")
    extern public var application_id:UInt64;

    /**
     * Version of the application required by this data patch.
     */
    @:native("required_application_version")
    extern public var required_application_version:UInt32;

    /**
     * Size of the extended data following the NcmContentInfos.
     */
    @:native("extended_data_size")
    extern public var extended_data_size:UInt32;

    /**
     * Padding.
     */
    @:native("padding")
    extern public var padding:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SystemUpdateMetaExtendedHeader
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NcmSystemUpdateMetaExtendedHeader")
@:structAccess
extern class NcmSystemUpdateMetaExtendedHeader {
    /**
     * Size of the extended data after NcmContentInfos and NcmContentMetaInfos.
     */
    @:native("extended_data_size")
    extern public var extended_data_size:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
